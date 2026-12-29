# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from jnx_jnxequities_pts_ouch_v1_11_client import JnxJnxequitiesPtsOuchV111Client
from jnx_jnxequities_pts_ouch_v1_11_server import JnxJnxequitiesPtsOuchV111Server


class JnxJnxequitiesPtsOuchV111ServerTests(canonical.Tests):

    VALUES = ".github/tests/values/jnx_jnxequities_pts_ouch_v1_11"

    def test_cancelordermessage(self):
        self.capture(JnxJnxequitiesPtsOuchV111Client, "jnx_jnxequities_pts_ouch_v1_11_client", "omi-data-packets/Jnx/JnxEquities.Pts.Ouch.v1.11/CancelOrderMessage.pcap", "cancelordermessage.json", (0, 2, "big", 2))

    def test_enterordermessage(self):
        self.capture(JnxJnxequitiesPtsOuchV111Client, "jnx_jnxequities_pts_ouch_v1_11_client", "omi-data-packets/Jnx/JnxEquities.Pts.Ouch.v1.11/EnterOrderMessage.pcap", "enterordermessage.json", (0, 2, "big", 2))

    def test_loginacceptedpacket(self):
        self.capture(JnxJnxequitiesPtsOuchV111Server, "jnx_jnxequities_pts_ouch_v1_11_server", "omi-data-packets/Jnx/JnxEquities.Pts.Ouch.v1.11/LoginAcceptedPacket.pcap", "loginacceptedpacket.json", (0, 2, "big", 2))

    def test_loginrequestpacket(self):
        self.capture(JnxJnxequitiesPtsOuchV111Client, "jnx_jnxequities_pts_ouch_v1_11_client", "omi-data-packets/Jnx/JnxEquities.Pts.Ouch.v1.11/LoginRequestPacket.pcap", "loginrequestpacket.json", (0, 2, "big", 2))

    def test_orderacceptedmessage(self):
        self.capture(JnxJnxequitiesPtsOuchV111Server, "jnx_jnxequities_pts_ouch_v1_11_server", "omi-data-packets/Jnx/JnxEquities.Pts.Ouch.v1.11/OrderAcceptedMessage.pcap", "orderacceptedmessage.json", (0, 2, "big", 2))

    def test_ordercanceledmessage(self):
        self.capture(JnxJnxequitiesPtsOuchV111Server, "jnx_jnxequities_pts_ouch_v1_11_server", "omi-data-packets/Jnx/JnxEquities.Pts.Ouch.v1.11/OrderCanceledMessage.pcap", "ordercanceledmessage.json", (0, 2, "big", 2))

    def test_orderexecutedmessage(self):
        self.capture(JnxJnxequitiesPtsOuchV111Server, "jnx_jnxequities_pts_ouch_v1_11_server", "omi-data-packets/Jnx/JnxEquities.Pts.Ouch.v1.11/OrderExecutedMessage.pcap", "orderexecutedmessage.json", (0, 2, "big", 2))

    def test_orderrejectedmessage(self):
        self.capture(JnxJnxequitiesPtsOuchV111Server, "jnx_jnxequities_pts_ouch_v1_11_server", "omi-data-packets/Jnx/JnxEquities.Pts.Ouch.v1.11/OrderRejectedMessage.pcap", "orderrejectedmessage.json", (0, 2, "big", 2))

    def test_replaceordermessage(self):
        self.capture(JnxJnxequitiesPtsOuchV111Client, "jnx_jnxequities_pts_ouch_v1_11_client", "omi-data-packets/Jnx/JnxEquities.Pts.Ouch.v1.11/ReplaceOrderMessage.pcap", "replaceordermessage.json", (0, 2, "big", 2))


if __name__ == "__main__":
    unittest.main()
