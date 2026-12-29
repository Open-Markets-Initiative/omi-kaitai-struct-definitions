# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from ice_icefutures_mdf_impact_v1_1_33 import IceIcefuturesMdfImpactV1133


class IceIcefuturesMdfImpactV1133Tests(canonical.Tests):

    VALUES = ".github/tests/values/ice_icefutures_mdf_impact_v1_1_33"

    def test_addormodifyordermessage(self):
        self.capture(IceIcefuturesMdfImpactV1133, "ice_icefutures_mdf_impact_v1_1_33", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.33/AddOrModifyOrderMessage.pcap", "addormodifyordermessage.json")

    def test_deleteordermessage(self):
        self.capture(IceIcefuturesMdfImpactV1133, "ice_icefutures_mdf_impact_v1_1_33", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.33/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_heartbeat(self):
        self.capture(IceIcefuturesMdfImpactV1133, "ice_icefutures_mdf_impact_v1_1_33", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.33/Heartbeat.pcap", "heartbeat.json")

    def test_marketsnapshotmessage(self):
        self.capture(IceIcefuturesMdfImpactV1133, "ice_icefutures_mdf_impact_v1_1_33", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.33/MarketSnapShotMessage.pcap", "marketsnapshotmessage.json")

    def test_marketsnapshotordermessage(self):
        self.capture(IceIcefuturesMdfImpactV1133, "ice_icefutures_mdf_impact_v1_1_33", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.33/MarketSnapshotOrderMessage.pcap", "marketsnapshotordermessage.json")

    def test_marketstatisticsmessage(self):
        self.capture(IceIcefuturesMdfImpactV1133, "ice_icefutures_mdf_impact_v1_1_33", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.33/MarketStatisticsMessage.pcap", "marketstatisticsmessage.json")

    def test_messagebundlemarker(self):
        self.capture(IceIcefuturesMdfImpactV1133, "ice_icefutures_mdf_impact_v1_1_33", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.33/MessageBundleMarker.pcap", "messagebundlemarker.json")

    def test_newoptionsstrategydefinitionmessage(self):
        self.capture(IceIcefuturesMdfImpactV1133, "ice_icefutures_mdf_impact_v1_1_33", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.33/NewOptionsStrategyDefinitionMessage.pcap", "newoptionsstrategydefinitionmessage.json")

    def test_specialfieldmessage(self):
        self.capture(IceIcefuturesMdfImpactV1133, "ice_icefutures_mdf_impact_v1_1_33", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.33/SpecialFieldMessage.pcap", "specialfieldmessage.json")

    def test_trademessage(self):
        self.capture(IceIcefuturesMdfImpactV1133, "ice_icefutures_mdf_impact_v1_1_33", "omi-data-packets/Ice/IceFutures.Mdf.iMpact.v1.1.33/TradeMessage.pcap", "trademessage.json")


if __name__ == "__main__":
    unittest.main()
