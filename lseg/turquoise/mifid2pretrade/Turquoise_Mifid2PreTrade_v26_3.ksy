# ---------------------------------------------------------------------
# Kaitai struct definition for: Lseg Turquoise Mifid2PreTrade Gtp v26.3
#
# Protocol:
#   Organization: London Stock Exchange
#   Protocol: MiFID II Pre Trade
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
  id: lseg_turquoise_mifid2pretrade_gtp_v26_3
  title: Lseg Turquoise Mifid2PreTrade Gtp v26.3
  license: MIT-0
  endian: le

doc: 'London Stock Exchange Turquoise MiFID II Pre Trade Gtp v26.3'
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
            'message_type::instrument_directory_extended_message': instrument_directory_extended_message
            'message_type::instrument_status_message': instrument_status_message
            'message_type::order_book_clear_message': order_book_clear_message
            'message_type::mifid_ii_order_book_update_message': mifid_ii_order_book_update_message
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
  instrument_directory_extended_message:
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
      - id: sedol
        type: str_windows_1252_8_nullable
        doc: 'Not Applicable to Turquoise'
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
      - id: segment
        type: str_windows_1252_6_nullable
        doc: 'Segment the instrument is assigned to'
      - id: currency
        type: str_windows_1252_3_nullable
        doc: 'Currency Code as per ISO 4217'
      - id: tick_id
        type: str_windows_1252_2_nullable
        doc: 'The tick structure applicable for the instrument'
      - id: previous_days_closing_price
        type: decimal_sm8_8
        doc: 'Primary market''s closing price reported for the previous trading day. Implied decimal with scale 1e-8'
      - id: reserved_8
        size: 8
        doc: 'Reserved for future use'
      - id: dynamic_circuit_breaker_tolerances
        type: decimal_sm8_8
        doc: 'Dynamic Circuit Breaker Tolerance (%) of the instrument. Implied decimal with scale 1e-8'
      - id: static_circuit_breaker_tolerances
        type: decimal_sm8_8
        doc: 'Static Circuit Breaker Tolerance (%) of the instrument. Implied decimal with scale 1e-8'
      - id: first_reserved_1
        size: 1
        doc: 'Reserved for future use'
      - id: second_reserved_1
        size: 1
        doc: 'Reserved for future use'
      - id: expiration_date
        type: yyyymmdd_ascii_date
        doc: 'Not Applicable to Turquoise'
      - id: listing_start_date
        type: yyyymmdd_ascii_date
        doc: 'Not Applicable to Turquoise'
      - id: listing_end_date
        type: yyyymmdd_ascii_date
        doc: 'Not Applicable to Turquoise'
      - id: minimum_lot_minimum_execution_size
        type: decimal_u8_8
        doc: 'Indicates the minimum quantity or nominal value tradable on the market for a security. Implied decimal with scale 1e-8'
      - id: last_price_in_preceding_session
        type: decimal_sm8_8
        doc: 'Last execution price in a session prior to the current trading day. Implied decimal with scale 1e-8'
      - id: last_price_in_preceding_session_date
        type: yyyymmdd_ascii_date
        doc: 'Last execution date in a session prior to the current trading day'
      - id: third_reserved_1
        size: 1
        doc: 'Reserved for future use'
      - id: second_reserved_8
        size: 8
        doc: 'Reserved for future use'
      - id: third_reserved_8
        size: 8
        doc: 'Reserved for future use'
      - id: ex_marker_code
        type: str_windows_1252_2_nullable
        doc: 'Not Applicable to Turquoise'
      - id: security_type
        type: u1
        doc: 'Type of security'
      - id: country_of_register
        type: str_windows_1252_3_nullable
        doc: 'Not Applicable to Turquoise'
      - id: exchange_market_size
        type: u8
        doc: 'Not Applicable to Turquoise'
      - id: minimum_peak_size_multiplier
        type: decimal_u8_8
        doc: 'Not Applicable to Turquoise. Implied decimal with scale 1e-8'
      - id: security_maximum_spread
        type: decimal_sm8_8
        doc: 'Not Applicable to Turquoise. Implied decimal with scale 1e-8'
      - id: clearing_type
        type: u1
        enum: clearing_type
        doc: 'Indicates the settlement mode of the security'
      - id: strike_price
        type: decimal_sm8_8
        doc: 'Not Applicable to Turquoise. Implied decimal with scale 1e-8'
      - id: security_exchange
        type: str_windows_1252_11_nullable
        doc: 'Market Identifier Code'
      - id: reserved_12
        size: 12
        doc: 'Reserved for future use'
      - id: fourth_reserved_1
        size: 1
        doc: 'Reserved for future use'
      - id: fourth_reserved_8
        size: 8
        doc: 'Reserved for future use'
      - id: fifth_reserved_8
        size: 8
        doc: 'Reserved for future use'
      - id: partition_id
        type: str
        size: 1
        encoding: windows-1252
        doc: 'Trading System''s partition in which the instrument is traded'
      - id: sixth_reserved_8
        size: 8
        doc: 'Reserved for future use'
      - id: seventh_reserved_8
        size: 8
        doc: 'Reserved for future use'
      - id: reserved_4
        size: 4
        doc: 'Reserved for future use'
      - id: reserved_2
        size: 2
        doc: 'Reserved for future use'
      - id: symbol
        type: str_windows_1252_8_nullable
        doc: 'MTF Common Symbol of the instrument'
      - id: description
        type: str_windows_1252_40_nullable
        doc: 'Description of the instrument'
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
  order_book_clear_message:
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
      - id: order_book_type
        type: u1
        enum: order_book_type
        doc: 'Order book the status applies to'
  mifid_ii_order_book_update_message:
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
      - id: level_identifier
        type: u1
        doc: 'For continuous trading, position of the price point in the order book. For periodic auction, this will be set to the default value'
      - id: update_date_and_time
        type: str_30_nullable
        doc: 'For continuous trading, the date and time when the aggregated bid or offer price or volume was calculated following the receipt of an order for execution, cancellation, or modification into the trading system. For periodic auction, the date and time at which the price would best satisfy the trading algorithm'
      - id: instrument_identification_code
        type: str_windows_1252_12_nullable
        doc: 'Code used to identify the financial instrument (ISIN code)'
      - id: order_book_side
        type: str
        size: 4
        encoding: windows-1252
        pad-right: 0x20
        doc: 'For continuous trading, the side corresponding to the price level in the order book. For periodic auction trading system, this will be set to the default value'
      - id: price
        type: str_20_nullable
        doc: 'For continuous trading, a price of orders aggregated at a given price level. For periodic auctions, the price at which the auction trading system would best satisfy its trading algorithm. Will be set to 0 (zero) when the order book is cleared or the indicative auction price is reset'
      - id: price_currency
        type: str_windows_1252_3_nullable
        doc: 'Major currency unit in which the price is expressed'
      - id: price_notation
        type: str
        size: 4
        encoding: windows-1252
        pad-right: 0x20
        doc: 'Indicates the notation in which the price is expressed'
      - id: quantity
        type: str_20_nullable
        doc: 'For continuous trading, number of units of the financial instruments aggregated on the price level. For periodic auction, the aggregated quantity attached to the price that would best satisfy the trading algorithm. Will be set to 0 (zero) when the order book is cleared or the indicative auction price is reset'
      - id: aggregated_no_of_orders_and_quotes
        type: str_20_nullable
        doc: 'For continuous trading, the number of orders aggregated at a given price level. For periodic auction and empty side during continuous trading, this will be set to 0 (zero)'
      - id: venue
        type: str_windows_1252_4_nullable
        doc: 'Identification of the trading venue through the system of which orders are advertised. In accordance with ISO 10383 segment MIC or, where the segment MIC does not exist, the operating MIC'
      - id: trading_system
        type: str
        size: 4
        encoding: windows-1252
        pad-right: 0x20
        doc: 'Type of trading system where the order is advertised'
      - id: trading_system_phase
        type: str
        size: 4
        encoding: windows-1252
        pad-right: 0x20
        doc: 'Type of trading system phase where the order is advertised'
      - id: publication_date_and_time
        type: str_30_nullable
        doc: 'Date and time when the information was published by the trading venue'
      - id: order_book_update
        type: order_book_update
        doc: 'Position of the price level within the order book'
  order_book_update:
    meta:
      bit-endian: le
    seq:
      - id: last_price_level
        type: b1
        doc: 'Set if the current price level is the last level in the top five price points'
      - id: unused_7
        type: b7
        doc: 'Reserved for future use'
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
  str_windows_1252_8_nullable:
    seq:
      - id: value
        size: 8
    instances:
      text:
        value: value.to_s("windows-1252")
      is_null:
        value: value[0] == 32
  yyyymmdd_ascii_date:
    seq:
      - id: text
        type: str
        size: 8
        encoding: ASCII
    instances:
      year:
        value: text.substring(0, 4).to_i
      month:
        value: text.substring(4, 6).to_i
      day:
        value: text.substring(6, 8).to_i
  decimal_u8_8:
    seq:
      - id: mantissa
        type: u8
    instances:
      real:
        value: mantissa / 100000000.0
  str_windows_1252_40_nullable:
    seq:
      - id: value
        size: 40
    instances:
      text:
        value: value.to_s("windows-1252")
      is_null:
        value: value[0] == 32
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
  str_30_nullable:
    seq:
      - id: value
        size: 30
    instances:
      text:
        value: value.to_s("ASCII")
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
  str_windows_1252_4_nullable:
    seq:
      - id: value
        size: 4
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
    0x52:
      id: 'instrument_directory_extended_message'
      doc: 'Reference data for equity instruments, published on the recovery channel in place of the real time Instrument Directory message'
    0x48:
      id: 'instrument_status_message'
      doc: 'Used to communicate scheduled and unscheduled session changes'
    0x79:
      id: 'order_book_clear_message'
      doc: 'Sent to instruct recipients to remove all orders from the order book for the specified instrument'
    0x62:
      id: 'mifid_ii_order_book_update_message'
      doc: 'Aggregated order book price level update published on the MiFID II Pre Trade service'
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
  clearing_type:
    0:
      id: 'not_cleared'
      doc: 'Not Cleared'
    1:
      id: 'cleared'
      doc: 'Cleared'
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

