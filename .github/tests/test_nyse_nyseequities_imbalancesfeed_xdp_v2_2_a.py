# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_imbalancesfeed_xdp_v2_2_a import NyseNyseequitiesImbalancesfeedXdpV22A


class NyseNyseequitiesImbalancesfeedXdpV22ATests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_imbalancesfeed_xdp_v2_2_a"

    def test_imbalancemessage(self):
        self.capture(NyseNyseequitiesImbalancesfeedXdpV22A, "nyse_nyseequities_imbalancesfeed_xdp_v2_2_a", "omi-data-packets/Nyse/NyseEquities.ImbalancesFeed.Xdp.v2.2.a/ImbalanceMessage.pcap", "imbalancemessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseNyseequitiesImbalancesfeedXdpV22A, "nyse_nyseequities_imbalancesfeed_xdp_v2_2_a", "omi-data-packets/Nyse/NyseEquities.ImbalancesFeed.Xdp.v2.2.a/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseNyseequitiesImbalancesfeedXdpV22A, "nyse_nyseequities_imbalancesfeed_xdp_v2_2_a", "omi-data-packets/Nyse/NyseEquities.ImbalancesFeed.Xdp.v2.2.a/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
