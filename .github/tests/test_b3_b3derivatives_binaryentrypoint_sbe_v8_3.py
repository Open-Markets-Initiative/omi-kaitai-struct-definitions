# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from b3_b3derivatives_binaryentrypoint_sbe_v8_3 import B3B3derivativesBinaryentrypointSbeV83


class B3B3derivativesBinaryentrypointSbeV83Tests(canonical.Tests):

    VALUES = ".github/tests/values/b3_b3derivatives_binaryentrypoint_sbe_v8_3"

    def test_businessmessagerejectmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/BusinessMessageRejectMessage.pcap", "businessmessagerejectmessage.json", (0, 2, "little", 0))

    def test_establishackmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/EstablishAckMessage.pcap", "establishackmessage.json", (0, 2, "little", 0))

    def test_establishmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/EstablishMessage.pcap", "establishmessage.json", (0, 2, "little", 0))

    def test_establishrejectmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/EstablishRejectMessage.pcap", "establishrejectmessage.json", (0, 2, "little", 0))

    def test_executionreportcancelmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/ExecutionReportCancelMessage.pcap", "executionreportcancelmessage.json", (0, 2, "little", 0))

    def test_executionreportmodifymessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/ExecutionReportModifyMessage.pcap", "executionreportmodifymessage.json", (0, 2, "little", 0))

    def test_executionreportnewmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/ExecutionReportNewMessage.pcap", "executionreportnewmessage.json", (0, 2, "little", 0))

    def test_executionreportrejectmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/ExecutionReportRejectMessage.pcap", "executionreportrejectmessage.json", (0, 2, "little", 0))

    def test_executionreporttrademessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/ExecutionReportTradeMessage.pcap", "executionreporttrademessage.json", (0, 2, "little", 0))

    def test_negotiatemessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/NegotiateMessage.pcap", "negotiatemessage.json", (0, 2, "little", 0))

    def test_negotiaterejectmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/NegotiateRejectMessage.pcap", "negotiaterejectmessage.json", (0, 2, "little", 0))

    def test_newordercrossmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/NewOrderCrossMessage.pcap", "newordercrossmessage.json", (0, 2, "little", 0))

    def test_newordersinglemessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/NewOrderSingleMessage.pcap", "newordersinglemessage.json", (0, 2, "little", 0))

    def test_ordercancelreplacerequestmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/OrderCancelReplaceRequestMessage.pcap", "ordercancelreplacerequestmessage.json", (0, 2, "little", 0))

    def test_ordercancelrequestmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/OrderCancelRequestMessage.pcap", "ordercancelrequestmessage.json", (0, 2, "little", 0))

    def test_ordermassactionreportmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/OrderMassActionReportMessage.pcap", "ordermassactionreportmessage.json", (0, 2, "little", 0))

    def test_ordermassactionrequestmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/OrderMassActionRequestMessage.pcap", "ordermassactionrequestmessage.json", (0, 2, "little", 0))

    def test_retransmissionmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/RetransmissionMessage.pcap", "retransmissionmessage.json", (0, 2, "little", 0))

    def test_retransmitrejectmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/RetransmitRejectMessage.pcap", "retransmitrejectmessage.json", (0, 2, "little", 0))

    def test_retransmitrequestmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/RetransmitRequestMessage.pcap", "retransmitrequestmessage.json", (0, 2, "little", 0))

    def test_sequencemessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/SequenceMessage.pcap", "sequencemessage.json", (0, 2, "little", 0))

    def test_simplemodifyordermessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/SimpleModifyOrderMessage.pcap", "simplemodifyordermessage.json", (0, 2, "little", 0))

    def test_simplenewordermessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/SimpleNewOrderMessage.pcap", "simplenewordermessage.json", (0, 2, "little", 0))

    def test_terminatemessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV83, "b3_b3derivatives_binaryentrypoint_sbe_v8_3", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.3/TerminateMessage.pcap", "terminatemessage.json", (0, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
