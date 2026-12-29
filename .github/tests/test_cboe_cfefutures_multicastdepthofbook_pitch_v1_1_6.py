# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_cfefutures_multicastdepthofbook_pitch_v1_1_6 import CboeCfefuturesMulticastdepthofbookPitchV116


class CboeCfefuturesMulticastdepthofbookPitchV116Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_cfefutures_multicastdepthofbook_pitch_v1_1_6"

    def test_addordershortmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV116, "cboe_cfefutures_multicastdepthofbook_pitch_v1_1_6", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.1.6/AddOrderShortMessage.pcap", "addordershortmessage.json")

    def test_deleteordermessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV116, "cboe_cfefutures_multicastdepthofbook_pitch_v1_1_6", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.1.6/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_futuresinstrumentdefinitionmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV116, "cboe_cfefutures_multicastdepthofbook_pitch_v1_1_6", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.1.6/FuturesInstrumentDefinitionMessage.pcap", "futuresinstrumentdefinitionmessage.json")

    def test_heartbeat(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV116, "cboe_cfefutures_multicastdepthofbook_pitch_v1_1_6", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.1.6/Heartbeat.pcap", "heartbeat.json")

    def test_modifyordershortmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV116, "cboe_cfefutures_multicastdepthofbook_pitch_v1_1_6", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.1.6/ModifyOrderShortMessage.pcap", "modifyordershortmessage.json")

    def test_timemessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV116, "cboe_cfefutures_multicastdepthofbook_pitch_v1_1_6", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.1.6/TimeMessage.pcap", "timemessage.json")

    def test_tradingstatusmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV116, "cboe_cfefutures_multicastdepthofbook_pitch_v1_1_6", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.1.6/TradingStatusMessage.pcap", "tradingstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
