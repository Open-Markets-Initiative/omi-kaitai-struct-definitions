# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nationalequities_trades_pillar_v2_6 import NyseNationalequitiesTradesPillarV26


class NyseNationalequitiesTradesPillarV26Tests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nationalequities_trades_pillar_v2_6"

    def test_securitystatusmessage(self):
        self.capture(NyseNationalequitiesTradesPillarV26, "nyse_nationalequities_trades_pillar_v2_6", "omi-data-packets/Nyse/NationalEquities.Trades.Pillar.v2.6/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_trademessage(self):
        self.capture(NyseNationalequitiesTradesPillarV26, "nyse_nationalequities_trades_pillar_v2_6", "omi-data-packets/Nyse/NationalEquities.Trades.Pillar.v2.6/TradeMessage.pcap", "trademessage.json")


if __name__ == "__main__":
    unittest.main()
