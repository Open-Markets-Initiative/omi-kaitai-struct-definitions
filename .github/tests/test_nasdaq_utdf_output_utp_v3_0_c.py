# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_utdf_output_utp_v3_0_c import NasdaqUtdfOutputUtpV30C


class NasdaqUtdfOutputUtpV30CTests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_utdf_output_utp_v3_0_c"

    def test_auctioncollarmessage(self):
        self.capture(NasdaqUtdfOutputUtpV30C, "nasdaq_utdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/AuctionCollarMessage.pcap", "auctioncollarmessage.json")

    def test_crosssrotradingactionmessage(self):
        self.capture(NasdaqUtdfOutputUtpV30C, "nasdaq_utdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/CrossSroTradingActionMessage.pcap", "crosssrotradingactionmessage.json")

    def test_fractionalasoftrademessage(self):
        self.capture(NasdaqUtdfOutputUtpV30C, "nasdaq_utdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalAsOfTradeMessage.pcap", "fractionalasoftrademessage.json")

    def test_fractionaltradecancelerrormessage(self):
        self.capture(NasdaqUtdfOutputUtpV30C, "nasdaq_utdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeCancelErrorMessage.pcap", "fractionaltradecancelerrormessage.json")

    def test_fractionaltradereportmessagelongformmessage(self):
        self.capture(NasdaqUtdfOutputUtpV30C, "nasdaq_utdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeReportMessageLongFormMessage.pcap", "fractionaltradereportmessagelongformmessage.json")

    def test_fractionaltradereportmessageshortformmessage(self):
        self.capture(NasdaqUtdfOutputUtpV30C, "nasdaq_utdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeReportMessageShortFormMessage.pcap", "fractionaltradereportmessageshortformmessage.json")

    def test_limituplimitdownpricebandmessage(self):
        self.capture(NasdaqUtdfOutputUtpV30C, "nasdaq_utdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/LimitUpLimitDownPriceBandMessage.pcap", "limituplimitdownpricebandmessage.json")

    def test_marketsessionopenmessage(self):
        self.capture(NasdaqUtdfOutputUtpV30C, "nasdaq_utdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/MarketSessionOpenMessage.pcap", "marketsessionopenmessage.json")

    def test_regshoshortsalepricetestrestrictedindicatormessage(self):
        self.capture(NasdaqUtdfOutputUtpV30C, "nasdaq_utdf_output_utp_v3_0_c", "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap", "regshoshortsalepricetestrestrictedindicatormessage.json")


if __name__ == "__main__":
    unittest.main()
