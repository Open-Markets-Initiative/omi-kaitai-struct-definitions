# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_amexoptions_complexfeed_xdp_v1_3_a import NyseAmexoptionsComplexfeedXdpV13A


class NyseAmexoptionsComplexfeedXdpV13ATests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_amexoptions_complexfeed_xdp_v1_3_a"

    def test_complexcrossingrfqmessage(self):
        self.capture(NyseAmexoptionsComplexfeedXdpV13A, "nyse_amexoptions_complexfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.ComplexFeed.Xdp.v1.3.a/ComplexCrossingRfqMessage.pcap", "complexcrossingrfqmessage.json")

    def test_complexquotemessage(self):
        self.capture(NyseAmexoptionsComplexfeedXdpV13A, "nyse_amexoptions_complexfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.ComplexFeed.Xdp.v1.3.a/ComplexQuoteMessage.pcap", "complexquotemessage.json")

    def test_complexstatusmessage(self):
        self.capture(NyseAmexoptionsComplexfeedXdpV13A, "nyse_amexoptions_complexfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.ComplexFeed.Xdp.v1.3.a/ComplexStatusMessage.pcap", "complexstatusmessage.json")

    def test_complexsymboldefinitionmessage(self):
        self.capture(NyseAmexoptionsComplexfeedXdpV13A, "nyse_amexoptions_complexfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.ComplexFeed.Xdp.v1.3.a/ComplexSymbolDefinitionMessage.pcap", "complexsymboldefinitionmessage.json")

    def test_complextrademessage(self):
        self.capture(NyseAmexoptionsComplexfeedXdpV13A, "nyse_amexoptions_complexfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.ComplexFeed.Xdp.v1.3.a/ComplexTradeMessage.pcap", "complextrademessage.json")

    def test_refreshcomplexquotemessage(self):
        self.capture(NyseAmexoptionsComplexfeedXdpV13A, "nyse_amexoptions_complexfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.ComplexFeed.Xdp.v1.3.a/RefreshComplexQuoteMessage.pcap", "refreshcomplexquotemessage.json")

    def test_refreshcomplextrademessage(self):
        self.capture(NyseAmexoptionsComplexfeedXdpV13A, "nyse_amexoptions_complexfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.ComplexFeed.Xdp.v1.3.a/RefreshComplexTradeMessage.pcap", "refreshcomplextrademessage.json")

    def test_streamidmessage(self):
        self.capture(NyseAmexoptionsComplexfeedXdpV13A, "nyse_amexoptions_complexfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.ComplexFeed.Xdp.v1.3.a/StreamIdMessage.pcap", "streamidmessage.json")


if __name__ == "__main__":
    unittest.main()
