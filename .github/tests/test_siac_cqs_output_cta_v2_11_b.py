# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from siac_cqs_output_cta_v2_11_b import SiacCqsOutputCtaV211B


class SiacCqsOutputCtaV211BTests(unittest.TestCase):

    def test_auctionstatusmessage(self):
        for payload in payloads.of("omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/AuctionStatusMessage.pcap"):
            parsed = SiacCqsOutputCtaV211B.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_lineintegritymessage(self):
        for payload in payloads.of("omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/LineIntegrityMessage.pcap"):
            parsed = SiacCqsOutputCtaV211B.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_oddlotlongquotemessage(self):
        for payload in payloads.of("omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/OddLotLongQuoteMessage.pcap"):
            parsed = SiacCqsOutputCtaV211B.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_oddlotshortquotemessage(self):
        for payload in payloads.of("omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/OddLotShortQuoteMessage.pcap"):
            parsed = SiacCqsOutputCtaV211B.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_roundlotlongquotemessage(self):
        for payload in payloads.of("omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/RoundLotLongQuoteMessage.pcap"):
            parsed = SiacCqsOutputCtaV211B.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
