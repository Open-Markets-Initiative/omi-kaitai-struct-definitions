# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from hkex_hkexsecurities_fulltick_omd_v1_46 import HkexHkexsecuritiesFulltickOmdV146


class HkexHkexsecuritiesFulltickOmdV146Tests(canonical.Tests):

    VALUES = ".github/tests/values/hkex_hkexsecurities_fulltick_omd_v1_46"

    def test_addordermessage(self):
        self.capture(HkexHkexsecuritiesFulltickOmdV146, "hkex_hkexsecurities_fulltick_omd_v1_46", "omi-data-packets/Hkex/HkexSecurities.FullTick.Omd.v1.46/AddOrderMessage.pcap", "addordermessage.json")

    def test_deleteordermessage(self):
        self.capture(HkexHkexsecuritiesFulltickOmdV146, "hkex_hkexsecurities_fulltick_omd_v1_46", "omi-data-packets/Hkex/HkexSecurities.FullTick.Omd.v1.46/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_modifyordermessage(self):
        self.capture(HkexHkexsecuritiesFulltickOmdV146, "hkex_hkexsecurities_fulltick_omd_v1_46", "omi-data-packets/Hkex/HkexSecurities.FullTick.Omd.v1.46/ModifyOrderMessage.pcap", "modifyordermessage.json")

    def test_trademessage(self):
        self.capture(HkexHkexsecuritiesFulltickOmdV146, "hkex_hkexsecurities_fulltick_omd_v1_46", "omi-data-packets/Hkex/HkexSecurities.FullTick.Omd.v1.46/TradeMessage.pcap", "trademessage.json")

    def test_tradingsessionstatusmessage(self):
        self.capture(HkexHkexsecuritiesFulltickOmdV146, "hkex_hkexsecurities_fulltick_omd_v1_46", "omi-data-packets/Hkex/HkexSecurities.FullTick.Omd.v1.46/TradingSessionStatusMessage.pcap", "tradingsessionstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
