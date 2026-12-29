# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from eurex_t7_eobi_fbe_v3_0 import EurexT7EobiFbeV30


class EurexT7EobiFbeV30Tests(canonical.Tests):

    VALUES = ".github/tests/values/eurex_t7_eobi_fbe_v3_0"

    def test_heartbeat(self):
        self.capture(EurexT7EobiFbeV30, "eurex_t7_eobi_fbe_v3_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v3.0/Heartbeat.pcap", "heartbeat.json")

    def test_orderadd(self):
        self.capture(EurexT7EobiFbeV30, "eurex_t7_eobi_fbe_v3_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v3.0/OrderAdd.pcap", "orderadd.json")

    def test_snapshotorder(self):
        self.capture(EurexT7EobiFbeV30, "eurex_t7_eobi_fbe_v3_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v3.0/SnapshotOrder.pcap", "snapshotorder.json")


if __name__ == "__main__":
    unittest.main()
