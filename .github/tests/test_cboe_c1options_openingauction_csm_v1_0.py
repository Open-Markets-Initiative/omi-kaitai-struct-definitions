# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_c1options_openingauction_csm_v1_0 import CboeC1optionsOpeningauctionCsmV10


class CboeC1optionsOpeningauctionCsmV10Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_c1options_openingauction_csm_v1_0"

    def test_currentmarketupdatemessage(self):
        self.capture(CboeC1optionsOpeningauctionCsmV10, "cboe_c1options_openingauction_csm_v1_0", "omi-data-packets/Cboe/C1Options.OpeningAuction.Csm.v1.0/CurrentMarketUpdateMessage.pcap", "currentmarketupdatemessage.json")

    def test_expectedopeningpriceandsizemessage(self):
        self.capture(CboeC1optionsOpeningauctionCsmV10, "cboe_c1options_openingauction_csm_v1_0", "omi-data-packets/Cboe/C1Options.OpeningAuction.Csm.v1.0/ExpectedOpeningPriceAndSizeMessage.pcap", "expectedopeningpriceandsizemessage.json")

    def test_heartbeatmessage(self):
        self.capture(CboeC1optionsOpeningauctionCsmV10, "cboe_c1options_openingauction_csm_v1_0", "omi-data-packets/Cboe/C1Options.OpeningAuction.Csm.v1.0/HeartbeatMessage.pcap", "heartbeatmessage.json")

    def test_marketdatarefreshmessage(self):
        self.capture(CboeC1optionsOpeningauctionCsmV10, "cboe_c1options_openingauction_csm_v1_0", "omi-data-packets/Cboe/C1Options.OpeningAuction.Csm.v1.0/MarketDataRefreshMessage.pcap", "marketdatarefreshmessage.json")

    def test_securitydefinitionmessage(self):
        self.capture(CboeC1optionsOpeningauctionCsmV10, "cboe_c1options_openingauction_csm_v1_0", "omi-data-packets/Cboe/C1Options.OpeningAuction.Csm.v1.0/SecurityDefinitionMessage.pcap", "securitydefinitionmessage.json")


if __name__ == "__main__":
    unittest.main()
