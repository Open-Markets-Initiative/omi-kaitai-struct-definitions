# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nasdaq_nsmequities_totalview_asciiitch_v2_0_udp import NasdaqNsmequitiesTotalviewAsciiitchV20Udp


class NasdaqNsmequitiesTotalviewAsciiitchV20UdpTests(canonical.Tests):

    VALUES = ".github/tests/values/nasdaq_nsmequities_totalview_asciiitch_v2_0"

    def test_addordermessage(self):
        self.capture(NasdaqNsmequitiesTotalviewAsciiitchV20Udp, "nasdaq_nsmequities_totalview_asciiitch_v2_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.AsciiItch.v2.0/AddOrderMessage.pcap", "addordermessage.json")

    def test_ordercancelmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewAsciiitchV20Udp, "nasdaq_nsmequities_totalview_asciiitch_v2_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.AsciiItch.v2.0/OrderCancelMessage.pcap", "ordercancelmessage.json")

    def test_orderexecutedmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewAsciiitchV20Udp, "nasdaq_nsmequities_totalview_asciiitch_v2_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.AsciiItch.v2.0/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_systemeventmessage(self):
        self.capture(NasdaqNsmequitiesTotalviewAsciiitchV20Udp, "nasdaq_nsmequities_totalview_asciiitch_v2_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.AsciiItch.v2.0/SystemEventMessage.pcap", "systemeventmessage.json")

    def test_trademessage(self):
        self.capture(NasdaqNsmequitiesTotalviewAsciiitchV20Udp, "nasdaq_nsmequities_totalview_asciiitch_v2_0_udp", "omi-data-packets/Nasdaq/NsmEquities.TotalView.AsciiItch.v2.0/TradeMessage.pcap", "trademessage.json")


if __name__ == "__main__":
    unittest.main()
