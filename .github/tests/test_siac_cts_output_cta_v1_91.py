# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from siac_cts_output_cta_v1_91 import SiacCtsOutputCtaV191


class SiacCtsOutputCtaV191Tests(canonical.Tests):

    VALUES = ".github/tests/values/siac_cts_output_cta_v1_91"

    def test_indexmessage(self):
        self.capture(SiacCtsOutputCtaV191, "siac_cts_output_cta_v1_91", "omi-data-packets/Siac/Cts.Output.Cta.v1.91/IndexMessage.pcap", "indexmessage.json")

    def test_lineintegritymessage(self):
        self.capture(SiacCtsOutputCtaV191, "siac_cts_output_cta_v1_91", "omi-data-packets/Siac/Cts.Output.Cta.v1.91/LineIntegrityMessage.pcap", "lineintegritymessage.json")

    def test_longtrademessage(self):
        self.capture(SiacCtsOutputCtaV191, "siac_cts_output_cta_v1_91", "omi-data-packets/Siac/Cts.Output.Cta.v1.91/LongTradeMessage.pcap", "longtrademessage.json")

    def test_shorttrademessage(self):
        self.capture(SiacCtsOutputCtaV191, "siac_cts_output_cta_v1_91", "omi-data-packets/Siac/Cts.Output.Cta.v1.91/ShortTradeMessage.pcap", "shorttrademessage.json")

    def test_tradingstatusmessage(self):
        self.capture(SiacCtsOutputCtaV191, "siac_cts_output_cta_v1_91", "omi-data-packets/Siac/Cts.Output.Cta.v1.91/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
