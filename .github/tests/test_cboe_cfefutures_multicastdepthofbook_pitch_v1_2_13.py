# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from cboe_cfefutures_multicastdepthofbook_pitch_v1_2_13 import CboeCfefuturesMulticastdepthofbookPitchV1213


class CboeCfefuturesMulticastdepthofbookPitchV1213Tests(unittest.TestCase):

    def test_addordershortmessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/AddOrderShortMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_deleteordermessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/DeleteOrderMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_futuresinstrumentdefinitionmessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/FuturesInstrumentDefinitionMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_futuresvariancesymbolmappingmessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/FuturesVarianceSymbolMappingMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_modifyordershortmessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/ModifyOrderShortMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_orderexecutedmessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/OrderExecutedMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_reducesizeshortmessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/ReduceSizeShortMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_timemessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TimeMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_tradeshortmessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TradeShortMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_transactionbeginmessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TransactionBeginMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_transactionendmessage(self):
        for payload in payloads.of("omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TransactionEndMessage.pcap"):
            parsed = CboeCfefuturesMulticastdepthofbookPitchV1213.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
