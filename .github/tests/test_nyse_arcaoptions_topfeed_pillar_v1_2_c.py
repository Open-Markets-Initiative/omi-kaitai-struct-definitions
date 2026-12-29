# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_arcaoptions_topfeed_pillar_v1_2_c import NyseArcaoptionsTopfeedPillarV12C


class NyseArcaoptionsTopfeedPillarV12CTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_arcaoptions_topfeed_pillar_v1_2_c"

    def test_heartbeat(self):
        self.capture(NyseArcaoptionsTopfeedPillarV12C, "nyse_arcaoptions_topfeed_pillar_v1_2_c", "omi-data-packets/Nyse/ArcaOptions.TopFeed.Pillar.v1.2.c/HeartBeat.pcap", "heartbeat.json")

    def test_optionsquotemessage(self):
        self.capture(NyseArcaoptionsTopfeedPillarV12C, "nyse_arcaoptions_topfeed_pillar_v1_2_c", "omi-data-packets/Nyse/ArcaOptions.TopFeed.Pillar.v1.2.c/OptionsQuoteMessage.pcap", "optionsquotemessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseArcaoptionsTopfeedPillarV12C, "nyse_arcaoptions_topfeed_pillar_v1_2_c", "omi-data-packets/Nyse/ArcaOptions.TopFeed.Pillar.v1.2.c/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")


if __name__ == "__main__":
    unittest.main()
