# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from ice_icefutures_mdf_impact_v1_1_24 import IceIcefuturesMdfImpactV1124


class IceIcefuturesMdfImpactV1124Tests(canonical.Tests):

    VALUES = ".github/tests/values/ice_icefutures_mdf_impact_v1_1_24"

    def test_addormodifyordermessage(self):
        self.capture(IceIcefuturesMdfImpactV1124, "ice_icefutures_mdf_impact_v1_1_24", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.24/AddOrModifyOrderMessage.pcap", "addormodifyordermessage.json")

    def test_marketstatechangemessage(self):
        self.capture(IceIcefuturesMdfImpactV1124, "ice_icefutures_mdf_impact_v1_1_24", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.24/MarketStateChangeMessage.pcap", "marketstatechangemessage.json")

    def test_newoptionsstrategydefinitionmessage(self):
        self.capture(IceIcefuturesMdfImpactV1124, "ice_icefutures_mdf_impact_v1_1_24", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.24/NewOptionsStrategyDefinitionMessage.pcap", "newoptionsstrategydefinitionmessage.json")

    def test_openpricemessage(self):
        self.capture(IceIcefuturesMdfImpactV1124, "ice_icefutures_mdf_impact_v1_1_24", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.24/OpenPriceMessage.pcap", "openpricemessage.json")

    def test_preopenpriceindicatormessage(self):
        self.capture(IceIcefuturesMdfImpactV1124, "ice_icefutures_mdf_impact_v1_1_24", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.24/PreOpenPriceIndicatorMessage.pcap", "preopenpriceindicatormessage.json")


if __name__ == "__main__":
    unittest.main()
