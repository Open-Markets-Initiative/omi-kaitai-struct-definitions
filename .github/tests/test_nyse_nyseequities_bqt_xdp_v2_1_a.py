# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_bqt_xdp_v2_1_a import NyseNyseequitiesBqtXdpV21A


class NyseNyseequitiesBqtXdpV21ATests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_bqt_xdp_v2_1_a"

    def test_consolidatedstocksummarymessage(self):
        self.capture(NyseNyseequitiesBqtXdpV21A, "nyse_nyseequities_bqt_xdp_v2_1_a", "omi-data-packets/Nyse/NyseEquities.Bqt.Xdp.v2.1.a/ConsolidatedStockSummaryMessage.pcap", "consolidatedstocksummarymessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseNyseequitiesBqtXdpV21A, "nyse_nyseequities_bqt_xdp_v2_1_a", "omi-data-packets/Nyse/NyseEquities.Bqt.Xdp.v2.1.a/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")


if __name__ == "__main__":
    unittest.main()
