# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_uqdf_output_utp_v3_0_c import NasdaqUqdfOutputUtpV30C


class NasdaqUqdfOutputUtpV30CTests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_uqdf_output_utp_v3_0_c"

    def test_combinedquotemessagelongformmessage(self):
        self.capture(NasdaqUqdfOutputUtpV30C, "nasdaq_uqdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/CombinedQuoteMessageLongFormMessage.pcap", "combinedquotemessagelongformmessage.json")

    def test_combinedquotemessageshortformmessage(self):
        self.capture(NasdaqUqdfOutputUtpV30C, "nasdaq_uqdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/CombinedQuoteMessageShortFormMessage.pcap", "combinedquotemessageshortformmessage.json")

    def test_limituplimitdownpricebandmessage(self):
        self.capture(NasdaqUqdfOutputUtpV30C, "nasdaq_uqdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/LimitUpLimitDownPriceBandMessage.pcap", "limituplimitdownpricebandmessage.json")

    def test_marketsessionopenmessage(self):
        self.capture(NasdaqUqdfOutputUtpV30C, "nasdaq_uqdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/MarketSessionOpenMessage.pcap", "marketsessionopenmessage.json")

    def test_oddlotquotemessageshortformmessage(self):
        self.capture(NasdaqUqdfOutputUtpV30C, "nasdaq_uqdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/OddLotQuoteMessageShortFormMessage.pcap", "oddlotquotemessageshortformmessage.json")

    def test_regshoshortsalepricetestrestrictedindicatormessage(self):
        self.capture(NasdaqUqdfOutputUtpV30C, "nasdaq_uqdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap", "regshoshortsalepricetestrestrictedindicatormessage.json")


if __name__ == "__main__":
    unittest.main()
