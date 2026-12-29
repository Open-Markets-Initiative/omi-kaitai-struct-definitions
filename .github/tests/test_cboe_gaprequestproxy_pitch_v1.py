# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_gaprequestproxy_pitch_v1 import CboeGaprequestproxyPitchV1


class CboeGaprequestproxyPitchV1Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_gaprequestproxy_pitch_v1"

    def test_gaprequestmessage(self):
        self.capture(CboeGaprequestproxyPitchV1, "cboe_gaprequestproxy_pitch_v1", "omi-data-packets/Cboe/GapRequestProxy.Pitch.v1/GapRequestMessage.pcap", "gaprequestmessage.json", (0, 2, "little", 0))

    def test_gapresponsemessage(self):
        self.capture(CboeGaprequestproxyPitchV1, "cboe_gaprequestproxy_pitch_v1", "omi-data-packets/Cboe/GapRequestProxy.Pitch.v1/GapResponseMessage.pcap", "gapresponsemessage.json", (0, 2, "little", 0))

    def test_loginmessage(self):
        self.capture(CboeGaprequestproxyPitchV1, "cboe_gaprequestproxy_pitch_v1", "omi-data-packets/Cboe/GapRequestProxy.Pitch.v1/LoginMessage.pcap", "loginmessage.json", (0, 2, "little", 0))

    def test_loginresponsemessage(self):
        self.capture(CboeGaprequestproxyPitchV1, "cboe_gaprequestproxy_pitch_v1", "omi-data-packets/Cboe/GapRequestProxy.Pitch.v1/LoginResponseMessage.pcap", "loginresponsemessage.json", (0, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
