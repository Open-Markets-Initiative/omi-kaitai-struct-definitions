# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cme_globex_mdp3_sbe_v1_12_clienttcp import CmeGlobexMdp3SbeV112Clienttcp
from cme_globex_mdp3_sbe_v1_12_servertcp import CmeGlobexMdp3SbeV112Servertcp


class CmeGlobexMdp3SbeV112UdpTests(canonical.Tests):

    VALUES = ".github/tests/values/cme_globex_mdp3_sbe_v1_12"

    def test_marketdatarequest(self):
        self.capture(CmeGlobexMdp3SbeV112Clienttcp, "cme_globex_mdp3_sbe_v1_12_clienttcp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.12/MarketDataRequest.pcap", "marketdatarequest.json", (14, 2, "little", 14))

    def test_mdincrementalrefreshbooklongqty(self):
        self.capture(CmeGlobexMdp3SbeV112Servertcp, "cme_globex_mdp3_sbe_v1_12_servertcp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.12/MdIncrementalRefreshBookLongQty.pcap", "mdincrementalrefreshbooklongqty.json", (14, 2, "little", 14))

    def test_mdincrementalrefreshtradesummarylongqty(self):
        self.capture(CmeGlobexMdp3SbeV112Servertcp, "cme_globex_mdp3_sbe_v1_12_servertcp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.12/MdIncrementalRefreshTradeSummaryLongQty.pcap", "mdincrementalrefreshtradesummarylongqty.json", (14, 2, "little", 14))

    def test_mdinstrumentdefinitionfx(self):
        self.capture(CmeGlobexMdp3SbeV112Servertcp, "cme_globex_mdp3_sbe_v1_12_servertcp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.12/MdInstrumentDefinitionFx.pcap", "mdinstrumentdefinitionfx.json", (14, 2, "little", 14))

    def test_requestack(self):
        self.capture(CmeGlobexMdp3SbeV112Servertcp, "cme_globex_mdp3_sbe_v1_12_servertcp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.12/RequestAck.pcap", "requestack.json", (14, 2, "little", 14))

    def test_securitylistrequest(self):
        self.capture(CmeGlobexMdp3SbeV112Clienttcp, "cme_globex_mdp3_sbe_v1_12_clienttcp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.12/SecurityListRequest.pcap", "securitylistrequest.json", (14, 2, "little", 14))

    def test_securitystatus(self):
        self.capture(CmeGlobexMdp3SbeV112Servertcp, "cme_globex_mdp3_sbe_v1_12_servertcp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.12/SecurityStatus.pcap", "securitystatus.json", (14, 2, "little", 14))

    def test_securitystatusrequest(self):
        self.capture(CmeGlobexMdp3SbeV112Clienttcp, "cme_globex_mdp3_sbe_v1_12_clienttcp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.12/SecurityStatusRequest.pcap", "securitystatusrequest.json", (14, 2, "little", 14))

    def test_snapshotfullrefreshtcplongqty(self):
        self.capture(CmeGlobexMdp3SbeV112Servertcp, "cme_globex_mdp3_sbe_v1_12_servertcp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.12/SnapshotFullRefreshTcpLongQty.pcap", "snapshotfullrefreshtcplongqty.json", (14, 2, "little", 14))

    def test_subscriberheartbeat(self):
        self.capture(CmeGlobexMdp3SbeV112Clienttcp, "cme_globex_mdp3_sbe_v1_12_clienttcp", "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.12/SubscriberHeartbeat.pcap", "subscriberheartbeat.json", (14, 2, "little", 14))


if __name__ == "__main__":
    unittest.main()
