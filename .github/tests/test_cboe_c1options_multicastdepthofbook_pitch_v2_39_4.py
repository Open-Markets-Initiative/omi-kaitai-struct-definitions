# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_c1options_multicastdepthofbook_pitch_v2_39_4 import CboeC1optionsMulticastdepthofbookPitchV2394


class CboeC1optionsMulticastdepthofbookPitchV2394Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_c1options_multicastdepthofbook_pitch_v2_39_4"

    def test_addorderlongmessage(self):
        self.capture(CboeC1optionsMulticastdepthofbookPitchV2394, "cboe_c1options_multicastdepthofbook_pitch_v2_39_4", "omi-data-packets/Cboe/C1Options.MulticastDepthOfBook.Pitch.v2.39.4/AddOrderLongMessage.pcap", "addorderlongmessage.json")

    def test_deleteordermessage(self):
        self.capture(CboeC1optionsMulticastdepthofbookPitchV2394, "cboe_c1options_multicastdepthofbook_pitch_v2_39_4", "omi-data-packets/Cboe/C1Options.MulticastDepthOfBook.Pitch.v2.39.4/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_heartbeat(self):
        self.capture(CboeC1optionsMulticastdepthofbookPitchV2394, "cboe_c1options_multicastdepthofbook_pitch_v2_39_4", "omi-data-packets/Cboe/C1Options.MulticastDepthOfBook.Pitch.v2.39.4/Heartbeat.pcap", "heartbeat.json")

    def test_modifyorderlongmessage(self):
        self.capture(CboeC1optionsMulticastdepthofbookPitchV2394, "cboe_c1options_multicastdepthofbook_pitch_v2_39_4", "omi-data-packets/Cboe/C1Options.MulticastDepthOfBook.Pitch.v2.39.4/ModifyOrderLongMessage.pcap", "modifyorderlongmessage.json")


if __name__ == "__main__":
    unittest.main()
