# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from jnx_jnxequities_pts_itch_v1_6 import JnxJnxequitiesPtsItchV16


class JnxJnxequitiesPtsItchV16Tests(canonical.Tests):

    VALUES = ".github/tests/values/jnx_jnxequities_pts_itch_v1_6"

    def test_orderdeletedmessage(self):
        self.capture(JnxJnxequitiesPtsItchV16, "jnx_jnxequities_pts_itch_v1_6", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.6/OrderDeletedMessage.pcap", "orderdeletedmessage.json")

    def test_orderexecutedmessage(self):
        self.capture(JnxJnxequitiesPtsItchV16, "jnx_jnxequities_pts_itch_v1_6", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.6/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_orderreplacedmessage(self):
        self.capture(JnxJnxequitiesPtsItchV16, "jnx_jnxequities_pts_itch_v1_6", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.6/OrderReplacedMessage.pcap", "orderreplacedmessage.json")

    def test_secondsmessage(self):
        self.capture(JnxJnxequitiesPtsItchV16, "jnx_jnxequities_pts_itch_v1_6", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.6/SecondsMessage.pcap", "secondsmessage.json")

    def test_shortsellingpricerestrictionstatemessage(self):
        self.capture(JnxJnxequitiesPtsItchV16, "jnx_jnxequities_pts_itch_v1_6", "omi-data-packets/Jnx/JnxEquities.Pts.Itch.v1.6/ShortSellingPriceRestrictionStateMessage.pcap", "shortsellingpricerestrictionstatemessage.json")


if __name__ == "__main__":
    unittest.main()
