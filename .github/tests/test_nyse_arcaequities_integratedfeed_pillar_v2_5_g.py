# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_arcaequities_integratedfeed_pillar_v2_5_g import NyseArcaequitiesIntegratedfeedPillarV25G


class NyseArcaequitiesIntegratedfeedPillarV25GTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_arcaequities_integratedfeed_pillar_v2_5_g"

    def test_addordermessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/AddOrderMessage.pcap", "addordermessage.json")

    def test_crosstrademessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/CrossTradeMessage.pcap", "crosstrademessage.json")

    def test_deleteordermessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_imbalancemessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/ImbalanceMessage.pcap", "imbalancemessage.json")

    def test_modifyordermessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/ModifyOrderMessage.pcap", "modifyordermessage.json")

    def test_nondisplayedtrademessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/NonDisplayedTradeMessage.pcap", "nondisplayedtrademessage.json")

    def test_orderexecutionmessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/OrderExecutionMessage.pcap", "orderexecutionmessage.json")

    def test_replaceordermessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/ReplaceOrderMessage.pcap", "replaceordermessage.json")

    def test_retailpriceimprovementmessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/RetailPriceImprovementMessage.pcap", "retailpriceimprovementmessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseArcaequitiesIntegratedfeedPillarV25G, "nyse_arcaequities_integratedfeed_pillar_v2_5_g", "omi-data-packets/Nyse/ArcaEquities.IntegratedFeed.Pillar.v2.5.g/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")


if __name__ == "__main__":
    unittest.main()
