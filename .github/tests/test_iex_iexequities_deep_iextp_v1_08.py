# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from iex_iexequities_deep_iextp_v1_08 import IexIexequitiesDeepIextpV108


class IexIexequitiesDeepIextpV108Tests(canonical.Tests):

    VALUES = ".github/tests/values/iex_iexequities_deep_iextp_v1_08"

    def test_auctioninformationmessage(self):
        self.capture(IexIexequitiesDeepIextpV108, "iex_iexequities_deep_iextp_v1_08", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.08/AuctionInformationMessage.pcap", "auctioninformationmessage.json")

    def test_operationalhaltstatusmessage(self):
        self.capture(IexIexequitiesDeepIextpV108, "iex_iexequities_deep_iextp_v1_08", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.08/OperationalHaltStatusMessage.pcap", "operationalhaltstatusmessage.json")

    def test_pricelevelbuyupdatemessage(self):
        self.capture(IexIexequitiesDeepIextpV108, "iex_iexequities_deep_iextp_v1_08", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.08/PriceLevelBuyUpdateMessage.pcap", "pricelevelbuyupdatemessage.json")

    def test_pricelevelsellupdatemessage(self):
        self.capture(IexIexequitiesDeepIextpV108, "iex_iexequities_deep_iextp_v1_08", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.08/PriceLevelSellUpdateMessage.pcap", "pricelevelsellupdatemessage.json")

    def test_retailliquidityindicatormessage(self):
        self.capture(IexIexequitiesDeepIextpV108, "iex_iexequities_deep_iextp_v1_08", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.08/RetailLiquidityIndicatorMessage.pcap", "retailliquidityindicatormessage.json")

    def test_securityeventmessage(self):
        self.capture(IexIexequitiesDeepIextpV108, "iex_iexequities_deep_iextp_v1_08", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.08/SecurityEventMessage.pcap", "securityeventmessage.json")

    def test_shortsalepriceteststatusmessage(self):
        self.capture(IexIexequitiesDeepIextpV108, "iex_iexequities_deep_iextp_v1_08", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.08/ShortSalePriceTestStatusMessage.pcap", "shortsalepriceteststatusmessage.json")

    def test_systemeventmessage(self):
        self.capture(IexIexequitiesDeepIextpV108, "iex_iexequities_deep_iextp_v1_08", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.08/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_tradereportmessage(self):
        self.capture(IexIexequitiesDeepIextpV108, "iex_iexequities_deep_iextp_v1_08", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.08/TradeReportMessage.pcap", "tradereportmessage.json")

    def test_tradingstatusmessage(self):
        self.capture(IexIexequitiesDeepIextpV108, "iex_iexequities_deep_iextp_v1_08", "omi-data-packets/Iex/IexEquities.Deep.IexTp.v1.08/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
