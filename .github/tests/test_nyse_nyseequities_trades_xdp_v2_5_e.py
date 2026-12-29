# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_trades_xdp_v2_5_e import NyseNyseequitiesTradesXdpV25E


class NyseNyseequitiesTradesXdpV25ETests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_trades_xdp_v2_5_e"

    def test_securitystatusmessage(self):
        self.capture(NyseNyseequitiesTradesXdpV25E, "nyse_nyseequities_trades_xdp_v2_5_e", "omi-data-packets/Nyse/NyseEquities.Trades.Xdp.v2.5.e/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_trademessage(self):
        self.capture(NyseNyseequitiesTradesXdpV25E, "nyse_nyseequities_trades_xdp_v2_5_e", "omi-data-packets/Nyse/NyseEquities.Trades.Xdp.v2.5.e/TradeMessage.pcap", "trademessage.json")

    def test_trftrademessage(self):
        self.capture(NyseNyseequitiesTradesXdpV25E, "nyse_nyseequities_trades_xdp_v2_5_e", "omi-data-packets/Nyse/NyseEquities.Trades.Xdp.v2.5.e/TrfTradeMessage.pcap", "trftrademessage.json")


if __name__ == "__main__":
    unittest.main()
