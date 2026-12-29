# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from moex_spectra_optinfoincremental_simba_v8_0_0 import MoexSpectraOptinfoincrementalSimbaV800


class MoexSpectraOptinfoincrementalSimbaV800Tests(canonical.Tests):

    VALUES = ".github/tests/values/moex_spectra_optinfoincremental_simba_v8_0_0"

    def test_heartbeatmessage(self):
        self.capture(MoexSpectraOptinfoincrementalSimbaV800, "moex_spectra_optinfoincremental_simba_v8_0_0", "omi-data-packets/Moex/Spectra.OptInfoIncremental.Simba.v8.0.0/HeartbeatMessage.pcap", "heartbeatmessage.json")

    def test_securitydefinitionupdatereportmessage(self):
        self.capture(MoexSpectraOptinfoincrementalSimbaV800, "moex_spectra_optinfoincremental_simba_v8_0_0", "omi-data-packets/Moex/Spectra.OptInfoIncremental.Simba.v8.0.0/SecurityDefinitionUpdateReportMessage.pcap", "securitydefinitionupdatereportmessage.json")

    def test_securitygroupstatusmessage(self):
        self.capture(MoexSpectraOptinfoincrementalSimbaV800, "moex_spectra_optinfoincremental_simba_v8_0_0", "omi-data-packets/Moex/Spectra.OptInfoIncremental.Simba.v8.0.0/SecurityGroupStatusMessage.pcap", "securitygroupstatusmessage.json")

    def test_securitymassstatusmessage(self):
        self.capture(MoexSpectraOptinfoincrementalSimbaV800, "moex_spectra_optinfoincremental_simba_v8_0_0", "omi-data-packets/Moex/Spectra.OptInfoIncremental.Simba.v8.0.0/SecurityMassStatusMessage.pcap", "securitymassstatusmessage.json")

    def test_tradingsessionstatusmessage(self):
        self.capture(MoexSpectraOptinfoincrementalSimbaV800, "moex_spectra_optinfoincremental_simba_v8_0_0", "omi-data-packets/Moex/Spectra.OptInfoIncremental.Simba.v8.0.0/TradingSessionStatusMessage.pcap", "tradingsessionstatusmessage.json")


if __name__ == "__main__":
    unittest.main()
