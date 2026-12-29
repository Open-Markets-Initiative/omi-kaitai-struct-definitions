# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_imbalancesfeed_xdp_v2_1_f import NyseNyseequitiesImbalancesfeedXdpV21F


class NyseNyseequitiesImbalancesfeedXdpV21FTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_imbalancesfeed_xdp_v2_1_f"

    def test_imbalancemessage(self):
        self.capture(NyseNyseequitiesImbalancesfeedXdpV21F, "nyse_nyseequities_imbalancesfeed_xdp_v2_1_f", "omi-data-packets/Nyse/NyseEquities.ImbalancesFeed.Xdp.v2.1.f/ImbalanceMessage.pcap", "imbalancemessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseNyseequitiesImbalancesfeedXdpV21F, "nyse_nyseequities_imbalancesfeed_xdp_v2_1_f", "omi-data-packets/Nyse/NyseEquities.ImbalancesFeed.Xdp.v2.1.f/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")


if __name__ == "__main__":
    unittest.main()
