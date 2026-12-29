# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from eurex_t7_eti_fbe_v10_0_server import EurexT7EtiFbeV100Server


class EurexT7EtiFbeV100ServerTests(canonical.Tests):

    VALUES = ".github/tests/values/eurex_t7_eti_fbe_v10_0"

    def test_orderexecresponse(self):
        self.capture(EurexT7EtiFbeV100Server, "eurex_t7_eti_fbe_v10_0_server", "omi-data-packets/Eurex/T7.Eti.Fbe.v10.0/OrderExecResponse.pcap", "orderexecresponse.json", (0, 4, "little", 0))


if __name__ == "__main__":
    unittest.main()
