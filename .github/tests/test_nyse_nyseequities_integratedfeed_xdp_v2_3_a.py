# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_integratedfeed_xdp_v2_3_a import NyseNyseequitiesIntegratedfeedXdpV23A


class NyseNyseequitiesIntegratedfeedXdpV23ATests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_integratedfeed_xdp_v2_3_a"

    def test_addorderrefreshmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV23A, "nyse_nyseequities_integratedfeed_xdp_v2_3_a", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.3.a/AddOrderRefreshMessage.pcap", "addorderrefreshmessage.json")

    def test_refreshheadermessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV23A, "nyse_nyseequities_integratedfeed_xdp_v2_3_a", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.3.a/RefreshHeaderMessage.pcap", "refreshheadermessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV23A, "nyse_nyseequities_integratedfeed_xdp_v2_3_a", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.3.a/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseNyseequitiesIntegratedfeedXdpV23A, "nyse_nyseequities_integratedfeed_xdp_v2_3_a", "omi-data-packets/Nyse/NyseEquities.IntegratedFeed.Xdp.v2.3.a/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
