# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from blueoceanats_blueequities_memoirlastsale_sbe_v1_3 import BlueoceanatsBlueequitiesMemoirlastsaleSbeV13


class BlueoceanatsBlueequitiesMemoirlastsaleSbeV13Tests(canonical.Tests):

    VALUES = ".github/tests/values/blueoceanats_blueequities_memoirlastsale_sbe_v1_3"

    def test_instrumentdirectorymessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirlastsaleSbeV13, "blueoceanats_blueequities_memoirlastsale_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirLastSale.Sbe.v1.3/InstrumentDirectoryMessage.pcap", "instrumentdirectorymessage.json")

    def test_securitytradingstatusmessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirlastsaleSbeV13, "blueoceanats_blueequities_memoirlastsale_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirLastSale.Sbe.v1.3/SecurityTradingStatusMessage.pcap", "securitytradingstatusmessage.json")

    def test_tradereportmessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirlastsaleSbeV13, "blueoceanats_blueequities_memoirlastsale_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirLastSale.Sbe.v1.3/TradeReportMessage.pcap", "tradereportmessage.json")

    def test_tradingsessionstatusmessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirlastsaleSbeV13, "blueoceanats_blueequities_memoirlastsale_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirLastSale.Sbe.v1.3/TradingSessionStatusMessage.pcap", "tradingsessionstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
