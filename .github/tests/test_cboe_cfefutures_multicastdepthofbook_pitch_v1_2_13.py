# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13 import CboeCfefuturesMulticastdepthofbookPitchV1213


class CboeCfefuturesMulticastdepthofbookPitchV1213Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13"

    def test_addordershortmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/AddOrderShortMessage.pcap", "addordershortmessage.json")

    def test_deleteordermessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_futuresinstrumentdefinitionmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/FuturesInstrumentDefinitionMessage.pcap", "futuresinstrumentdefinitionmessage.json")

    def test_futuresvariancesymbolmappingmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/FuturesVarianceSymbolMappingMessage.pcap", "futuresvariancesymbolmappingmessage.json")

    def test_modifyordershortmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/ModifyOrderShortMessage.pcap", "modifyordershortmessage.json")

    def test_orderexecutedmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_reducesizeshortmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/ReduceSizeShortMessage.pcap", "reducesizeshortmessage.json")

    def test_timemessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TimeMessage.pcap", "timemessage.json")

    def test_tradeshortmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TradeShortMessage.pcap", "tradeshortmessage.json")

    def test_transactionbeginmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TransactionBeginMessage.pcap", "transactionbeginmessage.json")

    def test_transactionendmessage(self):
        self.capture(CboeCfefuturesMulticastdepthofbookPitchV1213, "cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13", "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TransactionEndMessage.pcap", "transactionendmessage.json")


if __name__ == "__main__":
    unittest.main()
