# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_integratedfeed_xdp_v2_1_g import NyseNyseequitiesIntegratedfeedXdpV21G


class NyseNyseequitiesIntegratedfeedXdpV21GTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_integratedfeed_xdp_v2_1_g"

    def test_addordermessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/AddOrderMessage.pcap", "addordermessage.json")

    def test_crosstrademessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/CrossTradeMessage.pcap", "crosstrademessage.json")

    def test_deleteordermessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_imbalancemessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/ImbalanceMessage.pcap", "imbalancemessage.json")

    def test_modifyordermessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/ModifyOrderMessage.pcap", "modifyordermessage.json")

    def test_nondisplayedtrademessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/NonDisplayedTradeMessage.pcap", "nondisplayedtrademessage.json")

    def test_orderexecutionmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/OrderExecutionMessage.pcap", "orderexecutionmessage.json")

    def test_replaceordermessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/ReplaceOrderMessage.pcap", "replaceordermessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV21G, "nyse_nyseequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.1.g/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
