# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import payloads

from jpx_tseequities_indexstatistics_flex_v19_5 import JpxTseequitiesIndexstatisticsFlexV195


class JpxTseequitiesIndexstatisticsFlexV195Tests(unittest.TestCase):

    def test_controlmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/ControlMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_estimatedtotaltradingvolumemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/EstimatedTotalTradingVolumeMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_estimatedtotalturnovermessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/EstimatedTotalTurnoverMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_indexopenhighlowandclosingpricesmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/IndexOpenHighLowAndClosingPricesMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_japaneseyencbindicatormessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/JapaneseYenCbIndicatorMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_marketvaluemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/MarketValueMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_numberofgainersdeclinersmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/NumberOfGainersDeclinersMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_rankingbynetchangeratemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByNetChangeRateMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_rankingbytradingvolumemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByTradingVolumeMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_rankingbyturnovermessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByTurnoverMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_simplestockpriceaveragebyindustrymessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleStockPriceAverageByIndustryMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_simplestockpriceaveragemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleStockPriceAverageMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_simpleyieldmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleYieldMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_vwapbymarketmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/VwapByMarketMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_weightedstockpriceaveragemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/WeightedStockPriceAverageMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())

    def test_weightedyieldmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/WeightedYieldMessage.pcap"):
            parsed = JpxTseequitiesIndexstatisticsFlexV195.from_bytes(payload)
            self.assertTrue(parsed._io.is_eof())


if __name__ == "__main__":
    unittest.main()
