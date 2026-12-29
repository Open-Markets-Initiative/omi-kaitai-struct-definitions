# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_titaniumconsolidated_indices_cgif_v1_4_13 import CboeTitaniumconsolidatedIndicesCgifV1413


class CboeTitaniumconsolidatedIndicesCgifV1413Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_titaniumconsolidated_indices_cgif_v1_4_13"

    def test_contributorvaluemessage(self):
        self.capture(CboeTitaniumconsolidatedIndicesCgifV1413, "cboe_titaniumconsolidated_indices_cgif_v1_4_13", "omi-data-packets/Cboe/TitaniumConsolidated.Indices.Cgif.v1.4.13/ContributorValueMessage.pcap", "contributorvaluemessage.json")

    def test_heartbeatmessage(self):
        self.capture(CboeTitaniumconsolidatedIndicesCgifV1413, "cboe_titaniumconsolidated_indices_cgif_v1_4_13", "omi-data-packets/Cboe/TitaniumConsolidated.Indices.Cgif.v1.4.13/HeartbeatMessage.pcap", "heartbeatmessage.json")

    def test_indexdefinitionmessage(self):
        self.capture(CboeTitaniumconsolidatedIndicesCgifV1413, "cboe_titaniumconsolidated_indices_cgif_v1_4_13", "omi-data-packets/Cboe/TitaniumConsolidated.Indices.Cgif.v1.4.13/IndexDefinitionMessage.pcap", "indexdefinitionmessage.json")

    def test_indexvaluemessage(self):
        self.capture(CboeTitaniumconsolidatedIndicesCgifV1413, "cboe_titaniumconsolidated_indices_cgif_v1_4_13", "omi-data-packets/Cboe/TitaniumConsolidated.Indices.Cgif.v1.4.13/IndexValueMessage.pcap", "indexvaluemessage.json")

    def test_indexvaluewithstatusmessage(self):
        self.capture(CboeTitaniumconsolidatedIndicesCgifV1413, "cboe_titaniumconsolidated_indices_cgif_v1_4_13", "omi-data-packets/Cboe/TitaniumConsolidated.Indices.Cgif.v1.4.13/IndexValueWithStatusMessage.pcap", "indexvaluewithstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
