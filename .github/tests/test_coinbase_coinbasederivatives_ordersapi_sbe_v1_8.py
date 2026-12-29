# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from coinbase_coinbasederivatives_ordersapi_sbe_v1_8 import CoinbaseCoinbasederivativesOrdersapiSbeV18


class CoinbaseCoinbasederivativesOrdersapiSbeV18Tests(canonical.Tests):

    VALUES = ".github/tests/values/coinbase_coinbasederivatives_ordersapi_sbe_v1_8"

    def test_cancelordermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/CancelOrderMessage.pcap", "cancelordermessage.json", (2, 2, "little", 0))

    def test_cancelorderrejectmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/CancelOrderRejectMessage.pcap", "cancelorderrejectmessage.json", (2, 2, "little", 0))

    def test_lastexecidmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/LastExecIdMessage.pcap", "lastexecidmessage.json", (2, 2, "little", 0))

    def test_lastexecidrequestmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/LastExecIdRequestMessage.pcap", "lastexecidrequestmessage.json", (2, 2, "little", 0))

    def test_loggedoutmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/LoggedOutMessage.pcap", "loggedoutmessage.json", (2, 2, "little", 0))

    def test_logonconfmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/LogonConfMessage.pcap", "logonconfmessage.json", (2, 2, "little", 0))

    def test_logonmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/LogonMessage.pcap", "logonmessage.json", (2, 2, "little", 0))

    def test_logoutmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/LogoutMessage.pcap", "logoutmessage.json", (2, 2, "little", 0))

    def test_masscancelorderackmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/MassCancelOrderAckMessage.pcap", "masscancelorderackmessage.json", (2, 2, "little", 0))

    def test_masscancelordermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/MassCancelOrderMessage.pcap", "masscancelordermessage.json", (2, 2, "little", 0))

    def test_masscancelorderrejectmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/MassCancelOrderRejectMessage.pcap", "masscancelorderrejectmessage.json", (2, 2, "little", 0))

    def test_newordermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/NewOrderMessage.pcap", "newordermessage.json", (2, 2, "little", 0))

    def test_ordercanceledmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/OrderCanceledMessage.pcap", "ordercanceledmessage.json", (2, 2, "little", 0))

    def test_orderenteredmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/OrderEnteredMessage.pcap", "orderenteredmessage.json", (2, 2, "little", 0))

    def test_orderfilledmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/OrderFilledMessage.pcap", "orderfilledmessage.json", (2, 2, "little", 0))

    def test_orderrejectmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/OrderRejectMessage.pcap", "orderrejectmessage.json", (2, 2, "little", 0))

    def test_orderreplacedmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/OrderReplacedMessage.pcap", "orderreplacedmessage.json", (2, 2, "little", 0))

    def test_pingmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/PingMessage.pcap", "pingmessage.json", (2, 2, "little", 0))

    def test_pongmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/PongMessage.pcap", "pongmessage.json", (2, 2, "little", 0))

    def test_replaceordermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/ReplaceOrderMessage.pcap", "replaceordermessage.json", (2, 2, "little", 0))

    def test_setaccountmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/SetAccountMessage.pcap", "setaccountmessage.json", (2, 2, "little", 0))

    def test_setackmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/SetAckMessage.pcap", "setackmessage.json", (2, 2, "little", 0))

    def test_settradermessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/SetTraderMessage.pcap", "settradermessage.json", (2, 2, "little", 0))

    def test_unlocktradingackmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/UnlockTradingAckMessage.pcap", "unlocktradingackmessage.json", (2, 2, "little", 0))

    def test_unlocktradingmessage(self):
        self.capture(CoinbaseCoinbasederivativesOrdersapiSbeV18, "coinbase_coinbasederivatives_ordersapi_sbe_v1_8", "omi-data-packets/Coinbase/CoinbaseDerivatives.OrdersApi.Sbe.v1.8/UnlockTradingMessage.pcap", "unlocktradingmessage.json", (2, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
