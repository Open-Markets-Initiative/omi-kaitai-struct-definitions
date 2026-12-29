# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_texasequities_integratedfeedrefresh_pillar_v2_5_g import NyseTexasequitiesIntegratedfeedrefreshPillarV25G


class NyseTexasequitiesIntegratedfeedrefreshPillarV25GTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_texasequities_integratedfeedrefresh_pillar_v2_5_g"

    def test_addorderrefreshmessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedrefreshPillarV25G, "nyse_texasequities_integratedfeedrefresh_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeedRefresh.Pillar.v2.5.g/AddOrderRefreshMessage.pcap", "addorderrefreshmessage.json")

    def test_refreshheadermessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedrefreshPillarV25G, "nyse_texasequities_integratedfeedrefresh_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeedRefresh.Pillar.v2.5.g/RefreshHeaderMessage.pcap", "refreshheadermessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedrefreshPillarV25G, "nyse_texasequities_integratedfeedrefresh_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeedRefresh.Pillar.v2.5.g/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedrefreshPillarV25G, "nyse_texasequities_integratedfeedrefresh_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeedRefresh.Pillar.v2.5.g/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
