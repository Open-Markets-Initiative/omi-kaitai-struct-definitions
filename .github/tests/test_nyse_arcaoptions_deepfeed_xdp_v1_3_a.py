# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_arcaoptions_deepfeed_xdp_v1_3_a import NyseArcaoptionsDeepfeedXdpV13A


class NyseArcaoptionsDeepfeedXdpV13ATests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_arcaoptions_deepfeed_xdp_v1_3_a"

    def test_outrightmarketdepthbuymessage(self):
        self.capture(NyseArcaoptionsDeepfeedXdpV13A, "nyse_arcaoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Xdp.v1.3.a/OutrightMarketDepthBuyMessage.pcap", "outrightmarketdepthbuymessage.json")

    def test_outrightmarketdepthsellmessage(self):
        self.capture(NyseArcaoptionsDeepfeedXdpV13A, "nyse_arcaoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Xdp.v1.3.a/OutrightMarketDepthSellMessage.pcap", "outrightmarketdepthsellmessage.json")

    def test_outrightseriesstatusmessage(self):
        self.capture(NyseArcaoptionsDeepfeedXdpV13A, "nyse_arcaoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Xdp.v1.3.a/OutrightSeriesStatusMessage.pcap", "outrightseriesstatusmessage.json")

    def test_refreshoutrightmarketdepthbuymessage(self):
        self.capture(NyseArcaoptionsDeepfeedXdpV13A, "nyse_arcaoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Xdp.v1.3.a/RefreshOutrightMarketDepthBuyMessage.pcap", "refreshoutrightmarketdepthbuymessage.json")

    def test_refreshoutrightmarketdepthsellmessage(self):
        self.capture(NyseArcaoptionsDeepfeedXdpV13A, "nyse_arcaoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Xdp.v1.3.a/RefreshOutrightMarketDepthSellMessage.pcap", "refreshoutrightmarketdepthsellmessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseArcaoptionsDeepfeedXdpV13A, "nyse_arcaoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Xdp.v1.3.a/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")

    def test_seriesindexmappingmessage(self):
        self.capture(NyseArcaoptionsDeepfeedXdpV13A, "nyse_arcaoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Xdp.v1.3.a/SeriesIndexMappingMessage.pcap", "seriesindexmappingmessage.json")

    def test_streamidmessage(self):
        self.capture(NyseArcaoptionsDeepfeedXdpV13A, "nyse_arcaoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Xdp.v1.3.a/StreamIdMessage.pcap", "streamidmessage.json")

    def test_underlyingindexmappingmessage(self):
        self.capture(NyseArcaoptionsDeepfeedXdpV13A, "nyse_arcaoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Xdp.v1.3.a/UnderlyingIndexMappingMessage.pcap", "underlyingindexmappingmessage.json")

    def test_underlyingstatusmessage(self):
        self.capture(NyseArcaoptionsDeepfeedXdpV13A, "nyse_arcaoptions_deepfeed_xdp_v1_3_a", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Xdp.v1.3.a/UnderlyingStatusMessage.pcap", "underlyingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
