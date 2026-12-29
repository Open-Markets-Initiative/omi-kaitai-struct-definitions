# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from eurex_t7_eobi_fbe_v13_0 import EurexT7EobiFbeV130


class EurexT7EobiFbeV130Tests(canonical.Tests):

    VALUES = ".github/tests/values/eurex_t7_eobi_fbe_v13_0"

    def test_addcomplexinstrument(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/AddComplexInstrument.pcap", "addcomplexinstrument.json")

    def test_addflexibleinstrument(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/AddFlexibleInstrument.pcap", "addflexibleinstrument.json")

    def test_auctionbbo(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/AuctionBbo.pcap", "auctionbbo.json")

    def test_auctionclearingprice(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/AuctionClearingPrice.pcap", "auctionclearingprice.json")

    def test_crossrequest(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/CrossRequest.pcap", "crossrequest.json")

    def test_executionsummary(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/ExecutionSummary.pcap", "executionsummary.json")

    def test_fullorderexecution(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/FullOrderExecution.pcap", "fullorderexecution.json")

    def test_heartbeat(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/Heartbeat.pcap", "heartbeat.json")

    def test_instrumentstatechange(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/InstrumentStateChange.pcap", "instrumentstatechange.json")

    def test_instrumentsummary(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/InstrumentSummary.pcap", "instrumentsummary.json")

    def test_massinstrumentstatechange(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/MassInstrumentStateChange.pcap", "massinstrumentstatechange.json")

    def test_orderadd(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/OrderAdd.pcap", "orderadd.json")

    def test_orderdelete(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/OrderDelete.pcap", "orderdelete.json")

    def test_ordermassdelete(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/OrderMassDelete.pcap", "ordermassdelete.json")

    def test_ordermodify(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/OrderModify.pcap", "ordermodify.json")

    def test_ordermodifysameprio(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/OrderModifySamePrio.pcap", "ordermodifysameprio.json")

    def test_partialorderexecution(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/PartialOrderExecution.pcap", "partialorderexecution.json")

    def test_productstatechange(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/ProductStateChange.pcap", "productstatechange.json")

    def test_productsummary(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/ProductSummary.pcap", "productsummary.json")

    def test_quoterequest(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/QuoteRequest.pcap", "quoterequest.json")

    def test_snapshotorder(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/SnapshotOrder.pcap", "snapshotorder.json")

    def test_testradereport(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/TesTradeReport.pcap", "testradereport.json")

    def test_topofbook(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/TopOfBook.pcap", "topofbook.json")

    def test_tradereport(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/TradeReport.pcap", "tradereport.json")

    def test_tradereversal(self):
        self.capture(EurexT7EobiFbeV130, "eurex_t7_eobi_fbe_v13_0", "omi-data-packets/Eurex/T7.Eobi.Fbe.v13.0/TradeReversal.pcap", "tradereversal.json")


if __name__ == "__main__":
    unittest.main()
