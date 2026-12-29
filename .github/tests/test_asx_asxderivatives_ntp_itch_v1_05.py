# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from asx_asxderivatives_ntp_itch_v1_05 import AsxAsxderivativesNtpItchV105


class AsxAsxderivativesNtpItchV105Tests(canonical.Tests):

    VALUES = ".github/tests/values/asx_asxderivatives_ntp_itch_v1_05"

    def test_addordermessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/AddOrderMessage.pcap", "addordermessage.json")

    def test_anomalousorderthresholdpublishmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/AnomalousOrderThresholdPublishMessage.pcap", "anomalousorderthresholdpublishmessage.json")

    def test_auctionorderexecutedmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/AuctionOrderExecutedMessage.pcap", "auctionorderexecutedmessage.json")

    def test_combinationorderexecutedmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/CombinationOrderExecutedMessage.pcap", "combinationorderexecutedmessage.json")

    def test_combinationsymboldirectorymessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/CombinationSymbolDirectoryMessage.pcap", "combinationsymboldirectorymessage.json")

    def test_combinationtradeexecutedmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/CombinationTradeExecutedMessage.pcap", "combinationtradeexecutedmessage.json")

    def test_equilibriumpricemessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/EquilibriumPriceMessage.pcap", "equilibriumpricemessage.json")

    def test_futuresymboldirectorymessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/FutureSymbolDirectoryMessage.pcap", "futuresymboldirectorymessage.json")

    def test_heartbeat(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/Heartbeat.pcap", "heartbeat.json")

    def test_impliedorderaddedmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/ImpliedOrderAddedMessage.pcap", "impliedorderaddedmessage.json")

    def test_impliedorderdeletedmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/ImpliedOrderDeletedMessage.pcap", "impliedorderdeletedmessage.json")

    def test_impliedorderreplacedmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/ImpliedOrderReplacedMessage.pcap", "impliedorderreplacedmessage.json")

    def test_openhighlowlasttradeadjustmentmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/OpenHighLowLastTradeAdjustmentMessage.pcap", "openhighlowlasttradeadjustmentmessage.json")

    def test_optionssymboldirectorymessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/OptionsSymbolDirectoryMessage.pcap", "optionssymboldirectorymessage.json")

    def test_orderbookstatemessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/OrderBookStateMessage.pcap", "orderbookstatemessage.json")

    def test_orderdeletedmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/OrderDeletedMessage.pcap", "orderdeletedmessage.json")

    def test_orderexecutedmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_ordervolumecancelledmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/OrderVolumeCancelledMessage.pcap", "ordervolumecancelledmessage.json")

    def test_secondsmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/SecondsMessage.pcap", "secondsmessage.json")

    def test_textmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/TextMessage.pcap", "textmessage.json")

    def test_tradeexecutedmessage(self):
        self.capture(AsxAsxderivativesNtpItchV105, "asx_asxderivatives_ntp_itch_v1_05", "omi-data-packets/Asx/AsxDerivatives.Ntp.Itch.v1.05/TradeExecutedMessage.pcap", "tradeexecutedmessage.json")


if __name__ == "__main__":
    unittest.main()
