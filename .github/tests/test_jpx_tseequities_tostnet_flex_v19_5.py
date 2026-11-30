# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from jpx_tseequities_tostnet_flex_v19_5 import JpxTseequitiesTostnetFlexV195


class JpxTseequitiesTostnetFlexV195Tests(unittest.TestCase):

    def test_controlmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.ToSTNeT.Flex.v19.5/ControlMessage.pcap"):
            parsed = JpxTseequitiesTostnetFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_tostnetbyissueinformationmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.ToSTNeT.Flex.v19.5/ToSTNeTByIssueInformationMessage.pcap"):
            parsed = JpxTseequitiesTostnetFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
