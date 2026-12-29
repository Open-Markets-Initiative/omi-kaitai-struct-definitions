# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cme_globex_ilink3_sbe_v8_5_client import CmeGlobexIlink3SbeV85Client
from cme_globex_ilink3_sbe_v8_5_server import CmeGlobexIlink3SbeV85Server


class CmeGlobexIlink3SbeV85ServerTests(canonical.Tests):

    VALUES = ".github/tests/values/cme_globex_ilink3_sbe_v8_5"

    def test_executionreportstatus(self):
        self.capture(CmeGlobexIlink3SbeV85Server, "cme_globex_ilink3_sbe_v8_5_server", "omi-data-packets/Cme/Globex.iLink3.Sbe.v8.5/ExecutionReportStatus.pcap", "executionreportstatus.json", (0, 2, "little", 0))

    def test_quotecancel(self):
        self.capture(CmeGlobexIlink3SbeV85Client, "cme_globex_ilink3_sbe_v8_5_client", "omi-data-packets/Cme/Globex.iLink3.Sbe.v8.5/QuoteCancel.pcap", "quotecancel.json", (0, 2, "little", 0))

    def test_quotecancelack(self):
        self.capture(CmeGlobexIlink3SbeV85Server, "cme_globex_ilink3_sbe_v8_5_server", "omi-data-packets/Cme/Globex.iLink3.Sbe.v8.5/QuoteCancelAck.pcap", "quotecancelack.json", (0, 2, "little", 0))

    def test_sequence(self):
        self.capture(CmeGlobexIlink3SbeV85Client, "cme_globex_ilink3_sbe_v8_5_client", "omi-data-packets/Cme/Globex.iLink3.Sbe.v8.5/Sequence.pcap", "sequence.json", (0, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
