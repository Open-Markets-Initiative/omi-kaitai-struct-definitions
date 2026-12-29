# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from jpx_tseequities_standard_flex_v19_5 import JpxTseequitiesStandardFlexV195


class JpxTseequitiesStandardFlexV195Tests(canonical.Tests):

    VALUES = ".github/tests/values/jpx_tseequities_standard_flex_v19_5"

    def test_controlmessage(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/ControlMessage.pcap", "controlmessage.json")

    def test_marketordermessage(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/MarketOrderMessage.pcap", "marketordermessage.json")

    def test_openhighlowandcurrentpricemessage(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/OpenHighLowAndCurrentPriceMessage.pcap", "openhighlowandcurrentpricemessage.json")

    def test_overundermessage(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/OverUnderMessage.pcap", "overundermessage.json")

    def test_quote10message(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote10Message.pcap", "quote10message.json")

    def test_quote1message(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote1Message.pcap", "quote1message.json")

    def test_quote2message(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote2Message.pcap", "quote2message.json")

    def test_quote3message(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote3Message.pcap", "quote3message.json")

    def test_quote4message(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote4Message.pcap", "quote4message.json")

    def test_quote5message(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote5Message.pcap", "quote5message.json")

    def test_quote6message(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote6Message.pcap", "quote6message.json")

    def test_quote7message(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote7Message.pcap", "quote7message.json")

    def test_quote8message(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote8Message.pcap", "quote8message.json")

    def test_quote9message(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote9Message.pcap", "quote9message.json")

    def test_statusinformationmessage(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/StatusInformationMessage.pcap", "statusinformationmessage.json")

    def test_tradingvolumemessage(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/TradingVolumeMessage.pcap", "tradingvolumemessage.json")

    def test_turnovermessage(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/TurnoverMessage.pcap", "turnovermessage.json")

    def test_updatenomessage(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/UpdateNoMessage.pcap", "updatenomessage.json")

    def test_vwapmessage(self):
        self.capture(JpxTseequitiesStandardFlexV195, "jpx_tseequities_standard_flex_v19_5", "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/VwapMessage.pcap", "vwapmessage.json")


if __name__ == "__main__":
    unittest.main()
