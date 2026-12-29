# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_nsmequities_totalview_itch_v4_0_udp import NasdaqNsmequitiesTotalviewItchV40Udp


class NasdaqNsmequitiesTotalviewItchV40UdpTests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_nsmequities_totalview_itch_v4_0"

    def test_addordermessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/AddOrderMessage.pcap", "addordermessage.json")

    def test_addorderwithmpidmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/AddOrderWithMpidMessage.pcap", "addorderwithmpidmessage.json")

    def test_brokentrademessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/BrokenTradeMessage.pcap", "brokentrademessage.json")

    def test_crosstrademessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/CrossTradeMessage.pcap", "crosstrademessage.json")

    def test_marketparticipantpositionmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/MarketParticipantPositionMessage.pcap", "marketparticipantpositionmessage.json")

    def test_netorderimbalanceindicatormessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/NetOrderImbalanceIndicatorMessage.pcap", "netorderimbalanceindicatormessage.json")

    def test_ordercancelmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/OrderCancelMessage.pcap", "ordercancelmessage.json")

    def test_orderdeletemessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/OrderDeleteMessage.pcap", "orderdeletemessage.json")

    def test_orderexecutedmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_orderexecutedwithpricemessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/OrderExecutedWithPriceMessage.pcap", "orderexecutedwithpricemessage.json")

    def test_stockdirectorymessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/StockDirectoryMessage.pcap", "stockdirectorymessage.json")

    def test_stocktradingactionmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/StockTradingActionMessage.pcap", "stocktradingactionmessage.json")

    def test_systemeventmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_timestampmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/TimestampMessage.pcap", "timestampmessage.json")

    def test_trademessage(self):
        self.capture(NasdaqNsmequitiesTotalviewItchV40Udp, "nasdaq_nsmequities_totalview_itch_v4_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.Itch.v4.0/TradeMessage.pcap", "trademessage.json")


if __name__ == "__main__":
    unittest.main()
