# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from eurex_t7_eti_fbe_v6_1_client import EurexT7EtiFbeV61Client
from eurex_t7_eti_fbe_v6_1_server import EurexT7EtiFbeV61Server


class EurexT7EtiFbeV61ServerTests(canonical.Tests):

    VALUES = ".github/tests/values/eurex_t7_eti_fbe_v6_1"

    def test_heartbeat(self):
        self.capture(EurexT7EtiFbeV61Client, "eurex_t7_eti_fbe_v6_1_client", "omi-data-packets/Eurex/T7.Eti.Fbe.v6.1/Heartbeat.pcap", "heartbeat.json", (0, 4, "little", 0))

    def test_retransmitmemessagerequest(self):
        self.capture(EurexT7EtiFbeV61Client, "eurex_t7_eti_fbe_v6_1_client", "omi-data-packets/Eurex/T7.Eti.Fbe.v6.1/RetransmitMeMessageRequest.pcap", "retransmitmemessagerequest.json", (0, 4, "little", 0))

    def test_userloginresponse(self):
        self.capture(EurexT7EtiFbeV61Server, "eurex_t7_eti_fbe_v6_1_server", "omi-data-packets/Eurex/T7.Eti.Fbe.v6.1/UserLoginResponse.pcap", "userloginresponse.json", (0, 4, "little", 0))


if __name__ == "__main__":
    unittest.main()
