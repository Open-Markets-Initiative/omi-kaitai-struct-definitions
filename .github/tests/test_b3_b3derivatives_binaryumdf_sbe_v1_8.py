# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from b3_b3derivatives_binaryumdf_sbe_v1_8 import B3B3derivativesBinaryumdfSbeV18


class B3B3derivativesBinaryumdfSbeV18Tests(canonical.Tests):

    VALUES = ".github/tests/values/b3_b3derivatives_binaryumdf_sbe_v1_8"

    def test_securitydefinitionmessage(self):
        self.capture(B3B3derivativesBinaryumdfSbeV18, "b3_b3derivatives_binaryumdf_sbe_v1_8", "omi-data-packets/B3/B3Derivatives.BinaryUmdf.Sbe.v1.8/SecurityDefinitionMessage.pcap", "securitydefinitionmessage.json")

    def test_sequencemessage(self):
        self.capture(B3B3derivativesBinaryumdfSbeV18, "b3_b3derivatives_binaryumdf_sbe_v1_8", "omi-data-packets/B3/B3Derivatives.BinaryUmdf.Sbe.v1.8/SequenceMessage.pcap", "sequencemessage.json")


if __name__ == "__main__":
    unittest.main()
