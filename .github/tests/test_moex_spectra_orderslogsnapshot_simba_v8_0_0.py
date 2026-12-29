# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from moex_spectra_orderslogsnapshot_simba_v8_0_0 import MoexSpectraOrderslogsnapshotSimbaV800


class MoexSpectraOrderslogsnapshotSimbaV800Tests(canonical.Tests):

    VALUES = ".github/tests/values/moex_spectra_orderslogsnapshot_simba_v8_0_0"

    def test_orderbooksnapshotmessage(self):
        self.capture(MoexSpectraOrderslogsnapshotSimbaV800, "moex_spectra_orderslogsnapshot_simba_v8_0_0", "omi-data-packets/Moex/Spectra.OrdersLogSnapshot.Simba.v8.0.0/OrderBookSnapshotMessage.pcap", "orderbooksnapshotmessage.json")

    def test_sequenceresetmessage(self):
        self.capture(MoexSpectraOrderslogsnapshotSimbaV800, "moex_spectra_orderslogsnapshot_simba_v8_0_0", "omi-data-packets/Moex/Spectra.OrdersLogSnapshot.Simba.v8.0.0/SequenceResetMessage.pcap", "sequenceresetmessage.json")


if __name__ == "__main__":
    unittest.main()
