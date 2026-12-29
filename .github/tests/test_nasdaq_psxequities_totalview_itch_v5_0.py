# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_psxequities_totalview_itch_v5_0 import NasdaqPsxequitiesTotalviewItchV50


class NasdaqPsxequitiesTotalviewItchV50Tests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_psxequities_totalview_itch_v5_0"

    def test_addordernompidattributionmessage(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/AddOrderNoMpidAttributionMessage.pcap", "addordernompidattributionmessage.json")

    def test_addorderwithmpidattributionmessage(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/AddOrderWithMpidAttributionMessage.pcap", "addorderwithmpidattributionmessage.json")

    def test_ordercancelmessage(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/OrderCancelMessage.pcap", "ordercancelmessage.json")

    def test_orderdeletemessage(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/OrderDeleteMessage.pcap", "orderdeletemessage.json")

    def test_orderexecutedmessage(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_orderexecutedwithpricemessage(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/OrderExecutedWithPriceMessage.pcap", "orderexecutedwithpricemessage.json")

    def test_orderreplacemessage(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/OrderReplaceMessage.pcap", "orderreplacemessage.json")

    def test_regshoshortsalepricetestrestrictedindicatormessage(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap", "regshoshortsalepricetestrestrictedindicatormessage.json")

    def test_stocktradingactionmessage(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/StockTradingActionMessage.pcap", "stocktradingactionmessage.json")

    def test_systemeventmessage(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_trademessagenoncross(self):
        self.capture(NasdaqPsxequitiesTotalviewItchV50, "nasdaq_psxequities_totalview_itch_v5_0", "omi-data-packets/Nasdaq/PsxEquities.TotalView.Itch.v5.0/TradeMessageNonCross.pcap", "trademessagenoncross.json")


if __name__ == "__main__":
    unittest.main()
