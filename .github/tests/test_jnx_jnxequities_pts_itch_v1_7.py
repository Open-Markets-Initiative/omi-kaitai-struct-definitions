# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from jnx_jnxequities_pts_itch_v1_7_udp import JnxJnxequitiesPtsItchV17Udp


class JnxJnxequitiesPtsItchV17UdpTests(canonical.Tests):

    VALUES = ".github/tests/values/jnx_jnxequities_pts_itch_v1_7"

    def test_orderaddedwithoutattributesmessage(self):
        self.capture(JnxJnxequitiesPtsItchV17Udp, "jnx_jnxequities_pts_itch_v1_7_udp", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.7/OrderAddedWithoutAttributesMessage.pcap", "orderaddedwithoutattributesmessage.json")

    def test_orderdeletedmessage(self):
        self.capture(JnxJnxequitiesPtsItchV17Udp, "jnx_jnxequities_pts_itch_v1_7_udp", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.7/OrderDeletedMessage.pcap", "orderdeletedmessage.json")

    def test_orderexecutedmessage(self):
        self.capture(JnxJnxequitiesPtsItchV17Udp, "jnx_jnxequities_pts_itch_v1_7_udp", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.7/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_orderreplacedmessage(self):
        self.capture(JnxJnxequitiesPtsItchV17Udp, "jnx_jnxequities_pts_itch_v1_7_udp", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.7/OrderReplacedMessage.pcap", "orderreplacedmessage.json")

    def test_secondsmessage(self):
        self.capture(JnxJnxequitiesPtsItchV17Udp, "jnx_jnxequities_pts_itch_v1_7_udp", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.7/SecondsMessage.pcap", "secondsmessage.json")

    def test_shortsellingpricerestrictionstatemessage(self):
        self.capture(JnxJnxequitiesPtsItchV17Udp, "jnx_jnxequities_pts_itch_v1_7_udp", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.7/ShortSellingPriceRestrictionStateMessage.pcap", "shortsellingpricerestrictionstatemessage.json")

    def test_systemeventmessage(self):
        self.capture(JnxJnxequitiesPtsItchV17Udp, "jnx_jnxequities_pts_itch_v1_7_udp", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.7/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_tradingstatemessage(self):
        self.capture(JnxJnxequitiesPtsItchV17Udp, "jnx_jnxequities_pts_itch_v1_7_udp", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.7/TradingStateMessage.pcap", "tradingstatemessage.json")


if __name__ == "__main__":
    unittest.main()
