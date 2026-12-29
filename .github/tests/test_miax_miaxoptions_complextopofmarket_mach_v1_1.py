# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from miax_miaxoptions_complextopofmarket_mach_v1_1 import MiaxMiaxoptionsComplextopofmarketMachV11


class MiaxMiaxoptionsComplextopofmarketMachV11Tests(canonical.Tests):

    VALUES = ".github/tests/values/miax_miaxoptions_complextopofmarket_mach_v1_1"

    def test_heartbeat(self):
        self.capture(MiaxMiaxoptionsComplextopofmarketMachV11, "miax_miaxoptions_complextopofmarket_mach_v1_1", "omi-data-packets/Miax/MiaxOptions.ComplexTopOfMarket.Mach.v1.1/Heartbeat.pcap", "heartbeat.json")

    def test_systemstatemessage(self):
        self.capture(MiaxMiaxoptionsComplextopofmarketMachV11, "miax_miaxoptions_complextopofmarket_mach_v1_1", "omi-data-packets/Miax/MiaxOptions.ComplexTopOfMarket.Mach.v1.1/SystemStateMessage.pcap", "systemstatemessage.json")


if __name__ == "__main__":
    unittest.main()
