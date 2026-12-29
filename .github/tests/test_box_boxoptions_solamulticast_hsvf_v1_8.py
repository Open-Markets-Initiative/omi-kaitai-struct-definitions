# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from box_boxoptions_solamulticast_hsvf_v1_8 import BoxBoxoptionsSolamulticastHsvfV18


class BoxBoxoptionsSolamulticastHsvfV18Tests(canonical.Tests):

    VALUES = ".github/tests/values/box_boxoptions_solamulticast_hsvf_v1_8"

    def test_optionquotemessage(self):
        self.capture(BoxBoxoptionsSolamulticastHsvfV18, "box_boxoptions_solamulticast_hsvf_v1_8", "omi-data-packets/Box/BoxOptions.SolaMulticast.Hsvf.v1.8/OptionQuoteMessage.pcap", "optionquotemessage.json")


if __name__ == "__main__":
    unittest.main()
