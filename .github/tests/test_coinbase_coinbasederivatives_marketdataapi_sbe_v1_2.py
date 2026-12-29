# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from coinbase_coinbasederivatives_marketdataapi_sbe_v1_2 import CoinbaseCoinbasederivativesMarketdataapiSbeV12


class CoinbaseCoinbasederivativesMarketdataapiSbeV12Tests(canonical.Tests):

    VALUES = ".github/tests/values/coinbase_coinbasederivatives_marketdataapi_sbe_v1_2"

    def test_endofsnapshotmessage(self):
        self.capture(CoinbaseCoinbasederivativesMarketdataapiSbeV12, "coinbase_coinbasederivatives_marketdataapi_sbe_v1_2", "omi-data-packets/Coinbase/CoinbaseDerivatives.MarketDataApi.Sbe.v1.2/EndOfSnapshotMessage.pcap", "endofsnapshotmessage.json")

    def test_orderdeletemessage(self):
        self.capture(CoinbaseCoinbasederivativesMarketdataapiSbeV12, "coinbase_coinbasederivatives_marketdataapi_sbe_v1_2", "omi-data-packets/Coinbase/CoinbaseDerivatives.MarketDataApi.Sbe.v1.2/OrderDeleteMessage.pcap", "orderdeletemessage.json")

    def test_orderputmessage(self):
        self.capture(CoinbaseCoinbasederivativesMarketdataapiSbeV12, "coinbase_coinbasederivatives_marketdataapi_sbe_v1_2", "omi-data-packets/Coinbase/CoinbaseDerivatives.MarketDataApi.Sbe.v1.2/OrderPutMessage.pcap", "orderputmessage.json")

    def test_ordersnapshotmessage(self):
        self.capture(CoinbaseCoinbasederivativesMarketdataapiSbeV12, "coinbase_coinbasederivatives_marketdataapi_sbe_v1_2", "omi-data-packets/Coinbase/CoinbaseDerivatives.MarketDataApi.Sbe.v1.2/OrderSnapshotMessage.pcap", "ordersnapshotmessage.json")

    def test_startofoutrightinstrumentsnapshotmessage(self):
        self.capture(CoinbaseCoinbasederivativesMarketdataapiSbeV12, "coinbase_coinbasederivatives_marketdataapi_sbe_v1_2", "omi-data-packets/Coinbase/CoinbaseDerivatives.MarketDataApi.Sbe.v1.2/StartOfOutrightInstrumentSnapshotMessage.pcap", "startofoutrightinstrumentsnapshotmessage.json")

    def test_startofspreadinstrumentsnapshotmessage(self):
        self.capture(CoinbaseCoinbasederivativesMarketdataapiSbeV12, "coinbase_coinbasederivatives_marketdataapi_sbe_v1_2", "omi-data-packets/Coinbase/CoinbaseDerivatives.MarketDataApi.Sbe.v1.2/StartOfSpreadInstrumentSnapshotMessage.pcap", "startofspreadinstrumentsnapshotmessage.json")


if __name__ == "__main__":
    unittest.main()
