# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from miax_pearlequities_depthofmarket_mach_v1_3_d_udp import MiaxPearlequitiesDepthofmarketMachV13DUdp


class MiaxPearlequitiesDepthofmarketMachV13DUdpTests(canonical.Tests):

    VALUES = ".github/tests/values/miax_pearlequities_depthofmarket_mach_v1_3_d"

    def test_addordermessage(self):
        self.capture(MiaxPearlequitiesDepthofmarketMachV13DUdp, "miax_pearlequities_depthofmarket_mach_v1_3_d_udp", "omi-data-packets/Miax/PearlEquities.DepthOfMarket.Mach.v1.3.d/AddOrderMessage.pcap", "addordermessage.json")

    def test_deleteordermessage(self):
        self.capture(MiaxPearlequitiesDepthofmarketMachV13DUdp, "miax_pearlequities_depthofmarket_mach_v1_3_d_udp", "omi-data-packets/Miax/PearlEquities.DepthOfMarket.Mach.v1.3.d/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_modifyordermessage(self):
        self.capture(MiaxPearlequitiesDepthofmarketMachV13DUdp, "miax_pearlequities_depthofmarket_mach_v1_3_d_udp", "omi-data-packets/Miax/PearlEquities.DepthOfMarket.Mach.v1.3.d/ModifyOrderMessage.pcap", "modifyordermessage.json")

    def test_orderexecutionmessage(self):
        self.capture(MiaxPearlequitiesDepthofmarketMachV13DUdp, "miax_pearlequities_depthofmarket_mach_v1_3_d_udp", "omi-data-packets/Miax/PearlEquities.DepthOfMarket.Mach.v1.3.d/OrderExecutionMessage.pcap", "orderexecutionmessage.json")

    def test_securitytradingstatusnotificationmessage(self):
        self.capture(MiaxPearlequitiesDepthofmarketMachV13DUdp, "miax_pearlequities_depthofmarket_mach_v1_3_d_udp", "omi-data-packets/Miax/PearlEquities.DepthOfMarket.Mach.v1.3.d/SecurityTradingStatusNotificationMessage.pcap", "securitytradingstatusnotificationmessage.json")

    def test_systemtimemessage(self):
        self.capture(MiaxPearlequitiesDepthofmarketMachV13DUdp, "miax_pearlequities_depthofmarket_mach_v1_3_d_udp", "omi-data-packets/Miax/PearlEquities.DepthOfMarket.Mach.v1.3.d/SystemTimeMessage.pcap", "systemtimemessage.json")

    def test_trademessage(self):
        self.capture(MiaxPearlequitiesDepthofmarketMachV13DUdp, "miax_pearlequities_depthofmarket_mach_v1_3_d_udp", "omi-data-packets/Miax/PearlEquities.DepthOfMarket.Mach.v1.3.d/TradeMessage.pcap", "trademessage.json")


if __name__ == "__main__":
    unittest.main()
