# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_integratedfeedrefresh_pillar_v2_5_g import NyseNyseequitiesIntegratedfeedrefreshPillarV25G


class NyseNyseequitiesIntegratedfeedrefreshPillarV25GTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_integratedfeedrefresh_pillar_v2_5_g"

    def test_addorderrefreshmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedrefreshPillarV25G, "nyse_nyseequities_integratedfeedrefresh_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRefresh.Pillar.v2.5.g/AddOrderRefreshMessage.pcap", "addorderrefreshmessage.json")

    def test_imbalancemessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedrefreshPillarV25G, "nyse_nyseequities_integratedfeedrefresh_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRefresh.Pillar.v2.5.g/ImbalanceMessage.pcap", "imbalancemessage.json")

    def test_refreshheadermessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedrefreshPillarV25G, "nyse_nyseequities_integratedfeedrefresh_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRefresh.Pillar.v2.5.g/RefreshHeaderMessage.pcap", "refreshheadermessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedrefreshPillarV25G, "nyse_nyseequities_integratedfeedrefresh_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRefresh.Pillar.v2.5.g/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedrefreshPillarV25G, "nyse_nyseequities_integratedfeedrefresh_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRefresh.Pillar.v2.5.g/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
