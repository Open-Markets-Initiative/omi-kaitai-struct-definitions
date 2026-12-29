# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cme_globex_mdp3_sbe_v1_9_udp import CmeGlobexMdp3SbeV19Udp


class CmeGlobexMdp3SbeV19UdpTests(canonical.Tests):

    VALUES = ".github/tests/values/cme_globex_mdp3_sbe_v1_9"

    def test_adminheartbeat(self):
        self.capture(CmeGlobexMdp3SbeV19Udp, "cme_globex_mdp3_sbe_v1_9_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/AdminHeartbeat.pcap", "adminheartbeat.json")

    def test_mdincrementalrefreshbook(self):
        self.capture(CmeGlobexMdp3SbeV19Udp, "cme_globex_mdp3_sbe_v1_9_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshBook.pcap", "mdincrementalrefreshbook.json")

    def test_mdincrementalrefreshlimitsbanding(self):
        self.capture(CmeGlobexMdp3SbeV19Udp, "cme_globex_mdp3_sbe_v1_9_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshLimitsBanding.pcap", "mdincrementalrefreshlimitsbanding.json")

    def test_mdincrementalrefreshorderbook(self):
        self.capture(CmeGlobexMdp3SbeV19Udp, "cme_globex_mdp3_sbe_v1_9_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshOrderBook.pcap", "mdincrementalrefreshorderbook.json")

    def test_mdincrementalrefreshsessionstatistics(self):
        self.capture(CmeGlobexMdp3SbeV19Udp, "cme_globex_mdp3_sbe_v1_9_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshSessionStatistics.pcap", "mdincrementalrefreshsessionstatistics.json")

    def test_mdincrementalrefreshtradesummary(self):
        self.capture(CmeGlobexMdp3SbeV19Udp, "cme_globex_mdp3_sbe_v1_9_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshTradeSummary.pcap", "mdincrementalrefreshtradesummary.json")

    def test_mdincrementalrefreshvolume(self):
        self.capture(CmeGlobexMdp3SbeV19Udp, "cme_globex_mdp3_sbe_v1_9_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshVolume.pcap", "mdincrementalrefreshvolume.json")

    def test_mdinstrumentdefinitionspread(self):
        self.capture(CmeGlobexMdp3SbeV19Udp, "cme_globex_mdp3_sbe_v1_9_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdInstrumentDefinitionSpread.pcap", "mdinstrumentdefinitionspread.json")

    def test_quoterequest(self):
        self.capture(CmeGlobexMdp3SbeV19Udp, "cme_globex_mdp3_sbe_v1_9_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/QuoteRequest.pcap", "quoterequest.json")

    def test_securitystatus(self):
        self.capture(CmeGlobexMdp3SbeV19Udp, "cme_globex_mdp3_sbe_v1_9_udp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/SecurityStatus.pcap", "securitystatus.json")


if __name__ == "__main__":
    unittest.main()
