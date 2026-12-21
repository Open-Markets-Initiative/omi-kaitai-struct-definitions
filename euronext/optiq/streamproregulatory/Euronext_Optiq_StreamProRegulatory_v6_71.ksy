# ---------------------------------------------------------------------
# Kaitai struct definition for: Euronext Optiq StreamProRegulatory Sbe v6.71
#
# Protocol:
#   Organization: Euronext
#   Protocol: Stream Pro Regulatory
#   Encoding: Simple Binary Encoding
#   Version: 6.71
#   Date: 10/29/2026
#   Specification: euronextstreampromessagesspecificationsv63710.pdf
#
# Script:
#   Generator: 1.0.0.0
#   License: MIT No Attribution
#   Authors: Omi Developers
#
# Copyright (c) 2026 Scaled Sources LLC.  https://www.scaledsources.com
#
# This kaitai struct definition is contributed to The Open Markets Initiative under
# the license noted above.
#
# The protocol compiler technologies used to produce this file
# are the subject of patents owned by Scaled Sources LLC.  Those patent
# rights are retained and are not transferred by this contribution:
#   https://patents.google.com/patent/US12101388B2/en
#   https://patents.google.com/patent/US20240419416A1/en
#   https://patents.google.com/patent/US20260368281A1/en
#
# Open Markets Initiative website:
#   https://openmarketsinitiative.com
# ---------------------------------------------------------------------

meta:
  id: euronext_optiq_streamproregulatory_sbe_v6_71
  title: Euronext Optiq StreamProRegulatory Sbe v6.71
  license: MIT-0
  endian: le

doc: 'Euronext Euronext Optiq Stream Pro Regulatory Sbe v6.71'
doc-ref: https://connect2.euronext.com/en/membership/resources/it-documentation

seq:
  - id: market_data_packet_header
    type: market_data_packet_header_struct
    doc: 'Stream Pro Market Data Packet Header'
  - id: optiq_message
    type: optiq_message_struct
    repeat: eos
    if: not (market_data_packet_header.packet_flags.compression)
    doc: 'Stream Pro Message'
  - id: optiq_message_lz4
    size-eos: true
    if: market_data_packet_header.packet_flags.compression
    doc: 'Optiq Message, LZ4 converted when market_data_packet_header.packet_flags.compression: the kaitai runtime cannot undo LZ4, so these are its bytes as sent'

types:
  market_data_packet_header_struct:
    seq:
      - id: packet_time
        type: nanosecond_timestamp
        doc: 'Time when the packet is pushed to the clients. Nanoseconds since Unix epoch'
      - id: packet_sequence_number
        type: u4
        doc: 'Each channel has its own PSN sequence'
      - id: packet_flags
        type: packet_flags
        doc: 'Packet Flags'
      - id: channel_id
        type: u2
        doc: 'Identifies the channel'
  packet_flags:
    meta:
      bit-endian: le
    seq:
      - id: compression
        type: b1
        doc: 'body of the packet is compressed'
      - id: mdg_restart_count
        type: b3
        doc: 'Will be set to 0 every morning and incremented for each restart of MDG in the same day'
      - id: psn_high_weight
        type: b3
        doc: 'Packet Sequence Number goes over (2^32)-1. They are PSN high weight bits'
      - id: has_start_of_day_snapshot
        type: b1
        doc: 'Packet contains Start Of Day Snapshot'
      - id: has_end_of_day_snapshot
        type: b1
        doc: 'Packet contains End Of Day Snapshot'
      - id: has_status_message
        type: b1
        doc: 'Packet contains a Health Status (1103) message, Start Of Day (1101) message or End Of Day (1102) message'
      - id: reserved_bits
        type: b6
        doc: 'Bits Reserved for future use'
  optiq_message_struct:
    seq:
      - id: frame
        type: u2
        doc: 'Total bytes of packet including this header'
      - id: message_header
        type: message_header
        doc: 'Optiq Sbe message header — message identifiers and length of message root'
      - id: payload
        size: frame - 10
        type:
          switch-on: message_header.template_id
          cases:
            'template_id::rts_1_pre_trade_transparency_message': rts_1_pre_trade_transparency_message
            'template_id::rts_1_post_trade_transparency_message': rts_1_post_trade_transparency_message
            'template_id::rts_2_post_trade_transparency_message': rts_2_post_trade_transparency_message
            'template_id::channels_configuration_message': channels_configuration_message
  message_header:
    seq:
      - id: block_length
        type: u2
        doc: 'Length of the root of the message contained before repeating groups or variable-length fields'
      - id: template_id
        type: u2
        enum: template_id
        doc: 'Template ID used to encode the message'
      - id: schema_id
        type: u2
        doc: 'Identifier of the schema publishing the message'
      - id: version
        type: u2
        doc: 'Schema version'
  rts_1_pre_trade_transparency_message:
    seq:
      - id: update_date_and_time
        type: str_utf_8_28_nullable
        doc: 'updateDateAndTime. Nullable, No Value = 0'
      - id: instrument_identification_code
        type: str_utf_8_12_nullable
        doc: 'instrumentIdentificationCode. Nullable, No Value = 0'
      - id: side
        type: str_utf_8_4_nullable
        doc: 'side. Nullable, No Value = 0'
      - id: market_maker
        type: str_utf_8_20_nullable
        doc: 'marketMaker. Nullable, No Value = 0'
      - id: price
        type: str_utf_8_20_nullable
        doc: 'price. Nullable, No Value = 0'
      - id: price_currency
        type: str_utf_8_3_nullable
        doc: 'priceCurrency. Nullable, No Value = 0'
      - id: price_notation
        type: str_utf_8_4_nullable
        doc: 'priceNotation. Nullable, No Value = 0'
      - id: quantity
        type: str_utf_8_20_nullable
        doc: 'quantity. Nullable, No Value = 0'
      - id: quantity_currency
        type: str_utf_8_3_nullable
        doc: 'quantityCurrency. Nullable, No Value = 0'
      - id: aggregated_number_of_orders_and_quotes
        type: str_utf_8_18_nullable
        doc: 'aggregatedNumberOfOrdersAndQuotes. Nullable, No Value = 0'
      - id: venue
        type: str_utf_8_4_nullable
        doc: 'venue. Nullable, No Value = 0'
      - id: trading_system_type
        type: str_utf_8_4_nullable
        doc: 'tradingSystemType. Nullable, No Value = 0'
      - id: trading_phase
        type: str_utf_8_4_nullable
        doc: 'tradingPhase. Nullable, No Value = 0'
      - id: publication_date_and_time
        type: str_utf_8_28_nullable
        doc: 'publicationDateAndTime. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 172
        doc: 'Bytes the stated block holds beyond the 172 this version reads'
  rts_1_post_trade_transparency_message:
    seq:
      - id: trading_date_and_time
        type: str_utf_8_28_nullable
        doc: 'tradingDateAndTime. Nullable, No Value = 0'
      - id: instrument_identification_code
        type: str_utf_8_12_nullable
        doc: 'instrumentIdentificationCode. Nullable, No Value = 0'
      - id: price
        type: str_utf_8_20_nullable
        doc: 'price. Nullable, No Value = 0'
      - id: missing_price
        type: str_utf_8_4_nullable
        doc: 'missingPrice. Nullable, No Value = 0'
      - id: price_currency
        type: str_utf_8_3_nullable
        doc: 'priceCurrency. Nullable, No Value = 0'
      - id: price_notation
        type: str_utf_8_4_nullable
        doc: 'priceNotation. Nullable, No Value = 0'
      - id: quantity
        type: str_utf_8_20_nullable
        doc: 'quantity. Nullable, No Value = 0'
      - id: venue_of_execution
        type: str_utf_8_4_nullable
        doc: 'venueOfExecution. Nullable, No Value = 0'
      - id: third_country_trading_venue_execution
        type: str_utf_8_4_nullable
        doc: 'thirdCountryTradingVenueExecution. Nullable, No Value = 0'
      - id: trading_system_type
        type: str_utf_8_4_nullable
        doc: 'tradingSystemType. Nullable, No Value = 0'
      - id: publication_date_and_time
        type: str_utf_8_28_nullable
        doc: 'publicationDateAndTime. Nullable, No Value = 0'
      - id: venue_of_publication
        type: str_utf_8_4_nullable
        doc: 'venueOfPublication. Nullable, No Value = 0'
      - id: transaction_identification_code
        type: str_utf_8_52_nullable
        doc: 'transactionIdentificationCode. Nullable, No Value = 0'
      - id: flags
        type: str_utf_8_100_nullable
        doc: 'flags. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 287
        doc: 'Bytes the stated block holds beyond the 287 this version reads'
  rts_2_post_trade_transparency_message:
    seq:
      - id: trading_date_and_time
        type: str_utf_8_28_nullable
        doc: 'tradingDateAndTime. Nullable, No Value = 0'
      - id: instrument_identification_code
        type: str_utf_8_12_nullable
        doc: 'instrumentIdentificationCode. Nullable, No Value = 0'
      - id: price
        type: str_utf_8_20_nullable
        doc: 'price. Nullable, No Value = 0'
      - id: missing_price
        type: str_utf_8_4_nullable
        doc: 'missingPrice. Nullable, No Value = 0'
      - id: price_currency
        type: str_utf_8_3_nullable
        doc: 'priceCurrency. Nullable, No Value = 0'
      - id: price_notation
        type: str_utf_8_4_nullable
        doc: 'priceNotation. Nullable, No Value = 0'
      - id: quantity
        type: str_utf_8_20_nullable
        doc: 'quantity. Nullable, No Value = 0'
      - id: quantity_in_measurement_unit
        type: str_utf_8_20_nullable
        doc: 'quantityInMeasurementUnit. Nullable, No Value = 0'
      - id: notation_of_the_quantity_in_measurement_unit
        type: str_utf_8_4_nullable
        doc: 'notationOfTheQuantityInMeasurementUnit. Nullable, No Value = 0'
      - id: notional_amount
        type: str_utf_8_20_nullable
        doc: 'notionalAmount. Nullable, No Value = 0'
      - id: notional_currency
        type: str_utf_8_3_nullable
        doc: 'notionalCurrency. Nullable, No Value = 0'
      - id: venue_of_execution
        type: str_utf_8_4_nullable
        doc: 'venueOfExecution. Nullable, No Value = 0'
      - id: third_country_trading_venue_execution
        type: str_utf_8_4_nullable
        doc: 'thirdCountryTradingVenueExecution. Nullable, No Value = 0'
      - id: publication_date_and_time
        type: str_utf_8_28_nullable
        doc: 'publicationDateAndTime. Nullable, No Value = 0'
      - id: venue_of_publication
        type: str_utf_8_4_nullable
        doc: 'venueOfPublication. Nullable, No Value = 0'
      - id: transaction_identification_code
        type: str_utf_8_52_nullable
        doc: 'transactionIdentificationCode. Nullable, No Value = 0'
      - id: transaction_to_be_cleared
        type: str_utf_8_5_nullable
        doc: 'transactionToBeCleared. Nullable, No Value = 0'
      - id: flags
        type: str_utf_8_100_nullable
        doc: 'flags. Nullable, No Value = 0'
      - id: trading_system
        type: str_utf_8_4_nullable
        doc: 'tradingSystem. Nullable, No Value = 0'
      - id: number_of_transactions
        type: str_utf_8_20_nullable
        doc: 'numberOfTransactions. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 359
        doc: 'Bytes the stated block holds beyond the 359 this version reads'
  channels_configuration_message:
    seq:
      - id: message_name
        type: str
        size: 255
        encoding: UTF-8
        doc: 'messageName'
      - id: session_trading_day
        type: epoch_date_u2
        doc: 'sessionTradingDay. Days since Unix epoch'
      - id: kafka_topic_name
        type: str
        size: 20
        encoding: UTF-8
        doc: 'kafkaTopicName'
      - id: kafka_topic_content_label
        type: str
        size: 255
        encoding: UTF-8
        doc: 'kafkaTopicContentLabel'
      - id: data_set_family
        type: str
        size: 255
        encoding: UTF-8
        doc: 'dataSetFamily'
      - id: environment
        type: u1_nullable
        doc: 'environment. Nullable, No Value = 255'
      - id: partition_number
        type: u1_nullable
        doc: 'partitionNumber. Nullable, No Value = 255'
      - id: optiq_segment
        type: u1_nullable
        doc: 'optiqSegment. Nullable, No Value = 255'
      - id: subsegment
        type: u1_nullable
        doc: 'subsegment. Nullable, No Value = 255'
      - id: channel_type
        type: u1_nullable
        doc: 'channelType. Nullable, No Value = 255'
      - id: emitter_type
        type: u1_nullable
        doc: 'emitterType. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.message_header.block_length - 793
        doc: 'Bytes the stated block holds beyond the 793 this version reads'
  nanosecond_timestamp:
    seq:
      - id: time
        type: s8
    instances:
      hour:
        value: time / 3600000000000 % 24
      minute:
        value: time / 60000000000 % 60
      second:
        value: time / 1000000000 % 60
      millisecond:
        value: time / 1000000 % 1000
  str_utf_8_28_nullable:
    seq:
      - id: value
        size: 28
    instances:
      text:
        value: value.to_s("UTF-8")
      is_null:
        value: value[0] == 0
  str_utf_8_12_nullable:
    seq:
      - id: value
        size: 12
    instances:
      text:
        value: value.to_s("UTF-8")
      is_null:
        value: value[0] == 0
  str_utf_8_4_nullable:
    seq:
      - id: value
        size: 4
    instances:
      text:
        value: value.to_s("UTF-8")
      is_null:
        value: value[0] == 0
  str_utf_8_20_nullable:
    seq:
      - id: value
        size: 20
    instances:
      text:
        value: value.to_s("UTF-8")
      is_null:
        value: value[0] == 0
  str_utf_8_3_nullable:
    seq:
      - id: value
        size: 3
    instances:
      text:
        value: value.to_s("UTF-8")
      is_null:
        value: value[0] == 0
  str_utf_8_18_nullable:
    seq:
      - id: value
        size: 18
    instances:
      text:
        value: value.to_s("UTF-8")
      is_null:
        value: value[0] == 0
  str_utf_8_52_nullable:
    seq:
      - id: value
        size: 52
    instances:
      text:
        value: value.to_s("UTF-8")
      is_null:
        value: value[0] == 0
  str_utf_8_100_nullable:
    seq:
      - id: value
        size: 100
    instances:
      text:
        value: value.to_s("UTF-8")
      is_null:
        value: value[0] == 0
  str_utf_8_5_nullable:
    seq:
      - id: value
        size: 5
    instances:
      text:
        value: value.to_s("UTF-8")
      is_null:
        value: value[0] == 0
  epoch_date_u2:
    seq:
      - id: days
        type: u2
    instances:
      unix_seconds:
        value: days * 86400
  u1_nullable:
    seq:
      - id: value
        type: u1
    instances:
      is_null:
        value: value == 255

enums:
  template_id:
    1103:
      id: 'health_status_message'
      doc: 'HealthStatus'
    802:
      id: 'rts_1_pre_trade_transparency_message'
      doc: 'Rts 1 Pre Trade Transparency Message'
    803:
      id: 'rts_1_post_trade_transparency_message'
      doc: 'Rts 1 Post Trade Transparency Message'
    804:
      id: 'rts_2_post_trade_transparency_message'
      doc: 'Rts 2 Post Trade Transparency Message'
    805:
      id: 'channels_configuration_message'
      doc: 'ChannelsConfigurationMessage'
  environment:
    1:
      id: 'prod'
      doc: 'PROD'
    2:
      id: 'veua'
      doc: 'vEUA'
    3:
      id: 'peua'
      doc: 'pEUA'
    4:
      id: 'qaint'
      doc: 'QAINT'
  optiq_segment:
    1:
      id: 'equities'
      doc: 'Equities'
    2:
      id: 'funds'
      doc: 'Funds'
    3:
      id: 'fixed_income'
      doc: 'Fixed_Income'
    4:
      id: 'warrants_and_certificates'
      doc: 'Warrants_and_Certificates'
    5:
      id: 'bourse_de_luxembourg'
      doc: 'Bourse_de_Luxembourg'
    6:
      id: 'options'
      doc: 'Options'
    7:
      id: 'futures'
      doc: 'Futures'
    8:
      id: 'commodities'
      doc: 'Commodities'
    9:
      id: 'indices'
      doc: 'Indices'
    10:
      id: 'trade_reporting_and_publication'
      doc: 'Trade_Reporting_and_Publication'
    14:
      id: 'block'
      doc: 'Block'
    11:
      id: 'index_derivatives'
      doc: 'Index_Derivatives'
    12:
      id: 'equity_derivatives'
      doc: 'Equity_Derivatives'
    13:
      id: 'financial_derivatives'
      doc: 'Financial_Derivatives'
    15:
      id: 'forex'
      doc: 'Forex'
    16:
      id: 'ibf'
      doc: 'IBF'
    25:
      id: 'scottish_stock_exchange'
      doc: 'Scottish_Stock_Exchange'
    98:
      id: 'cross_segment_derivatives'
      doc: 'Cross_Segment_Derivatives'
    99:
      id: 'cross_segment_cash'
      doc: 'Cross_Segment_Cash'
  subsegment:
    1:
      id: 'funds'
      doc: 'Funds'
    2:
      id: 'fixed_income'
      doc: 'FixedIncome'
    3:
      id: 'bourse_de_luxembourg'
      doc: 'BourseDeLuxembourg'
    4:
      id: 'warrantsand_certificates'
      doc: 'WarrantsandCertificates'
    5:
      id: 'equities_france'
      doc: 'EquitiesFrance'
    6:
      id: 'equities_netherlands'
      doc: 'EquitiesNetherlands'
    7:
      id: 'equities_belgium'
      doc: 'EquitiesBelgium'
    8:
      id: 'equities_portugal'
      doc: 'EquitiesPortugal'
    9:
      id: 'equities_dublin'
      doc: 'EquitiesDublin'
    10:
      id: 'equities_norway'
      doc: 'EquitiesNorway'
    11:
      id: 'bestof_book'
      doc: 'BestofBook'
    12:
      id: 'fixed_income_nordic_abm'
      doc: 'FixedIncomeNordicABM'
    13:
      id: 'euronext_indices'
      doc: 'EuronextIndices'
    14:
      id: 'euronexti_na_vs'
      doc: 'EuronextiNAVs'
    15:
      id: 'euronext_dublin_indices'
      doc: 'EuronextDublinIndices'
    16:
      id: 'commodity_derivatives'
      doc: 'CommodityDerivatives'
    17:
      id: 'currency_derivatives'
      doc: 'CurrencyDerivatives'
    18:
      id: 'equities_italy'
      doc: 'EquitiesItaly'
    19:
      id: 'equities_tah'
      doc: 'EquitiesTAH'
    20:
      id: 'equity_derivatives_france'
      doc: 'EquityDerivativesFrance'
    21:
      id: 'equity_derivatives_netherlands'
      doc: 'EquityDerivativesNetherlands'
    22:
      id: 'equity_derivatives_other'
      doc: 'EquityDerivativesOther'
    23:
      id: 'index_options_france'
      doc: 'IndexOptionsFrance'
    24:
      id: 'index_options_netherlands'
      doc: 'IndexOptionsNetherlands'
    25:
      id: 'index_derivatives_other'
      doc: 'IndexDerivativesOther'
    26:
      id: 'index_futures_france'
      doc: 'IndexFuturesFrance'
    27:
      id: 'index_futures_netherlands'
      doc: 'IndexFuturesNetherlands'
    28:
      id: 'index_futures_italy'
      doc: 'IndexFuturesItaly'
    29:
      id: 'apasi_quotes'
      doc: 'APASIQuotes'
    30:
      id: 'apa_trade_publication'
      doc: 'APATradePublication'
    31:
      id: 'best_of_book_funds'
      doc: 'BestOfBookFunds'
    32:
      id: 'etf_access'
      doc: 'ETFAccess'
    33:
      id: 'block'
      doc: 'Block'
    34:
      id: 'forex'
      doc: 'Forex'
    35:
      id: 'irish_bondsand_funds'
      doc: 'IrishBondsandFunds'
    36:
      id: 'equity_derivatives_italy'
      doc: 'EquityDerivativesItaly'
    37:
      id: 'index_options_italy'
      doc: 'IndexOptionsItaly'
    38:
      id: 'commodity_energies'
      doc: 'CommodityEnergies'
    39:
      id: 'funds_etf_italy'
      doc: 'FundsETFItaly'
    40:
      id: 'fixed_income_italy'
      doc: 'FixedIncomeItaly'
    41:
      id: 'warrants_italy'
      doc: 'WarrantsItaly'
    42:
      id: 'fixed_income_etlx'
      doc: 'FixedIncomeETLX'
    43:
      id: 'warrants_etlx'
      doc: 'WarrantsETLX'
    44:
      id: 'equities_etlx'
      doc: 'EquitiesETLX'
    45:
      id: 'equities_gem'
      doc: 'EquitiesGEM'
    46:
      id: 'equities_ipo_france'
      doc: 'EquitiesIPOFrance'
    50:
      id: 'funds_greece'
      doc: 'FundsGreece'
    51:
      id: 'equities_greece'
      doc: 'EquitiesGreece'
    52:
      id: 'equity_derivatives_greece'
      doc: 'EquityDerivativesGreece'
    53:
      id: 'index_derivatives_greece'
      doc: 'IndexDerivativesGreece'
    150:
      id: 'equities_sse'
      doc: 'EquitiesSSE'
  channel_type:
    1:
      id: 'full_order_book_order_update_message'
      doc: 'Full_Order_Book_Order_Update_message'
    2:
      id: 'full_order_book_market_update_message'
      doc: 'Full_Order_Book_Market_Update_message'
    3:
      id: 'indices_and_referential_channel'
      doc: 'Indices_and_referential_channel'
    4:
      id: 'trades_and_referential_channel'
      doc: 'Trades_and_referential_channel'
    5:
      id: 'best_bid_and_best_offer_channel'
      doc: 'Best_Bid_and_Best_Offer_channel'
    6:
      id: 'apa_si_quotes_channel'
      doc: 'APA_SI_Quotes_channel'
    7:
      id: 'apa_trade_publication_channel'
      doc: 'APA_Trade_Publication_channel'
    8:
      id: 'synapse_trades_channel'
      doc: 'Synapse_Trades_channel'
    9:
      id: 'block_channel'
      doc: 'Block_channel'
  emitter_type:
    1:
      id: 'real_time'
      doc: 'Real_Time'
    2:
      id: 'snapshot'
      doc: 'Snapshot'

