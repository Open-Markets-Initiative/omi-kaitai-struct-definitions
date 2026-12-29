# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from blueoceanats_blueequities_memoirdepthfeed_sbe_v1_3 import BlueoceanatsBlueequitiesMemoirdepthfeedSbeV13


class BlueoceanatsBlueequitiesMemoirdepthfeedSbeV13Tests(canonical.Tests):

    VALUES = ".github/tests/values/blueoceanats_blueequities_memoirdepthfeed_sbe_v1_3"

    def test_heartbeat(self):
        self.capture(BlueoceanatsBlueequitiesMemoirdepthfeedSbeV13, "blueoceanats_blueequities_memoirdepthfeed_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirDepthFeed.Sbe.v1.3/Heartbeat.pcap", "heartbeat.json")

    def test_instrumentdirectorymessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirdepthfeedSbeV13, "blueoceanats_blueequities_memoirdepthfeed_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirDepthFeed.Sbe.v1.3/InstrumentDirectoryMessage.pcap", "instrumentdirectorymessage.json")

    def test_orderaddedmessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirdepthfeedSbeV13, "blueoceanats_blueequities_memoirdepthfeed_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirDepthFeed.Sbe.v1.3/OrderAddedMessage.pcap", "orderaddedmessage.json")

    def test_orderdeletedmessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirdepthfeedSbeV13, "blueoceanats_blueequities_memoirdepthfeed_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirDepthFeed.Sbe.v1.3/OrderDeletedMessage.pcap", "orderdeletedmessage.json")

    def test_orderexecutedmessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirdepthfeedSbeV13, "blueoceanats_blueequities_memoirdepthfeed_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirDepthFeed.Sbe.v1.3/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_orderreducedmessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirdepthfeedSbeV13, "blueoceanats_blueequities_memoirdepthfeed_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirDepthFeed.Sbe.v1.3/OrderReducedMessage.pcap", "orderreducedmessage.json")

    def test_securitytradingstatusmessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirdepthfeedSbeV13, "blueoceanats_blueequities_memoirdepthfeed_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirDepthFeed.Sbe.v1.3/SecurityTradingStatusMessage.pcap", "securitytradingstatusmessage.json")

    def test_tradingsessionstatusmessage(self):
        self.capture(BlueoceanatsBlueequitiesMemoirdepthfeedSbeV13, "blueoceanats_blueequities_memoirdepthfeed_sbe_v1_3", "omi-data-packets/BlueOceanAts/BlueEquities.MemoirDepthFeed.Sbe.v1.3/TradingSessionStatusMessage.pcap", "tradingsessionstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
