# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from eex_eexderivatives_eobi_fbe_v13_0 import EexEexderivativesEobiFbeV130


class EexEexderivativesEobiFbeV130Tests(canonical.Tests):

    VALUES = ".github/tests/values/eex_eexderivatives_eobi_fbe_v13_0"

    def test_executionsummary(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/ExecutionSummary.pcap", "executionsummary.json")

    def test_fullorderexecution(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/FullOrderExecution.pcap", "fullorderexecution.json")

    def test_heartbeat(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/Heartbeat.pcap", "heartbeat.json")

    def test_instrumentstatechange(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/InstrumentStateChange.pcap", "instrumentstatechange.json")

    def test_instrumentsummary(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/InstrumentSummary.pcap", "instrumentsummary.json")

    def test_orderadd(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderAdd.pcap", "orderadd.json")

    def test_orderdelete(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderDelete.pcap", "orderdelete.json")

    def test_ordermassdelete(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderMassDelete.pcap", "ordermassdelete.json")

    def test_ordermodify(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderModify.pcap", "ordermodify.json")

    def test_ordermodifysameprio(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderModifySamePrio.pcap", "ordermodifysameprio.json")

    def test_partialorderexecution(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/PartialOrderExecution.pcap", "partialorderexecution.json")

    def test_productstatechange(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/ProductStateChange.pcap", "productstatechange.json")

    def test_productsummary(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/ProductSummary.pcap", "productsummary.json")

    def test_snapshotorder(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/SnapshotOrder.pcap", "snapshotorder.json")

    def test_testradereport(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/TesTradeReport.pcap", "testradereport.json")

    def test_topofbook(self):
        self.capture(EexEexderivativesEobiFbeV130, "eex_eexderivatives_eobi_fbe_v13_0", "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/TopOfBook.pcap", "topofbook.json")


if __name__ == "__main__":
    unittest.main()
