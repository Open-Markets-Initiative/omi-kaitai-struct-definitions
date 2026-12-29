# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_binarygateway_pillarstream_v5_17_clientpillarmessage import NyseNyseequitiesBinarygatewayPillarstreamV517Clientpillarmessage


class NyseNyseequitiesBinarygatewayPillarstreamV517ServerpillarmessageTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_binarygateway_pillarstream_v5_17"

    def test_newordersingleandcancelreplacerequestmessage(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV517Clientpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v5_17_clientpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v5.17/NewOrderSingleAndCancelReplaceRequestMessage.pcap", "newordersingleandcancelreplacerequestmessage.json", (2, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
