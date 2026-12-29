# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_depthfeed_pillar_v1_1 import NyseNyseequitiesDepthfeedPillarV11


class NyseNyseequitiesDepthfeedPillarV11Tests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_depthfeed_pillar_v1_1"

    def test_deltamessage(self):
        self.capture(NyseNyseequitiesDepthfeedPillarV11, "nyse_nyseequities_depthfeed_pillar_v1_1", "omi-data-packets/Nyse/NyseEquities.DepthFeed.Pillar.v1.1/DeltaMessage.pcap", "deltamessage.json")

    def test_imbalancemessage(self):
        self.capture(NyseNyseequitiesDepthfeedPillarV11, "nyse_nyseequities_depthfeed_pillar_v1_1", "omi-data-packets/Nyse/NyseEquities.DepthFeed.Pillar.v1.1/ImbalanceMessage.pcap", "imbalancemessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseNyseequitiesDepthfeedPillarV11, "nyse_nyseequities_depthfeed_pillar_v1_1", "omi-data-packets/Nyse/NyseEquities.DepthFeed.Pillar.v1.1/SecurityStatusMessage.pcap", "securitystatusmessage.json")


if __name__ == "__main__":
    unittest.main()
