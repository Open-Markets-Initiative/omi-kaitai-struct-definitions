# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from siac_opra_output_obi_v6_1 import SiacOpraOutputObiV61


class SiacOpraOutputObiV61Tests(unittest.TestCase):

    def test_controlmessage(self):
        for payload in payloads.of("omi-data-packets/Siac/Opra.Output.Obi.v6.1/ControlMessage.pcap"):
            parsed = SiacOpraOutputObiV61.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_equityandindexlastsalemessage(self):
        for payload in payloads.of("omi-data-packets/Siac/Opra.Output.Obi.v6.1/EquityAndIndexLastSaleMessage.pcap"):
            parsed = SiacOpraOutputObiV61.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_shortequityandindexquotemessage(self):
        for payload in payloads.of("omi-data-packets/Siac/Opra.Output.Obi.v6.1/ShortEquityAndIndexQuoteMessage.pcap"):
            parsed = SiacOpraOutputObiV61.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
