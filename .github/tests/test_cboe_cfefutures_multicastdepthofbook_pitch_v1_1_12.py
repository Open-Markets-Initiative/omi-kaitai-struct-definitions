# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12 import CboeCfefuturesMulticastdepthofbookPitchV1112


class CboeCfefuturesMulticastdepthofbookPitchV1112Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12"

    def test_futuresinstrumentdefinitionmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1112, "cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.1.12/FuturesInstrumentDefinitionMessage.pcap", "futuresinstrumentdefinitionmessage.json")


if __name__ == "__main__":
    unittest.main()
