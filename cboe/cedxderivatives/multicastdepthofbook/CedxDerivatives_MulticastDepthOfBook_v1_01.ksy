# ---------------------------------------------------------------------
# Kaitai struct definition for: Cboe CedxDerivatives MulticastDepthOfBook Pitch v1.01
#
# Protocol:
#   Organization: Chicago Board Options Exchange
#   Protocol: Europe Derivatives Multicast Depth Of Book
#   Encoding: Pitch
#   Version: 1.01
#   Date: 4/7/2021
#   Specification: Cboe_Europe_CEDX_MCP_Specification.pdf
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
  id: cboe_cedxderivatives_multicastdepthofbook_pitch_v1_01
  title: Cboe CedxDerivatives MulticastDepthOfBook Pitch v1.01
  license: MIT-0
  endian: le

doc: 'Chicago Board Options Exchange Cboe Europe Derivatives Europe Derivatives Multicast Depth Of Book Pitch v1.01'
doc-ref: https://www.cboe.com/europe/derivatives/support/technical

seq:
  - id: packet_header
    type: packet_header_struct
  - id: messages
    repeat: expr
    repeat-expr: packet_header.message_count
    type:
      switch-on: packet_header.message_count
      cases:
        _: message

types:
  packet_header_struct:
    seq:
      - id: length
        type: u2
        doc: 'Length of entire block of messages. Includes this header and Message Count messages to follow'
      - id: message_count
        type: u1
        doc: 'Number of messages to follow this header'
      - id: unit
        type: u1
        doc: 'Unit that applies to messages included in this header'
      - id: sequence
        type: u4
        doc: 'Sequence Number of the first message to follow this header'
  message:
    seq:
      - id: message_header
        type: message_header
      - id: payload
        size: message_header.message_length - 2
        type:
          switch-on: message_header.message_type
          cases:
            'message_type::time_message': time_message
            'message_type::unit_clear_message': unit_clear_message
            'message_type::add_order_long_message': add_order_long_message
            'message_type::add_order_short_message': add_order_short_message
            'message_type::order_executed_message': order_executed_message
            'message_type::order_executed_at_price_size_message': order_executed_at_price_size_message
            'message_type::reduce_size_long_message': reduce_size_long_message
            'message_type::reduce_size_short_message': reduce_size_short_message
            'message_type::modify_order_long_message': modify_order_long_message
            'message_type::modify_order_short_message': modify_order_short_message
            'message_type::delete_order_message': delete_order_message
            'message_type::trade_long_message': trade_long_message
            'message_type::trade_short_message': trade_short_message
            'message_type::trade_extended_message': trade_extended_message
            'message_type::end_of_session_message': end_of_session_message
            'message_type::transaction_begin_message': transaction_begin_message
            'message_type::transaction_end_message': transaction_end_message
            'message_type::trading_status_message': trading_status_message
            'message_type::auction_summary_message': auction_summary_message
            'message_type::opening_auction_update_message': opening_auction_update_message
            'message_type::auction_notification_message': auction_notification_message
            'message_type::auction_cancel_message': auction_cancel_message
            'message_type::auction_trade_message': auction_trade_message
            'message_type::auction_liquidity_message': auction_liquidity_message
            'message_type::width_update_message': width_update_message
            'message_type::futures_instrument_definition_message': futures_instrument_definition_message
            'message_type::options_instrument_definition_message': options_instrument_definition_message
            'message_type::complex_instrument_definition_message': complex_instrument_definition_message
            'message_type::trade_break_message': trade_break_message
            'message_type::settlement_message': settlement_message
            'message_type::end_of_day_message': end_of_day_message
  message_header:
    seq:
      - id: message_length
        type: u1
        doc: 'Current Pitch message length'
      - id: message_type
        type: u1
        enum: message_type
        doc: 'Code identifying this message type'
  time_message:
    seq:
      - id: time
        type: second_timestamp
        doc: 'Number of whole seconds from midnight London time. Seconds since Midnight epoch'
  unit_clear_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
  add_order_long_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
      - id: side_indicator
        type: u1
        enum: side_indicator
        doc: 'B = Buy Order S = Sell Order'
      - id: quantity_long
        type: u4
        doc: 'Number of contracts being added to the book (may be less than the number entered)'
      - id: symbol_long
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: price_long
        type: decimal_s8_4
        doc: 'The limit order price. Implied decimal with scale 1e-4'
  add_order_short_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
      - id: side_indicator
        type: u1
        enum: side_indicator
        doc: 'B = Buy Order S = Sell Order'
      - id: quantity_short
        type: u2
        doc: 'Number of contracts being added to the book (may be less than the number entered)'
      - id: symbol
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: price_short
        type: decimal_s2_2
        doc: 'The limit order price. Implied decimal with scale 1e-2'
  order_executed_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
      - id: executed_quantity
        type: u4
        doc: 'Number of contracts executed'
      - id: execution_id
        type: u8
        doc: 'Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break Message'
      - id: execution_flags
        type: execution_flags
        doc: 'Execution Flags'
  execution_flags:
    seq:
      - id: market_mechanism
        type: u1
        enum: market_mechanism
        doc: 'MMT Level 1'
      - id: trading_mode
        type: u1
        enum: trading_mode
        doc: 'MMT Level 2'
      - id: ex_cum_dividend
        type: u1
        enum: ex_cum_dividend
        doc: 'MMT Level 3.6'
      - id: algorithmic_trade
        type: u1
        enum: algorithmic_trade
        doc: 'MMT Level 3.9'
  order_executed_at_price_size_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
      - id: executed_quantity
        type: u4
        doc: 'Number of contracts executed'
      - id: remaining_quantity
        type: u4
        doc: 'Number of contracts remaining after the execution'
      - id: execution_id
        type: u8
        doc: 'Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break Message'
      - id: price_long
        type: decimal_s8_4
        doc: 'The limit order price. Implied decimal with scale 1e-4'
      - id: execution_flags
        type: execution_flags
        doc: 'Execution Flags'
  reduce_size_long_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
      - id: cancelled_contracts_long
        type: u4
        doc: 'Number of contracts cancelled'
  reduce_size_short_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
      - id: cancelled_contracts_short
        type: u2
        doc: 'Number of contracts cancelled'
  modify_order_long_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
      - id: contracts_long
        type: u4
        doc: 'Number of contracts associated with this order after this modify (may be less than the number of contracts entered)'
      - id: price_long
        type: decimal_s8_4
        doc: 'The limit order price. Implied decimal with scale 1e-4'
  modify_order_short_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
      - id: contracts_short
        type: u2
        doc: 'Number of contracts associated with this order after this modify (may be less than the number of contracts entered)'
      - id: price_short
        type: decimal_s2_2
        doc: 'The limit order price. Implied decimal with scale 1e-2'
  delete_order_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
  trade_long_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
      - id: side_indicator
        type: u1
        enum: side_indicator
        doc: 'B = Buy Order S = Sell Order'
      - id: contracts_long
        type: u4
        doc: 'Number of contracts associated with this order after this modify (may be less than the number of contracts entered)'
      - id: symbol_long
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: price_long
        type: decimal_s8_4
        doc: 'The limit order price. Implied decimal with scale 1e-4'
      - id: execution_id
        type: u8
        doc: 'Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break Message'
      - id: trade_flags
        type: trade_flags
        doc: 'Trade Flags'
  trade_flags:
    seq:
      - id: market_mechanism
        type: u1
        enum: market_mechanism
        doc: 'MMT Level 1'
      - id: trading_mode
        type: u1
        enum: trading_mode
        doc: 'MMT Level 2'
      - id: transaction_category
        type: u1
        enum: transaction_category
        doc: 'MMT Level 3.1'
      - id: benchmark_reference_price_indicator
        type: u1
        enum: benchmark_reference_price_indicator
        doc: 'MMT Level 3.5'
      - id: algorithmic_trade
        type: u1
        enum: algorithmic_trade
        doc: 'MMT Level 3.9'
  trade_short_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: order_id
        type: u8
        doc: 'Day-specific identifier assigned to this order'
      - id: side_indicator
        type: u1
        enum: side_indicator
        doc: 'B = Buy Order S = Sell Order'
      - id: contracts_short
        type: u2
        doc: 'Number of contracts associated with this order after this modify (may be less than the number of contracts entered)'
      - id: symbol
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: price_short
        type: decimal_s2_2
        doc: 'The limit order price. Implied decimal with scale 1e-2'
      - id: execution_id
        type: u8
        doc: 'Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break Message'
      - id: trade_flags
        type: trade_flags
        doc: 'Trade Flags'
  trade_extended_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: contracts_extended
        type: u8
        doc: 'Number of contracts executed'
      - id: symbol_long
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: price_long
        type: decimal_s8_4
        doc: 'The limit order price. Implied decimal with scale 1e-4'
      - id: trade_id
        type: u8
        doc: 'Cboe generated identifier of this trade. This identifier is guaranteed to be unique for at least 7 calendar days'
      - id: trade_timestamp
        type: nanosecond_timestamp
        doc: 'Date/Time on which the trade occurred, encoded as the number of nanoseconds since the January 1st 1970 UTC (also known as the Unix epoch). Nanoseconds since Unix epoch'
      - id: execution_venue
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Always CEDX'
      - id: currency
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Traded currency'
      - id: cboe_trade_flags
        type: u1
        enum: cboe_trade_flags
        doc: 'See the EU Column in§4.9.6, p. 19 for possible values'
      - id: extended_trade_flags
        type: extended_trade_flags
        doc: 'Extended Trade Flags'
  extended_trade_flags:
    seq:
      - id: market_mechanism
        type: u1
        enum: market_mechanism
        doc: 'MMT Level 1'
      - id: trading_mode
        type: u1
        enum: trading_mode
        doc: 'MMT Level 2'
      - id: transaction_category
        type: u1
        enum: transaction_category
        doc: 'MMT Level 3.1'
      - id: negotiated_trade
        type: u1
        enum: negotiated_trade
        doc: 'MMT Level 3.2'
      - id: crossing_trade
        type: u1
        enum: crossing_trade
        doc: 'MMT Level 3.3'
      - id: modification_indicator
        type: u1
        enum: modification_indicator
        doc: 'MMT Level 3.4'
      - id: benchmark_reference_price_indicator
        type: u1
        enum: benchmark_reference_price_indicator
        doc: 'MMT Level 3.5'
      - id: special_dividend
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'MMT Level 3.6'
      - id: off_book_automated_indicator
        type: u1
        enum: off_book_automated_indicator
        doc: 'MMT Level 3.7'
      - id: price_formation_discovery_process
        type: u1
        enum: price_formation_discovery_process
        doc: 'MMT Level 3.8'
      - id: algorithmic_indicator
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'MMT Level 3.9'
      - id: publication_mode_deferral_reason
        type: u1
        enum: publication_mode_deferral_reason
        doc: 'MMT Level 4.1'
      - id: deferral_or_enrichement_type
        type: u1
        enum: deferral_or_enrichement_type
        doc: 'MMT Level 4.2'
      - id: duplicative_indicator
        type: u1
        enum: duplicative_indicator
        doc: 'MMT Level 5'
  end_of_session_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
  transaction_begin_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
  transaction_end_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
  trading_status_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: symbol_long
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: status
        type: u1
        enum: status
        doc: 'C = Closed Q = Queuing O = Opening/Re-opening Auction T = Trading S = Suspension H = Halted'
      - id: reserved_3
        size: 3
        doc: 'Reserved'
  auction_summary_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: symbol_long
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: auction_type
        type: u1
        enum: auction_type
        doc: 'O = Opening Auction'
      - id: price_long
        type: decimal_s8_4
        doc: 'The limit order price. Implied decimal with scale 1e-4'
      - id: contracts_long
        type: u4
        doc: 'Number of contracts associated with this order after this modify (may be less than the number of contracts entered)'
  opening_auction_update_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: symbol_long
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: auction_type
        type: u1
        enum: auction_type
        doc: 'O = Opening Auction'
      - id: reference_price
        type: decimal_s8_4
        doc: 'Collared VMIM price. Implied decimal with scale 1e-4'
      - id: buy_contracts
        type: u4
        doc: 'Cumulative buy contracts at the Reference Price and above'
      - id: sell_contracts
        type: u4
        doc: 'Cumulative sell contracts at the Reference Price and below'
      - id: indicative_price
        type: decimal_s8_4
        doc: 'Equal to Reference Price. Implied decimal with scale 1e-4'
      - id: auction_only_price
        type: decimal_s8_4
        doc: 'Uncollared VMIM price. Implied decimal with scale 1e-4'
      - id: opening_condition
        type: u1
        enum: opening_condition
        doc: 'O = Would open Q = Need quote to open B = Need more buyers S = Need more sellers C = Crossed Composite Market'
      - id: composite_market_bid_price
        type: decimal_s8_4
        doc: 'Bid Price of the prevailing Composite Market. Implied decimal with scale 1e-4'
      - id: composite_market_offer_price
        type: decimal_s8_4
        doc: 'Offer Price of the prevailing Composite Market. Implied decimal with scale 1e-4'
  auction_notification_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: symbol
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: auction_id
        type: u8
        doc: 'Day specific identifier assigned to this auction'
      - id: auction_type
        type: u1
        enum: auction_type
        doc: 'O = Opening Auction'
      - id: side
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: '”B” or ”S”'
      - id: price_long
        type: decimal_s8_4
        doc: 'The limit order price. Implied decimal with scale 1e-4'
      - id: contracts_long
        type: u4
        doc: 'Number of contracts associated with this order after this modify (may be less than the number of contracts entered)'
      - id: customer_indicator
        type: u1
        enum: customer_indicator
        doc: 'N = Non-Customer C = Customer'
      - id: participant_id
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Executing Broker (optional) of firm attributed to this quote'
      - id: auction_end_offset
        type: nanosecond_timestamp
        doc: 'Nanosecond offset from last timestamp. Nanoseconds since Field epoch'
  auction_cancel_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: auction_id
        type: u8
        doc: 'Day specific identifier assigned to this auction'
  auction_trade_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: auction_id
        type: u8
        doc: 'Day specific identifier assigned to this auction'
      - id: execution_id
        type: u8
        doc: 'Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break Message'
      - id: price_long
        type: decimal_s8_4
        doc: 'The limit order price. Implied decimal with scale 1e-4'
      - id: contracts_long
        type: u4
        doc: 'Number of contracts associated with this order after this modify (may be less than the number of contracts entered)'
      - id: execution_flags
        type: execution_flags
        doc: 'Execution Flags'
  auction_liquidity_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: auction_id
        type: u8
        doc: 'Day specific identifier assigned to this auction'
      - id: num_price_level_group
        type: u1
        doc: 'The number of price levels present in this auction. The maximum number is 12'
      - id: price_level_group
        type: price_level_group
        repeat: expr
        repeat-expr: num_price_level_group
        doc: 'Price Level Group'
  price_level_group:
    seq:
      - id: price_level
        type: decimal_s8_4
        doc: 'Price Level. Implied decimal with scale 1e-4'
      - id: volume
        type: u4
        doc: 'Total volume of responses at this Price Level'
  width_update_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: product_code
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Cboe Symbol for underlying Product'
      - id: width_type
        type: u1
        enum: width_type
        doc: 'R = Regular V = Volatility'
      - id: multiplier
        type: decimal_u4_1
        doc: 'Width Multiplier. Implied decimal with scale 1e-1'
  futures_instrument_definition_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: symbol
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: product_code
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Cboe Symbol for underlying Product'
      - id: expiration_date
        type: yyyymmdd_date
        doc: 'Expiration Date of Instrument'
      - id: contract_size
        type: u2
        doc: 'Contract size of Instrument'
      - id: listing_state
        type: u1
        enum: listing_state
        doc: 'A = Active I = Inactive T = Test'
      - id: price_increment
        type: decimal_s8_4
        doc: 'Minimum Price Increment. Implied decimal with scale 1e-4'
  options_instrument_definition_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: symbol
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: product_code
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Cboe Symbol for underlying Product'
      - id: call_put
        type: u1
        enum: call_put
        doc: 'P = Put C = Call'
      - id: expiration_date
        type: yyyymmdd_date
        doc: 'Expiration Date of Instrument'
      - id: strike_price
        type: decimal_s8_4
        doc: 'Strike Price of Instrument. Implied decimal with scale 1e-4'
      - id: contract_size
        type: u2
        doc: 'Contract size of Instrument'
      - id: listing_state
        type: u1
        enum: listing_state
        doc: 'A = Active I = Inactive T = Test'
      - id: price_increment
        type: decimal_s8_4
        doc: 'Minimum Price Increment. Implied decimal with scale 1e-4'
  complex_instrument_definition_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: complex_instrument_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Complex Instrument Id right padded with spaces'
      - id: reference_price
        type: decimal_s8_4
        doc: 'Collared VMIM price. Implied decimal with scale 1e-4'
      - id: num_leg_group
        type: u1
        doc: 'The number of legs in the complex instrument. The maximum number is 12'
      - id: leg_group
        type: leg_group
        repeat: expr
        repeat-expr: num_leg_group
        doc: 'Leg Group'
  leg_group:
    seq:
      - id: leg_symbol
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Option or Future Symbol of leg, right padded with spaces'
      - id: leg_ratio
        type: s4
        doc: 'Leg Ratio (positive for buy-side, negative for sellside)'
  trade_break_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: execution_id
        type: u8
        doc: 'Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break Message'
  settlement_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: symbol
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: trade_date
        type: yyyymmdd_date
        doc: 'Trade Date for the settlement'
      - id: settlement_price
        type: decimal_u8_4
        doc: 'Settlement Price. Implied decimal with scale 1e-4'
      - id: issue
        type: u1
        enum: issue
        doc: 'S = Initial Settlement R = Re-issued Settlement'
  end_of_day_message:
    seq:
      - id: time_offset
        type: nanosecond_offset
        doc: 'Nanosecond offset from last unit timestamp. Nanoseconds since Second epoch'
      - id: symbol
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol right padded with spaces'
      - id: trade_date
        type: yyyymmdd_date
        doc: 'Trade Date for the settlement'
      - id: open_interest
        type: u4
        doc: 'Unused in CEDX'
      - id: high_price
        type: decimal_u8_4
        doc: 'Highest trade price for the day. Implied decimal with scale 1e-4'
      - id: low_price
        type: decimal_u8_4
        doc: 'Lowest trade price for the day. Implied decimal with scale 1e-4'
      - id: open_price
        type: decimal_u8_4
        doc: 'If Total Volume ¿ 0, represents the first trade of the day. Implied decimal with scale 1e-4'
      - id: close_price
        type: decimal_u8_4
        doc: 'If Total Volume ¿ 0, represents the last trade of the day. Implied decimal with scale 1e-4'
      - id: total_volume
        type: u4
        doc: 'Total number of contracts traded'
      - id: block_volume
        type: u4
        doc: 'Total number of block contracts traded'
      - id: ecrp_volume
        type: u4
        doc: 'Unused in CEDX'
      - id: summary_flags
        type: summary_flags
        doc: 'Summary Flags'
  summary_flags:
    meta:
      bit-endian: le
    seq:
      - id: high_price_1
        type: b1
        doc: 'Set if High Price is valid'
      - id: unused_1
        type: b1
        doc: 'Reserved'
      - id: low_price_1
        type: b1
        doc: 'Set if Low Price is valid'
      - id: second_unused_1
        type: b1
        doc: 'Reserved'
      - id: open_and_close_price
        type: b1
        doc: 'Set if both Open and Close Price fields contain valid values'
      - id: unused_3
        type: b3
        doc: 'Reserved'
  second_timestamp:
    seq:
      - id: time
        type: s4
    instances:
      hour:
        value: time / 3600 % 24
      minute:
        value: time / 60 % 60
      second:
        value: time % 60
  nanosecond_offset:
    seq:
      - id: time
        type: s4
    instances:
      millisecond:
        value: time / 1000000 % 1000
      microsecond:
        value: time / 1000 % 1000
      nanosecond:
        value: time % 1000
  decimal_s8_4:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 10000.0
  decimal_s2_2:
    seq:
      - id: mantissa
        type: s2
    instances:
      real:
        value: mantissa / 100.0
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
  decimal_u4_1:
    seq:
      - id: mantissa
        type: u4
    instances:
      real:
        value: mantissa / 10.0
  yyyymmdd_date:
    seq:
      - id: packed
        type: s4
    instances:
      year:
        value: packed / 10000
      month:
        value: packed / 100 % 100
      day:
        value: packed % 100
  decimal_u8_4:
    seq:
      - id: mantissa
        type: u8
    instances:
      real:
        value: mantissa / 10000.0

enums:
  message_type:
    0x20:
      id: 'time_message'
      doc: 'Time'
    0x97:
      id: 'unit_clear_message'
      doc: 'Unit Clear'
    0x40:
      id: 'add_order_long_message'
      doc: 'Add Order — Long'
    0x22:
      id: 'add_order_short_message'
      doc: 'Add Order — Short'
    0x23:
      id: 'order_executed_message'
      doc: 'Order Executed'
    0x24:
      id: 'order_executed_at_price_size_message'
      doc: 'Order Executed at Price/Size'
    0x25:
      id: 'reduce_size_long_message'
      doc: 'Reduce Size — Long'
    0x26:
      id: 'reduce_size_short_message'
      doc: 'Reduce Size — Short'
    0x27:
      id: 'modify_order_long_message'
      doc: 'Modify Order — Long'
    0x28:
      id: 'modify_order_short_message'
      doc: 'Modify Order — Short'
    0x29:
      id: 'delete_order_message'
      doc: 'Delete Order'
    0x41:
      id: 'trade_long_message'
      doc: 'Trade — Long'
    0x2b:
      id: 'trade_short_message'
      doc: 'Trade — Short'
    0x32:
      id: 'trade_extended_message'
      doc: 'Trade — Extended'
    0x2d:
      id: 'end_of_session_message'
      doc: 'End of Session'
    0xbc:
      id: 'transaction_begin_message'
      doc: 'Transaction Begin'
    0xbd:
      id: 'transaction_end_message'
      doc: 'Transaction End'
    0x31:
      id: 'trading_status_message'
      doc: 'Trading Status'
    0x96:
      id: 'auction_summary_message'
      doc: 'Auction Summary Message'
    0xd1:
      id: 'opening_auction_update_message'
      doc: 'Opening Auction Update Message'
    0xad:
      id: 'auction_notification_message'
      doc: 'Auction Notification Message'
    0xae:
      id: 'auction_cancel_message'
      doc: 'Auction Cancel Message'
    0xdf:
      id: 'auction_trade_message'
      doc: 'Auction Trade Message'
    0xde:
      id: 'auction_liquidity_message'
      doc: 'Auction Liquidity Message'
    0xd2:
      id: 'width_update_message'
      doc: 'Width Update Message'
    0xda:
      id: 'futures_instrument_definition_message'
      doc: 'Futures Instrument Definition Message'
    0xdb:
      id: 'options_instrument_definition_message'
      doc: 'Options Instrument Definition Message'
    0xdc:
      id: 'complex_instrument_definition_message'
      doc: 'Complex Instrument Definition Message'
    0x2c:
      id: 'trade_break_message'
      doc: 'Trade Break Message'
    0xb9:
      id: 'settlement_message'
      doc: 'Settlement Message'
    0xba:
      id: 'end_of_day_message'
      doc: 'End of Day Message'
  side_indicator:
    0x42:
      id: 'buy_order'
      doc: 'Buy Order'
    0x53:
      id: 'sell_order'
      doc: 'Sell Order'
  market_mechanism:
    0x31:
      id: 'central_limit_order_book'
      doc: 'Central Limit Order Book'
    0x32:
      id: 'quote_driven_market'
      doc: 'Quote Driven Market'
    0x33:
      id: 'dark_order_book'
      doc: 'Dark Order Book'
    0x34:
      id: 'off_book'
      doc: 'Off Book'
    0x35:
      id: 'periodic_auction'
      doc: 'Periodic Auction'
    0x36:
      id: 'request_for_quotes'
      doc: 'Request For Quotes'
    0x37:
      id: 'any_other_including_hybrid'
      doc: 'Any Other Including Hybrid'
  trading_mode:
    0x31:
      id: 'undefined_auction'
      doc: 'Undefined Auction'
    0x32:
      id: 'continuous_trading'
      doc: 'Continuous Trading'
    0x33:
      id: 'at_market_close_trading'
      doc: 'At Market Close Trading'
    0x34:
      id: 'out_of_main_session'
      doc: 'Out Of Main Session'
    0x35:
      id: 'trade_reporting_on_exchange'
      doc: 'Trade Reporting On Exchange'
    0x36:
      id: 'trade_reporting_off_exchange'
      doc: 'Trade Reporting Off Exchange'
    0x37:
      id: 'trade_reporting_systematic_internalizer'
      doc: 'Trade Reporting Systematic Internalizer'
    0x4f:
      id: 'scheduled_opening_auction'
      doc: 'Scheduled Opening Auction'
    0x4b:
      id: 'scheduled_closing_auction'
      doc: 'Scheduled Closing Auction'
    0x49:
      id: 'scheduled_intraday_auction'
      doc: 'Scheduled Intraday Auction'
    0x55:
      id: 'unscheduled_auction'
      doc: 'Unscheduled Auction'
  ex_cum_dividend:
    0x45:
      id: 'ex_cum_special_dividend_if_optionally_set_by_reporting_party'
      doc: 'Ex Cum Special Dividend If Optionally Set By Reporting Party'
    0x2d:
      id: 'not_specified'
      doc: 'Not Specified'
  algorithmic_trade:
    0x48:
      id: 'algorithmic_trade'
      doc: 'Algorithmic Trade'
    0x2d:
      id: 'non_algorithmic_trade'
      doc: 'Non Algorithmic Trade'
  transaction_category:
    0x44:
      id: 'dark_trade'
      doc: 'Dark Trade'
    0x52:
      id: 'trade_that_has_received_price_improvement'
      doc: 'Trade That Has Received Price Improvement'
    0x5a:
      id: 'packaged_trade'
      doc: 'Packaged Trade'
    0x59:
      id: 'exchange_for_physicals_trade'
      doc: 'Exchange For Physicals Trade'
    0x2d:
      id: 'none_of_the_above_apply'
      doc: 'None Of The Above Apply'
  benchmark_reference_price_indicator:
    0x42:
      id: 'benchmark_trade_if_optionally_set_by_reporting_party'
      doc: 'Benchmark Trade If Optionally Set By Reporting Party'
    0x53:
      id: 'reference_price_trade'
      doc: 'Reference Price Trade'
    0x2d:
      id: 'not_specified'
      doc: 'Not Specified'
  cboe_trade_flags:
    0x34:
      id: 'eu_the_trade_was_reported_to_cboe_on_time_and_in_the_main_session'
      doc: 'Eu The Trade Was Reported To Cboe On Time And In The Main Session'
    0x35:
      id: 'eu_the_trade_was_reported_to_cboe_late'
      doc: 'Eu The Trade Was Reported To Cboe Late'
    0x36:
      id: 'eu_the_trade_was_reported_to_cboe_out_of_the_main_session'
      doc: 'Eu The Trade Was Reported To Cboe Out Of The Main Session'
    0x37:
      id: 'eu_the_trade_was_reported_to_cboe_late_and_out_of_the_main_session'
      doc: 'Eu The Trade Was Reported To Cboe Late And Out Of The Main Session'
  negotiated_trade:
    0x31:
      id: 'negotiated_trade_in_liquid_financial_instruments'
      doc: 'Negotiated Trade In Liquid Financial Instruments'
    0x32:
      id: 'negotiated_trade_in_illiquid_financial_instruments'
      doc: 'Negotiated Trade In Illiquid Financial Instruments'
    0x33:
      id: 'negotiated_trade_subject_to_conditions_other_than_the_current_market_price'
      doc: 'Negotiated Trade Subject To Conditions Other Than The Current Market Price'
    0x4e:
      id: 'negotiated_trade_where_none_of_the_above_apply'
      doc: 'Negotiated Trade Where None Of The Above Apply'
    0x34:
      id: 'pre_trade_transparency_waiver_for_illiquid_instrument_on_an_si'
      doc: 'Pre Trade Transparency Waiver For Illiquid Instrument On An Si'
    0x35:
      id: 'pre_trade_transparency_waiver_for_above_standard_market_size_on_an_si'
      doc: 'Pre Trade Transparency Waiver For Above Standard Market Size On An Si'
    0x36:
      id: 'pre_trade_transparency_waivers_for_illiquid_instrument_on_an_si_and_above_standard_market_size_on_an_si'
      doc: 'Pre Trade Transparency Waivers For Illiquid Instrument On An Si And Above Standard Market Size On An Si'
    0x2d:
      id: 'not_specified'
      doc: 'Not Specified'
  crossing_trade:
    0x58:
      id: 'crossing_trade'
      doc: 'Crossing Trade'
    0x2d:
      id: 'not_specified'
      doc: 'Not Specified'
  modification_indicator:
    0x41:
      id: 'indicates_a_modification_of_a_previously_reported_trade'
      doc: 'Indicates A Modification Of A Previously Reported Trade'
    0x43:
      id: 'indicates_a_cancellation_of_a_previously_reported_trade'
      doc: 'Indicates A Cancellation Of A Previously Reported Trade'
    0x2d:
      id: 'not_specified'
      doc: 'Not Specified'
  off_book_automated_indicator:
    0x51:
      id: 'automated'
      doc: 'Automated'
    0x4d:
      id: 'manual'
      doc: 'Manual'
    0x2d:
      id: 'not_specified'
      doc: 'Not Specified'
  price_formation_discovery_process:
    0x50:
      id: 'standard_trade_for_the_specified_market_mechanism_or_trading_mode'
      doc: 'Standard Trade For The Specified Market Mechanism Or Trading Mode'
    0x54:
      id: 'non_price_forming_trade_formerly_known_as_technical_trade'
      doc: 'Non Price Forming Trade Formerly Known As Technical Trade'
    0x4a:
      id: 'trade_not_contributing_to_price_discovery_process_formerly_technical_trade'
      doc: 'Trade Not Contributing To Price Discovery Process Formerly Technical Trade'
    0x4e:
      id: 'price_is_currently_not_available_but_pending'
      doc: 'Price Is Currently Not Available But Pending'
  publication_mode_deferral_reason:
    0x31:
      id: 'trade_report_reported_late_without_permitted_deferral'
      doc: 'Trade Report Reported Late Without Permitted Deferral'
    0x32:
      id: 'deferral_trade_for_large_in_scale'
      doc: 'Deferral Trade For Large In Scale'
    0x33:
      id: 'deferral_trade_for_illiquid_instrument'
      doc: 'Deferral Trade For Illiquid Instrument'
    0x34:
      id: 'deferral_trade_for_size_specific'
      doc: 'Deferral Trade For Size Specific'
    0x35:
      id: 'deferral_trade_for_illiquid_instrument_and_size_specific'
      doc: 'Deferral Trade For Illiquid Instrument And Size Specific'
    0x36:
      id: 'deferral_trade_for_illiquid_instrument_and_large_in_scale'
      doc: 'Deferral Trade For Illiquid Instrument And Large In Scale'
    0x2d:
      id: 'not_specified_immediate_publication'
      doc: 'Not Specified Immediate Publication'
  deferral_or_enrichement_type:
    0x31:
      id: 'limited_details_trade'
      doc: 'Limited Details Trade'
    0x32:
      id: 'daily_aggregated_trade'
      doc: 'Daily Aggregated Trade'
    0x33:
      id: 'volume_omission_trade'
      doc: 'Volume Omission Trade'
    0x34:
      id: 'four_weeks_aggregation_trade'
      doc: 'Four Weeks Aggregation Trade'
    0x35:
      id: 'indefinite_aggregation_trade'
      doc: 'Indefinite Aggregation Trade'
    0x36:
      id: 'volume_omission_trade_eligible_for_subsequent_enrichment_in_aggregated_form'
      doc: 'Volume Omission Trade Eligible For Subsequent Enrichment In Aggregated Form'
    0x37:
      id: 'full_details_of_earlier_limited_details_trade'
      doc: 'Full Details Of Earlier Limited Details Trade'
    0x38:
      id: 'full_details_of_earlier_daily_aggregated_trade'
      doc: 'Full Details Of Earlier Daily Aggregated Trade'
    0x39:
      id: 'full_details_of_earlier_volume_omission_trade'
      doc: 'Full Details Of Earlier Volume Omission Trade'
    0x56:
      id: 'full_details_of_four_weeks_aggregation_trade'
      doc: 'Full Details Of Four Weeks Aggregation Trade'
    0x57:
      id: 'full_details_of_earlier_volume_omission_trade_eligible_for_subsequent_enrichment_in_aggregated_form'
      doc: 'Full Details Of Earlier Volume Omission Trade Eligible For Subsequent Enrichment In Aggregated Form'
    0x2d:
      id: 'not_applicable'
      doc: 'Not Applicable'
  duplicative_indicator:
    0x31:
      id: 'duplicative_trade_report'
      doc: 'Duplicative Trade Report'
    0x2d:
      id: 'unique_trade_report'
      doc: 'Unique Trade Report'
  status:
    0x43:
      id: 'closed'
      doc: 'Closed'
    0x51:
      id: 'queuing'
      doc: 'Queuing'
    0x4f:
      id: 'opening_reopening_auction'
      doc: 'Opening Reopening Auction'
    0x54:
      id: 'trading'
      doc: 'Trading'
    0x53:
      id: 'suspension'
      doc: 'Suspension'
    0x48:
      id: 'halted'
      doc: 'Halted'
  auction_type:
    0x4f:
      id: 'opening_auction'
      doc: 'Opening Auction'
    0x42:
      id: 'aim'
      doc: 'Aim'
    0x43:
      id: 'coa'
      doc: 'Coa'
  opening_condition:
    0x4f:
      id: 'would_open'
      doc: 'Would Open'
    0x51:
      id: 'need_quote_to_open'
      doc: 'Need Quote To Open'
    0x42:
      id: 'need_more_buyers'
      doc: 'Need More Buyers'
    0x53:
      id: 'need_more_sellers'
      doc: 'Need More Sellers'
    0x43:
      id: 'crossed_composite_market'
      doc: 'Crossed Composite Market'
  customer_indicator:
    0x4e:
      id: 'non_customer'
      doc: 'Non Customer'
    0x43:
      id: 'customer'
      doc: 'Customer'
  width_type:
    0x52:
      id: 'regular'
      doc: 'Regular'
    0x56:
      id: 'volatility'
      doc: 'Volatility'
  listing_state:
    0x41:
      id: 'active'
      doc: 'Active'
    0x49:
      id: 'inactive'
      doc: 'Inactive'
    0x54:
      id: 'test'
      doc: 'Test'
  call_put:
    0x50:
      id: 'put'
      doc: 'Put'
    0x43:
      id: 'call'
      doc: 'Call'
  issue:
    0x53:
      id: 'initial_settlement'
      doc: 'Initial Settlement'
    0x52:
      id: 'reissued_settlement'
      doc: 'Reissued Settlement'

