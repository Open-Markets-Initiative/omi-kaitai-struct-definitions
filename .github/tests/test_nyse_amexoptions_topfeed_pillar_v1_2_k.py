# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_amexoptions_topfeed_pillar_v1_2_k import NyseAmexoptionsTopfeedPillarV12K


class NyseAmexoptionsTopfeedPillarV12KTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_amexoptions_topfeed_pillar_v1_2_k"

    def test_optionsquotemessage(self):
        self.capture(NyseAmexoptionsTopfeedPillarV12K, "nyse_amexoptions_topfeed_pillar_v1_2_k", "omi-data-packets/Nyse/AmexOptions.TopFeed.Pillar.v1.2.k/OptionsQuoteMessage.pcap", "optionsquotemessage.json")

    def test_optionsstatusmessage(self):
        self.capture(NyseAmexoptionsTopfeedPillarV12K, "nyse_amexoptions_topfeed_pillar_v1_2_k", "omi-data-packets/Nyse/AmexOptions.TopFeed.Pillar.v1.2.k/OptionsStatusMessage.pcap", "optionsstatusmessage.json")

    def test_outrightseriesindexmappingmessage(self):
        self.capture(NyseAmexoptionsTopfeedPillarV12K, "nyse_amexoptions_topfeed_pillar_v1_2_k", "omi-data-packets/Nyse/AmexOptions.TopFeed.Pillar.v1.2.k/OutrightSeriesIndexMappingMessage.pcap", "outrightseriesindexmappingmessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseAmexoptionsTopfeedPillarV12K, "nyse_amexoptions_topfeed_pillar_v1_2_k", "omi-data-packets/Nyse/AmexOptions.TopFeed.Pillar.v1.2.k/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseAmexoptionsTopfeedPillarV12K, "nyse_amexoptions_topfeed_pillar_v1_2_k", "omi-data-packets/Nyse/AmexOptions.TopFeed.Pillar.v1.2.k/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseAmexoptionsTopfeedPillarV12K, "nyse_amexoptions_topfeed_pillar_v1_2_k", "omi-data-packets/Nyse/AmexOptions.TopFeed.Pillar.v1.2.k/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")

    def test_symbolclearmessage(self):
        self.capture(NyseAmexoptionsTopfeedPillarV12K, "nyse_amexoptions_topfeed_pillar_v1_2_k", "omi-data-packets/Nyse/AmexOptions.TopFeed.Pillar.v1.2.k/SymbolClearMessage.pcap", "symbolclearmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseAmexoptionsTopfeedPillarV12K, "nyse_amexoptions_topfeed_pillar_v1_2_k", "omi-data-packets/Nyse/AmexOptions.TopFeed.Pillar.v1.2.k/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
