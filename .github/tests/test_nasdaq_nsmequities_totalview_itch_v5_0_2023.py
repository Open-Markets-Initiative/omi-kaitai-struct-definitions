# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_nsmequities_totalview_itch_v5_0_2023_udp import NasdaqNsmequitiesTotalviewItchV502023Udp


class NasdaqNsmequitiesTotalviewItchV502023UdpTests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_nsmequities_totalview_itch_v5_0_2023"

    def test_addordernompidattributionmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/AddOrderNoMpidAttributionMessage.pcap", "addordernompidattributionmessage.json")

    def test_addorderwithmpidattributionmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/AddOrderWithMpidAttributionMessage.pcap", "addorderwithmpidattributionmessage.json")

    def test_crosstrademessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/CrossTradeMessage.pcap", "crosstrademessage.json")

    def test_luldauctioncollarmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/LuldAuctionCollarMessage.pcap", "luldauctioncollarmessage.json")

    def test_marketparticipantpositionmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/MarketParticipantPositionMessage.pcap", "marketparticipantpositionmessage.json")

    def test_netorderimbalanceindicatormessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/NetOrderImbalanceIndicatorMessage.pcap", "netorderimbalanceindicatormessage.json")

    def test_noncrosstrademessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/NonCrossTradeMessage.pcap", "noncrosstrademessage.json")

    def test_ordercancelmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/OrderCancelMessage.pcap", "ordercancelmessage.json")

    def test_orderdeletemessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/OrderDeleteMessage.pcap", "orderdeletemessage.json")

    def test_orderexecutedmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_orderexecutedwithpricemessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/OrderExecutedWithPriceMessage.pcap", "orderexecutedwithpricemessage.json")

    def test_orderreplacemessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/OrderReplaceMessage.pcap", "orderreplacemessage.json")

    def test_regshoshortsalepricetestrestrictedindicatormessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap", "regshoshortsalepricetestrestrictedindicatormessage.json")

    def test_stocktradingactionmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/StockTradingActionMessage.pcap", "stocktradingactionmessage.json")

    def test_systemeventmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV502023Udp, "nasdaq_nsmequities_totalview_itch_v5_0_2023_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v5.0.2023/SystemEventMessage.pcap", "systemeventmessage.json")


if __name__ == "__main__":
    unittest.main()
