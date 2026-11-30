# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from eex_eexderivatives_eobi_fbe_v13_0 import EexEexderivativesEobiFbeV130


class EexEexderivativesEobiFbeV130Tests(unittest.TestCase):

    def test_executionsummary(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/ExecutionSummary.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_fullorderexecution(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/FullOrderExecution.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_heartbeat(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/Heartbeat.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_instrumentstatechange(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/InstrumentStateChange.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_instrumentsummary(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/InstrumentSummary.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_orderadd(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderAdd.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_orderdelete(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderDelete.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_ordermassdelete(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderMassDelete.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_ordermodify(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderModify.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_ordermodifysameprio(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderModifySamePrio.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_partialorderexecution(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/PartialOrderExecution.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_productstatechange(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/ProductStateChange.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_productsummary(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/ProductSummary.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_snapshotorder(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/SnapshotOrder.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_testradereport(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/TesTradeReport.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_topofbook(self):
        for payload in payloads.of("omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/TopOfBook.pcap"):
            parsed = EexEexderivativesEobiFbeV130.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
