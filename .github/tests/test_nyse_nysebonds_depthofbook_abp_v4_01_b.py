# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nysebonds_depthofbook_abp_v4_01_b_server import NyseNysebondsDepthofbookAbpV401BServer


class NyseNysebondsDepthofbookAbpV401BClientTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nysebonds_depthofbook_abp_v4_01_b"

    def test_addordermessage(self):
        self.capture(NyseNysebondsDepthofbookAbpV401BServer, "nyse_nysebonds_depthofbook_abp_v4_01_b_server", "omi-data-packets/Nyse/NyseBonds.DepthOfBook.Abp.v4.01.b/AddOrderMessage.pcap", "addordermessage.json", (0, 2, "big", 4))

    def test_deleteordermessage(self):
        self.capture(NyseNysebondsDepthofbookAbpV401BServer, "nyse_nysebonds_depthofbook_abp_v4_01_b_server", "omi-data-packets/Nyse/NyseBonds.DepthOfBook.Abp.v4.01.b/DeleteOrderMessage.pcap", "deleteordermessage.json", (0, 2, "big", 4))


if __name__ == "__main__":
    unittest.main()
