# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g import NyseNyseequitiesIntegratedfeedretransmissionPillarV25G


class NyseNyseequitiesIntegratedfeedretransmissionPillarV25GTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g"

    def test_addordermessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/AddOrderMessage.pcap", "addordermessage.json")

    def test_crosstrademessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/CrossTradeMessage.pcap", "crosstrademessage.json")

    def test_deleteordermessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_imbalancemessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/ImbalanceMessage.pcap", "imbalancemessage.json")

    def test_messageunavailablemessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/MessageUnavailableMessage.pcap", "messageunavailablemessage.json")

    def test_modifyordermessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/ModifyOrderMessage.pcap", "modifyordermessage.json")

    def test_nondisplayedtrademessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/NonDisplayedTradeMessage.pcap", "nondisplayedtrademessage.json")

    def test_orderexecutionmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/OrderExecutionMessage.pcap", "orderexecutionmessage.json")

    def test_replaceordermessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/ReplaceOrderMessage.pcap", "replaceordermessage.json")

    def test_retailpriceimprovementmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/RetailPriceImprovementMessage.pcap", "retailpriceimprovementmessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")

    def test_symbolclearmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/SymbolClearMessage.pcap", "symbolclearmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedretransmissionPillarV25G, "nyse_nyseequities_integratedfeedretransmission_pillar_v2_5_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeedRetransmission.Pillar.v2.5.g/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
