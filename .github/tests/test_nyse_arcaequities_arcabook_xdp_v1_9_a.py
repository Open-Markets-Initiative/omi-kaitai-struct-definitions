# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_arcaequities_arcabook_xdp_v1_9_a import NyseArcaequitiesArcabookXdpV19A


class NyseArcaequitiesArcabookXdpV19ATests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_arcaequities_arcabook_xdp_v1_9_a"

    def test_addordermessage(self):
        self.capture(NyseArcaequitiesArcabookXdpV19A, "nyse_arcaequities_arcabook_xdp_v1_9_a", "omi-data-packets/Nyse/ArcaEquities.ArcaBook.Xdp.v1.9.a/AddOrderMessage.pcap", "addordermessage.json")

    def test_deleteordermessage(self):
        self.capture(NyseArcaequitiesArcabookXdpV19A, "nyse_arcaequities_arcabook_xdp_v1_9_a", "omi-data-packets/Nyse/ArcaEquities.ArcaBook.Xdp.v1.9.a/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_executionmessage(self):
        self.capture(NyseArcaequitiesArcabookXdpV19A, "nyse_arcaequities_arcabook_xdp_v1_9_a", "omi-data-packets/Nyse/ArcaEquities.ArcaBook.Xdp.v1.9.a/ExecutionMessage.pcap", "executionmessage.json")

    def test_imbalancemessage(self):
        self.capture(NyseArcaequitiesArcabookXdpV19A, "nyse_arcaequities_arcabook_xdp_v1_9_a", "omi-data-packets/Nyse/ArcaEquities.ArcaBook.Xdp.v1.9.a/ImbalanceMessage.pcap", "imbalancemessage.json")

    def test_modifyordermessage(self):
        self.capture(NyseArcaequitiesArcabookXdpV19A, "nyse_arcaequities_arcabook_xdp_v1_9_a", "omi-data-packets/Nyse/ArcaEquities.ArcaBook.Xdp.v1.9.a/ModifyOrderMessage.pcap", "modifyordermessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseArcaequitiesArcabookXdpV19A, "nyse_arcaequities_arcabook_xdp_v1_9_a", "omi-data-packets/Nyse/ArcaEquities.ArcaBook.Xdp.v1.9.a/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseArcaequitiesArcabookXdpV19A, "nyse_arcaequities_arcabook_xdp_v1_9_a", "omi-data-packets/Nyse/ArcaEquities.ArcaBook.Xdp.v1.9.a/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")

    def test_tradingsessionchangemessage(self):
        self.capture(NyseArcaequitiesArcabookXdpV19A, "nyse_arcaequities_arcabook_xdp_v1_9_a", "omi-data-packets/Nyse/ArcaEquities.ArcaBook.Xdp.v1.9.a/TradingSessionChangeMessage.pcap", "tradingsessionchangemessage.json")


if __name__ == "__main__":
    unittest.main()
