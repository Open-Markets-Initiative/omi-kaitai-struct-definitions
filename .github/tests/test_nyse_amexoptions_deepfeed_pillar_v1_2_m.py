# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_amexoptions_deepfeed_pillar_v1_2_m import NyseAmexoptionsDeepfeedPillarV12M


class NyseAmexoptionsDeepfeedPillarV12MTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_amexoptions_deepfeed_pillar_v1_2_m"

    def test_optionsaddordermessage(self):
        self.capture(NyseAmexoptionsDeepfeedPillarV12M, "nyse_amexoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Pillar.v1.2.m/OptionsAddOrderMessage.pcap", "optionsaddordermessage.json")

    def test_optionsdeleteordermessage(self):
        self.capture(NyseAmexoptionsDeepfeedPillarV12M, "nyse_amexoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Pillar.v1.2.m/OptionsDeleteOrderMessage.pcap", "optionsdeleteordermessage.json")

    def test_optionsimbalancemessage(self):
        self.capture(NyseAmexoptionsDeepfeedPillarV12M, "nyse_amexoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Pillar.v1.2.m/OptionsImbalanceMessage.pcap", "optionsimbalancemessage.json")

    def test_optionsstatusmessage(self):
        self.capture(NyseAmexoptionsDeepfeedPillarV12M, "nyse_amexoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Pillar.v1.2.m/OptionsStatusMessage.pcap", "optionsstatusmessage.json")

    def test_outrightseriesindexmappingmessage(self):
        self.capture(NyseAmexoptionsDeepfeedPillarV12M, "nyse_amexoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Pillar.v1.2.m/OutrightSeriesIndexMappingMessage.pcap", "outrightseriesindexmappingmessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseAmexoptionsDeepfeedPillarV12M, "nyse_amexoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Pillar.v1.2.m/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseAmexoptionsDeepfeedPillarV12M, "nyse_amexoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Pillar.v1.2.m/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseAmexoptionsDeepfeedPillarV12M, "nyse_amexoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Pillar.v1.2.m/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")

    def test_symbolclearmessage(self):
        self.capture(NyseAmexoptionsDeepfeedPillarV12M, "nyse_amexoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Pillar.v1.2.m/SymbolClearMessage.pcap", "symbolclearmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseAmexoptionsDeepfeedPillarV12M, "nyse_amexoptions_deepfeed_pillar_v1_2_m", "omi-data-packets/Nyse/AmexOptions.DeepFeed.Pillar.v1.2.m/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
