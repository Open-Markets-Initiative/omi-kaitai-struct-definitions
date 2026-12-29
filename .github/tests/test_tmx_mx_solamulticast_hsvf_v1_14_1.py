# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from tmx_mx_solamulticast_hsvf_v1_14_1 import TmxMxSolamulticastHsvfV1141


class TmxMxSolamulticastHsvfV1141Tests(canonical.Tests):

    VALUES = ".github/tests/values/tmx_mx_solamulticast_hsvf_v1_14_1"

    def test_optionmarketdepthmessage(self):
        self.capture(TmxMxSolamulticastHsvfV1141, "tmx_mx_solamulticast_hsvf_v1_14_1", "omi-data-packets/Tmx/Mx.SolaMulticast.Hsvf.v1.14.1/OptionMarketDepthMessage.pcap", "optionmarketdepthmessage.json")

    def test_optiontrademessage(self):
        self.capture(TmxMxSolamulticastHsvfV1141, "tmx_mx_solamulticast_hsvf_v1_14_1", "omi-data-packets/Tmx/Mx.SolaMulticast.Hsvf.v1.14.1/OptionTradeMessage.pcap", "optiontrademessage.json")

    def test_strategyauctionbeginningmessage(self):
        self.capture(TmxMxSolamulticastHsvfV1141, "tmx_mx_solamulticast_hsvf_v1_14_1", "omi-data-packets/Tmx/Mx.SolaMulticast.Hsvf.v1.14.1/StrategyAuctionBeginningMessage.pcap", "strategyauctionbeginningmessage.json")

    def test_strategyinstrumentkeysmessage(self):
        self.capture(TmxMxSolamulticastHsvfV1141, "tmx_mx_solamulticast_hsvf_v1_14_1", "omi-data-packets/Tmx/Mx.SolaMulticast.Hsvf.v1.14.1/StrategyInstrumentKeysMessage.pcap", "strategyinstrumentkeysmessage.json")

    def test_strategymarketdepthmessage(self):
        self.capture(TmxMxSolamulticastHsvfV1141, "tmx_mx_solamulticast_hsvf_v1_14_1", "omi-data-packets/Tmx/Mx.SolaMulticast.Hsvf.v1.14.1/StrategyMarketDepthMessage.pcap", "strategymarketdepthmessage.json")

    def test_strategytrademessage(self):
        self.capture(TmxMxSolamulticastHsvfV1141, "tmx_mx_solamulticast_hsvf_v1_14_1", "omi-data-packets/Tmx/Mx.SolaMulticast.Hsvf.v1.14.1/StrategyTradeMessage.pcap", "strategytrademessage.json")


if __name__ == "__main__":
    unittest.main()
