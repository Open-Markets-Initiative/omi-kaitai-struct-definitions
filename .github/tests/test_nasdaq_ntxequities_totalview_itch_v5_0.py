# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_ntxequities_totalview_itch_v5_0 import NasdaqNtxequitiesTotalviewItchV50


class NasdaqNtxequitiesTotalviewItchV50Tests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_ntxequities_totalview_itch_v5_0"

    def test_addordermpidattributionmessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/AddOrderMpidAttributionMessage.pcap", "addordermpidattributionmessage.json")

    def test_addordernompidattributionmessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/AddOrderNoMpidAttributionMessage.pcap", "addordernompidattributionmessage.json")

    def test_noncrosstrademessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/NonCrossTradeMessage.pcap", "noncrosstrademessage.json")

    def test_ordercancelmessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/OrderCancelMessage.pcap", "ordercancelmessage.json")

    def test_orderdeletemessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/OrderDeleteMessage.pcap", "orderdeletemessage.json")

    def test_orderexecutedmessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_orderexecutedwithpricemessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/OrderExecutedWithPriceMessage.pcap", "orderexecutedwithpricemessage.json")

    def test_orderreplacemessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/OrderReplaceMessage.pcap", "orderreplacemessage.json")

    def test_regshoshortsalepricetestrestrictedindicatormessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap", "regshoshortsalepricetestrestrictedindicatormessage.json")

    def test_retailinterestmessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/RetailInterestMessage.pcap", "retailinterestmessage.json")

    def test_stocktradingactionmessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/StockTradingActionMessage.pcap", "stocktradingactionmessage.json")

    def test_systemeventmessage(self):
        self.capture(NasdaqNtxequitiesTotalviewItchV50, "nasdaq_ntxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/NtxEquities.TotalView.Itch.v5.0/SystemEventMessage.pcap", "systemeventmessage.json")


if __name__ == "__main__":
    unittest.main()
