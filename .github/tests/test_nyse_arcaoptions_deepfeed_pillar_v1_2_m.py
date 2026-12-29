# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_arcaoptions_deepfeed_pillar_v1_2_m import NyseArcaoptionsDeepfeedPillarV12M


class NyseArcaoptionsDeepfeedPillarV12MTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_arcaoptions_deepfeed_pillar_v1_2_m"

    def test_optionsaddordermessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/OptionsAddOrderMessage.pcap", "optionsaddordermessage.json")

    def test_optionscrosstrademessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/OptionsCrossTradeMessage.pcap", "optionscrosstrademessage.json")

    def test_optionsdeleteordermessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/OptionsDeleteOrderMessage.pcap", "optionsdeleteordermessage.json")

    def test_optionsimbalancemessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/OptionsImbalanceMessage.pcap", "optionsimbalancemessage.json")

    def test_optionsmodifyordermessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/OptionsModifyOrderMessage.pcap", "optionsmodifyordermessage.json")

    def test_optionsnondisplayedtrademessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/OptionsNonDisplayedTradeMessage.pcap", "optionsnondisplayedtrademessage.json")

    def test_optionsorderexecutionmessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/OptionsOrderExecutionMessage.pcap", "optionsorderexecutionmessage.json")

    def test_optionsreplaceordermessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/OptionsReplaceOrderMessage.pcap", "optionsreplaceordermessage.json")

    def test_optionsstatusmessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/OptionsStatusMessage.pcap", "optionsstatusmessage.json")

    def test_outrightseriesindexmappingmessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/OutrightSeriesIndexMappingMessage.pcap", "outrightseriesindexmappingmessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")

    def test_symbolclearmessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/SymbolClearMessage.pcap", "symbolclearmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseArcaoptionsDeepfeedPillarV12M, "nyse_arcaoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/ArcaOptions.DeepFeed.Pillar.v1.2.m/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
