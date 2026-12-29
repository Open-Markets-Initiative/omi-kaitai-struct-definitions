# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_bbo_pillar_v2_5_b import NyseNyseequitiesBboPillarV25B


class NyseNyseequitiesBboPillarV25BTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_bbo_pillar_v2_5_b"

    def test_quotemessage(self):
        self.capture(NyseNyseequitiesBboPillarV25B, "nyse_nyseequities_bbo_pillar_v2_5_b", "omi-data-packets/Nyse/NyseEquities.Bbo.Pillar.v2.5.b/QuoteMessage.pcap", "quotemessage.json")

    def test_refreshheadermessage(self):
        self.capture(NyseNyseequitiesBboPillarV25B, "nyse_nyseequities_bbo_pillar_v2_5_b", "omi-data-packets/Nyse/NyseEquities.Bbo.Pillar.v2.5.b/RefreshHeaderMessage.pcap", "refreshheadermessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseNyseequitiesBboPillarV25B, "nyse_nyseequities_bbo_pillar_v2_5_b", "omi-data-packets/Nyse/NyseEquities.Bbo.Pillar.v2.5.b/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseNyseequitiesBboPillarV25B, "nyse_nyseequities_bbo_pillar_v2_5_b", "omi-data-packets/Nyse/NyseEquities.Bbo.Pillar.v2.5.b/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")


if __name__ == "__main__":
    unittest.main()
