# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from nyse_nyseequities_binarygateway_pillarstream_v6_0_clientpillarmessage import NyseNyseequitiesBinarygatewayPillarstreamV60Clientpillarmessage
from nyse_nyseequities_binarygateway_pillarstream_v6_0_serverpillarmessage import NyseNyseequitiesBinarygatewayPillarstreamV60Serverpillarmessage


class NyseNyseequitiesBinarygatewayPillarstreamV60ServerpillarmessageTests(canonical.Tests):

    VALUES = ".github/tests/values/nyse_nyseequities_binarygateway_pillarstream_v6_0"

    def test_closeresponse(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Serverpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_serverpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/CloseResponse.pcap", "closeresponse.json", (2, 2, "little", 0))

    def test_equitiessymbolreferencedatamessage(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Serverpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_serverpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/EquitiesSymbolReferenceDataMessage.pcap", "equitiessymbolreferencedatamessage.json", (2, 2, "little", 0))

    def test_executionreportmessage(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Serverpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_serverpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/ExecutionReportMessage.pcap", "executionreportmessage.json", (2, 2, "little", 0))

    def test_heartbeat(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Serverpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_serverpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/Heartbeat.pcap", "heartbeat.json", (2, 2, "little", 0))

    def test_loginmessage(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Clientpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_clientpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/LoginMessage.pcap", "loginmessage.json", (2, 2, "little", 0))

    def test_loginresponse(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Serverpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_serverpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/LoginResponse.pcap", "loginresponse.json", (2, 2, "little", 0))

    def test_newordersingleandcancelreplacerequestmessage(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Clientpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_clientpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/NewOrderSingleAndCancelReplaceRequestMessage.pcap", "newordersingleandcancelreplacerequestmessage.json", (2, 2, "little", 0))

    def test_open(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Clientpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_clientpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/Open.pcap", "open.json", (2, 2, "little", 0))

    def test_openresponse(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Serverpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_serverpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/OpenResponse.pcap", "openresponse.json", (2, 2, "little", 0))

    def test_orderandcancelreplaceacknowledgementmessage(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Serverpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_serverpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/OrderAndCancelReplaceAcknowledgementMessage.pcap", "orderandcancelreplaceacknowledgementmessage.json", (2, 2, "little", 0))

    def test_streamavail(self):
        self.capture(NyseNyseequitiesBinarygatewayPillarstreamV60Serverpillarmessage, "nyse_nyseequities_binarygateway_pillarstream_v6_0_serverpillarmessage", "omi-data-packets/Nyse/NyseEquities.BinaryGateway.PillarStream.v6.0/StreamAvail.pcap", "streamavail.json", (2, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
