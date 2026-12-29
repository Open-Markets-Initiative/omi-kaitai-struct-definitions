# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_nsmequities_orders_ouch_v5_0_client import NasdaqNsmequitiesOrdersOuchV50Client
from nasdaq_nsmequities_orders_ouch_v5_0_server import NasdaqNsmequitiesOrdersOuchV50Server


class NasdaqNsmequitiesOrdersOuchV50ServerTests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_nsmequities_orders_ouch_v5_0"

    def test_canceledmessage(self):
        self.capture(NasdaqNsmequitiesOrdersOuchV50Server, "nasdaq_nsmequities_orders_ouch_v5_0_server", "omi-data-packets/Nasdaq/NsmEquities.Orders.Ouch.v5.0/CanceledMessage.pcap", "canceledmessage.json", (0, 2, "big", 2))

    def test_cancelordermessage(self):
        self.capture(NasdaqNsmequitiesOrdersOuchV50Client, "nasdaq_nsmequities_orders_ouch_v5_0_client", "omi-data-packets/Nasdaq/NsmEquities.Orders.Ouch.v5.0/CancelOrderMessage.pcap", "cancelordermessage.json", (0, 2, "big", 2))

    def test_clientheartbeat(self):
        self.capture(NasdaqNsmequitiesOrdersOuchV50Client, "nasdaq_nsmequities_orders_ouch_v5_0_client", "omi-data-packets/Nasdaq/NsmEquities.Orders.Ouch.v5.0/ClientHeartbeat.pcap", "clientheartbeat.json", (0, 2, "big", 2))

    def test_enterordermessage(self):
        self.capture(NasdaqNsmequitiesOrdersOuchV50Client, "nasdaq_nsmequities_orders_ouch_v5_0_client", "omi-data-packets/Nasdaq/NsmEquities.Orders.Ouch.v5.0/EnterOrderMessage.pcap", "enterordermessage.json", (0, 2, "big", 2))

    def test_orderacceptedmessage(self):
        self.capture(NasdaqNsmequitiesOrdersOuchV50Server, "nasdaq_nsmequities_orders_ouch_v5_0_server", "omi-data-packets/Nasdaq/NsmEquities.Orders.Ouch.v5.0/OrderAcceptedMessage.pcap", "orderacceptedmessage.json", (0, 2, "big", 2))

    def test_serverheartbeat(self):
        self.capture(NasdaqNsmequitiesOrdersOuchV50Server, "nasdaq_nsmequities_orders_ouch_v5_0_server", "omi-data-packets/Nasdaq/NsmEquities.Orders.Ouch.v5.0/ServerHeartbeat.pcap", "serverheartbeat.json", (0, 2, "big", 2))


if __name__ == "__main__":
    unittest.main()
