# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from siac_opra_output_obi_v6_2 import SiacOpraOutputObiV62


class SiacOpraOutputObiV62Tests(canonical.Tests):

    VALUES = ".github/tests/values/siac_opra_output_obi_v6_2"

    def test_administrativemessage(self):
        self.capture(SiacOpraOutputObiV62, "siac_opra_output_obi_v6_2", "omi-data-packets/Siac/Opra.Output.Obi.v6.2/AdministrativeMessage.pcap", "administrativemessage.json")

    def test_controlmessage(self):
        self.capture(SiacOpraOutputObiV62, "siac_opra_output_obi_v6_2", "omi-data-packets/Siac/Opra.Output.Obi.v6.2/ControlMessage.pcap", "controlmessage.json")

    def test_longequityandindexquotemessage(self):
        self.capture(SiacOpraOutputObiV62, "siac_opra_output_obi_v6_2", "omi-data-packets/Siac/Opra.Output.Obi.v6.2/LongEquityAndIndexQuoteMessage.pcap", "longequityandindexquotemessage.json")

    def test_shortequityandindexquotemessage(self):
        self.capture(SiacOpraOutputObiV62, "siac_opra_output_obi_v6_2", "omi-data-packets/Siac/Opra.Output.Obi.v6.2/ShortEquityAndIndexQuoteMessage.pcap", "shortequityandindexquotemessage.json")


if __name__ == "__main__":
    unittest.main()
