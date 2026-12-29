# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_nsmequities_qbbo_itch_v2_1 import NasdaqNsmequitiesQbboItchV21


class NasdaqNsmequitiesQbboItchV21Tests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_nsmequities_qbbo_itch_v2_1"

    def test_bboquotationmessage(self):
        self.capture(NasdaqNsmequitiesQbboItchV21, "nasdaq_nsmequities_qbbo_itch_v2_1", "omi-data-packets/Nasdaq/NsmEquities.Qbbo.Itch.v2.1/BboQuotationMessage.pcap", "bboquotationmessage.json")

    def test_regshorestrictionmessage(self):
        self.capture(NasdaqNsmequitiesQbboItchV21, "nasdaq_nsmequities_qbbo_itch_v2_1", "omi-data-packets/Nasdaq/NsmEquities.Qbbo.Itch.v2.1/RegShoRestrictionMessage.pcap", "regshorestrictionmessage.json")

    def test_stocktradingactionmessage(self):
        self.capture(NasdaqNsmequitiesQbboItchV21, "nasdaq_nsmequities_qbbo_itch_v2_1", "omi-data-packets/Nasdaq/NsmEquities.Qbbo.Itch.v2.1/StockTradingActionMessage.pcap", "stocktradingactionmessage.json")

    def test_systemeventmessage(self):
        self.capture(NasdaqNsmequitiesQbboItchV21, "nasdaq_nsmequities_qbbo_itch_v2_1", "omi-data-packets/Nasdaq/NsmEquities.Qbbo.Itch.v2.1/SystemEventMessage.pcap", "systemeventmessage.json")


if __name__ == "__main__":
    unittest.main()
