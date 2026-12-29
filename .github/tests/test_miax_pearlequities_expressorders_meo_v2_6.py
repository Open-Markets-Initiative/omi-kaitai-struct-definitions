# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from miax_pearlequities_expressorders_meo_v2_6 import MiaxPearlequitiesExpressordersMeoV26


class MiaxPearlequitiesExpressordersMeoV26Tests(canonical.Tests):

    VALUES = ".github/tests/values/miax_pearlequities_expressorders_meo_v2_6"

    def test_cancelorderrequest(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/CancelOrderRequest.pcap", "cancelorderrequest.json", (0, 2, "little", 2))

    def test_cancelorderresponse(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/CancelOrderResponse.pcap", "cancelorderresponse.json", (0, 2, "little", 2))

    def test_cancelreducesizeordernotification(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/CancelReduceSizeOrderNotification.pcap", "cancelreducesizeordernotification.json", (0, 2, "little", 2))

    def test_clientheartbeat(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/ClientHeartbeat.pcap", "clientheartbeat.json", (0, 2, "little", 2))

    def test_loginrequest(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/LoginRequest.pcap", "loginrequest.json", (0, 2, "little", 2))

    def test_loginresponse(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/LoginResponse.pcap", "loginresponse.json", (0, 2, "little", 2))

    def test_newordernotification(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/NewOrderNotification.pcap", "newordernotification.json", (0, 2, "little", 2))

    def test_neworderrequestmessage(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/NewOrderRequestMessage.pcap", "neworderrequestmessage.json", (0, 2, "little", 2))

    def test_orderpriceupdatenotification(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/OrderPriceUpdateNotification.pcap", "orderpriceupdatenotification.json", (0, 2, "little", 2))

    def test_serverheartbeat(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/ServerHeartbeat.pcap", "serverheartbeat.json", (0, 2, "little", 2))

    def test_symbolupdate(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/SymbolUpdate.pcap", "symbolupdate.json", (0, 2, "little", 2))

    def test_systemstatenotification(self):
        self.capture(MiaxPearlequitiesExpressordersMeoV26, "miax_pearlequities_expressorders_meo_v2_6", "omi-data-packets/Miax/PearlEquities.ExpressOrders.Meo.v2.6/SystemStateNotification.pcap", "systemstatenotification.json", (0, 2, "little", 2))


if __name__ == "__main__":
    unittest.main()
