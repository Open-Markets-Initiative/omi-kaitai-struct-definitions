# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from siac_cqs_output_cta_v1_91 import SiacCqsOutputCtaV191


class SiacCqsOutputCtaV191Tests(canonical.Tests):

    VALUES = ".github/tests/values/siac_cqs_output_cta_v1_91"

    def test_longquotemessage(self):
        self.capture(SiacCqsOutputCtaV191, "siac_cqs_output_cta_v1_91", "omi-data-packets/Siac/Cqs.Output.Cta.v1.91/LongQuoteMessage.pcap", "longquotemessage.json")


if __name__ == "__main__":
    unittest.main()
