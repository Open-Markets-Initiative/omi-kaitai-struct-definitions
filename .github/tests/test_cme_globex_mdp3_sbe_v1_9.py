# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from cme_globex_mdp3_sbe_v1_9_udp import CmeGlobexMdp3SbeV19Udp


class CmeGlobexMdp3SbeV19UdpTests(unittest.TestCase):

    def test_adminheartbeat(self):
        for payload in payloads.of("omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/AdminHeartbeat.pcap"):
            parsed = CmeGlobexMdp3SbeV19Udp.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_mdincrementalrefreshbook(self):
        for payload in payloads.of("omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshBook.pcap"):
            parsed = CmeGlobexMdp3SbeV19Udp.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_mdincrementalrefreshlimitsbanding(self):
        for payload in payloads.of("omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshLimitsBanding.pcap"):
            parsed = CmeGlobexMdp3SbeV19Udp.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_mdincrementalrefreshorderbook(self):
        for payload in payloads.of("omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshOrderBook.pcap"):
            parsed = CmeGlobexMdp3SbeV19Udp.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_mdincrementalrefreshsessionstatistics(self):
        for payload in payloads.of("omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshSessionStatistics.pcap"):
            parsed = CmeGlobexMdp3SbeV19Udp.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_mdincrementalrefreshtradesummary(self):
        for payload in payloads.of("omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshTradeSummary.pcap"):
            parsed = CmeGlobexMdp3SbeV19Udp.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_mdincrementalrefreshvolume(self):
        for payload in payloads.of("omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshVolume.pcap"):
            parsed = CmeGlobexMdp3SbeV19Udp.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_mdinstrumentdefinitionspread(self):
        for payload in payloads.of("omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdInstrumentDefinitionSpread.pcap"):
            parsed = CmeGlobexMdp3SbeV19Udp.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quoterequest(self):
        for payload in payloads.of("omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/QuoteRequest.pcap"):
            parsed = CmeGlobexMdp3SbeV19Udp.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_securitystatus(self):
        for payload in payloads.of("omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/SecurityStatus.pcap"):
            parsed = CmeGlobexMdp3SbeV19Udp.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
