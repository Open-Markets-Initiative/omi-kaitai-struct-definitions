# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from b3_b3derivatives_binaryentrypoint_sbe_v8_1 import B3B3derivativesBinaryentrypointSbeV81


class B3B3derivativesBinaryentrypointSbeV81Tests(canonical.Tests):

    VALUES = ".github/tests/values/b3_b3derivatives_binaryentrypoint_sbe_v8_1"

    def test_establishmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/EstablishMessage.pcap", "establishmessage.json", (0, 2, "little", 0))

    def test_executionreportcancelmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/ExecutionReportCancelMessage.pcap", "executionreportcancelmessage.json", (0, 2, "little", 0))

    def test_executionreportmodifymessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/ExecutionReportModifyMessage.pcap", "executionreportmodifymessage.json", (0, 2, "little", 0))

    def test_executionreportnewmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/ExecutionReportNewMessage.pcap", "executionreportnewmessage.json", (0, 2, "little", 0))

    def test_executionreportrejectmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/ExecutionReportRejectMessage.pcap", "executionreportrejectmessage.json", (0, 2, "little", 0))

    def test_executionreporttrademessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/ExecutionReportTradeMessage.pcap", "executionreporttrademessage.json", (0, 2, "little", 0))

    def test_negotiatemessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/NegotiateMessage.pcap", "negotiatemessage.json", (0, 2, "little", 0))

    def test_newordercrossmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/NewOrderCrossMessage.pcap", "newordercrossmessage.json", (0, 2, "little", 0))

    def test_newordersinglemessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/NewOrderSingleMessage.pcap", "newordersinglemessage.json", (0, 2, "little", 0))

    def test_ordercancelreplacerequestmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/OrderCancelReplaceRequestMessage.pcap", "ordercancelreplacerequestmessage.json", (0, 2, "little", 0))

    def test_ordercancelrequestmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/OrderCancelRequestMessage.pcap", "ordercancelrequestmessage.json", (0, 2, "little", 0))

    def test_ordermassactionreportmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/OrderMassActionReportMessage.pcap", "ordermassactionreportmessage.json", (0, 2, "little", 0))

    def test_ordermassactionrequestmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/OrderMassActionRequestMessage.pcap", "ordermassactionrequestmessage.json", (0, 2, "little", 0))

    def test_retransmitrequestmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/RetransmitRequestMessage.pcap", "retransmitrequestmessage.json", (0, 2, "little", 0))

    def test_simplemodifyordermessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/SimpleModifyOrderMessage.pcap", "simplemodifyordermessage.json", (0, 2, "little", 0))

    def test_simplenewordermessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV81, "b3_b3derivatives_binaryentrypoint_sbe_v8_1", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.1/SimpleNewOrderMessage.pcap", "simplenewordermessage.json", (0, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
