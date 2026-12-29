# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from eurex_t7_eobi_fbe_v6_0 import EurexT7EobiFbeV60


class EurexT7EobiFbeV60Tests(canonical.Tests):

    VALUES = ".github/tests/values/eurex_t7_eobi_fbe_v6_0"

    def test_fullorderexecution(self):
        self.capture(EurexT7EobiFbeV60, "eurex_t7_eobi_fbe_v6_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v6.0/FullOrderExecution.pcap", "fullorderexecution.json")

    def test_heartbeat(self):
        self.capture(EurexT7EobiFbeV60, "eurex_t7_eobi_fbe_v6_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v6.0/Heartbeat.pcap", "heartbeat.json")

    def test_instrumentsummary(self):
        self.capture(EurexT7EobiFbeV60, "eurex_t7_eobi_fbe_v6_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v6.0/InstrumentSummary.pcap", "instrumentsummary.json")

    def test_orderadd(self):
        self.capture(EurexT7EobiFbeV60, "eurex_t7_eobi_fbe_v6_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v6.0/OrderAdd.pcap", "orderadd.json")

    def test_ordermodify(self):
        self.capture(EurexT7EobiFbeV60, "eurex_t7_eobi_fbe_v6_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v6.0/OrderModify.pcap", "ordermodify.json")

    def test_productsummary(self):
        self.capture(EurexT7EobiFbeV60, "eurex_t7_eobi_fbe_v6_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v6.0/ProductSummary.pcap", "productsummary.json")

    def test_snapshotorder(self):
        self.capture(EurexT7EobiFbeV60, "eurex_t7_eobi_fbe_v6_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v6.0/SnapshotOrder.pcap", "snapshotorder.json")


if __name__ == "__main__":
    unittest.main()
