# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from jpx_tseequities_tostnet_flex_v19_5 import JpxTseequitiesTostnetFlexV195


class JpxTseequitiesTostnetFlexV195Tests(canonical.Tests):

    VALUES = ".github/tests/values/jpx_tseequities_tostnet_flex_v19_5"

    def test_controlmessage(self):
        self.capture(JpxTseequitiesTostnetFlexV195, "jpx_tseequities_tostnet_flex_v19_5", "omi-data-packets/Jpx/TseEquities.ToSTNeT.Flex.v19.5/ControlMessage.pcap", "controlmessage.json")

    def test_tostnetbyissueinformationmessage(self):
        self.capture(JpxTseequitiesTostnetFlexV195, "jpx_tseequities_tostnet_flex_v19_5", "omi-data-packets/Jpx/TseEquities.ToSTNeT.Flex.v19.5/ToSTNeTByIssueInformationMessage.pcap", "tostnetbyissueinformationmessage.json")


if __name__ == "__main__":
    unittest.main()
