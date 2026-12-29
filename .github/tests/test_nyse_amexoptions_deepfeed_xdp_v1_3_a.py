# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_amexoptions_deepfeed_xdp_v1_3_a import NyseAmexoptionsDeepfeedXdpV13A


class NyseAmexoptionsDeepfeedXdpV13ATests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_amexoptions_deepfeed_xdp_v1_3_a"

    def test_outrightmarketdepthbuymessage(self):
        self.capture(NyseAmexoptionsDeepfeedXdpV13A, "nyse_amexoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Xdp.v1.3.a/OutrightMarketDepthBuyMessage.pcap", "outrightmarketdepthbuymessage.json")

    def test_outrightmarketdepthsellmessage(self):
        self.capture(NyseAmexoptionsDeepfeedXdpV13A, "nyse_amexoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Xdp.v1.3.a/OutrightMarketDepthSellMessage.pcap", "outrightmarketdepthsellmessage.json")

    def test_refreshoutrightmarketdepthbuymessage(self):
        self.capture(NyseAmexoptionsDeepfeedXdpV13A, "nyse_amexoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Xdp.v1.3.a/RefreshOutrightMarketDepthBuyMessage.pcap", "refreshoutrightmarketdepthbuymessage.json")

    def test_refreshoutrightmarketdepthsellmessage(self):
        self.capture(NyseAmexoptionsDeepfeedXdpV13A, "nyse_amexoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Xdp.v1.3.a/RefreshOutrightMarketDepthSellMessage.pcap", "refreshoutrightmarketdepthsellmessage.json")

    def test_streamidmessage(self):
        self.capture(NyseAmexoptionsDeepfeedXdpV13A, "nyse_amexoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Xdp.v1.3.a/StreamIdMessage.pcap", "streamidmessage.json")


if __name__ == "__main__":
    unittest.main()
