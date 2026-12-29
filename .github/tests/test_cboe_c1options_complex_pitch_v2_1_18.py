# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_c1options_complex_pitch_v2_1_18 import CboeC1optionsComplexPitchV2118


class CboeC1optionsComplexPitchV2118Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_c1options_complex_pitch_v2_1_18"

    def test_auctioncancelmessage(self):
        self.capture(CboeC1optionsComplexPitchV2118, "cboe_c1options_complex_pitch_v2_1_18", "omi-data-packets/Cboe/C1Options.Complex.Pitch.v2.1.18/AuctionCancelMessage.pcap", "auctioncancelmessage.json")

    def test_auctionnotificationmessage(self):
        self.capture(CboeC1optionsComplexPitchV2118, "cboe_c1options_complex_pitch_v2_1_18", "omi-data-packets/Cboe/C1Options.Complex.Pitch.v2.1.18/AuctionNotificationMessage.pcap", "auctionnotificationmessage.json")

    def test_auctionupdatemessage(self):
        self.capture(CboeC1optionsComplexPitchV2118, "cboe_c1options_complex_pitch_v2_1_18", "omi-data-packets/Cboe/C1Options.Complex.Pitch.v2.1.18/AuctionUpdateMessage.pcap", "auctionupdatemessage.json")

    def test_complexinstrumentdefinitionexpandedmessage(self):
        self.capture(CboeC1optionsComplexPitchV2118, "cboe_c1options_complex_pitch_v2_1_18", "omi-data-packets/Cboe/C1Options.Complex.Pitch.v2.1.18/ComplexInstrumentDefinitionExpandedMessage.pcap", "complexinstrumentdefinitionexpandedmessage.json")

    def test_deleteordermessage(self):
        self.capture(CboeC1optionsComplexPitchV2118, "cboe_c1options_complex_pitch_v2_1_18", "omi-data-packets/Cboe/C1Options.Complex.Pitch.v2.1.18/DeleteOrderMessage.pcap", "deleteordermessage.json")

    def test_heartbeat(self):
        self.capture(CboeC1optionsComplexPitchV2118, "cboe_c1options_complex_pitch_v2_1_18", "omi-data-packets/Cboe/C1Options.Complex.Pitch.v2.1.18/Heartbeat.pcap", "heartbeat.json")

    def test_modifyordershortmessage(self):
        self.capture(CboeC1optionsComplexPitchV2118, "cboe_c1options_complex_pitch_v2_1_18", "omi-data-packets/Cboe/C1Options.Complex.Pitch.v2.1.18/ModifyOrderShortMessage.pcap", "modifyordershortmessage.json")

    def test_orderexecutedmessage(self):
        self.capture(CboeC1optionsComplexPitchV2118, "cboe_c1options_complex_pitch_v2_1_18", "omi-data-packets/Cboe/C1Options.Complex.Pitch.v2.1.18/OrderExecutedMessage.pcap", "orderexecutedmessage.json")

    def test_symbolmappingmessage(self):
        self.capture(CboeC1optionsComplexPitchV2118, "cboe_c1options_complex_pitch_v2_1_18", "omi-data-packets/Cboe/C1Options.Complex.Pitch.v2.1.18/SymbolMappingMessage.pcap", "symbolmappingmessage.json")

    def test_timemessage(self):
        self.capture(CboeC1optionsComplexPitchV2118, "cboe_c1options_complex_pitch_v2_1_18", "omi-data-packets/Cboe/C1Options.Complex.Pitch.v2.1.18/TimeMessage.pcap", "timemessage.json")


if __name__ == "__main__":
    unittest.main()
