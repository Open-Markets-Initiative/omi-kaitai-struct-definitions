# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from cboe_bzxequities_binaryorderentry_boe_v2_4_55 import CboeBzxequitiesBinaryorderentryBoeV2455


class CboeBzxequitiesBinaryorderentryBoeV2455Tests(canonical.Tests):

    VALUES = ".github/tests/values/cboe_bzxequities_binaryorderentry_boe_v2_4_55"

    def test_cancelordermessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/CancelOrderMessage.pcap", "cancelordermessage.json", (2, 2, "little", 2))

    def test_cancelrejectedmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/CancelRejectedMessage.pcap", "cancelrejectedmessage.json", (2, 2, "little", 2))

    def test_clientheartbeatmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/ClientHeartbeatMessage.pcap", "clientheartbeatmessage.json", (2, 2, "little", 2))

    def test_loginrequestmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/LoginRequestMessage.pcap", "loginrequestmessage.json", (2, 2, "little", 2))

    def test_loginresponsemessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/LoginResponseMessage.pcap", "loginresponsemessage.json", (2, 2, "little", 2))

    def test_logoutmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/LogoutMessage.pcap", "logoutmessage.json", (2, 2, "little", 2))

    def test_logoutrequestmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/LogoutRequestMessage.pcap", "logoutrequestmessage.json", (2, 2, "little", 2))

    def test_masscancelacknowledgmentmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/MassCancelAcknowledgmentMessage.pcap", "masscancelacknowledgmentmessage.json", (2, 2, "little", 2))

    def test_minimalorderacknowledgementmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/MinimalOrderAcknowledgementMessage.pcap", "minimalorderacknowledgementmessage.json", (2, 2, "little", 2))

    def test_modifyordermessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/ModifyOrderMessage.pcap", "modifyordermessage.json", (2, 2, "little", 2))

    def test_newordermessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/NewOrderMessage.pcap", "newordermessage.json", (2, 2, "little", 2))

    def test_orderacknowledgmentmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/OrderAcknowledgmentMessage.pcap", "orderacknowledgmentmessage.json", (2, 2, "little", 2))

    def test_ordercancelledmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/OrderCancelledMessage.pcap", "ordercancelledmessage.json", (2, 2, "little", 2))

    def test_orderexecutionmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/OrderExecutionMessage.pcap", "orderexecutionmessage.json", (2, 2, "little", 2))

    def test_ordermodifiedmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/OrderModifiedMessage.pcap", "ordermodifiedmessage.json", (2, 2, "little", 2))

    def test_orderrejectedmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/OrderRejectedMessage.pcap", "orderrejectedmessage.json", (2, 2, "little", 2))

    def test_orderrestatedmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/OrderRestatedMessage.pcap", "orderrestatedmessage.json", (2, 2, "little", 2))

    def test_purgeordersmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/PurgeOrdersMessage.pcap", "purgeordersmessage.json", (2, 2, "little", 2))

    def test_purgerejectedmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/PurgeRejectedMessage.pcap", "purgerejectedmessage.json", (2, 2, "little", 2))

    def test_replaycompletemessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/ReplayCompleteMessage.pcap", "replaycompletemessage.json", (2, 2, "little", 2))

    def test_serverheartbeatmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/ServerHeartbeatMessage.pcap", "serverheartbeatmessage.json", (2, 2, "little", 2))

    def test_tradecancelorcorrectmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/TradeCancelOrCorrectMessage.pcap", "tradecancelorcorrectmessage.json", (2, 2, "little", 2))

    def test_usermodifyrejectedmessage(self):
        self.capture(CboeBzxequitiesBinaryorderentryBoeV2455, "cboe_bzxequities_binaryorderentry_boe_v2_4_55", "omi-data-packets/Cboe/BzxEquities.BinaryOrderEntry.Boe.v2.4.55/UserModifyRejectedMessage.pcap", "usermodifyrejectedmessage.json", (2, 2, "little", 2))


if __name__ == "__main__":
    unittest.main()
