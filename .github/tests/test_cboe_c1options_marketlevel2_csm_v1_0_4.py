# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_c1options_marketlevel2_csm_v1_0_4 import CboeC1optionsMarketlevel2CsmV104


class CboeC1optionsMarketlevel2CsmV104Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_c1options_marketlevel2_csm_v1_0_4"

    def test_heartbeatmessage(self):
        self.capture(CboeC1optionsMarketlevel2CsmV104, "cboe_c1options_marketlevel2_csm_v1_0_4", "omi-data-packets/Cboe/C1Options.MarketLevel2.Csm.v1.0.4/HeartbeatMessage.pcap", "heartbeatmessage.json")

    def test_incrementalrefreshmessage(self):
        self.capture(CboeC1optionsMarketlevel2CsmV104, "cboe_c1options_marketlevel2_csm_v1_0_4", "omi-data-packets/Cboe/C1Options.MarketLevel2.Csm.v1.0.4/IncrementalRefreshMessage.pcap", "incrementalrefreshmessage.json")

    def test_securitydefinitionmessage(self):
        self.capture(CboeC1optionsMarketlevel2CsmV104, "cboe_c1options_marketlevel2_csm_v1_0_4", "omi-data-packets/Cboe/C1Options.MarketLevel2.Csm.v1.0.4/SecurityDefinitionMessage.pcap", "securitydefinitionmessage.json")

    def test_securitystatusmessage(self):
        self.capture(CboeC1optionsMarketlevel2CsmV104, "cboe_c1options_marketlevel2_csm_v1_0_4", "omi-data-packets/Cboe/C1Options.MarketLevel2.Csm.v1.0.4/SecurityStatusMessage.pcap", "securitystatusmessage.json")

    def test_snapshotfullrefreshmessage(self):
        self.capture(CboeC1optionsMarketlevel2CsmV104, "cboe_c1options_marketlevel2_csm_v1_0_4", "omi-data-packets/Cboe/C1Options.MarketLevel2.Csm.v1.0.4/SnapshotFullRefreshMessage.pcap", "snapshotfullrefreshmessage.json")


if __name__ == "__main__":
    unittest.main()
