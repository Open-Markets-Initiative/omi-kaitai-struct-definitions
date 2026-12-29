# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from iex_iexequities_tops_iextp_v1_64 import IexIexequitiesTopsIextpV164


class IexIexequitiesTopsIextpV164Tests(canonical.Tests):

    VALUES = ".github/tests/values/iex_iexequities_tops_iextp_v1_64"

    def test_auctioninformationmessage(self):
        self.capture(IexIexequitiesTopsIextpV164, "iex_iexequities_tops_iextp_v1_64", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.64/AuctionInformationMessage.pcap", "auctioninformationmessage.json")

    def test_officialpricemessage(self):
        self.capture(IexIexequitiesTopsIextpV164, "iex_iexequities_tops_iextp_v1_64", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.64/OfficialPriceMessage.pcap", "officialpricemessage.json")

    def test_operationalhaltstatusmessage(self):
        self.capture(IexIexequitiesTopsIextpV164, "iex_iexequities_tops_iextp_v1_64", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.64/OperationalHaltStatusMessage.pcap", "operationalhaltstatusmessage.json")

    def test_quoteupdatemessage(self):
        self.capture(IexIexequitiesTopsIextpV164, "iex_iexequities_tops_iextp_v1_64", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.64/QuoteUpdateMessage.pcap", "quoteupdatemessage.json")

    def test_securitydirectorymessage(self):
        self.capture(IexIexequitiesTopsIextpV164, "iex_iexequities_tops_iextp_v1_64", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.64/SecurityDirectoryMessage.pcap", "securitydirectorymessage.json")

    def test_shortsalepriceteststatusmessage(self):
        self.capture(IexIexequitiesTopsIextpV164, "iex_iexequities_tops_iextp_v1_64", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.64/ShortSalePriceTestStatusMessage.pcap", "shortsalepriceteststatusmessage.json")

    def test_systemeventmessage(self):
        self.capture(IexIexequitiesTopsIextpV164, "iex_iexequities_tops_iextp_v1_64", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.64/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_tradereportmessage(self):
        self.capture(IexIexequitiesTopsIextpV164, "iex_iexequities_tops_iextp_v1_64", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.64/TradeReportMessage.pcap", "tradereportmessage.json")

    def test_tradingstatusmessage(self):
        self.capture(IexIexequitiesTopsIextpV164, "iex_iexequities_tops_iextp_v1_64", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.64/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
