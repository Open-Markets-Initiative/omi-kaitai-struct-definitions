# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4 import CboeBzxequitiesMulticastdepthofbookPitchV2204


class CboeBzxequitiesMulticastdepthofbookPitchV2204Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4"

    def test_addorderlongmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV2204, "cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.20.4/AddOrderLongMessage.pcap", "addorderlongmessage.json")

    def test_addordershortmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV2204, "cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.20.4/AddOrderShortMessage.pcap", "addordershortmessage.json")

    def test_deleteordermessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV2204, "cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.20.4/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_modifyorderlongmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV2204, "cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.20.4/ModifyOrderLongMessage.pcap", "modifyorderlongmessage.json")

    def test_modifyordershortmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV2204, "cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.20.4/ModifyOrderShortMessage.pcap", "modifyordershortmessage.json")

    def test_orderexecutedmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV2204, "cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.20.4/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_reducesizeshortmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV2204, "cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.20.4/ReduceSizeShortMessage.pcap", "reducesizeshortmessage.json")

    def test_timemessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV2204, "cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.20.4/TimeMessage.pcap", "timemessage.json")

    def test_tradelongmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV2204, "cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.20.4/TradeLongMessage.pcap", "tradelongmessage.json")

    def test_tradeshortmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV2204, "cboe_bzxequities_multicastdepthofbook_pitch_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.20.4/TradeShortMessage.pcap", "tradeshortmessage.json")


if __name__ == "__main__":
    unittest.main()
