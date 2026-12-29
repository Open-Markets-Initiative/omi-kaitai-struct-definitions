# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from moex_spectra_orderslogincremental_simba_v8_0_0 import MoexSpectraOrderslogincrementalSimbaV800


class MoexSpectraOrderslogincrementalSimbaV800Tests(canonical.Tests):

    VALUES = ".github/tests/values/moex_spectra_orderslogincremental_simba_v8_0_0"

    def test_bestpricesmessage(self):
        self.capture(MoexSpectraOrderslogincrementalSimbaV800, "moex_spectra_orderslogincremental_simba_v8_0_0", "omi-data-packets/Moex/Spectra.OrdersLogIncremental.Simba.v8.0.0/BestPricesMessage.pcap", "bestpricesmessage.json")

    def test_orderexecutionmessage(self):
        self.capture(MoexSpectraOrderslogincrementalSimbaV800, "moex_spectra_orderslogincremental_simba_v8_0_0", "omi-data-packets/Moex/Spectra.OrdersLogIncremental.Simba.v8.0.0/OrderExecutionMessage.pcap", "orderexecutionmessage.json")

    def test_orderupdatemessage(self):
        self.capture(MoexSpectraOrderslogincrementalSimbaV800, "moex_spectra_orderslogincremental_simba_v8_0_0", "omi-data-packets/Moex/Spectra.OrdersLogIncremental.Simba.v8.0.0/OrderUpdateMessage.pcap", "orderupdatemessage.json")


if __name__ == "__main__":
    unittest.main()
