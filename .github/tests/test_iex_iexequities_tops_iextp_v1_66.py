# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from iex_iexequities_tops_iextp_v1_66 import IexIexequitiesTopsIextpV166


class IexIexequitiesTopsIextpV166Tests(canonical.Tests):

    VALUES = ".github/tests/values/iex_iexequities_tops_iextp_v1_66"

    def test_auctioninformationmessage(self):
        self.capture(IexIexequitiesTopsIextpV166, "iex_iexequities_tops_iextp_v1_66", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.66/AuctionInformationMessage.pcap", "auctioninformationmessage.json")

    def test_quoteupdatemessage(self):
        self.capture(IexIexequitiesTopsIextpV166, "iex_iexequities_tops_iextp_v1_66", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.66/QuoteUpdateMessage.pcap", "quoteupdatemessage.json")

    def test_retailliquidityindicatormessage(self):
        self.capture(IexIexequitiesTopsIextpV166, "iex_iexequities_tops_iextp_v1_66", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.66/RetailLiquidityIndicatorMessage.pcap", "retailliquidityindicatormessage.json")

    def test_shortsalepriceteststatusmessage(self):
        self.capture(IexIexequitiesTopsIextpV166, "iex_iexequities_tops_iextp_v1_66", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.66/ShortSalePriceTestStatusMessage.pcap", "shortsalepriceteststatusmessage.json")

    def test_systemeventmessage(self):
        self.capture(IexIexequitiesTopsIextpV166, "iex_iexequities_tops_iextp_v1_66", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.66/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_tradereportmessage(self):
        self.capture(IexIexequitiesTopsIextpV166, "iex_iexequities_tops_iextp_v1_66", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.66/TradeReportMessage.pcap", "tradereportmessage.json")

    def test_tradingstatusmessage(self):
        self.capture(IexIexequitiesTopsIextpV166, "iex_iexequities_tops_iextp_v1_66", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.66/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
