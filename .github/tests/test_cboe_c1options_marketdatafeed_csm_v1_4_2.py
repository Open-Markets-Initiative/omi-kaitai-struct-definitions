# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_c1options_marketdatafeed_csm_v1_4_2 import CboeC1optionsMarketdatafeedCsmV142


class CboeC1optionsMarketdatafeedCsmV142Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_c1options_marketdatafeed_csm_v1_4_2"

    def test_currentmarketrefreshmessage(self):
        self.capture(CboeC1optionsMarketdatafeedCsmV142, "cboe_c1options_marketdatafeed_csm_v1_4_2", "omi-data-packets/Cboe/C1Options.MarketDataFeed.Csm.v1.4.2/CurrentMarketRefreshMessage.pcap", "currentmarketrefreshmessage.json")

    def test_currentmarketupdatemessage(self):
        self.capture(CboeC1optionsMarketdatafeedCsmV142, "cboe_c1options_marketdatafeed_csm_v1_4_2", "omi-data-packets/Cboe/C1Options.MarketDataFeed.Csm.v1.4.2/CurrentMarketUpdateMessage.pcap", "currentmarketupdatemessage.json")

    def test_heartbeatmessage(self):
        self.capture(CboeC1optionsMarketdatafeedCsmV142, "cboe_c1options_marketdatafeed_csm_v1_4_2", "omi-data-packets/Cboe/C1Options.MarketDataFeed.Csm.v1.4.2/HeartbeatMessage.pcap", "heartbeatmessage.json")

    def test_marketdatarefreshmessage(self):
        self.capture(CboeC1optionsMarketdatafeedCsmV142, "cboe_c1options_marketdatafeed_csm_v1_4_2", "omi-data-packets/Cboe/C1Options.MarketDataFeed.Csm.v1.4.2/MarketDataRefreshMessage.pcap", "marketdatarefreshmessage.json")

    def test_recapupdatemessage(self):
        self.capture(CboeC1optionsMarketdatafeedCsmV142, "cboe_c1options_marketdatafeed_csm_v1_4_2", "omi-data-packets/Cboe/C1Options.MarketDataFeed.Csm.v1.4.2/RecapUpdateMessage.pcap", "recapupdatemessage.json")

    def test_securitydefinitionmessage(self):
        self.capture(CboeC1optionsMarketdatafeedCsmV142, "cboe_c1options_marketdatafeed_csm_v1_4_2", "omi-data-packets/Cboe/C1Options.MarketDataFeed.Csm.v1.4.2/SecurityDefinitionMessage.pcap", "securitydefinitionmessage.json")

    def test_tickermessage(self):
        self.capture(CboeC1optionsMarketdatafeedCsmV142, "cboe_c1options_marketdatafeed_csm_v1_4_2", "omi-data-packets/Cboe/C1Options.MarketDataFeed.Csm.v1.4.2/TickerMessage.pcap", "tickermessage.json")


if __name__ == "__main__":
    unittest.main()
