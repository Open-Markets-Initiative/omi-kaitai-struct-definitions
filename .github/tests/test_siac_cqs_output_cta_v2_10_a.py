# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from siac_cqs_output_cta_v2_10_a import SiacCqsOutputCtaV210A


class SiacCqsOutputCtaV210ATests(canonical.Tests):

    VALUES = ".github/tests/values/siac_cqs_output_cta_v2_10_a"

    def test_endofdaymessage(self):
        self.capture(SiacCqsOutputCtaV210A, "siac_cqs_output_cta_v2_10_a", "omi-data-packets/Siac/Cqs.Output.Cta.v2.10.a/EndOfDayMessage.pcap", "endofdaymessage.json")

    def test_finraclosemessage(self):
        self.capture(SiacCqsOutputCtaV210A, "siac_cqs_output_cta_v2_10_a", "omi-data-packets/Siac/Cqs.Output.Cta.v2.10.a/FinraCloseMessage.pcap", "finraclosemessage.json")

    def test_finraopenmessage(self):
        self.capture(SiacCqsOutputCtaV210A, "siac_cqs_output_cta_v2_10_a", "omi-data-packets/Siac/Cqs.Output.Cta.v2.10.a/FinraOpenMessage.pcap", "finraopenmessage.json")

    def test_lineintegritymessage(self):
        self.capture(SiacCqsOutputCtaV210A, "siac_cqs_output_cta_v2_10_a", "omi-data-packets/Siac/Cqs.Output.Cta.v2.10.a/LineIntegrityMessage.pcap", "lineintegritymessage.json")

    def test_longquotemessage(self):
        self.capture(SiacCqsOutputCtaV210A, "siac_cqs_output_cta_v2_10_a", "omi-data-packets/Siac/Cqs.Output.Cta.v2.10.a/LongQuoteMessage.pcap", "longquotemessage.json")

    def test_marketwidecircuitbreakerdeclinelevelstatusmessage(self):
        self.capture(SiacCqsOutputCtaV210A, "siac_cqs_output_cta_v2_10_a", "omi-data-packets/Siac/Cqs.Output.Cta.v2.10.a/MarketWideCircuitBreakerDeclineLevelStatusMessage.pcap", "marketwidecircuitbreakerdeclinelevelstatusmessage.json")

    def test_startofdaymessage(self):
        self.capture(SiacCqsOutputCtaV210A, "siac_cqs_output_cta_v2_10_a", "omi-data-packets/Siac/Cqs.Output.Cta.v2.10.a/StartOfDayMessage.pcap", "startofdaymessage.json")

    def test_symbolreferencedatamessage(self):
        self.capture(SiacCqsOutputCtaV210A, "siac_cqs_output_cta_v2_10_a", "omi-data-packets/Siac/Cqs.Output.Cta.v2.10.a/SymbolReferenceDataMessage.pcap", "symbolreferencedatamessage.json")


if __name__ == "__main__":
    unittest.main()
