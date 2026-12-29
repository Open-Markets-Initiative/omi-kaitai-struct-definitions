# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from siac_cts_output_cta_v2_10 import SiacCtsOutputCtaV210


class SiacCtsOutputCtaV210Tests(canonical.Tests):

    VALUES = ".github/tests/values/siac_cts_output_cta_v2_10"

    def test_tradecorrectionmessage(self):
        self.capture(SiacCtsOutputCtaV210, "siac_cts_output_cta_v2_10", "omi-data-packets/Siac/Cts.Output.Cta.v2.10/TradeCorrectionMessage.pcap", "tradecorrectionmessage.json")


if __name__ == "__main__":
    unittest.main()
