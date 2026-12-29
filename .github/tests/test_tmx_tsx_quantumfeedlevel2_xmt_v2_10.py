# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from tmx_tsx_quantumfeedlevel2_xmt_v2_10 import TmxTsxQuantumfeedlevel2XmtV210


class TmxTsxQuantumfeedlevel2XmtV210Tests(canonical.Tests):

    VALUES = ".github/tests/values/tmx_tsx_quantumfeedlevel2_xmt_v2_10"

    def test_assigncopordersmessage(self):
        self.capture(TmxTsxQuantumfeedlevel2XmtV210, "tmx_tsx_quantumfeedlevel2_xmt_v2_10", "omi-data-packets/Tmx/Tsx.QuantumFeedLevel2.Xmt.v2.10/AssignCopOrdersMessage.pcap", "assigncopordersmessage.json")

    def test_orderbookedmessage(self):
        self.capture(TmxTsxQuantumfeedlevel2XmtV210, "tmx_tsx_quantumfeedlevel2_xmt_v2_10", "omi-data-packets/Tmx/Tsx.QuantumFeedLevel2.Xmt.v2.10/OrderBookedMessage.pcap", "orderbookedmessage.json")

    def test_ordercancelledmessage(self):
        self.capture(TmxTsxQuantumfeedlevel2XmtV210, "tmx_tsx_quantumfeedlevel2_xmt_v2_10", "omi-data-packets/Tmx/Tsx.QuantumFeedLevel2.Xmt.v2.10/OrderCancelledMessage.pcap", "ordercancelledmessage.json")

    def test_tradereportmessage(self):
        self.capture(TmxTsxQuantumfeedlevel2XmtV210, "tmx_tsx_quantumfeedlevel2_xmt_v2_10", "omi-data-packets/Tmx/Tsx.QuantumFeedLevel2.Xmt.v2.10/TradeReportMessage.pcap", "tradereportmessage.json")


if __name__ == "__main__":
    unittest.main()
