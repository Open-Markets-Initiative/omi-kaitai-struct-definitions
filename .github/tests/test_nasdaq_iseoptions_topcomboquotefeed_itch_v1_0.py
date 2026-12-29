# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_iseoptions_topcomboquotefeed_itch_v1_0 import NasdaqIseoptionsTopcomboquotefeedItchV10


class NasdaqIseoptionsTopcomboquotefeedItchV10Tests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_iseoptions_topcomboquotefeed_itch_v1_0"

    def test_complexstrategydirectorymessage(self):
        self.capture(NasdaqIseoptionsTopcomboquotefeedItchV10, "nasdaq_iseoptions_topcomboquotefeed_itch_v1_0", "omi-data-packets/Nasdaq/IseOptions.TopComboQuoteFeed.Itch.v1.0/ComplexStrategyDirectoryMessage.pcap", "complexstrategydirectorymessage.json")

    def test_complexstrategytickermessage(self):
        self.capture(NasdaqIseoptionsTopcomboquotefeedItchV10, "nasdaq_iseoptions_topcomboquotefeed_itch_v1_0", "omi-data-packets/Nasdaq/IseOptions.TopComboQuoteFeed.Itch.v1.0/ComplexStrategyTickerMessage.pcap", "complexstrategytickermessage.json")

    def test_heartbeat(self):
        self.capture(NasdaqIseoptionsTopcomboquotefeedItchV10, "nasdaq_iseoptions_topcomboquotefeed_itch_v1_0", "omi-data-packets/Nasdaq/IseOptions.TopComboQuoteFeed.Itch.v1.0/Heartbeat.pcap", "heartbeat.json")

    def test_strategybestaskupdate(self):
        self.capture(NasdaqIseoptionsTopcomboquotefeedItchV10, "nasdaq_iseoptions_topcomboquotefeed_itch_v1_0", "omi-data-packets/Nasdaq/IseOptions.TopComboQuoteFeed.Itch.v1.0/StrategyBestAskUpdate.pcap", "strategybestaskupdate.json")

    def test_strategybestbidandaskupdate(self):
        self.capture(NasdaqIseoptionsTopcomboquotefeedItchV10, "nasdaq_iseoptions_topcomboquotefeed_itch_v1_0", "omi-data-packets/Nasdaq/IseOptions.TopComboQuoteFeed.Itch.v1.0/StrategyBestBidAndAskUpdate.pcap", "strategybestbidandaskupdate.json")

    def test_strategybestbidupdate(self):
        self.capture(NasdaqIseoptionsTopcomboquotefeedItchV10, "nasdaq_iseoptions_topcomboquotefeed_itch_v1_0", "omi-data-packets/Nasdaq/IseOptions.TopComboQuoteFeed.Itch.v1.0/StrategyBestBidUpdate.pcap", "strategybestbidupdate.json")

    def test_strategyopenclosedmessage(self):
        self.capture(NasdaqIseoptionsTopcomboquotefeedItchV10, "nasdaq_iseoptions_topcomboquotefeed_itch_v1_0", "omi-data-packets/Nasdaq/IseOptions.TopComboQuoteFeed.Itch.v1.0/StrategyOpenClosedMessage.pcap", "strategyopenclosedmessage.json")

    def test_strategytradingactionmessage(self):
        self.capture(NasdaqIseoptionsTopcomboquotefeedItchV10, "nasdaq_iseoptions_topcomboquotefeed_itch_v1_0", "omi-data-packets/Nasdaq/IseOptions.TopComboQuoteFeed.Itch.v1.0/StrategyTradingActionMessage.pcap", "strategytradingactionmessage.json")


if __name__ == "__main__":
    unittest.main()
