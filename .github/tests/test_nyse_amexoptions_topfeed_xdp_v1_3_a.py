# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_amexoptions_topfeed_xdp_v1_3_a import NyseAmexoptionsTopfeedXdpV13A


class NyseAmexoptionsTopfeedXdpV13ATests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_amexoptions_topfeed_xdp_v1_3_a"

    def test_outrightboldrfqmessage(self):
        self.capture(NyseAmexoptionsTopfeedXdpV13A, "nyse_amexoptions_topfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.TopFeed.Xdp.v1.3.a/OutrightBoldRfqMessage.pcap", "outrightboldrfqmessage.json")

    def test_outrightcrossingrfqmessage(self):
        self.capture(NyseAmexoptionsTopfeedXdpV13A, "nyse_amexoptions_topfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.TopFeed.Xdp.v1.3.a/OutrightCrossingRfqMessage.pcap", "outrightcrossingrfqmessage.json")

    def test_outrightquotemessage(self):
        self.capture(NyseAmexoptionsTopfeedXdpV13A, "nyse_amexoptions_topfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.TopFeed.Xdp.v1.3.a/OutrightQuoteMessage.pcap", "outrightquotemessage.json")

    def test_outrightseriesstatusmessage(self):
        self.capture(NyseAmexoptionsTopfeedXdpV13A, "nyse_amexoptions_topfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.TopFeed.Xdp.v1.3.a/OutrightSeriesStatusMessage.pcap", "outrightseriesstatusmessage.json")

    def test_outrighttrademessage(self):
        self.capture(NyseAmexoptionsTopfeedXdpV13A, "nyse_amexoptions_topfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.TopFeed.Xdp.v1.3.a/OutrightTradeMessage.pcap", "outrighttrademessage.json")

    def test_refreshoutrightquotemessage(self):
        self.capture(NyseAmexoptionsTopfeedXdpV13A, "nyse_amexoptions_topfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.TopFeed.Xdp.v1.3.a/RefreshOutrightQuoteMessage.pcap", "refreshoutrightquotemessage.json")

    def test_refreshoutrighttrademessage(self):
        self.capture(NyseAmexoptionsTopfeedXdpV13A, "nyse_amexoptions_topfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.TopFeed.Xdp.v1.3.a/RefreshOutrightTradeMessage.pcap", "refreshoutrighttrademessage.json")

    def test_streamidmessage(self):
        self.capture(NyseAmexoptionsTopfeedXdpV13A, "nyse_amexoptions_topfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.TopFeed.Xdp.v1.3.a/StreamIdMessage.pcap", "streamidmessage.json")


if __name__ == "__main__":
    unittest.main()
