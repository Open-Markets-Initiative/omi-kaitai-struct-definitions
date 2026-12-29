# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from bist_borsaistanbul_geniuminet_itch_v21_12 import BistBorsaistanbulGeniuminetItchV2112


class BistBorsaistanbulGeniuminetItchV2112Tests(canonical.Tests):

    VALUES = ".github/tests/values/bist_borsaistanbul_geniuminet_itch_v21_12"

    def test_combinationorderbookleg(self):
        self.capture(BistBorsaistanbulGeniuminetItchV2112, "bist_borsaistanbul_geniuminet_itch_v21_12", "omi-data-packets/Bist/BorsaIstanbul.GeniumInet.Itch.v21.12/CombinationOrderBookLeg.pcap", "combinationorderbookleg.json")

    def test_orderbookstatemessage(self):
        self.capture(BistBorsaistanbulGeniuminetItchV2112, "bist_borsaistanbul_geniuminet_itch_v21_12", "omi-data-packets/Bist/BorsaIstanbul.GeniumInet.Itch.v21.12/OrderBookStateMessage.pcap", "orderbookstatemessage.json")


if __name__ == "__main__":
    unittest.main()
