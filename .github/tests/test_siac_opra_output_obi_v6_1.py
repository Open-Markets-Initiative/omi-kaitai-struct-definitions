# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from siac_opra_output_obi_v6_1 import SiacOpraOutputObiV61


class SiacOpraOutputObiV61Tests(canonical.Tests):

    VALUES = ".github/tests/values/siac_opra_output_obi_v6_1"

    def test_controlmessage(self):
        self.capture(SiacOpraOutputObiV61, "siac_opra_output_obi_v6_1", "omi-data-packets/Siac/Opra.Output.Obi.v6.1/ControlMessage.pcap", "controlmessage.json")

    def test_equityandindexlastsalemessage(self):
        self.capture(SiacOpraOutputObiV61, "siac_opra_output_obi_v6_1", "omi-data-packets/Siac/Opra.Output.Obi.v6.1/EquityAndIndexLastSaleMessage.pcap", "equityandindexlastsalemessage.json")

    def test_shortequityandindexquotemessage(self):
        self.capture(SiacOpraOutputObiV61, "siac_opra_output_obi_v6_1", "omi-data-packets/Siac/Opra.Output.Obi.v6.1/ShortEquityAndIndexQuoteMessage.pcap", "shortequityandindexquotemessage.json")


if __name__ == "__main__":
    unittest.main()
