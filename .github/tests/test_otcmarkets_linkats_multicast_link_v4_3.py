# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from otcmarkets_linkats_multicast_link_v4_3 import OtcmarketsLinkatsMulticastLinkV43


class OtcmarketsLinkatsMulticastLinkV43Tests(canonical.Tests):

    VALUES = ".github/tests/values/otcmarkets_linkats_multicast_link_v4_3"

    def test_endofspinmessage(self):
        self.capture(OtcmarketsLinkatsMulticastLinkV43, "otcmarkets_linkats_multicast_link_v4_3", "omi-data-packets/OtcMarkets/LinkAts.Multicast.Link.v4.3/EndOfSpinMessage.pcap", "endofspinmessage.json")

    def test_heartbeat(self):
        self.capture(OtcmarketsLinkatsMulticastLinkV43, "otcmarkets_linkats_multicast_link_v4_3", "omi-data-packets/OtcMarkets/LinkAts.Multicast.Link.v4.3/Heartbeat.pcap", "heartbeat.json")

    def test_marketclosemessage(self):
        self.capture(OtcmarketsLinkatsMulticastLinkV43, "otcmarkets_linkats_multicast_link_v4_3", "omi-data-packets/OtcMarkets/LinkAts.Multicast.Link.v4.3/MarketCloseMessage.pcap", "marketclosemessage.json")

    def test_marketopenmessage(self):
        self.capture(OtcmarketsLinkatsMulticastLinkV43, "otcmarkets_linkats_multicast_link_v4_3", "omi-data-packets/OtcMarkets/LinkAts.Multicast.Link.v4.3/MarketOpenMessage.pcap", "marketopenmessage.json")

    def test_quotemessage(self):
        self.capture(OtcmarketsLinkatsMulticastLinkV43, "otcmarkets_linkats_multicast_link_v4_3", "omi-data-packets/OtcMarkets/LinkAts.Multicast.Link.v4.3/QuoteMessage.pcap", "quotemessage.json")

    def test_quoteupdatemessage(self):
        self.capture(OtcmarketsLinkatsMulticastLinkV43, "otcmarkets_linkats_multicast_link_v4_3", "omi-data-packets/OtcMarkets/LinkAts.Multicast.Link.v4.3/QuoteUpdateMessage.pcap", "quoteupdatemessage.json")

    def test_securitymessage(self):
        self.capture(OtcmarketsLinkatsMulticastLinkV43, "otcmarkets_linkats_multicast_link_v4_3", "omi-data-packets/OtcMarkets/LinkAts.Multicast.Link.v4.3/SecurityMessage.pcap", "securitymessage.json")

    def test_startofspinmessage(self):
        self.capture(OtcmarketsLinkatsMulticastLinkV43, "otcmarkets_linkats_multicast_link_v4_3", "omi-data-packets/OtcMarkets/LinkAts.Multicast.Link.v4.3/StartOfSpinMessage.pcap", "startofspinmessage.json")


if __name__ == "__main__":
    unittest.main()
