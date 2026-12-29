# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_cfefutures_binaryorderentry_boe3_v1_0_exchange import CboeCfefuturesBinaryorderentryBoe3V10Exchange
from cboe_cfefutures_binaryorderentry_boe3_v1_0_firm import CboeCfefuturesBinaryorderentryBoe3V10Firm


class CboeCfefuturesBinaryorderentryBoe3V10ExchangeTests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_cfefutures_binaryorderentry_boe3_v1_0"

    def test_clientheartbeat(self):
        self.capture(CboeCfefuturesBinaryorderentryBoe3V10Firm, "cboe_cfefutures_binaryorderentry_boe3_v1_0_firm", "omi-data-packets/Cboe/CfeFutures.BinaryOrderEntry.Boe3.v1.0/ClientHeartbeat.pcap", "clientheartbeat.json", (2, 2, "little", 2))

    def test_quoteupdate(self):
        self.capture(CboeCfefuturesBinaryorderentryBoe3V10Firm, "cboe_cfefutures_binaryorderentry_boe3_v1_0_firm", "omi-data-packets/Cboe/CfeFutures.BinaryOrderEntry.Boe3.v1.0/QuoteUpdate.pcap", "quoteupdate.json", (2, 2, "little", 2))

    def test_quoteupdateacknowledgement(self):
        self.capture(CboeCfefuturesBinaryorderentryBoe3V10Exchange, "cboe_cfefutures_binaryorderentry_boe3_v1_0_exchange", "omi-data-packets/Cboe/CfeFutures.BinaryOrderEntry.Boe3.v1.0/QuoteUpdateAcknowledgement.pcap", "quoteupdateacknowledgement.json", (2, 2, "little", 2))

    def test_serverheartbeat(self):
        self.capture(CboeCfefuturesBinaryorderentryBoe3V10Exchange, "cboe_cfefutures_binaryorderentry_boe3_v1_0_exchange", "omi-data-packets/Cboe/CfeFutures.BinaryOrderEntry.Boe3.v1.0/ServerHeartbeat.pcap", "serverheartbeat.json", (2, 2, "little", 2))


if __name__ == "__main__":
    unittest.main()
