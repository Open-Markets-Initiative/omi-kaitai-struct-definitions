# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from imperative_intelligentcross_depthofbook_aspen_v1_11 import ImperativeIntelligentcrossDepthofbookAspenV111


class ImperativeIntelligentcrossDepthofbookAspenV111Tests(canonical.Tests):

    VALUES = ".github/tests/values/imperative_intelligentcross_depthofbook_aspen_v1_11"

    def test_orderexecutedmessage(self):
        self.capture(ImperativeIntelligentcrossDepthofbookAspenV111, "imperative_intelligentcross_depthofbook_aspen_v1_11", "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_trademessage(self):
        self.capture(ImperativeIntelligentcrossDepthofbookAspenV111, "imperative_intelligentcross_depthofbook_aspen_v1_11", "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/TradeMessage.pcap", "trademessage.json")

    def test_heartbeat(self):
        self.capture(ImperativeIntelligentcrossDepthofbookAspenV111, "imperative_intelligentcross_depthofbook_aspen_v1_11", "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/Heartbeat.pcap", "heartbeat.json")

    def test_marketeventmessage(self):
        self.capture(ImperativeIntelligentcrossDepthofbookAspenV111, "imperative_intelligentcross_depthofbook_aspen_v1_11", "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/MarketEventMessage.pcap", "marketeventmessage.json")

    def test_neworderaddmessage(self):
        self.capture(ImperativeIntelligentcrossDepthofbookAspenV111, "imperative_intelligentcross_depthofbook_aspen_v1_11", "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/NewOrderAddMessage.pcap", "neworderaddmessage.json")

    def test_ordercancelallmessage(self):
        self.capture(ImperativeIntelligentcrossDepthofbookAspenV111, "imperative_intelligentcross_depthofbook_aspen_v1_11", "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/OrderCancelAllMessage.pcap", "ordercancelallmessage.json")

    def test_orderpartialcancelmessage(self):
        self.capture(ImperativeIntelligentcrossDepthofbookAspenV111, "imperative_intelligentcross_depthofbook_aspen_v1_11", "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/OrderPartialCancelMessage.pcap", "orderpartialcancelmessage.json")

    def test_symbolinformationmessage(self):
        self.capture(ImperativeIntelligentcrossDepthofbookAspenV111, "imperative_intelligentcross_depthofbook_aspen_v1_11", "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/SymbolInformationMessage.pcap", "symbolinformationmessage.json")

    def test_symbolstatemessage(self):
        self.capture(ImperativeIntelligentcrossDepthofbookAspenV111, "imperative_intelligentcross_depthofbook_aspen_v1_11", "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/SymbolStateMessage.pcap", "symbolstatemessage.json")


if __name__ == "__main__":
    unittest.main()
