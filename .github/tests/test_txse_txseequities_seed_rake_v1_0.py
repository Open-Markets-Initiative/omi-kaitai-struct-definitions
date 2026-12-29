# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from txse_txseequities_seed_rake_v1_0_client import TxseTxseequitiesSeedRakeV10Client
from txse_txseequities_seed_rake_v1_0_server import TxseTxseequitiesSeedRakeV10Server


class TxseTxseequitiesSeedRakeV10ServerTests(canonical.Tests):

    VALUES = ".github/tests/values/txse_txseequities_seed_rake_v1_0"

    def test_limitorderacceptedmessage(self):
        self.capture(TxseTxseequitiesSeedRakeV10Server, "txse_txseequities_seed_rake_v1_0_server", "omi-data-packets/Txse/TxseEquities.Seed.Rake.v1.0/LimitOrderAcceptedMessage.pcap", "limitorderacceptedmessage.json", (0, 2, "little", 2))

    def test_limitordermessage(self):
        self.capture(TxseTxseequitiesSeedRakeV10Client, "txse_txseequities_seed_rake_v1_0_client", "omi-data-packets/Txse/TxseEquities.Seed.Rake.v1.0/LimitOrderMessage.pcap", "limitordermessage.json", (0, 2, "little", 2))

    def test_logonrequestpacket(self):
        self.capture(TxseTxseequitiesSeedRakeV10Client, "txse_txseequities_seed_rake_v1_0_client", "omi-data-packets/Txse/TxseEquities.Seed.Rake.v1.0/LogonRequestPacket.pcap", "logonrequestpacket.json", (0, 2, "little", 2))

    def test_logonresponsemessage(self):
        self.capture(TxseTxseequitiesSeedRakeV10Server, "txse_txseequities_seed_rake_v1_0_server", "omi-data-packets/Txse/TxseEquities.Seed.Rake.v1.0/LogonResponseMessage.pcap", "logonresponsemessage.json", (0, 2, "little", 2))


if __name__ == "__main__":
    unittest.main()
