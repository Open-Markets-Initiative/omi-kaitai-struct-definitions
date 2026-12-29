# Generated Kaitai Struct definition tests: captures from omi-data-packets

import sys
import unittest

sys.path.insert(0, "generated/python")

import canonical

from jpx_tseequities_indexstatistics_flex_v19_5 import JpxTseequitiesIndexstatisticsFlexV195


class JpxTseequitiesIndexstatisticsFlexV195Tests(canonical.Tests):

    VALUES = ".github/tests/values/jpx_tseequities_indexstatistics_flex_v19_5"

    def test_controlmessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/ControlMessage.pcap", "controlmessage.json")

    def test_estimatedtotaltradingvolumemessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/EstimatedTotalTradingVolumeMessage.pcap", "estimatedtotaltradingvolumemessage.json")

    def test_estimatedtotalturnovermessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/EstimatedTotalTurnoverMessage.pcap", "estimatedtotalturnovermessage.json")

    def test_indexopenhighlowandclosingpricesmessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/IndexOpenHighLowAndClosingPricesMessage.pcap", "indexopenhighlowandclosingpricesmessage.json")

    def test_japaneseyencbindicatormessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/JapaneseYenCbIndicatorMessage.pcap", "japaneseyencbindicatormessage.json")

    def test_marketvaluemessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/MarketValueMessage.pcap", "marketvaluemessage.json")

    def test_numberofgainersdeclinersmessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/NumberOfGainersDeclinersMessage.pcap", "numberofgainersdeclinersmessage.json")

    def test_rankingbynetchangeratemessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByNetChangeRateMessage.pcap", "rankingbynetchangeratemessage.json")

    def test_rankingbytradingvolumemessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByTradingVolumeMessage.pcap", "rankingbytradingvolumemessage.json")

    def test_rankingbyturnovermessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByTurnoverMessage.pcap", "rankingbyturnovermessage.json")

    def test_simplestockpriceaveragebyindustrymessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleStockPriceAverageByIndustryMessage.pcap", "simplestockpriceaveragebyindustrymessage.json")

    def test_simplestockpriceaveragemessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleStockPriceAverageMessage.pcap", "simplestockpriceaveragemessage.json")

    def test_simpleyieldmessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleYieldMessage.pcap", "simpleyieldmessage.json")

    def test_vwapbymarketmessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/VwapByMarketMessage.pcap", "vwapbymarketmessage.json")

    def test_weightedstockpriceaveragemessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/WeightedStockPriceAverageMessage.pcap", "weightedstockpriceaveragemessage.json")

    def test_weightedyieldmessage(self):
        self.capture(JpxTseequitiesIndexstatisticsFlexV195, "jpx_tseequities_indexstatistics_flex_v19_5", "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/WeightedYieldMessage.pcap", "weightedyieldmessage.json")


if __name__ == "__main__":
    unittest.main()
