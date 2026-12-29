# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_cfefutures_multicasttop_pitch_v1_0_15 import CboeCfefuturesMulticasttopPitchV1015


class CboeCfefuturesMulticasttopPitchV1015Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_cfefutures_multicasttop_pitch_v1_0_15"

    def test_endofdaysummarymessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/EndOfDaySummaryMessage.pcap", "endofdaysummarymessage.json")

    def test_endofsessionmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/EndOfSessionMessage.pcap", "endofsessionmessage.json")

    def test_futuresinstrumentdefinitionmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/FuturesInstrumentDefinitionMessage.pcap", "futuresinstrumentdefinitionmessage.json")

    def test_marketsnapshotlongmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/MarketSnapshotLongMessage.pcap", "marketsnapshotlongmessage.json")

    def test_marketsnapshotshortmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/MarketSnapshotShortMessage.pcap", "marketsnapshotshortmessage.json")

    def test_pricelimitsmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/PriceLimitsMessage.pcap", "pricelimitsmessage.json")

    def test_settlementmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/SettlementMessage.pcap", "settlementmessage.json")

    def test_singlesideupdatelongmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/SingleSideUpdateLongMessage.pcap", "singlesideupdatelongmessage.json")

    def test_singlesideupdateshortmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/SingleSideUpdateShortMessage.pcap", "singlesideupdateshortmessage.json")

    def test_timemessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/TimeMessage.pcap", "timemessage.json")

    def test_timereferencemessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/TimeReferenceMessage.pcap", "timereferencemessage.json")

    def test_toptrademessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/TopTradeMessage.pcap", "toptrademessage.json")

    def test_tradingstatusmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/TradingStatusMessage.pcap", "tradingstatusmessage.json")

    def test_twosideupdatelongmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/TwoSideUpdateLongMessage.pcap", "twosideupdatelongmessage.json")

    def test_twosideupdateshortmessage(self):
        self.capture(CboeCfefuturesMulticasttopPitchV1015, "cboe_cfefutures_multicasttop_pitch_v1_0_15", "omi-data-packets/Cboe/CfeFutures.MulticastTop.Pitch.v1.0.15/TwoSideUpdateShortMessage.pcap", "twosideupdateshortmessage.json")


if __name__ == "__main__":
    unittest.main()
