# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_arcaequities_bbo_xdp_v2_4_c import NyseArcaequitiesBboXdpV24C


class NyseArcaequitiesBboXdpV24CTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_arcaequities_bbo_xdp_v2_4_c"

    def test_quotemessage(self):
        self.capture(NyseArcaequitiesBboXdpV24C, "nyse_arcaequities_bbo_xdp_v2_4_c", "omi-data-packets/Nyse/ArcaEquities.Bbo.Xdp.v2.4.c/QuoteMessage.pcap", "quotemessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseArcaequitiesBboXdpV24C, "nyse_arcaequities_bbo_xdp_v2_4_c", "omi-data-packets/Nyse/ArcaEquities.Bbo.Xdp.v2.4.c/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")

    def test_symbolindexmappingmessage(self):
        self.capture(NyseArcaequitiesBboXdpV24C, "nyse_arcaequities_bbo_xdp_v2_4_c", "omi-data-packets/Nyse/ArcaEquities.Bbo.Xdp.v2.4.c/SymbolIndexMappingMessage.pcap", "symbolindexmappingmessage.json")


if __name__ == "__main__":
    unittest.main()
