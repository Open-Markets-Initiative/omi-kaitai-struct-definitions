# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from hkex_hkexderivatives_fulltick_omd_v1_49 import HkexHkexderivativesFulltickOmdV149


class HkexHkexderivativesFulltickOmdV149Tests(canonical.Tests):

    VALUES = ".github/tests/values/hkex_hkexderivatives_fulltick_omd_v1_49"

    def test_addordermessage(self):
        self.capture(HkexHkexderivativesFulltickOmdV149, "hkex_hkexderivatives_fulltick_omd_v1_49", "omi-data-packets/Hkex/HkexDerivatives.FullTick.Omd.v1.49/AddOrderMessage.pcap", "addordermessage.json")

    def test_calculatedopeningpricemessage(self):
        self.capture(HkexHkexderivativesFulltickOmdV149, "hkex_hkexderivatives_fulltick_omd_v1_49", "omi-data-packets/Hkex/HkexDerivatives.FullTick.Omd.v1.49/CalculatedOpeningPriceMessage.pcap", "calculatedopeningpricemessage.json")

    def test_combinationdefinitionmessage(self):
        self.capture(HkexHkexderivativesFulltickOmdV149, "hkex_hkexderivatives_fulltick_omd_v1_49", "omi-data-packets/Hkex/HkexDerivatives.FullTick.Omd.v1.49/CombinationDefinitionMessage.pcap", "combinationdefinitionmessage.json")

    def test_deleteordermessage(self):
        self.capture(HkexHkexderivativesFulltickOmdV149, "hkex_hkexderivatives_fulltick_omd_v1_49", "omi-data-packets/Hkex/HkexDerivatives.FullTick.Omd.v1.49/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_marketstatusmessage(self):
        self.capture(HkexHkexderivativesFulltickOmdV149, "hkex_hkexderivatives_fulltick_omd_v1_49", "omi-data-packets/Hkex/HkexDerivatives.FullTick.Omd.v1.49/MarketStatusMessage.pcap", "marketstatusmessage.json")

    def test_quoterequest(self):
        self.capture(HkexHkexderivativesFulltickOmdV149, "hkex_hkexderivatives_fulltick_omd_v1_49", "omi-data-packets/Hkex/HkexDerivatives.FullTick.Omd.v1.49/QuoteRequest.pcap", "quoterequest.json")

    def test_refreshcomplete(self):
        self.capture(HkexHkexderivativesFulltickOmdV149, "hkex_hkexderivatives_fulltick_omd_v1_49", "omi-data-packets/Hkex/HkexDerivatives.FullTick.Omd.v1.49/RefreshComplete.pcap", "refreshcomplete.json")

    def test_seriesdefinitionbasemessage(self):
        self.capture(HkexHkexderivativesFulltickOmdV149, "hkex_hkexderivatives_fulltick_omd_v1_49", "omi-data-packets/Hkex/HkexDerivatives.FullTick.Omd.v1.49/SeriesDefinitionBaseMessage.pcap", "seriesdefinitionbasemessage.json")

    def test_seriesdefinitionextendedmessage(self):
        self.capture(HkexHkexderivativesFulltickOmdV149, "hkex_hkexderivatives_fulltick_omd_v1_49", "omi-data-packets/Hkex/HkexDerivatives.FullTick.Omd.v1.49/SeriesDefinitionExtendedMessage.pcap", "seriesdefinitionextendedmessage.json")

    def test_trademessage(self):
        self.capture(HkexHkexderivativesFulltickOmdV149, "hkex_hkexderivatives_fulltick_omd_v1_49", "omi-data-packets/Hkex/HkexDerivatives.FullTick.Omd.v1.49/TradeMessage.pcap", "trademessage.json")


if __name__ == "__main__":
    unittest.main()
