# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from miax_onyxfutures_topofmarket_mach_v1_0_b import MiaxOnyxfuturesTopofmarketMachV10B


class MiaxOnyxfuturesTopofmarketMachV10BTests(canonical.Tests):

    VALUES = ".github/tests/values/miax_onyxfutures_topofmarket_mach_v1_0_b"

    def test_bestbidandoffermessage(self):
        self.capture(MiaxOnyxfuturesTopofmarketMachV10B, "miax_onyxfutures_topofmarket_mach_v1_0_b", "omi-data-packets/Miax/OnyxFutures.TopOfMarket.Mach.v1.0.b/BestBidAndOfferMessage.pcap", "bestbidandoffermessage.json")

    def test_heartbeat(self):
        self.capture(MiaxOnyxfuturesTopofmarketMachV10B, "miax_onyxfutures_topofmarket_mach_v1_0_b", "omi-data-packets/Miax/OnyxFutures.TopOfMarket.Mach.v1.0.b/Heartbeat.pcap", "heartbeat.json")

    def test_instrumenttradingstatusnotificationmessage(self):
        self.capture(MiaxOnyxfuturesTopofmarketMachV10B, "miax_onyxfutures_topofmarket_mach_v1_0_b", "omi-data-packets/Miax/OnyxFutures.TopOfMarket.Mach.v1.0.b/InstrumentTradingStatusNotificationMessage.pcap", "instrumenttradingstatusnotificationmessage.json")

    def test_systemstatemessage(self):
        self.capture(MiaxOnyxfuturesTopofmarketMachV10B, "miax_onyxfutures_topofmarket_mach_v1_0_b", "omi-data-packets/Miax/OnyxFutures.TopOfMarket.Mach.v1.0.b/SystemStateMessage.pcap", "systemstatemessage.json")


if __name__ == "__main__":
    unittest.main()
