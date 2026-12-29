# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_uqdf_output_utp_v1_5 import NasdaqUqdfOutputUtpV15


class NasdaqUqdfOutputUtpV15Tests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_uqdf_output_utp_v1_5"

    def test_limituplimitdownpricebandmessage(self):
        self.capture(NasdaqUqdfOutputUtpV15, "nasdaq_uqdf_output_utp_v1_5", "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v1.5/LimitUpLimitDownPriceBandMessage.pcap", "limituplimitdownpricebandmessage.json")

    def test_quotelongformmessage(self):
        self.capture(NasdaqUqdfOutputUtpV15, "nasdaq_uqdf_output_utp_v1_5", "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v1.5/QuoteLongFormMessage.pcap", "quotelongformmessage.json")

    def test_quoteshortformmessage(self):
        self.capture(NasdaqUqdfOutputUtpV15, "nasdaq_uqdf_output_utp_v1_5", "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v1.5/QuoteShortFormMessage.pcap", "quoteshortformmessage.json")


if __name__ == "__main__":
    unittest.main()
