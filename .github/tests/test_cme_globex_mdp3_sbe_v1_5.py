# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cme_globex_mdp3_sbe_v1_5_udp import CmeGlobexMdp3SbeV15Udp


class CmeGlobexMdp3SbeV15UdpTests(canonical.Tests):

    VALUES = ".github/tests/values/cme_globex_mdp3_sbe_v1_5"

    def test_mdincrementalrefreshbook(self):
        self.capture(CmeGlobexMdp3SbeV15Udp, "cme_globex_mdp3_sbe_v1_5_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.5/MdIncrementalRefreshBook.pcap", "mdincrementalrefreshbook.json")

    def test_mdincrementalrefreshsessionstatistics(self):
        self.capture(CmeGlobexMdp3SbeV15Udp, "cme_globex_mdp3_sbe_v1_5_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.5/MdIncrementalRefreshSessionStatistics.pcap", "mdincrementalrefreshsessionstatistics.json")

    def test_mdincrementalrefreshtradesummary(self):
        self.capture(CmeGlobexMdp3SbeV15Udp, "cme_globex_mdp3_sbe_v1_5_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.5/MdIncrementalRefreshTradeSummary.pcap", "mdincrementalrefreshtradesummary.json")

    def test_mdincrementalrefreshvolume(self):
        self.capture(CmeGlobexMdp3SbeV15Udp, "cme_globex_mdp3_sbe_v1_5_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.5/MdIncrementalRefreshVolume.pcap", "mdincrementalrefreshvolume.json")

    def test_mdinstrumentdefinitionspread(self):
        self.capture(CmeGlobexMdp3SbeV15Udp, "cme_globex_mdp3_sbe_v1_5_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.5/MdInstrumentDefinitionSpread.pcap", "mdinstrumentdefinitionspread.json")


if __name__ == "__main__":
    unittest.main()
