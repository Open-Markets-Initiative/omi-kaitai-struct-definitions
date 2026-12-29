# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from jnx_jnxequities_pts_glimpse_v1_3_client import JnxJnxequitiesPtsGlimpseV13Client
from jnx_jnxequities_pts_glimpse_v1_3_server import JnxJnxequitiesPtsGlimpseV13Server


class JnxJnxequitiesPtsGlimpseV13ServerTests(canonical.Tests):

    VALUES = ".github/tests/values/jnx_jnxequities_pts_glimpse_v1_3"

    def test_loginacceptedpacket(self):
        self.capture(JnxJnxequitiesPtsGlimpseV13Server, "jnx_jnxequities_pts_glimpse_v1_3_server", "omi-data-packets/Jnx/JnxEquities.Pts.Glimpse.v1.3/LoginAcceptedPacket.pcap", "loginacceptedpacket.json", (0, 2, "big", 2))

    def test_loginrequestpacket(self):
        self.capture(JnxJnxequitiesPtsGlimpseV13Client, "jnx_jnxequities_pts_glimpse_v1_3_client", "omi-data-packets/Jnx/JnxEquities.Pts.Glimpse.v1.3/LoginRequestPacket.pcap", "loginrequestpacket.json", (0, 2, "big", 2))

    def test_orderbookdirectorymessage(self):
        self.capture(JnxJnxequitiesPtsGlimpseV13Server, "jnx_jnxequities_pts_glimpse_v1_3_server", "omi-data-packets/Jnx/JnxEquities.Pts.Glimpse.v1.3/OrderbookDirectoryMessage.pcap", "orderbookdirectorymessage.json", (0, 2, "big", 2))

    def test_priceticksizemessage(self):
        self.capture(JnxJnxequitiesPtsGlimpseV13Server, "jnx_jnxequities_pts_glimpse_v1_3_server", "omi-data-packets/Jnx/JnxEquities.Pts.Glimpse.v1.3/PriceTickSizeMessage.pcap", "priceticksizemessage.json", (0, 2, "big", 2))

    def test_secondsmessage(self):
        self.capture(JnxJnxequitiesPtsGlimpseV13Server, "jnx_jnxequities_pts_glimpse_v1_3_server", "omi-data-packets/Jnx/JnxEquities.Pts.Glimpse.v1.3/SecondsMessage.pcap", "secondsmessage.json", (0, 2, "big", 2))

    def test_systemeventmessage(self):
        self.capture(JnxJnxequitiesPtsGlimpseV13Server, "jnx_jnxequities_pts_glimpse_v1_3_server", "omi-data-packets/Jnx/JnxEquities.Pts.Glimpse.v1.3/SystemEventMessage.pcap", "systemeventmessage.json", (0, 2, "big", 2))


if __name__ == "__main__":
    unittest.main()
