# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nationalequities_bbo_pillar_v2_5_d import NyseNationalequitiesBboPillarV25D


class NyseNationalequitiesBboPillarV25DTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nationalequities_bbo_pillar_v2_5_d"

    def test_quotemessage(self):
        self.capture(NyseNationalequitiesBboPillarV25D, "nyse_nationalequities_bbo_pillar_v2_5_d", "omi-data-packets/Nyse/NationalEquities.Bbo.Pillar.v2.5.d/QuoteMessage.pcap", "quotemessage.json")

    def test_securitystatusmessage(self):
        self.capture(NyseNationalequitiesBboPillarV25D, "nyse_nationalequities_bbo_pillar_v2_5_d", "omi-data-packets/Nyse/NationalEquities.Bbo.Pillar.v2.5.d/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseNationalequitiesBboPillarV25D, "nyse_nationalequities_bbo_pillar_v2_5_d", "omi-data-packets/Nyse/NationalEquities.Bbo.Pillar.v2.5.d/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")


if __name__ == "__main__":
    unittest.main()
