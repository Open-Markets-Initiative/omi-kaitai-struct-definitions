# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from iex_iexequities_deep_iextp_v1_06 import IexIexequitiesDeepIextpV106


class IexIexequitiesDeepIextpV106Tests(canonical.Tests):

    VALUES = ".github/tests/values/iex_iexequities_deep_iextp_v1_06"

    def test_auctioninformationmessage(self):
        self.capture(IexIexequitiesDeepIextpV106, "iex_iexequities_deep_iextp_v1_06", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.06/AuctionInformationMessage.pcap", "auctioninformationmessage.json")

    def test_heartbeat(self):
        self.capture(IexIexequitiesDeepIextpV106, "iex_iexequities_deep_iextp_v1_06", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.06/Heartbeat.pcap", "heartbeat.json")

    def test_officialpricemessage(self):
        self.capture(IexIexequitiesDeepIextpV106, "iex_iexequities_deep_iextp_v1_06", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.06/OfficialPriceMessage.pcap", "officialpricemessage.json")

    def test_pricelevelbuyupdatemessage(self):
        self.capture(IexIexequitiesDeepIextpV106, "iex_iexequities_deep_iextp_v1_06", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.06/PriceLevelBuyUpdateMessage.pcap", "pricelevelbuyupdatemessage.json")

    def test_pricelevelsellupdatemessage(self):
        self.capture(IexIexequitiesDeepIextpV106, "iex_iexequities_deep_iextp_v1_06", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.06/PriceLevelSellUpdateMessage.pcap", "pricelevelsellupdatemessage.json")

    def test_securityeventmessage(self):
        self.capture(IexIexequitiesDeepIextpV106, "iex_iexequities_deep_iextp_v1_06", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.06/SecurityEventMessage.pcap", "securityeventmessage.json")

    def test_shortsalepriceteststatusmessage(self):
        self.capture(IexIexequitiesDeepIextpV106, "iex_iexequities_deep_iextp_v1_06", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.06/ShortSalePriceTestStatusMessage.pcap", "shortsalepriceteststatusmessage.json")

    def test_systemeventmessage(self):
        self.capture(IexIexequitiesDeepIextpV106, "iex_iexequities_deep_iextp_v1_06", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.06/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_tradereportmessage(self):
        self.capture(IexIexequitiesDeepIextpV106, "iex_iexequities_deep_iextp_v1_06", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.06/TradeReportMessage.pcap", "tradereportmessage.json")

    def test_tradingstatusmessage(self):
        self.capture(IexIexequitiesDeepIextpV106, "iex_iexequities_deep_iextp_v1_06", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.06/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
