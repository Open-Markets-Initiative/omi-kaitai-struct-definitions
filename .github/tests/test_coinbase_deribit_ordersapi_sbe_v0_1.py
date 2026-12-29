# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from coinbase_deribit_ordersapi_sbe_v0_1 import CoinbaseDeribitOrdersapiSbeV01


class CoinbaseDeribitOrdersapiSbeV01Tests(canonical.Tests):

    VALUES = ".github/tests/values/coinbase_deribit_ordersapi_sbe_v0_1"

    def test_amendorderrejectmessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/AmendOrderRejectMessage.pcap", "amendorderrejectmessage.json", (2, 2, "little", 0))

    def test_amendorderrequestmessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/AmendOrderRequestMessage.pcap", "amendorderrequestmessage.json", (2, 2, "little", 0))

    def test_amendorderresponsemessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/AmendOrderResponseMessage.pcap", "amendorderresponsemessage.json", (2, 2, "little", 0))

    def test_cancelorderrequestmessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/CancelOrderRequestMessage.pcap", "cancelorderrequestmessage.json", (2, 2, "little", 0))

    def test_cancelorderresponsemessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/CancelOrderResponseMessage.pcap", "cancelorderresponsemessage.json", (2, 2, "little", 0))

    def test_massquoterejectmessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/MassQuoteRejectMessage.pcap", "massquoterejectmessage.json", (2, 2, "little", 0))

    def test_massquoterequestmessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/MassQuoteRequestMessage.pcap", "massquoterequestmessage.json", (2, 2, "little", 0))

    def test_massquoteresponsemessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/MassQuoteResponseMessage.pcap", "massquoteresponsemessage.json", (2, 2, "little", 0))

    def test_neworderrejectmessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/NewOrderRejectMessage.pcap", "neworderrejectmessage.json", (2, 2, "little", 0))

    def test_neworderrequestmessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/NewOrderRequestMessage.pcap", "neworderrequestmessage.json", (2, 2, "little", 0))

    def test_neworderresponsemessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/NewOrderResponseMessage.pcap", "neworderresponsemessage.json", (2, 2, "little", 0))

    def test_orderfilledmessage(self):
        self.capture(CoinbaseDeribitOrdersapiSbeV01, "coinbase_deribit_ordersapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.OrdersApi.Sbe.v0.1/OrderFilledMessage.pcap", "orderfilledmessage.json", (2, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
