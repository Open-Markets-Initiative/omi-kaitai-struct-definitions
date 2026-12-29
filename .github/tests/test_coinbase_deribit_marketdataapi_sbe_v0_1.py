# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from coinbase_deribit_marketdataapi_sbe_v0_1 import CoinbaseDeribitMarketdataapiSbeV01


class CoinbaseDeribitMarketdataapiSbeV01Tests(canonical.Tests):

    VALUES = ".github/tests/values/coinbase_deribit_marketdataapi_sbe_v0_1"

    def test_askdeletemessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/AskDeleteMessage.pcap", "askdeletemessage.json")

    def test_askputmessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/AskPutMessage.pcap", "askputmessage.json")

    def test_askqtyreducedmessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/AskQtyReducedMessage.pcap", "askqtyreducedmessage.json")

    def test_biddeletemessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/BidDeleteMessage.pcap", "biddeletemessage.json")

    def test_bidputmessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/BidPutMessage.pcap", "bidputmessage.json")

    def test_bidqtyreducedmessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/BidQtyReducedMessage.pcap", "bidqtyreducedmessage.json")

    def test_endofcyclemessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/EndOfCycleMessage.pcap", "endofcyclemessage.json")

    def test_instrumentmessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/InstrumentMessage.pcap", "instrumentmessage.json")

    def test_snapshotheadermessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/SnapshotHeaderMessage.pcap", "snapshotheadermessage.json")

    def test_snapshottrailermessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/SnapshotTrailerMessage.pcap", "snapshottrailermessage.json")

    def test_trademessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/TradeMessage.pcap", "trademessage.json")

    def test_tradesummarymessage(self):
        self.capture(CoinbaseDeribitMarketdataapiSbeV01, "coinbase_deribit_marketdataapi_sbe_v0_1", "omi-data-packets/Coinbase/Deribit.MarketDataApi.Sbe.v0.1/TradeSummaryMessage.pcap", "tradesummarymessage.json")


if __name__ == "__main__":
    unittest.main()
