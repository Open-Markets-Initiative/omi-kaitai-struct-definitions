# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from siac_cqs_output_cta_v2_11_b import SiacCqsOutputCtaV211B


class SiacCqsOutputCtaV211BTests(canonical.Tests):

    VALUES = ".github/tests/values/siac_cqs_output_cta_v2_11_b"

    def test_auctionstatusmessage(self):
        self.capture(SiacCqsOutputCtaV211B, "siac_cqs_output_cta_v2_11_b", "omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/AuctionStatusMessage.pcap", "auctionstatusmessage.json")

    def test_lineintegritymessage(self):
        self.capture(SiacCqsOutputCtaV211B, "siac_cqs_output_cta_v2_11_b", "omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/LineIntegrityMessage.pcap", "lineintegritymessage.json")

    def test_oddlotlongquotemessage(self):
        self.capture(SiacCqsOutputCtaV211B, "siac_cqs_output_cta_v2_11_b", "omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/OddLotLongQuoteMessage.pcap", "oddlotlongquotemessage.json")

    def test_oddlotshortquotemessage(self):
        self.capture(SiacCqsOutputCtaV211B, "siac_cqs_output_cta_v2_11_b", "omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/OddLotShortQuoteMessage.pcap", "oddlotshortquotemessage.json")

    def test_roundlotlongquotemessage(self):
        self.capture(SiacCqsOutputCtaV211B, "siac_cqs_output_cta_v2_11_b", "omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/RoundLotLongQuoteMessage.pcap", "roundlotlongquotemessage.json")


if __name__ == "__main__":
    unittest.main()
