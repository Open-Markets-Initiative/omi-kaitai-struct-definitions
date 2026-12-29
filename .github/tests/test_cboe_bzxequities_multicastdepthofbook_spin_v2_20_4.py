# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_bzxequities_multicastdepthofbook_spin_v2_20_4 import CboeBzxequitiesMulticastdepthofbookSpinV2204


class CboeBzxequitiesMulticastdepthofbookSpinV2204Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_bzxequities_multicastdepthofbook_spin_v2_20_4"

    def test_loginmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookSpinV2204, "cboe_bzxequities_multicastdepthofbook_spin_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Spin.v2.20.4/LoginMessage.pcap", "loginmessage.json", (0, 2, "little", 0))

    def test_loginresponsemessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookSpinV2204, "cboe_bzxequities_multicastdepthofbook_spin_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Spin.v2.20.4/LoginResponseMessage.pcap", "loginresponsemessage.json", (0, 2, "little", 0))

    def test_spinfinishedmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookSpinV2204, "cboe_bzxequities_multicastdepthofbook_spin_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Spin.v2.20.4/SpinFinishedMessage.pcap", "spinfinishedmessage.json", (0, 2, "little", 0))

    def test_spinimageavailablemessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookSpinV2204, "cboe_bzxequities_multicastdepthofbook_spin_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Spin.v2.20.4/SpinImageAvailableMessage.pcap", "spinimageavailablemessage.json", (0, 2, "little", 0))

    def test_spinrequestmessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookSpinV2204, "cboe_bzxequities_multicastdepthofbook_spin_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Spin.v2.20.4/SpinRequestMessage.pcap", "spinrequestmessage.json", (0, 2, "little", 0))

    def test_spinresponsemessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookSpinV2204, "cboe_bzxequities_multicastdepthofbook_spin_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Spin.v2.20.4/SpinResponseMessage.pcap", "spinresponsemessage.json", (0, 2, "little", 0))

    def test_timemessage(self):
        self.capture(CboeBzxequitiesMulticastdepthofbookSpinV2204, "cboe_bzxequities_multicastdepthofbook_spin_v2_20_4", "omi-data-packets/Cboe/BzxEquities.MulticastDepthOfBook.Spin.v2.20.4/TimeMessage.pcap", "timemessage.json", (0, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
