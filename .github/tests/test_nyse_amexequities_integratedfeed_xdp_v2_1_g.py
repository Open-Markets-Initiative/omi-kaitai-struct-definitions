# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_amexequities_integratedfeed_xdp_v2_1_g import NyseAmexequitiesIntegratedfeedXdpV21G


class NyseAmexequitiesIntegratedfeedXdpV21GTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_amexequities_integratedfeed_xdp_v2_1_g"

    def test_addordermessage(self):
        self.capture(NyseAmexequitiesIntegratedfeedXdpV21G, "nyse_amexequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/AmexEquities.IntegratedFeed.Xdp.v2.1.g/AddOrderMessage.pcap", "addordermessage.json")

    def test_imbalancemessage(self):
        self.capture(NyseAmexequitiesIntegratedfeedXdpV21G, "nyse_amexequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/AmexEquities.IntegratedFeed.Xdp.v2.1.g/ImbalanceMessage.pcap", "imbalancemessage.json")

    def test_orderexecutionmessage(self):
        self.capture(NyseAmexequitiesIntegratedfeedXdpV21G, "nyse_amexequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/AmexEquities.IntegratedFeed.Xdp.v2.1.g/OrderExecutionMessage.pcap", "orderexecutionmessage.json")

    def test_replaceordermessage(self):
        self.capture(NyseAmexequitiesIntegratedfeedXdpV21G, "nyse_amexequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/AmexEquities.IntegratedFeed.Xdp.v2.1.g/ReplaceOrderMessage.pcap", "replaceordermessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseAmexequitiesIntegratedfeedXdpV21G, "nyse_amexequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/AmexEquities.IntegratedFeed.Xdp.v2.1.g/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseAmexequitiesIntegratedfeedXdpV21G, "nyse_amexequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/AmexEquities.IntegratedFeed.Xdp.v2.1.g/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseAmexequitiesIntegratedfeedXdpV21G, "nyse_amexequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/AmexEquities.IntegratedFeed.Xdp.v2.1.g/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseAmexequitiesIntegratedfeedXdpV21G, "nyse_amexequities_integratedfeed_xdp_v2_1_g", "omi-data-packets/Nyse/AmexEquities.IntegratedFeed.Xdp.v2.1.g/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
