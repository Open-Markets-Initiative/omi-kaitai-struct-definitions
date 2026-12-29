# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from iex_iexequities_deepplus_iextp_v1_05 import IexIexequitiesDeepplusIextpV105


class IexIexequitiesDeepplusIextpV105Tests(canonical.Tests):

    VALUES = ".github/tests/values/iex_iexequities_deepplus_iextp_v1_05"

    def test_addordermessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/AddOrderMessage.pcap", "addordermessage.json")

    def test_operationalhaltstatusmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/OperationalHaltStatusMessage.pcap", "operationalhaltstatusmessage.json")

    def test_orderdeletemessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/OrderDeleteMessage.pcap", "orderdeletemessage.json")

    def test_orderexecutedmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_ordermodifymessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/OrderModifyMessage.pcap", "ordermodifymessage.json")

    def test_retailliquidityindicatormessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/RetailLiquidityIndicatorMessage.pcap", "retailliquidityindicatormessage.json")

    def test_securityeventmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/SecurityEventMessage.pcap", "securityeventmessage.json")

    def test_shortsalepriceteststatusmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/ShortSalePriceTestStatusMessage.pcap", "shortsalepriceteststatusmessage.json")

    def test_systemeventmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_trademessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/TradeMessage.pcap", "trademessage.json")

    def test_tradingstatusmessage(self):
        self.capture(IexIexequitiesDeepplusIextpV105, "iex_iexequities_deepplus_iextp_v1_05", "omi-data-packets/Iex/IexEquities.DeepPlus.IexTp.v1.05/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
