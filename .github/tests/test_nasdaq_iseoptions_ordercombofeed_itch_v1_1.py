# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_iseoptions_ordercombofeed_itch_v1_1 import NasdaqIseoptionsOrdercombofeedItchV11


class NasdaqIseoptionsOrdercombofeedItchV11Tests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_iseoptions_ordercombofeed_itch_v1_1"

    def test_complexstrategyauctionmessage(self):
        self.capture(NasdaqIseoptionsOrdercombofeedItchV11, "nasdaq_iseoptions_ordercombofeed_itch_v1_1", "omi-data-packets/Nasdaq/IseOptions.OrderComboFeed.Itch.v1.1/ComplexStrategyAuctionMessage.pcap", "complexstrategyauctionmessage.json")

    def test_complexstrategydirectorymessage(self):
        self.capture(NasdaqIseoptionsOrdercombofeedItchV11, "nasdaq_iseoptions_ordercombofeed_itch_v1_1", "omi-data-packets/Nasdaq/IseOptions.OrderComboFeed.Itch.v1.1/ComplexStrategyDirectoryMessage.pcap", "complexstrategydirectorymessage.json")

    def test_complexstrategyorderonbookmessage(self):
        self.capture(NasdaqIseoptionsOrdercombofeedItchV11, "nasdaq_iseoptions_ordercombofeed_itch_v1_1", "omi-data-packets/Nasdaq/IseOptions.OrderComboFeed.Itch.v1.1/ComplexStrategyOrderOnBookMessage.pcap", "complexstrategyorderonbookmessage.json")

    def test_heartbeat(self):
        self.capture(NasdaqIseoptionsOrdercombofeedItchV11, "nasdaq_iseoptions_ordercombofeed_itch_v1_1", "omi-data-packets/Nasdaq/IseOptions.OrderComboFeed.Itch.v1.1/Heartbeat.pcap", "heartbeat.json")

    def test_strategyopenclosedmessage(self):
        self.capture(NasdaqIseoptionsOrdercombofeedItchV11, "nasdaq_iseoptions_ordercombofeed_itch_v1_1", "omi-data-packets/Nasdaq/IseOptions.OrderComboFeed.Itch.v1.1/StrategyOpenClosedMessage.pcap", "strategyopenclosedmessage.json")

    def test_strategytradingactionmessage(self):
        self.capture(NasdaqIseoptionsOrdercombofeedItchV11, "nasdaq_iseoptions_ordercombofeed_itch_v1_1", "omi-data-packets/Nasdaq/IseOptions.OrderComboFeed.Itch.v1.1/StrategyTradingActionMessage.pcap", "strategytradingactionmessage.json")


if __name__ == "__main__":
    unittest.main()
