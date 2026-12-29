# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_texasequities_integratedfeed_pillar_v2_5_g import NyseTexasequitiesIntegratedfeedPillarV25G


class NyseTexasequitiesIntegratedfeedPillarV25GTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_texasequities_integratedfeed_pillar_v2_5_g"

    def test_addordermessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedPillarV25G, "nyse_texasequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeed.Pillar.v2.5.g/AddOrderMessage.pcap", "addordermessage.json")

    def test_deleteordermessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedPillarV25G, "nyse_texasequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeed.Pillar.v2.5.g/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_modifyordermessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedPillarV25G, "nyse_texasequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeed.Pillar.v2.5.g/ModifyOrderMessage.pcap", "modifyordermessage.json")

    def test_nondisplayedtrademessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedPillarV25G, "nyse_texasequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeed.Pillar.v2.5.g/NonDisplayedTradeMessage.pcap", "nondisplayedtrademessage.json")

    def test_orderexecutionmessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedPillarV25G, "nyse_texasequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeed.Pillar.v2.5.g/OrderExecutionMessage.pcap", "orderexecutionmessage.json")

    def test_replaceordermessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedPillarV25G, "nyse_texasequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeed.Pillar.v2.5.g/ReplaceOrderMessage.pcap", "replaceordermessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedPillarV25G, "nyse_texasequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeed.Pillar.v2.5.g/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseTexasequitiesIntegratedfeedPillarV25G, "nyse_texasequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/TexasEquities.IntegratedFeed.Pillar.v2.5.g/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")


if __name__ == "__main__":
    unittest.main()
