# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from siac_cts_output_cta_v2_11_b import SiacCtsOutputCtaV211B


class SiacCtsOutputCtaV211BTests(canonical.Tests):

    VALUES = ".github/tests/values/siac_cts_output_cta_v2_11_b"

    def test_consolidatedstartofdaysummarymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/ConsolidatedStartOfDaySummaryMessage.pcap", "consolidatedstartofdaysummarymessage.json")

    def test_endofdaymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/EndOfDayMessage.pcap", "endofdaymessage.json")

    def test_endofendofdaysummarymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/EndOfEndOfDaySummaryMessage.pcap", "endofendofdaysummarymessage.json")

    def test_endofstartofdaysummarymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/EndOfStartOfDaySummaryMessage.pcap", "endofstartofdaysummarymessage.json")

    def test_fractionalapproximateadjustedvolumemarketcentermessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/FractionalApproximateAdjustedVolumeMarketCenterMessage.pcap", "fractionalapproximateadjustedvolumemarketcentermessage.json")

    def test_fractionalconsolidatedendofdaysummarymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/FractionalConsolidatedEndOfDaySummaryMessage.pcap", "fractionalconsolidatedendofdaysummarymessage.json")

    def test_fractionallongtrademessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/FractionalLongTradeMessage.pcap", "fractionallongtrademessage.json")

    def test_fractionalparticipantendofdaysummarymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/FractionalParticipantEndOfDaySummaryMessage.pcap", "fractionalparticipantendofdaysummarymessage.json")

    def test_fractionalpriordaytradecancelerrormessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/FractionalPriorDayTradeCancelErrorMessage.pcap", "fractionalpriordaytradecancelerrormessage.json")

    def test_fractionalpriordaytrademessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/FractionalPriorDayTradeMessage.pcap", "fractionalpriordaytrademessage.json")

    def test_fractionaltradecancelerrormessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/FractionalTradeCancelErrorMessage.pcap", "fractionaltradecancelerrormessage.json")

    def test_lineintegritymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/LineIntegrityMessage.pcap", "lineintegritymessage.json")

    def test_marketwidecircuitbreakerdeclinelevelstatusmessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/MarketWideCircuitBreakerDeclineLevelStatusMessage.pcap", "marketwidecircuitbreakerdeclinelevelstatusmessage.json")

    def test_participantstartofdaysummarymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/ParticipantStartOfDaySummaryMessage.pcap", "participantstartofdaysummarymessage.json")

    def test_startofdaymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/StartOfDayMessage.pcap", "startofdaymessage.json")

    def test_startofendofdaysummarymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/StartOfEndOfDaySummaryMessage.pcap", "startofendofdaysummarymessage.json")

    def test_startofstartofdaysummarymessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/StartOfStartOfDaySummaryMessage.pcap", "startofstartofdaysummarymessage.json")

    def test_symbolreferencedatamessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/SymbolReferenceDataMessage.pcap", "symbolreferencedatamessage.json")

    def test_tradingstatusmessage(self):
        self.capture(SiacCtsOutputCtaV211B, "siac_cts_output_cta_v2_11_b", "omi-data-packets/Siac/Cts.Output.Cta.v2.11.b/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
