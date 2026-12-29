# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_nsmequities_nlsplus_itch_v3_0 import NasdaqNsmequitiesNlsplusItchV30


class NasdaqNsmequitiesNlsplusItchV30Tests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_nsmequities_nlsplus_itch_v3_0"

    def test_longformtradereportmessage(self):
        self.capture(NasdaqNsmequitiesNlsplusItchV30, "nasdaq_nsmequities_nlsplus_itch_v3_0", "omi-data-packets/Nasdaq/NsmEquities.NlsPlus.Itch.v3.0/LongFormTradeReportMessage.pcap", "longformtradereportmessage.json")

    def test_regshoshortsalepricetestrestrictedindicatormessage(self):
        self.capture(NasdaqNsmequitiesNlsplusItchV30, "nasdaq_nsmequities_nlsplus_itch_v3_0", "omi-data-packets/Nasdaq/NsmEquities.NlsPlus.Itch.v3.0/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap", "regshoshortsalepricetestrestrictedindicatormessage.json")

    def test_stocktradingactionmessage(self):
        self.capture(NasdaqNsmequitiesNlsplusItchV30, "nasdaq_nsmequities_nlsplus_itch_v3_0", "omi-data-packets/Nasdaq/NsmEquities.NlsPlus.Itch.v3.0/StockTradingActionMessage.pcap", "stocktradingactionmessage.json")

    def test_systemeventmessage(self):
        self.capture(NasdaqNsmequitiesNlsplusItchV30, "nasdaq_nsmequities_nlsplus_itch_v3_0", "omi-data-packets/Nasdaq/NsmEquities.NlsPlus.Itch.v3.0/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_tradereportmessage(self):
        self.capture(NasdaqNsmequitiesNlsplusItchV30, "nasdaq_nsmequities_nlsplus_itch_v3_0", "omi-data-packets/Nasdaq/NsmEquities.NlsPlus.Itch.v3.0/TradeReportMessage.pcap", "tradereportmessage.json")


if __name__ == "__main__":
    unittest.main()
