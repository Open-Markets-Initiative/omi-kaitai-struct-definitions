# Generated value check: what kaitai read, held to what the model reads

import enum
import hashlib
import json
import math
import os
import re
import struct
import unittest

from kaitaistruct import KaitaiStruct

import payloads

# the value of a field holding none, as the model lists it
MARKER = "(null)"
# the name a payload the model's parser refuses gives its reason under
REFUSED = "(refused)"


class Tests(unittest.TestCase):
    """The capture tests of one protocol, whose expected values are in the directory VALUES names."""

    VALUES = None

    def capture(self, definition, module, path, name, framing=None):
        """Parse every payload of a capture, or every whole message of a length framed one, and check each."""
        tree = load(self.VALUES, "map.json")[module]
        values = load(self.VALUES, name)
        parsed = compared = 0
        refused = []

        for payload in payloads.of(path):
            units = [payload] if framing is None else payloads.messages(payload, *framing)

            if sum(map(len, units)) < len(payload):
                print(f"{path}: a payload ends mid message, its last {len(payload) - sum(map(len, units))} bytes not parsed")

            for unit in units:
                parsed += 1
                result = definition.from_bytes(unit)
                problems = [f"left unread: {part}" for part in unread(result)]

                listed = values.get(hashlib.sha256(unit).hexdigest())
                self.assertIsNotNone(listed, f"the generator read no such payload from {path}, so there is no value to compare")

                if REFUSED in listed:
                    self.differ(path, problems)
                    refused.append(listed[REFUSED])
                    continue

                walk = Walk(tree, listed)
                walk.root(result)

                for step in walk.converted:
                    print(f"{path}: not compared, kaitai cannot undo the conversion of {step}")

                problems += walk.problems()
                self.differ(path, problems)
                compared += walk.compared

        for reason in refused:
            print(f"{path}: not compared, the model's parser refuses the payload: {reason}")

        self.assertGreater(parsed, 0, f"no payload was read from {path}")
        self.assertGreater(compared, 0, f"no value was compared for {path}")

    def differ(self, path, problems):
        """Fail on what kaitai left unread or read differently from the model, naming the first few."""
        if problems:
            self.fail(f"{path}: {len(problems)} differences\n  " + "\n  ".join(problems[:10]))


def load(directory, name):
    """A json file the generator wrote."""
    with open(os.path.join(directory, name), encoding="utf-8") as handle:
        return json.load(handle)


def unread(parsed, outer=None, name=None):
    """The streams a parse left bytes in: the payload itself, and each part read from a stream of its own size."""
    name = type(parsed).__name__ if name is None else name
    result = []

    if parsed._io is not outer and not parsed._io.is_eof():
        result.append(f"{name} ({type(parsed).__name__}): {parsed._io.size() - parsed._io.pos()} of {parsed._io.size()} bytes")

    for key, held in vars(parsed).items():
        if key in ("_parent", "_root", "_io"):
            continue

        for part in held if isinstance(held, list) else [held]:
            if isinstance(part, KaitaiStruct):
                result.extend(unread(part, parsed._io, key))

    return result


def attribute(parsed, name):
    """An attribute the parse set or works out, or None: kaitai leaves out one whose condition fails."""
    if name in vars(parsed):
        return vars(parsed)[name]

    return getattr(parsed, name) if isinstance(getattr(type(parsed), name, None), property) else None


def reach(parsed, path):
    """The value attributes lead to, one within another."""
    for name in path:
        parsed = getattr(parsed, name)

    return parsed


def beside(member, address, path):
    """The path of a member of what is read at a path: within it, or of the message holding it, whose last bytes a body reads."""
    while not member.startswith(address + "."):
        address, path = address.rpartition(".")[0], path.rpartition(".")[0]

    return path + member[len(address):]


class Walk:
    """One parsed payload, each value named by the model's address and compared with the one the model lists there."""

    def __init__(self, tree, listed):
        self.tree = tree
        self.elements = tree["elements"]
        self.listed = listed
        self.runs = runs(listed)
        self.read = set()
        self.compared = 0
        self.converted = []
        self.differences = []

    def root(self, parsed):
        address = self.tree["root"]

        if "name" in self.tree:
            self.member(parsed, self.tree["name"], address, address)
        else:
            self.members(parsed, address, address)

    def members(self, parsed, address, path):
        for name, member in self.elements[address]["members"].items():
            self.member(parsed, name, member, beside(member, address, path))

    def member(self, parsed, name, address, path):
        """One attribute: the one entry it holds, or each of the run it holds."""
        entry = self.elements[address]
        value = attribute(parsed, name)

        if value is None and "converted" in entry:
            value = attribute(parsed, f"{name}_{entry['converted']}")

            if isinstance(value, bytes):
                self.converted.append(path)
                return

        if value is None:
            return

        if "run" in entry:
            value = value.entries

        if not isinstance(value, list):
            self.element(value, address, path, 0)
            return

        for index, held in enumerate(value):
            # a run of slots holds as many entries as the model lists; the slots past them hold none
            if "slots" in entry and index >= self.runs.get(path, 0):
                break

            self.element(held, address, path, index, True)

    def element(self, value, address, path, index, repeated=False):
        """One entry of an element, indexed where the parser or the model reads the element as a run."""
        entry = self.elements[address]

        if "arms" in entry:
            self.branch(value, entry, address, path, index, repeated)
            return

        path = f"{path}[{index}]" if repeated or path in self.runs else path

        if "union" in entry:
            self.union(value, path)
        elif "members" not in entry:
            self.field(value, entry, path)
        elif not isinstance(value, KaitaiStruct):
            self.differences.append(f"{path}: kaitai read {value!r} where the model holds a group")
        else:
            if "real" in entry and path in self.listed:
                self.real(path, reach(value, entry["real"]))

            self.members(value, address, path)

    def branch(self, value, entry, address, path, index, repeated):
        """The arm a branch took, told by the type kaitai read it as."""
        counted = "counted" in entry
        path = f"{path}[{index}]" if (repeated and counted) or path in self.runs else path

        # bytes under a branch are a value no case names, or an arm holding nothing the definition reads
        if isinstance(value, bytes):
            if value and path not in self.listed:
                self.differences.append(f"{path}: kaitai read {len(value)} bytes as no arm")
            return

        arms = [arm for arm in entry["arms"] if arm["type"] == type(value).__name__]

        if not arms:
            self.differences.append(f"{path}: kaitai read {type(value).__name__}, which is no arm of the branch")
            return

        # arms sharing one type are read alike, and only the model says which of them it is
        arm = next((arm for arm in arms if arm["address"] == self.listed.get(path)), arms[0])
        self.compare(path, arm["address"])

        step = path + arm["address"][len(address):]
        held = attribute(value, arm["name"]) if "name" in arm else value

        if held is not None:
            self.element(held, arm["address"], step, 0 if counted else index, repeated and not counted)

    def union(self, value, path):
        """A union read as the one integer all of its readings take: which reading it is, only the model says."""
        address = self.listed.get(path)

        if address not in self.elements:
            self.differences.append(f"{path}: the model reads no such union")
            return

        self.read.add(path)
        self.compare(path + address[address.rindex("."):], str(raw_number(self.elements[address], value)))

    def field(self, value, reading, path):
        """A field: its raw value written as the model writes it, and what the definition works out of it."""
        if reading["read"] == "none":
            return

        raw = reach(value, reading.get("path", []))

        if reading["read"] == "real" and not absent(reading, raw):
            self.real(path, real(reading, raw))
        else:
            self.compare(path, canonical(reading, raw))

        null = self.listed.get(path) == MARKER

        if "nullable" in reading and bool(value.is_null) != null:
            self.differences.append(f"{path}: is_null is {bool(value.is_null)}, the model reads {self.listed.get(path)!r}")

        if "real" in reading and path in self.listed and not null:
            self.real(path, reach(value, reading["real"]))

    def compare(self, path, value):
        self.read.add(path)
        self.compared += 1

        if path not in self.listed:
            self.differences.append(f"{path} = {value!r} is not a value the model reads")
        elif value != self.listed[path]:
            self.differences.append(f"{path} = {value!r}, the model reads {self.listed[path]!r}")

    def real(self, path, value):
        """A real number is compared as the number it is, to the precision a double divided by a power of ten keeps."""
        self.read.add(path)
        self.compared += 1

        # a value scaled from a null is left out by the definition, and is the model's null
        if value is None or self.listed.get(path) == MARKER:
            if value is not None or self.listed.get(path) != MARKER:
                self.differences.append(f"{path} = {value!r} as a real number, the model reads {self.listed.get(path)!r}")
            return

        try:
            listed = float(self.listed.get(path))
        except (TypeError, ValueError):
            listed = None

        if listed is None or not (math.isclose(value, listed, rel_tol=1e-12) or (math.isnan(value) and math.isnan(listed))):
            self.differences.append(f"{path} = {value!r} as a real number, the model reads {self.listed.get(path)!r}")

    def problems(self):
        """The values that differ, and the ones the model reads that kaitai did not."""
        missing = [f"{path}: the model reads {value!r}, kaitai read nothing there"
                   for path, value in self.listed.items()
                   if path not in self.read and not self.structural(path, value) and not self.unconverted(path)]

        return self.differences + missing

    def structural(self, path, value):
        """Is the model's value one no attribute holds: a group's own, worked out of parts that are each compared,
        or the arm a branch took where that arm has nothing to read?"""
        entry = self.elements.get(re.sub(r"\[\d+\]", "", path), {})

        if "arms" in entry:
            return not self.elements.get(value, {}).get("members", {"field": value})

        return "members" in entry and "real" not in entry

    def unconverted(self, path):
        """Is the path within a group whose conversion kaitai cannot undo, which is named as not compared?"""
        return any(path == step or path.startswith((step + ".", step + "[")) for step in self.converted)


def runs(listed):
    """The paths the model indexes the entries of, every path written in front of a [, and how many entries each holds."""
    result = {}

    for path in listed:
        for match in re.finditer(r"\[(\d+)\]", path):
            prefix = path[:match.start()]
            result[prefix] = max(result.get(prefix, 0), int(match.group(1)) + 1)

    return result


def canonical(reading, raw):
    """What kaitai read for a field, written as the model writes its value."""
    if absent(reading, raw):
        return MARKER

    read = reading["read"]

    if read == "integer":
        return str(raw_number(reading, raw))
    if read == "scaled":
        return scaled(raw_number(reading, raw), reading["scale"])
    if read == "bytes":
        return raw_bytes(reading, raw).hex()

    text = raw_bytes(reading, raw).decode("latin-1")

    if read == "numeric":
        return numeric(text, reading["radix"])
    if read == "inline":
        return inline(text, reading["codes"])

    return filled(text, reading.get("fill"), reading.get("justified"))


def absent(reading, raw):
    """Do the bytes hold no value, as the model asks it of a nullable field?"""
    if "null" in reading:
        return str(raw_number(reading, raw) % (1 << 8 * reading["width"])) == reading["null"]

    if not reading.keys() & {"nullfirst", "nullfill", "nullbytes", "nulltext"}:
        return False

    held = raw_bytes(reading, raw)

    if "nullfirst" in reading:
        return held[:1] == bytes([reading["nullfirst"]])
    if "nullfill" in reading:
        return len(held) > 0 and all(byte == reading["nullfill"] for byte in held)
    if "nullbytes" in reading:
        return held.hex() == reading["nullbytes"]

    # a text sentinel, and past it nothing but the field's fill
    null = reading["nulltext"].encode("latin-1")

    return held[:len(null)] == null and held[len(null):].strip(reading.get("fill", "").encode("latin-1") or None) == b""


def raw_bytes(reading, raw):
    """The bytes a value was read from: text encoded as it was decoded, a code of one byte as that byte."""
    if isinstance(raw, bytes):
        return raw

    if isinstance(raw, str):
        # the spaces kaitai took off the end are bytes it read
        return raw.encode(reading["encoding"]).ljust(reading.get("trimmed", 0), b" ")

    if "width" in reading:
        return (int(raw) % (1 << 8 * reading["width"])).to_bytes(reading["width"], "little" if reading["little"] else "big")

    return bytes([int(raw)])


def raw_number(reading, raw):
    """The integer a field holds, whether kaitai read it as one, as an enum, or as its bytes."""
    if isinstance(raw, bytes):
        return int.from_bytes(raw, "little" if reading["little"] else "big", signed=reading["signed"])

    value = raw.value if isinstance(raw, enum.Enum) else int(raw)

    # read signed by design where the field is not: the same bits, taken back to the field's own sign
    return value % (1 << 8 * reading["width"]) if "resigned" in reading else value


def real(reading, raw):
    """The floating point number a field holds, whether kaitai read it as one or as its bytes."""
    if isinstance(raw, bytes):
        return struct.unpack(("<" if reading["little"] else ">") + ("f" if len(raw) == 4 else "d"), raw)[0]

    return float(raw)


def scaled(mantissa, scale):
    """An integer scaled by a power of ten, written exactly: no zeros after the last digit that counts."""
    negative = mantissa < 0
    digits = str(abs(mantissa))

    if scale >= 0:
        return ("-" if negative else "") + digits + ("" if mantissa == 0 else "0" * scale)

    places = -scale
    digits = digits.rjust(places + 1, "0")
    whole = digits[:-places]
    fraction = digits[-places:].rstrip("0")
    text = whole if not fraction else f"{whole}.{fraction}"

    return "-" + text if negative and text != "0" else text


def numeric(text, radix):
    """The number text spells, without the zeros or spaces in front of it; blank text spells none."""
    digits = text.strip(" \0")

    if not digits:
        return MARKER

    try:
        return str(int(digits, int(radix)))
    except ValueError:
        return text


def inline(text, codes):
    """A number whose last character may be a code raising it by a power of ten."""
    written = text.strip(" \0")

    if not written or written[-1].isdigit() or written[-1] not in codes:
        return numeric(text, "10")

    digits = numeric(written[:-1], "10")

    return scaled(int(digits), codes[written[-1]]) if digits.lstrip("-").isdigit() else text


def filled(text, fill, justified):
    """Text with the fill it names taken off the side its justification leaves open."""
    if fill is None:
        return text
    if justified == "Right":
        return text.lstrip(fill)
    if justified == "Centered":
        return text.strip(fill)

    return text.rstrip(fill)
