# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from jpx_osederivatives_geniuminet_itch_v5_0_6 import JpxOsederivativesGeniuminetItchV506


class JpxOsederivativesGeniuminetItchV506Tests(canonical.Tests):

    VALUES = ".github/tests/values/jpx_osederivatives_geniuminet_itch_v5_0_6"

    def test_addordernompid(self):
        self.capture(JpxOsederivativesGeniuminetItchV506, "jpx_osederivatives_geniuminet_itch_v5_0_6", "omi-data-packets/Jpx/OseDerivatives.GeniumInet.Itch.v5.0.6/AddOrderNoMpid.pcap", "addordernompid.json")

    def test_equilibriumpriceupdate(self):
        self.capture(JpxOsederivativesGeniuminetItchV506, "jpx_osederivatives_geniuminet_itch_v5_0_6", "omi-data-packets/Jpx/OseDerivatives.GeniumInet.Itch.v5.0.6/EquilibriumPriceUpdate.pcap", "equilibriumpriceupdate.json")

    def test_orderbookstatemessage(self):
        self.capture(JpxOsederivativesGeniuminetItchV506, "jpx_osederivatives_geniuminet_itch_v5_0_6", "omi-data-packets/Jpx/OseDerivatives.GeniumInet.Itch.v5.0.6/OrderBookStateMessage.pcap", "orderbookstatemessage.json")

    def test_orderdeletemessage(self):
        self.capture(JpxOsederivativesGeniuminetItchV506, "jpx_osederivatives_geniuminet_itch_v5_0_6", "omi-data-packets/Jpx/OseDerivatives.GeniumInet.Itch.v5.0.6/OrderDeleteMessage.pcap", "orderdeletemessage.json")

    def test_orderexecutedmessage(self):
        self.capture(JpxOsederivativesGeniuminetItchV506, "jpx_osederivatives_geniuminet_itch_v5_0_6", "omi-data-packets/Jpx/OseDerivatives.GeniumInet.Itch.v5.0.6/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_orderexecutedwithpricemessage(self):
        self.capture(JpxOsederivativesGeniuminetItchV506, "jpx_osederivatives_geniuminet_itch_v5_0_6", "omi-data-packets/Jpx/OseDerivatives.GeniumInet.Itch.v5.0.6/OrderExecutedWithPriceMessage.pcap", "orderexecutedwithpricemessage.json")

    def test_secondsmessage(self):
        self.capture(JpxOsederivativesGeniuminetItchV506, "jpx_osederivatives_geniuminet_itch_v5_0_6", "omi-data-packets/Jpx/OseDerivatives.GeniumInet.Itch.v5.0.6/SecondsMessage.pcap", "secondsmessage.json")


if __name__ == "__main__":
    unittest.main()
