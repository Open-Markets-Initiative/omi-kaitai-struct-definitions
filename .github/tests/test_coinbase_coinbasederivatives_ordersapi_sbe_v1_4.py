# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from coinbase_coinbasederivatives_ordersapi_sbe_v1_4 import CoinbaseCoinbasederivativesOrdersapiSbeV14


class CoinbaseCoinbasederivativesOrdersapiSbeV14Tests(canonical.Tests):

    VALUES = ".github/tests/values/coinbase_coinbasederivatives_ordersapi_sbe_v1_4"

    def test_cancelordermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/CancelOrderMessage.pcap", "cancelordermessage.json", (2, 2, "little", 0))

    def test_cancelorderrejectmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/CancelOrderRejectMessage.pcap", "cancelorderrejectmessage.json", (2, 2, "little", 0))

    def test_instrumentinfomessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/InstrumentInfoMessage.pcap", "instrumentinfomessage.json", (2, 2, "little", 0))

    def test_instrumentinforequestmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/InstrumentInfoRequestMessage.pcap", "instrumentinforequestmessage.json", (2, 2, "little", 0))

    def test_lastexecidmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/LastExecIdMessage.pcap", "lastexecidmessage.json", (2, 2, "little", 0))

    def test_lastexecidrequestmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/LastExecIdRequestMessage.pcap", "lastexecidrequestmessage.json", (2, 2, "little", 0))

    def test_loggedoutmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/LoggedOutMessage.pcap", "loggedoutmessage.json", (2, 2, "little", 0))

    def test_logonconfmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/LogonConfMessage.pcap", "logonconfmessage.json", (2, 2, "little", 0))

    def test_logonmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/LogonMessage.pcap", "logonmessage.json", (2, 2, "little", 0))

    def test_logoutmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/LogoutMessage.pcap", "logoutmessage.json", (2, 2, "little", 0))

    def test_masscancelorderackmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/MassCancelOrderAckMessage.pcap", "masscancelorderackmessage.json", (2, 2, "little", 0))

    def test_masscancelordermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/MassCancelOrderMessage.pcap", "masscancelordermessage.json", (2, 2, "little", 0))

    def test_masscancelorderrejectmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/MassCancelOrderRejectMessage.pcap", "masscancelorderrejectmessage.json", (2, 2, "little", 0))

    def test_newordermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/NewOrderMessage.pcap", "newordermessage.json", (2, 2, "little", 0))

    def test_ordercanceledmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/OrderCanceledMessage.pcap", "ordercanceledmessage.json", (2, 2, "little", 0))

    def test_orderenteredmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/OrderEnteredMessage.pcap", "orderenteredmessage.json", (2, 2, "little", 0))

    def test_orderfilledmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/OrderFilledMessage.pcap", "orderfilledmessage.json", (2, 2, "little", 0))

    def test_orderrejectmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/OrderRejectMessage.pcap", "orderrejectmessage.json", (2, 2, "little", 0))

    def test_orderreplacedmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/OrderReplacedMessage.pcap", "orderreplacedmessage.json", (2, 2, "little", 0))

    def test_pingmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/PingMessage.pcap", "pingmessage.json", (2, 2, "little", 0))

    def test_pongmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/PongMessage.pcap", "pongmessage.json", (2, 2, "little", 0))

    def test_replaceordermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/ReplaceOrderMessage.pcap", "replaceordermessage.json", (2, 2, "little", 0))

    def test_setaccountmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/SetAccountMessage.pcap", "setaccountmessage.json", (2, 2, "little", 0))

    def test_setackmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/SetAckMessage.pcap", "setackmessage.json", (2, 2, "little", 0))

    def test_settradermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/SetTraderMessage.pcap", "settradermessage.json", (2, 2, "little", 0))

    def test_streamordermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/StreamOrderMessage.pcap", "streamordermessage.json", (2, 2, "little", 0))

    def test_unlocktradingackmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/UnlockTradingAckMessage.pcap", "unlocktradingackmessage.json", (2, 2, "little", 0))

    def test_unlocktradingmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV14, "coinbase_coinbasederivatives_ordersapi_sbe_v1_4", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.4/UnlockTradingMessage.pcap", "unlocktradingmessage.json", (2, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
