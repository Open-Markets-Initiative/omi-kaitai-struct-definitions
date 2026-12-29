# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from siac_cts_output_cta_v2_9 import SiacCtsOutputCtaV29


class SiacCtsOutputCtaV29Tests(canonical.Tests):

    VALUES = ".github/tests/values/siac_cts_output_cta_v2_9"

    def test_lineintegritymessage(self):
        self.capture(SiacCtsOutputCtaV29, "siac_cts_output_cta_v2_9", "omi-data-packets/Siac/Cts.Output.Cta.v2.9/LineIntegrityMessage.pcap", "lineintegritymessage.json")

    def test_longtrademessage(self):
        self.capture(SiacCtsOutputCtaV29, "siac_cts_output_cta_v2_9", "omi-data-packets/Siac/Cts.Output.Cta.v2.9/LongTradeMessage.pcap", "longtrademessage.json")

    def test_tradingstatusmessage(self):
        self.capture(SiacCtsOutputCtaV29, "siac_cts_output_cta_v2_9", "omi-data-packets/Siac/Cts.Output.Cta.v2.9/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
