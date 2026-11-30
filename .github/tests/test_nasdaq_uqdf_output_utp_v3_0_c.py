# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from nasdaq_uqdf_output_utp_v3_0_c import NasdaqUqdfOutputUtpV30C


class NasdaqUqdfOutputUtpV30CTests(unittest.TestCase):

    def test_combinedquotemessagelongformmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/CombinedQuoteMessageLongFormMessage.pcap"):
            parsed = NasdaqUqdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_combinedquotemessageshortformmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/CombinedQuoteMessageShortFormMessage.pcap"):
            parsed = NasdaqUqdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_limituplimitdownpricebandmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/LimitUpLimitDownPriceBandMessage.pcap"):
            parsed = NasdaqUqdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_marketsessionopenmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/MarketSessionOpenMessage.pcap"):
            parsed = NasdaqUqdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_oddlotquotemessageshortformmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/OddLotQuoteMessageShortFormMessage.pcap"):
            parsed = NasdaqUqdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_regshoshortsalepricetestrestrictedindicatormessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap"):
            parsed = NasdaqUqdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
