# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nationalequities_integratedfeedstocksummary_pillar_v2_5_g import NyseNationalequitiesIntegratedfeedstocksummaryPillarV25G


class NyseNationalequitiesIntegratedfeedstocksummaryPillarV25GTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nationalequities_integratedfeedstocksummary_pillar_v2_5_g"

    def test_stocksummarymessage(self):
        self.capture(NyseNationalequitiesIntegratedfeedstocksummaryPillarV25G, "nyse_nationalequities_integratedfeedstocksummary_pillar_v2_5_g", "omi-data-packets/Nyse/NationalEquities.IntegratedFeedStockSummary.Pillar.v2.5.g/StockSummaryMessage.pcap", "stocksummarymessage.json")


if __name__ == "__main__":
    unittest.main()
