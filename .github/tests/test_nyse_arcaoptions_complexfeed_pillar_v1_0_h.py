# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_arcaoptions_complexfeed_pillar_v1_0_h import NyseArcaoptionsComplexfeedPillarV10H


class NyseArcaoptionsComplexfeedPillarV10HTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_arcaoptions_complexfeed_pillar_v1_0_h"

    def test_complexseriesindexmappingmessage(self):
        self.capture(NyseArcaoptionsComplexfeedPillarV10H, "nyse_arcaoptions_complexfeed_pillar_v1_0_h", "omi-data-packets/Nyse/ArcaOptions.ComplexFeed.Pillar.v1.0.h/ComplexSeriesIndexMappingMessage.pcap", "complexseriesindexmappingmessage.json")

    def test_optionsquotemessage(self):
        self.capture(NyseArcaoptionsComplexfeedPillarV10H, "nyse_arcaoptions_complexfeed_pillar_v1_0_h", "omi-data-packets/Nyse/ArcaOptions.ComplexFeed.Pillar.v1.0.h/OptionsQuoteMessage.pcap", "optionsquotemessage.json")

    def test_optionsstatusmessage(self):
        self.capture(NyseArcaoptionsComplexfeedPillarV10H, "nyse_arcaoptions_complexfeed_pillar_v1_0_h", "omi-data-packets/Nyse/ArcaOptions.ComplexFeed.Pillar.v1.0.h/OptionsStatusMessage.pcap", "optionsstatusmessage.json")

    def test_optionstrademessage(self):
        self.capture(NyseArcaoptionsComplexfeedPillarV10H, "nyse_arcaoptions_complexfeed_pillar_v1_0_h", "omi-data-packets/Nyse/ArcaOptions.ComplexFeed.Pillar.v1.0.h/OptionsTradeMessage.pcap", "optionstrademessage.json")

    def test_sourcetimereferencemessage(self):
        self.capture(NyseArcaoptionsComplexfeedPillarV10H, "nyse_arcaoptions_complexfeed_pillar_v1_0_h", "omi-data-packets/Nyse/ArcaOptions.ComplexFeed.Pillar.v1.0.h/SourceTimeReferenceMessage.pcap", "sourcetimereferencemessage.json")

    def test_symbolclearmessage(self):
        self.capture(NyseArcaoptionsComplexfeedPillarV10H, "nyse_arcaoptions_complexfeed_pillar_v1_0_h", "omi-data-packets/Nyse/ArcaOptions.ComplexFeed.Pillar.v1.0.h/SymbolClearMessage.pcap", "symbolclearmessage.json")


if __name__ == "__main__":
    unittest.main()
