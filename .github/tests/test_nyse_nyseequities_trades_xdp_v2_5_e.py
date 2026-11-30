# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from nyse_nyseequities_trades_xdp_v2_5_e import NyseNyseequitiesTradesXdpV25E


class NyseNyseequitiesTradesXdpV25ETests(unittest.TestCase):

    def test_securitystatusmessage(self):
        for payload in payloads.of("omi-data-packets/Nyse/NyseEquities.Trades.Xdp.v2.5.e/SecurityStatusMessage.pcap"):
            parsed = NyseNyseequitiesTradesXdpV25E.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_trademessage(self):
        for payload in payloads.of("omi-data-packets/Nyse/NyseEquities.Trades.Xdp.v2.5.e/TradeMessage.pcap"):
            parsed = NyseNyseequitiesTradesXdpV25E.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_trftrademessage(self):
        for payload in payloads.of("omi-data-packets/Nyse/NyseEquities.Trades.Xdp.v2.5.e/TrfTradeMessage.pcap"):
            parsed = NyseNyseequitiesTradesXdpV25E.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
