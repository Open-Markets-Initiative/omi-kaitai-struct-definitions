# ---------------------------------------------------------------------
# Kaitai struct definition for: Lseg Turquoise Mifid2PostTrade Gtp v26.3
#
# Protocol:
#   Organization: London Stock Exchange
#   Protocol: MiFID II Post Trade
#   Encoding: Group Ticker Plant
#   Version: 26.3
#   Date: 03/03/2026
#   Specification: gtp-002-technical-guide-turquoise-issue-26-3.pdf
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
  id: lseg_turquoise_mifid2posttrade_gtp_v26_3
  title: Lseg Turquoise Mifid2PostTrade Gtp v26.3
  license: MIT-0
  endian: le

doc: 'London Stock Exchange Turquoise MiFID II Post Trade Gtp v26.3'
doc-ref: https://www.londonstockexchange.com/resources/equities-trading-resources/gtp-technical-specifications

seq:
  - id: unit_header
    type: unit_header_struct
  - id: message
    type: message_struct
    repeat: expr
    repeat-expr: unit_header.message_count

types:
  unit_header_struct:
    seq:
      - id: length
        type: u2
        doc: 'Length of the message block including the header and all payload messages'
      - id: message_count
        type: u1
        doc: 'Number of payload messages that will follow the header'
      - id: market_data_group
        type: str
        size: 1
        encoding: ASCII
        doc: 'Identity of the market data group the payload messages relate to'
      - id: sequence_number
        type: u4
        doc: 'Sequence number of the first payload message'
  message_struct:
    seq:
      - id: message_header
        type: message_header
        doc: 'Gtp Udp Message Header'
      - id: payload
        size: message_header.message_length - 3
        type:
          switch-on: message_header.message_type
          cases:
            'message_type::system_event_message': system_event_message
            'message_type::instrument_directory_message': instrument_directory_message
            'message_type::instrument_status_message': instrument_status_message
            'message_type::mifid_ii_trade_message': mifid_ii_trade_message
            'message_type::mifid_ii_trade_cross_message': mifid_ii_trade_cross_message
  message_header:
    seq:
      - id: message_length
        type: u2
        doc: 'Length of message including this field'
      - id: message_type
        type: u1
        enum: message_type
        doc: 'Code identifying this message type'
  system_event_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Time the message was generated. Nanoseconds since Unix epoch'
      - id: event_code
        type: u1
        enum: event_code
        doc: 'Event Code'
      - id: source_venue
        type: u2
        enum: source_venue
        doc: 'Venue from which market data is received for the instrument'
  instrument_directory_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Time the message was generated. Nanoseconds since Unix epoch'
      - id: instrument
        type: u8
        doc: 'GTP Instrument identifier'
      - id: isin
        type: str_windows_1252_12_nullable
        doc: 'ISIN Code of an instrument'
      - id: allowed_book_types
        type: allowed_book_types
        doc: 'Allowed Book Types Flags'
      - id: source_venue
        type: u2
        enum: source_venue
        doc: 'Venue from which market data is received for the instrument'
      - id: venue_instrument_id
        type: str_windows_1252_11_nullable
        doc: 'MTF symbol used by the source venue. It will contain the suffixes as specified in the table below:'
      - id: tick_id
        type: str_windows_1252_2_nullable
        doc: 'The tick structure applicable for the instrument'
      - id: reserved_8
        size: 8
        doc: 'Reserved for future use'
      - id: dynamic_circuit_breaker_tolerances
        type: decimal_sm8_8
        doc: 'Dynamic Circuit Breaker Tolerance (%) of the instrument. Implied decimal with scale 1e-8'
      - id: static_circuit_breaker_tolerances
        type: decimal_sm8_8
        doc: 'Static Circuit Breaker Tolerance (%) of the instrument. Implied decimal with scale 1e-8'
      - id: segment
        type: str_windows_1252_6_nullable
        doc: 'Segment the instrument is assigned to'
      - id: reserved_12
        size: 12
        doc: 'Reserved for future use'
      - id: security_exchange
        type: str_windows_1252_11_nullable
        doc: 'Market Identifier Code'
      - id: currency
        type: str_windows_1252_3_nullable
        doc: 'Currency Code as per ISO 4217'
      - id: partition_id
        type: str
        size: 1
        encoding: windows-1252
        doc: 'Trading System''s partition in which the instrument is traded'
      - id: reserved_4
        size: 4
        doc: 'Reserved for future use'
      - id: average_daily_turnover_adt
        type: decimal_sm8_4
        doc: 'Not Applicable to Turquoise. Implied decimal with scale 1e-4'
      - id: second_reserved_8
        size: 8
        doc: 'Reserved for future use'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use'
      - id: third_reserved_8
        size: 8
        doc: 'Reserved for future use'
      - id: fourth_reserved_8
        size: 8
        doc: 'Reserved for future use'
  allowed_book_types:
    meta:
      bit-endian: le
    seq:
      - id: unused_3
        type: b3
        doc: 'Unused'
      - id: electronic_order_book
        type: b1
        doc: 'Electronic Order Book'
      - id: unused_4
        type: b4
        doc: 'Unused'
  instrument_status_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Time the message was generated. Nanoseconds since Unix epoch'
      - id: instrument
        type: u8
        doc: 'GTP Instrument identifier'
      - id: source_venue
        type: u2
        enum: source_venue
        doc: 'Venue from which market data is received for the instrument'
      - id: trading_status
        type: u1
        enum: trading_status
        doc: 'Current trading status of the instrument'
      - id: session_change_reason
        type: u1
        enum: session_change_reason
        doc: 'Reason the trading session changed'
      - id: new_end_time
        type: hhmmss_ascii_time
        doc: 'New time the session will end. The field will contain only spaces if Session Change Reason is "0" or the Session Change Reason is not present. New End Time will be in terms of the local time on the server (i.e., not UTC)'
      - id: order_book_type
        type: u1
        enum: order_book_type
        doc: 'Order book the status applies to'
  mifid_ii_trade_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Time the message was generated. Nanoseconds since Unix epoch'
      - id: source_venue
        type: u2
        enum: source_venue
        doc: 'Venue from which market data is received for the instrument'
      - id: instrument
        type: u8
        doc: 'GTP Instrument identifier'
      - id: transaction_identification_code
        type: str_windows_1252_52_nullable
        doc: 'A unique trade identifier. The value will be right aligned'
      - id: trade_type
        type: u1
        enum: trade_type
        doc: 'Trade Type'
      - id: auction_type
        type: u1
        enum: auction_type
        doc: 'Not Applicable to Turquoise'
      - id: mi_fid_price
        type: str_20_nullable
        doc: 'MiFID compliant Price field populated using executed price'
      - id: mi_fid_quantity
        type: str_20_nullable
        doc: 'Number of units of the financial instrument. {DECIMAL-18/17}'
      - id: trading_date_and_time
        type: str_30_nullable
        doc: 'Date and time when the transaction was executed/agreed upon'
      - id: instrument_identification_code_type
        type: str_windows_1252_4_nullable
        doc: 'Instrument Identification Code Type'
      - id: instrument_identification_code
        type: str_windows_1252_12_nullable
        doc: 'Instrument identification number (ISIN code)'
      - id: price_notation
        type: str
        size: 4
        encoding: windows-1252
        pad-right: 0x20
        doc: 'Price Notation'
      - id: price_major_currency
        type: str_windows_1252_3_nullable
        doc: 'Major currency in which the price is expressed (applicable if the price is expressed as monetary value)'
      - id: notional_amount
        type: str_20_nullable
        doc: 'Notional value relevant to the security'
      - id: notional_currency
        type: str_windows_1252_3_nullable
        doc: 'Major currency in which the notional amount is denominated'
      - id: venue_of_execution
        type: str_windows_1252_4_nullable
        doc: 'Identification of the venue where the transaction was executed'
      - id: publication_date_and_time
        type: str_30_nullable
        doc: 'Date and time when the transaction was published'
      - id: pt_ref_price_waiver_flag
        type: str_windows_1252_4_nullable
        doc: 'PT Ref Price Waiver Flag'
      - id: trading_system
        type: str
        size: 4
        encoding: windows-1252
        pad-right: 0x20
        doc: 'Type of trading system where the transaction was executed'
      - id: market_closing_price_flag
        type: str_windows_1252_4_nullable
        doc: 'Market Closing Price Flag'
      - id: pt_algo_trade
        type: str_windows_1252_4_nullable
        doc: 'PT Algo Trade'
      - id: pt_cancellation_flag
        type: str_windows_1252_4_nullable
        doc: 'PT Cancellation Flag'
      - id: pt_amendment_flag
        type: str_windows_1252_4_nullable
        doc: 'PT Amendment Flag'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use'
      - id: reserved_3
        size: 3
        doc: 'Reserved for future use'
      - id: reserved_20
        size: 20
        doc: 'Reserved for future use'
      - id: reserved_4
        size: 4
        doc: 'Reserved for future use'
      - id: trade_qualifier
        type: u1
        enum: trade_qualifier
        doc: 'Trade Qualifier'
      - id: market_mechanism
        type: u1
        enum: market_mechanism
        doc: 'Market Mechanism'
      - id: trading_mode
        type: u1
        enum: trading_mode
        doc: 'Trading Mode'
      - id: transaction_category
        type: u1
        enum: transaction_category
        doc: 'Transaction Category'
      - id: negotiation_indicator
        type: u1
        enum: negotiation_indicator
        doc: 'Negotiation Indicator'
      - id: agency_cross_indicator
        type: u1
        enum: agency_cross_indicator
        doc: 'Agency Cross Indicator'
      - id: modification_indicator
        type: u1
        enum: modification_indicator
        doc: 'Modification Indicator'
      - id: reference_price_indicator
        type: u1
        enum: reference_price_indicator
        doc: 'Reference Price Indicator'
      - id: special_dividend_indicator
        type: u1
        enum: special_dividend_indicator
        doc: 'Special Dividend Indicator'
      - id: off_book_automated_indicator
        type: u1
        enum: off_book_automated_indicator
        doc: 'Off Book Automated Indicator'
      - id: price_formation_indicator
        type: u1
        enum: price_formation_indicator
        doc: 'Price Formation Indicator'
      - id: algorithmic_indicator
        type: u1
        enum: algorithmic_indicator
        doc: 'Algorithmic Indicator'
      - id: post_trade_deferral_reason
        type: u1
        enum: post_trade_deferral_reason
        doc: 'Post-Trade Deferral Reason'
      - id: deferral_enrichment_type
        type: u1
        enum: deferral_enrichment_type
        doc: 'Deferral/ Enrichment Type'
      - id: duplicative_indicator
        type: u1
        enum: duplicative_indicator
        doc: 'Duplicative Indicator'
  mifid_ii_trade_cross_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Time the message was generated. Nanoseconds since Unix epoch'
      - id: source_venue
        type: u2
        enum: source_venue
        doc: 'Venue from which market data is received for the instrument'
      - id: instrument
        type: u8
        doc: 'GTP Instrument identifier'
      - id: transaction_identification_code
        type: str_windows_1252_52_nullable
        doc: 'A unique trade identifier. The value will be right aligned'
      - id: cross_id
        type: str_windows_1252_20_nullable
        doc: 'The unique ID of the BTF Order'
      - id: cross_type
        type: u1
        enum: cross_type
        doc: 'The type of the BTF Order'
      - id: mi_fid_price
        type: str_20_nullable
        doc: 'MiFID compliant Price field populated using executed price'
      - id: mi_fid_quantity
        type: str_20_nullable
        doc: 'Number of units of the financial instrument. {DECIMAL-18/17}'
      - id: trading_date_and_time
        type: str_30_nullable
        doc: 'Date and time when the transaction was executed/agreed upon'
      - id: instrument_identification_code_type
        type: str_windows_1252_4_nullable
        doc: 'Instrument Identification Code Type'
      - id: instrument_identification_code
        type: str_windows_1252_12_nullable
        doc: 'Instrument identification number (ISIN code)'
      - id: price_notation
        type: str
        size: 4
        encoding: windows-1252
        pad-right: 0x20
        doc: 'Price Notation'
      - id: price_major_currency
        type: str_windows_1252_3_nullable
        doc: 'Major currency in which the price is expressed (applicable if the price is expressed as monetary value)'
      - id: notional_amount
        type: str_20_nullable
        doc: 'Notional value relevant to the security'
      - id: notional_currency
        type: str_windows_1252_3_nullable
        doc: 'Major currency in which the notional amount is denominated'
      - id: venue_of_execution
        type: str_windows_1252_4_nullable
        doc: 'Identification of the venue where the transaction was executed'
      - id: publication_date_and_time
        type: str_30_nullable
        doc: 'Date and time when the transaction was published'
      - id: reserved_4
        size: 4
        doc: 'Reserved for future use'
      - id: nt_pre_trade_waiver_flag
        type: str_windows_1252_4_nullable
        doc: 'NT Pre-Trade Waiver Flag'
      - id: pt_algo_trade
        type: str_windows_1252_4_nullable
        doc: 'PT Algo Trade'
      - id: second_reserved_4
        size: 4
        doc: 'Reserved for future use'
      - id: pt_cancellation_flag
        type: str_windows_1252_4_nullable
        doc: 'PT Cancellation Flag'
      - id: pt_amendment_flag
        type: str_windows_1252_4_nullable
        doc: 'PT Amendment Flag'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use'
      - id: reserved_3
        size: 3
        doc: 'Reserved for future use'
      - id: reserved_20
        size: 20
        doc: 'Reserved for future use'
      - id: trading_system
        type: str
        size: 4
        encoding: windows-1252
        pad-right: 0x20
        doc: 'Type of trading system where the transaction was executed'
      - id: market_mechanism
        type: u1
        enum: market_mechanism
        doc: 'Market Mechanism'
      - id: trading_mode
        type: u1
        enum: trading_mode
        doc: 'Trading Mode'
      - id: transaction_category
        type: u1
        enum: transaction_category
        doc: 'Transaction Category'
      - id: negotiation_indicator
        type: u1
        enum: negotiation_indicator
        doc: 'Negotiation Indicator'
      - id: agency_cross_indicator
        type: u1
        enum: agency_cross_indicator
        doc: 'Agency Cross Indicator'
      - id: modification_indicator
        type: u1
        enum: modification_indicator
        doc: 'Modification Indicator'
      - id: reference_price_indicator
        type: u1
        enum: reference_price_indicator
        doc: 'Reference Price Indicator'
      - id: special_dividend_indicator
        type: u1
        enum: special_dividend_indicator
        doc: 'Special Dividend Indicator'
      - id: off_book_automated_indicator
        type: u1
        enum: off_book_automated_indicator
        doc: 'Off Book Automated Indicator'
      - id: price_formation_indicator
        type: u1
        enum: price_formation_indicator
        doc: 'Price Formation Indicator'
      - id: algorithmic_indicator
        type: u1
        enum: algorithmic_indicator
        doc: 'Algorithmic Indicator'
      - id: post_trade_deferral_reason
        type: u1
        enum: post_trade_deferral_reason
        doc: 'Post-Trade Deferral Reason'
      - id: deferral_enrichment_type
        type: u1
        enum: deferral_enrichment_type
        doc: 'Deferral/ Enrichment Type'
      - id: duplicative_indicator
        type: u1
        enum: duplicative_indicator
        doc: 'Duplicative Indicator'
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
  str_windows_1252_12_nullable:
    seq:
      - id: value
        size: 12
    instances:
      text:
        value: value.to_s("windows-1252")
      is_null:
        value: value[0] == 32
  str_windows_1252_11_nullable:
    seq:
      - id: value
        size: 11
    instances:
      text:
        value: value.to_s("windows-1252")
      is_null:
        value: value[0] == 32
  str_windows_1252_2_nullable:
    seq:
      - id: value
        size: 2
    instances:
      text:
        value: value.to_s("windows-1252")
      is_null:
        value: value[0] == 32
  decimal_sm8_8:
    meta:
      bit-endian: le
    seq:
      - id: magnitude
        type: b63
      - id: negative
        type: b1
    instances:
      mantissa:
        value: 'negative ? -(magnitude.as<s8>) : magnitude.as<s8>'
      real:
        value: mantissa / 100000000.0
  str_windows_1252_6_nullable:
    seq:
      - id: value
        size: 6
    instances:
      text:
        value: value.to_s("windows-1252")
      is_null:
        value: value[0] == 32
  str_windows_1252_3_nullable:
    seq:
      - id: value
        size: 3
    instances:
      text:
        value: value.to_s("windows-1252")
      is_null:
        value: value[0] == 32
  decimal_sm8_4:
    meta:
      bit-endian: le
    seq:
      - id: magnitude
        type: b63
      - id: negative
        type: b1
    instances:
      mantissa:
        value: 'negative ? -(magnitude.as<s8>) : magnitude.as<s8>'
      real:
        value: mantissa / 10000.0
  hhmmss_ascii_time:
    seq:
      - id: text
        type: str
        size: 6
        encoding: ASCII
    instances:
      hour:
        value: text.substring(0, 2).to_i
      minute:
        value: text.substring(2, 4).to_i
      second:
        value: text.substring(4, 6).to_i
  str_windows_1252_52_nullable:
    seq:
      - id: value
        size: 52
    instances:
      text:
        value: value.to_s("windows-1252")
      is_null:
        value: value[0] == 32
  str_20_nullable:
    seq:
      - id: value
        size: 20
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_30_nullable:
    seq:
      - id: value
        size: 30
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_windows_1252_4_nullable:
    seq:
      - id: value
        size: 4
    instances:
      text:
        value: value.to_s("windows-1252")
      is_null:
        value: value[0] == 32
  str_windows_1252_20_nullable:
    seq:
      - id: value
        size: 20
    instances:
      text:
        value: value.to_s("windows-1252")
      is_null:
        value: value[0] == 32

enums:
  message_type:
    0x53:
      id: 'system_event_message'
      doc: 'Sent to indicate the start and end of the day.'
    0x70:
      id: 'instrument_directory_message'
      doc: 'Used to disseminate a common and limited set of data for all configured instrument types, except strategy instruments, on the real-time channels'
    0x48:
      id: 'instrument_status_message'
      doc: 'Used to communicate scheduled and unscheduled session changes'
    0x51:
      id: 'mifid_ii_trade_message'
      doc: 'Sent to represent different types of MiFID compliant trades published by markets'
    0x56:
      id: 'mifid_ii_trade_cross_message'
      doc: 'Sent to indicate a MiFID compliant cross trade'
  event_code:
    0x43:
      id: 'end_of_day'
      doc: 'End Of Day'
    0x4f:
      id: 'start_of_day'
      doc: 'Start Of Day'
  source_venue:
    5:
      id: 'turquoise_lit_order_book_tghl'
      doc: 'Turquoise Lit Order Book'
    6:
      id: 'turquoise_dark_order_book_tghl'
      doc: 'Turquoise Plato Order Book'
    12:
      id: 'turquoise_periodic_auctions_order_book_tghl'
      doc: 'Turquoise Plato Lit Auctions Order Book'
    14:
      id: 'turquoise_lit_order_book_tghe'
      doc: 'Turquoise Lit Order Book'
    15:
      id: 'turquoise_dark_order_book_tghe'
      doc: 'Turquoise Plato Order Book'
    16:
      id: 'turquoise_periodic_auctions_order_book_tghe'
      doc: 'Turquoise Plato Lit Auctions Order Book'
  trading_status:
    0x48:
      id: 'halted'
      doc: 'Halted'
    0x4a:
      id: 'halted_matching_partition_suspended'
      doc: 'Halted Matching Partition Suspended'
    0x4b:
      id: 'halted_system_suspended'
      doc: 'Halted System Suspended'
    0x50:
      id: 'halted_regulatory_halt'
      doc: 'Halted Regulatory Halt'
    0x54:
      id: 'regular_trading'
      doc: 'Regular Trading Start Of Trqb Session'
    0x74:
      id: 'end_of_regular_trading'
      doc: 'End Of Regular Trading End Of Trqb Session'
    0x63:
      id: 'closed'
      doc: 'Closed'
    0x32:
      id: 'suspended'
      doc: 'Suspended'
    0x77:
      id: 'no_active_session'
      doc: 'No Active Session'
  session_change_reason:
    0:
      id: 'scheduled_transition'
      doc: 'Scheduled Transition'
    1:
      id: 'extended_by_market_ops'
      doc: 'Extended By Market Ops'
    2:
      id: 'shortened_by_market_ops'
      doc: 'Shortened By Market Ops'
    3:
      id: 'market_order_imbalance'
      doc: 'Market Order Imbalance'
    4:
      id: 'price_outside_range'
      doc: 'Price Outside Range'
    5:
      id: 'aesp_circuit_breaker_tripped'
      doc: 'Aesp Circuit Breaker Tripped'
    9:
      id: 'unavailable'
      doc: 'Unavailable'
  order_book_type:
    3:
      id: 'electronic'
      doc: 'Electronic'
  trade_type:
    0:
      id: 'regular'
      doc: 'Regular'
    2:
      id: 'auction_trade'
      doc: 'Auction Trade'
    9:
      id: 'trade_cancellation'
      doc: 'Trade Cancellation'
  auction_type:
    0x4c:
      id: 'frequent_periodic_auctions'
      doc: 'Frequent Lit Auctions'
  trade_qualifier:
    0x20:
      id: 'not_applicable'
      doc: 'Not Applicable'
    0x54:
      id: 'trade_at_last'
      doc: 'Trade At Last'
  market_mechanism:
    0x31:
      id: 'central_limit_order_book'
      doc: 'Central Limit Order Book'
    0x33:
      id: 'dark_order_book'
      doc: 'Dark Order Book'
    0x35:
      id: 'periodic_auction'
      doc: 'Periodic Auction'
  trading_mode:
    0x55:
      id: 'unscheduled_auction'
      doc: 'Unscheduled Auction'
    0x50:
      id: 'on_demand_auction'
      doc: 'On Demand Auction'
    0x32:
      id: 'continuous_trading'
      doc: 'Continuous Trading'
    0x33:
      id: 'at_market_close_trading'
      doc: 'At Market Close Trading'
  transaction_category:
    0x44:
      id: 'dark_trade'
      doc: 'Dark Trade'
    0x2d:
      id: 'none'
      doc: 'None'
  negotiation_indicator:
    0x38:
      id: 'negotiated_trade_with_pre_trade_transparency_waiver'
      doc: 'Negotiated Trade With Pre Trade Transparency Waiver'
    0x2d:
      id: 'not_a_negotiated_trade'
      doc: 'Not A Negotiated Trade'
  agency_cross_indicator:
    0x2d:
      id: 'no_agency_cross_trade'
      doc: 'No Agency Cross Trade'
  modification_indicator:
    0x43:
      id: 'trade_cancellation'
      doc: 'Trade Cancellation'
    0x2d:
      id: 'new_trade'
      doc: 'New Trade'
  reference_price_indicator:
    0x53:
      id: 'reference_price_trade'
      doc: 'Reference Price Trade'
    0x31:
      id: 'market_closing_price_trade'
      doc: 'Market Closing Price Trade'
    0x2d:
      id: 'not_a_reference_price_trade'
      doc: 'Not A Reference Price Trade'
    0x36:
      id: 'reference_price_trade_and_market_closing_price_trade'
      doc: 'Reference Price Trade (RFPT) and Market Closing Price Trade (CLSE)'
  special_dividend_indicator:
    0x2d:
      id: 'no_special_dividend_trade'
      doc: 'No Special Dividend Trade'
  off_book_automated_indicator:
    0x2d:
      id: 'unspecified_or_does_not_apply'
      doc: 'Unspecified Or Does Not Apply'
  price_formation_indicator:
    0x50:
      id: 'plain_vanilla_trade'
      doc: 'Plain Vanilla Trade'
  algorithmic_indicator:
    0x48:
      id: 'algorithmic_trade'
      doc: 'Algorithmic Trade'
    0x2d:
      id: 'not_an_algorithmic_trade'
      doc: 'Not An Algorithmic Trade'
  post_trade_deferral_reason:
    0x2d:
      id: 'immediate_publication'
      doc: 'Immediate Publication'
  deferral_enrichment_type:
    0x2d:
      id: 'not_applicable'
      doc: 'Not Applicable/No Relevant Enrichment Type'
  duplicative_indicator:
    0x2d:
      id: 'unique_trade_report'
      doc: 'Unique Trade Report'
  cross_type:
    6:
      id: 'internal_btf'
      doc: 'Internal Btf'
    8:
      id: 'committed_btf'
      doc: 'Committed Btf'

