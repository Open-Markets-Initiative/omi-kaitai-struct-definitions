# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_bbo_xdp_v2_4_g import NyseNyseequitiesBboXdpV24G


class NyseNyseequitiesBboXdpV24GTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_bbo_xdp_v2_4_g"

    def test_quotemessage(self):
        self.capture(NyseNyseequitiesBboXdpV24G, "nyse_nyseequities_bbo_xdp_v2_4_g", "omi-data-packets/Nyse/NyseEquities.Bbo.Xdp.v2.4.g/QuoteMessage.pcap", "quotemessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseNyseequitiesBboXdpV24G, "nyse_nyseequities_bbo_xdp_v2_4_g", "omi-data-packets/Nyse/NyseEquities.Bbo.Xdp.v2.4.g/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseNyseequitiesBboXdpV24G, "nyse_nyseequities_bbo_xdp_v2_4_g", "omi-data-packets/Nyse/NyseEquities.Bbo.Xdp.v2.4.g/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseNyseequitiesBboXdpV24G, "nyse_nyseequities_bbo_xdp_v2_4_g", "omi-data-packets/Nyse/NyseEquities.Bbo.Xdp.v2.4.g/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")

    def test_tradingsessionchangemessage(self):
        self.capture(NyseNyseequitiesBboXdpV24G, "nyse_nyseequities_bbo_xdp_v2_4_g", "omi-data-packets/Nyse/NyseEquities.Bbo.Xdp.v2.4.g/TradingSessionChangeMessage.pcap", "tradingsessionchangemessage.json")


if __name__ == "__main__":
    unittest.main()
