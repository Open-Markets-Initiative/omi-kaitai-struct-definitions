# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from b3_b3derivatives_binaryentrypoint_sbe_v8_0 import B3B3derivativesBinaryentrypointSbeV80


class B3B3derivativesBinaryentrypointSbeV80Tests(canonical.Tests):

    VALUES = ".github/tests/values/b3_b3derivatives_binaryentrypoint_sbe_v8_0"

    def test_establishackmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV80, "b3_b3derivatives_binaryentrypoint_sbe_v8_0", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.0/EstablishAckMessage.pcap", "establishackmessage.json", (0, 2, "little", 0))

    def test_establishrejectmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV80, "b3_b3derivatives_binaryentrypoint_sbe_v8_0", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.0/EstablishRejectMessage.pcap", "establishrejectmessage.json", (0, 2, "little", 0))

    def test_negotiaterejectmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV80, "b3_b3derivatives_binaryentrypoint_sbe_v8_0", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.0/NegotiateRejectMessage.pcap", "negotiaterejectmessage.json", (0, 2, "little", 0))

    def test_retransmissionmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV80, "b3_b3derivatives_binaryentrypoint_sbe_v8_0", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.0/RetransmissionMessage.pcap", "retransmissionmessage.json", (0, 2, "little", 0))

    def test_retransmitrejectmessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV80, "b3_b3derivatives_binaryentrypoint_sbe_v8_0", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.0/RetransmitRejectMessage.pcap", "retransmitrejectmessage.json", (0, 2, "little", 0))

    def test_sequencemessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV80, "b3_b3derivatives_binaryentrypoint_sbe_v8_0", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.0/SequenceMessage.pcap", "sequencemessage.json", (0, 2, "little", 0))

    def test_terminatemessage(self):
        self.capture(B3B3derivativesBinaryentrypointSbeV80, "b3_b3derivatives_binaryentrypoint_sbe_v8_0", "omi-data-packets/B3/B3Derivatives.BinaryEntryPoint.Sbe.v8.0/TerminateMessage.pcap", "terminatemessage.json", (0, 2, "little", 0))


if __name__ == "__main__":
    unittest.main()
