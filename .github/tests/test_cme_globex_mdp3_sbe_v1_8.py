# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cme_globex_mdp3_sbe_v1_8_udp import CmeGlobexMdp3SbeV18Udp


class CmeGlobexMdp3SbeV18UdpTests(canonical.Tests):

    VALUES = ".github/tests/values/cme_globex_mdp3_sbe_v1_8"

    def test_mdincrementalrefreshtradesummary(self):
        self.capture(CmeGlobexMdp3SbeV18Udp, "cme_globex_mdp3_sbe_v1_8_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.8/MdIncrementalRefreshTradeSummary.pcap", "mdincrementalrefreshtradesummary.json")


if __name__ == "__main__":
    unittest.main()
