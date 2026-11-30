# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from nasdaq_utdf_output_utp_v3_0_c import NasdaqUtdfOutputUtpV30C


class NasdaqUtdfOutputUtpV30CTests(unittest.TestCase):

    def test_auctioncollarmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/AuctionCollarMessage.pcap"):
            parsed = NasdaqUtdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_crosssrotradingactionmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/CrossSroTradingActionMessage.pcap"):
            parsed = NasdaqUtdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_fractionalasoftrademessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalAsOfTradeMessage.pcap"):
            parsed = NasdaqUtdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_fractionaltradecancelerrormessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeCancelErrorMessage.pcap"):
            parsed = NasdaqUtdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_fractionaltradereportmessagelongformmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeReportMessageLongFormMessage.pcap"):
            parsed = NasdaqUtdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_fractionaltradereportmessageshortformmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeReportMessageShortFormMessage.pcap"):
            parsed = NasdaqUtdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_limituplimitdownpricebandmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/LimitUpLimitDownPriceBandMessage.pcap"):
            parsed = NasdaqUtdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_marketsessionopenmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/MarketSessionOpenMessage.pcap"):
            parsed = NasdaqUtdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_regshoshortsalepricetestrestrictedindicatormessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap"):
            parsed = NasdaqUtdfOutputUtpV30C.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
