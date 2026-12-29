# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_openbookaggregated_xdp_v2_1_d import NyseNyseequitiesOpenbookaggregatedXdpV21D


class NyseNyseequitiesOpenbookaggregatedXdpV21DTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_openbookaggregated_xdp_v2_1_d"

    def test_orderbookdeltaupdatemessage(self):
        self.capture(NyseNyseequitiesOpenbookaggregatedXdpV21D, "nyse_nyseequities_openbookaggregated_xdp_v2_1_d", "omi-data-packets/Nyse/NyseEquities.OpenBook.Aggregated.Xdp.v2.1.d/OrderbookDeltaUpdateMessage.pcap", "orderbookdeltaupdatemessage.json")

    def test_orderbooksnapshotmessage(self):
        self.capture(NyseNyseequitiesOpenbookaggregatedXdpV21D, "nyse_nyseequities_openbookaggregated_xdp_v2_1_d", "omi-data-packets/Nyse/NyseEquities.OpenBook.Aggregated.Xdp.v2.1.d/OrderbookSnapshotMessage.pcap", "orderbooksnapshotmessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseNyseequitiesOpenbookaggregatedXdpV21D, "nyse_nyseequities_openbookaggregated_xdp_v2_1_d", "omi-data-packets/Nyse/NyseEquities.OpenBook.Aggregated.Xdp.v2.1.d/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseNyseequitiesOpenbookaggregatedXdpV21D, "nyse_nyseequities_openbookaggregated_xdp_v2_1_d", "omi-data-packets/Nyse/NyseEquities.OpenBook.Aggregated.Xdp.v2.1.d/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
