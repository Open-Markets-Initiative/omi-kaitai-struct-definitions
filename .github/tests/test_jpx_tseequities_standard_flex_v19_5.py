# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from jpx_tseequities_standard_flex_v19_5 import JpxTseequitiesStandardFlexV195


class JpxTseequitiesStandardFlexV195Tests(unittest.TestCase):

    def test_controlmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/ControlMessage.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_marketordermessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/MarketOrderMessage.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_openhighlowandcurrentpricemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/OpenHighLowAndCurrentPriceMessage.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_overundermessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/OverUnderMessage.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quote10message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote10Message.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quote1message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote1Message.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quote2message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote2Message.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quote3message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote3Message.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quote4message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote4Message.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quote5message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote5Message.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quote6message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote6Message.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quote7message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote7Message.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quote8message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote8Message.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_quote9message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote9Message.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_statusinformationmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/StatusInformationMessage.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_tradingvolumemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/TradingVolumeMessage.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_turnovermessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/TurnoverMessage.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_updatenomessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/UpdateNoMessage.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_vwapmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/VwapMessage.pcap"):
            parsed = JpxTseequitiesStandardFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
