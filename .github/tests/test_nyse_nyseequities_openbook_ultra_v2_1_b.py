# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_openbook_ultra_v2_1_b import NyseNyseequitiesOpenbookUltraV21B


class NyseNyseequitiesOpenbookUltraV21BTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_openbook_ultra_v2_1_b"

    def test_deltaupdatemessage(self):
        self.capture(NyseNyseequitiesOpenbookUltraV21B, "nyse_nyseequities_openbook_ultra_v2_1_b", "omi-data-packets/Nyse/NyseEquities.OpenBook.Ultra.v2.1.b/DeltaUpdateMessage.pcap", "deltaupdatemessage.json")

    def test_fullupdatemessage(self):
        self.capture(NyseNyseequitiesOpenbookUltraV21B, "nyse_nyseequities_openbook_ultra_v2_1_b", "omi-data-packets/Nyse/NyseEquities.OpenBook.Ultra.v2.1.b/FullUpdateMessage.pcap", "fullupdatemessage.json")

    def test_heartbeatmessage(self):
        self.capture(NyseNyseequitiesOpenbookUltraV21B, "nyse_nyseequities_openbook_ultra_v2_1_b", "omi-data-packets/Nyse/NyseEquities.OpenBook.Ultra.v2.1.b/HeartbeatMessage.pcap", "heartbeatmessage.json")

    def test_sequencenumberresetmessage(self):
        self.capture(NyseNyseequitiesOpenbookUltraV21B, "nyse_nyseequities_openbook_ultra_v2_1_b", "omi-data-packets/Nyse/NyseEquities.OpenBook.Ultra.v2.1.b/SequenceNumberResetMessage.pcap", "sequencenumberresetmessage.json")


if __name__ == "__main__":
    unittest.main()
