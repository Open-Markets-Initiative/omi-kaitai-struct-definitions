# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from iex_iexequities_tops_iextp_v1_56 import IexIexequitiesTopsIextpV156


class IexIexequitiesTopsIextpV156Tests(canonical.Tests):

    VALUES = ".github/tests/values/iex_iexequities_tops_iextp_v1_56"

    def test_quoteupdatemessage(self):
        self.capture(IexIexequitiesTopsIextpV156, "iex_iexequities_tops_iextp_v1_56", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.56/QuoteUpdateMessage.pcap", "quoteupdatemessage.json")

    def test_tradereportmessage(self):
        self.capture(IexIexequitiesTopsIextpV156, "iex_iexequities_tops_iextp_v1_56", "omi-data-packets/Iex/IexEquities.Tops.IexTp.v1.56/TradeReportMessage.pcap", "tradereportmessage.json")


if __name__ == "__main__":
    unittest.main()
