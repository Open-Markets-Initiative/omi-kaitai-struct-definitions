# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29 import CboeBzxequitiesMulticastdepthofbookPitchV24129


class CboeBzxequitiesMulticastdepthofbookPitchV24129Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29"

    def test_addorderexpandedmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/AddOrderExpandedMessage.pcap", "addorderexpandedmessage.json")

    def test_addorderlongmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/AddOrderLongMessage.pcap", "addorderlongmessage.json")

    def test_addordershortmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/AddOrderShortMessage.pcap", "addordershortmessage.json")

    def test_auctionsummarymessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/AuctionSummaryMessage.pcap", "auctionsummarymessage.json")

    def test_auctionupdatemessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/AuctionUpdateMessage.pcap", "auctionupdatemessage.json")

    def test_deleteordermessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_modifyorderlongmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/ModifyOrderLongMessage.pcap", "modifyorderlongmessage.json")

    def test_modifyordershortmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/ModifyOrderShortMessage.pcap", "modifyordershortmessage.json")

    def test_orderexecutedatpricesizemessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/OrderExecutedAtPriceSizeMessage.pcap", "orderexecutedatpricesizemessage.json")

    def test_orderexecutedmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_reducesizelongmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/ReduceSizeLongMessage.pcap", "reducesizelongmessage.json")

    def test_reducesizeshortmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/ReduceSizeShortMessage.pcap", "reducesizeshortmessage.json")

    def test_timemessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/TimeMessage.pcap", "timemessage.json")

    def test_tradelongmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/TradeLongMessage.pcap", "tradelongmessage.json")

    def test_tradeshortmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/TradeShortMessage.pcap", "tradeshortmessage.json")

    def test_tradingstatusmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookPitchV24129, "cboe_bzxequities_multicastdepthofbook_pitch_v2_41_29", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Pitch.v2.41.29/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
