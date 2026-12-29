# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from iex_iexequities_deepplus_iextp_v1_01 import IexIexequitiesDeepplusIextpV101


class IexIexequitiesDeepplusIextpV101Tests(canonical.Tests):

    VALUES = ".github/tests/values/iex_iexequities_deepplus_iextp_v1_01"

    def test_addordermessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/AddOrderMessage.pcap", "addordermessage.json")

    def test_operationalhaltstatusmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/OperationalHaltStatusMessage.pcap", "operationalhaltstatusmessage.json")

    def test_orderdeletemessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/OrderDeleteMessage.pcap", "orderdeletemessage.json")

    def test_orderexecutedmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_ordermodifymessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/OrderModifyMessage.pcap", "ordermodifymessage.json")

    def test_retailliquidityindicatormessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/RetailLiquidityIndicatorMessage.pcap", "retailliquidityindicatormessage.json")

    def test_securitydirectorymessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/SecurityDirectoryMessage.pcap", "securitydirectorymessage.json")

    def test_securityeventmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/SecurityEventMessage.pcap", "securityeventmessage.json")

    def test_shortsalepriceteststatusmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/ShortSalePriceTestStatusMessage.pcap", "shortsalepriceteststatusmessage.json")

    def test_systemeventmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_tradebreakmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/TradeBreakMessage.pcap", "tradebreakmessage.json")

    def test_trademessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/TradeMessage.pcap", "trademessage.json")

    def test_tradingstatusmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV101, "iex_iexequities_deepplus_iextp_v1_01", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.01/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
