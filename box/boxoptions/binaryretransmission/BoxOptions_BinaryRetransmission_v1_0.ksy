# ---------------------------------------------------------------------
# Kaitai struct definition for: Box BoxOptions BinaryRetransmission BoxBinary v1.0
#
# Protocol:
#   Organization: Box Options Market
#   Protocol: Binary Retransmission
#   Encoding: BOX Binary Market Data
#   Version: 1.0
#   Date: 04/23/2026
#   Specification: BOX-Binary-Market-Data-Specifications-v1.0.pdf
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
  id: box_boxoptions_binaryretransmission_boxbinary_v1_0
  title: Box BoxOptions BinaryRetransmission BoxBinary v1.0
  license: MIT-0
  endian: le

doc: 'Box Options Market BOX Options Exchange Binary Retransmission BoxBinary v1.0'
doc-ref: https://boxexchange.com/resources/connectivity/

seq:
  - id: block
    type: block_struct
    repeat: eos
    doc: 'A Binary Block Header followed by its messages'

types:
  block_struct:
    seq:
      - id: binary_block_header
        type: binary_block_header
        doc: 'Binary Messages Block Header: 32 bytes (2.4.1)'
      - id: message
        type: message
        repeat: eos
        doc: 'A binary message: its 8 byte header and a payload the message type selects'
  binary_block_header:
    seq:
      - id: block_size
        type: u2
        doc: 'Size in bytes of entire transmission block including the Block Header'
      - id: number_of_messages_in_block
        type: u2
        doc: 'Number of messages contained in this transmission block'
      - id: block_content_bit_field
        type: block_content_bit_field
        doc: 'Bit field which indicates the type of business messages contained within this transmission Block (2.4.2), Bit 0 first'
      - id: line_name
        type: u1
        enum: line_name
        doc: 'Specific line name for which market data retransmission is being requested'
      - id: block_header_filler
        size: 7
        doc: 'Zero-filled (0x00)'
      - id: reference_timestamp
        type: nanosecond_timestamp
        doc: 'The number of nano seconds from epoch 1/1/1970, 00:00:00 UTC, the Reference Timestamp for all messages within that Binary Block. Nanoseconds since Unix epoch'
      - id: message_sequence_number
        type: u8
        doc: 'The sequence number of the first message within the Block; sequencing is per Multicast Line and Trading Slice'
  block_content_bit_field:
    meta:
      bit-endian: le
    seq:
      - id: retransmission_request
        type: b1
        doc: 'Real-Time Multicast Line Transmission (0) or Retransmission Request (1)'
      - id: different_sequence
        type: b1
        doc: 'Sequenced Transmission with same sequence as original Multicast Line (0) or different sequence (1)'
      - id: administrative_messages
        type: b1
        doc: 'Business (Application) messages (0) or Administrative messages (1)'
      - id: option_instrument_present
        type: b1
        doc: 'Option Instrument present'
      - id: complex_instrument_present
        type: b1
        doc: 'Complex Instrument present'
      - id: opening_price_present
        type: b1
        doc: 'Opening Price present'
      - id: market_depth_present
        type: b1
        doc: 'Market Depth Present'
      - id: market_depth_with_customer
        type: b1
        doc: 'Market Depth without Customer (0) or with Customer (1)'
      - id: top_of_book_present
        type: b1
        doc: 'Top of Book present'
      - id: top_of_book_with_customer
        type: b1
        doc: 'Top of Book without Customer (0) or with Customer (1)'
      - id: auction_present
        type: b1
        doc: 'Auction present'
      - id: exposition_present
        type: b1
        doc: 'Exposition Present'
      - id: trade_present
        type: b1
        doc: 'Trade and/or Trade Cancel present'
      - id: trading_status_present
        type: b1
        doc: 'Trading Status present'
      - id: retransmission_delimiter_present
        type: b1
        doc: 'Retransmission Delimiter present'
      - id: reserved_bits
        type: b17
        doc: 'Bit 15 to 31 are reserved for future use'
  message:
    seq:
      - id: message_header
        type: message_header
        doc: 'Message Header of every Technical and Business message (3.1.3)'
      - id: payload
        size: message_header.message_length - 8
        type:
          switch-on: message_header.message_type
          cases:
            'message_type::login_message': login_message
            'message_type::retransmission_request_message': retransmission_request_message
            'message_type::retransmission_line_status_message': retransmission_line_status_message
            'message_type::heartbeat_message': heartbeat_message
            'message_type::error_message': error_message
            'message_type::non_flex_option_instrument_message': non_flex_option_instrument_message
            'message_type::flex_option_instrument_message': flex_option_instrument_message
            'message_type::complex_non_flex_instrument_message': complex_non_flex_instrument_message
            'message_type::complex_flex_instrument_message': complex_flex_instrument_message
            'message_type::option_opening_price_message': option_opening_price_message
            'message_type::option_market_depth_long_message': option_market_depth_long_message
            'message_type::complex_market_depth_long_message': complex_market_depth_long_message
            'message_type::option_market_depth_short_message': option_market_depth_short_message
            'message_type::option_2_sided_quote_long_message': option_2_sided_quote_long_message
            'message_type::complex_2_sided_quote_long_message': complex_2_sided_quote_long_message
            'message_type::option_2_sided_quote_short_message': option_2_sided_quote_short_message
            'message_type::option_1_sided_quote_long_message': option_1_sided_quote_long_message
            'message_type::complex_1_sided_quote_long_message': complex_1_sided_quote_long_message
            'message_type::option_1_sided_quote_short_message': option_1_sided_quote_short_message
            'message_type::option_request_for_quote_message': option_request_for_quote_message
            'message_type::option_trade_message': option_trade_message
            'message_type::option_trade_cancel_message': option_trade_cancel_message
            'message_type::complex_order_trade_message': complex_order_trade_message
            'message_type::complex_order_trade_cancel_message': complex_order_trade_cancel_message
            'message_type::option_auction_message': option_auction_message
            'message_type::option_exposition_message': option_exposition_message
            'message_type::complex_order_auction_message': complex_order_auction_message
            'message_type::complex_order_exposition_message': complex_order_exposition_message
            'message_type::trading_status_message': trading_status_message
  message_header:
    seq:
      - id: message_length
        type: u2
        doc: 'Size in bytes of the entire message including the Header'
      - id: message_type
        type: u1
        enum: message_type
        doc: 'Message Type (Refer to Section 3.1)'
      - id: message_header_filler
        size: 1
        doc: 'Zero-filled (0x00)'
      - id: time_offset_from_reference_time
        type: u4
        doc: 'The number of nanoseconds from the Reference Timestamp of the Block Header. Nanoseconds since Field epoch'
  login_message:
    seq:
      - id: user
        type: str
        size: 16
        encoding: ASCII
        doc: 'As provided by BOX (for future use)'
      - id: password
        type: str
        size: 16
        encoding: ASCII
        doc: 'As provided by BOX (for future use)'
  retransmission_request_message:
    seq:
      - id: line_name
        type: u1
        enum: line_name
        doc: 'Specific line name for which market data retransmission is being requested'
      - id: filler_7
        size: 7
        doc: 'Zero filled 0x00'
      - id: start_message_sequence_number
        type: u8
        doc: 'Starting Message Sequence number'
      - id: end_message_sequence_number
        type: u8
        doc: 'Ending Message Sequence number'
  retransmission_line_status_message:
    seq:
      - id: filler_7
        size: 7
        doc: 'Zero filled 0x00'
      - id: num_line
        type: u1
        doc: 'Number of lines (1 to 9)'
      - id: line
        type: line
        repeat: expr
        repeat-expr: num_line
        doc: 'Line'
  line:
    seq:
      - id: line_name
        type: u1
        enum: line_name
        doc: 'Specific line name for which market data retransmission is being requested'
      - id: filler_7
        size: 7
        doc: 'Zero filled 0x00'
      - id: last_message_sequence_number
        type: u8
        doc: 'Sequence Number of the last Message transmitted so far for the above Line'
  heartbeat_message:
    seq:
      - id: time
        type: nanosecond_timestamp
        doc: 'Time in nanoseconds of the Heartbeat. Time is number of nano seconds from epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
  error_message:
    seq:
      - id: message_type_in_error
        type: u1
        doc: 'Message Type which caused the Error'
      - id: error_code
        type: u1
        enum: error_code
        doc: 'Error code'
      - id: filler_6
        size: 6
        doc: 'Zero filled 0x00'
      - id: error_text
        type: str
        size: 80
        encoding: ASCII
        doc: 'Error Text'
  non_flex_option_instrument_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: unique_group_id
        type: u2
        doc: 'System-wide unique identifier of an Option Group related to an Underlying'
      - id: group
        type: str
        size: 2
        encoding: ASCII
        doc: 'Group identification within the Trading Slice'
      - id: instrument_id
        type: str
        size: 4
        encoding: ASCII
        doc: 'Exchange code Identifying the instrument'
      - id: root_symbol
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Root symbol of the Standard or Adjusted series Option / FLEX Option'
      - id: expiration_year
        type: u2
        doc: 'Year of instrument expiration'
      - id: expiration_month
        type: u1
        doc: 'Month of instrument expiration from 01 to 12'
      - id: expiration_day
        type: u1
        doc: 'Day of instrument expiration from 01 to 31'
      - id: call_put_code
        type: u1
        enum: call_put_code
        doc: 'Call Put Code'
      - id: option_type
        type: u1
        enum: option_type
        doc: 'Option Type'
      - id: strike_price
        type: decimal_s8_4
        doc: 'Strike Price of the Option. Implied decimal with scale 1e-4'
      - id: underlying_symbol
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying symbol represented by the Root Symbol of the option'
      - id: tick_increment_indicator
        type: str
        size: 2
        encoding: ASCII
        doc: 'Defined in Tick Table (refer to Section 5.1)'
      - id: posting_action
        type: u1
        enum: posting_action
        doc: 'Posting Action'
      - id: filler_11
        size: 11
        doc: 'Zero filled (0x00)'
  flex_option_instrument_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: unique_group_id
        type: u2
        doc: 'System-wide unique identifier of an Option Group related to an Underlying'
      - id: group
        type: str
        size: 2
        encoding: ASCII
        doc: 'Group identification within the Trading Slice'
      - id: instrument_id
        type: str
        size: 4
        encoding: ASCII
        doc: 'Exchange code Identifying the instrument'
      - id: root_symbol
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Root symbol of the Standard or Adjusted series Option / FLEX Option'
      - id: expiration_year
        type: u2
        doc: 'Year of instrument expiration'
      - id: expiration_month
        type: u1
        doc: 'Month of instrument expiration from 01 to 12'
      - id: expiration_day
        type: u1
        doc: 'Day of instrument expiration from 01 to 31'
      - id: call_put_code
        type: u1
        enum: call_put_code
        doc: 'Call Put Code'
      - id: option_type
        type: u1
        enum: option_type
        doc: 'Option Type'
      - id: strike_price
        type: decimal_s8_4
        doc: 'Strike Price of the Option. Implied decimal with scale 1e-4'
      - id: underlying_symbol
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying symbol represented by the Root Symbol of the option'
      - id: tick_increment_indicator
        type: str
        size: 2
        encoding: ASCII
        doc: 'Defined in Tick Table (refer to Section 5.1)'
      - id: posting_action
        type: u1
        enum: posting_action
        doc: 'Posting Action'
      - id: filler_11
        size: 11
        doc: 'Zero filled (0x00)'
  complex_non_flex_instrument_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: group
        type: str
        size: 2
        encoding: ASCII
        doc: 'Group identification within the Trading Slice'
      - id: instrument_id
        type: str
        size: 4
        encoding: ASCII
        doc: 'Exchange code Identifying the instrument'
      - id: complex_instrument_symbol
        type: str
        size: 30
        encoding: ASCII
        pad-right: 0x20
        doc: 'Exchange defined Complex Instrument Symbology'
      - id: minimum_price_limit
        type: decimal_s8_4
        doc: 'Minimum price authorized for the complex order instrument. Implied decimal with scale 1e-4'
      - id: maximum_price_limit
        type: decimal_s8_4
        doc: 'Maximum price authorized for the complex order instrument. Implied decimal with scale 1e-4'
      - id: tick_increment_indicator
        type: str
        size: 2
        encoding: ASCII
        doc: 'Defined in Tick Table (refer to Section 5.1)'
      - id: filler_5
        size: 5
        doc: 'Zero-filled 0x00'
      - id: num_leg
        type: u1
        doc: 'Number of legs of complex order instrument. Range from 2 to 16'
      - id: leg
        type: leg
        repeat: expr
        repeat-expr: num_leg
        doc: 'Leg'
  leg:
    seq:
      - id: leg_product_id
        type: u4
        doc: 'Unique Identifier for the Leg: Non-FLEX Option [Message Type 20] or FLEX Option [Message Type 21]'
      - id: leg_ratio
        type: s4
        doc: 'Leg Ratio of the Complex Instrument'
  complex_flex_instrument_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: group
        type: str
        size: 2
        encoding: ASCII
        doc: 'Group identification within the Trading Slice'
      - id: instrument_id
        type: str
        size: 4
        encoding: ASCII
        doc: 'Exchange code Identifying the instrument'
      - id: complex_instrument_symbol
        type: str
        size: 30
        encoding: ASCII
        pad-right: 0x20
        doc: 'Exchange defined Complex Instrument Symbology'
      - id: minimum_price_limit
        type: decimal_s8_4
        doc: 'Minimum price authorized for the complex order instrument. Implied decimal with scale 1e-4'
      - id: maximum_price_limit
        type: decimal_s8_4
        doc: 'Maximum price authorized for the complex order instrument. Implied decimal with scale 1e-4'
      - id: tick_increment_indicator
        type: str
        size: 2
        encoding: ASCII
        doc: 'Defined in Tick Table (refer to Section 5.1)'
      - id: filler_5
        size: 5
        doc: 'Zero-filled 0x00'
      - id: num_leg
        type: u1
        doc: 'Number of legs of complex order instrument. Range from 2 to 16'
      - id: leg
        type: leg
        repeat: expr
        repeat-expr: num_leg
        doc: 'Leg'
  option_opening_price_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: opening_price_bit_field
        type: opening_price_bit_field
        doc: 'Opening Price Bit field (58), Bit 0 first'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: opening_price
        type: decimal_s8_4
        doc: 'Opening Price for the above Option Instrument. Implied decimal with scale 1e-4'
      - id: bid_size_long
        type: u4
        doc: 'Total Bid Size eligible to trade at the Opening Price'
      - id: public_customer_bid_size
        type: u4
        doc: 'Total Public Customer Bid Size eligible to trade at the Opening Price'
      - id: market_on_opening_bid_size
        type: u4
        doc: 'Total MOO (Market on Opening) Bid Size eligible to trade at the Opening Price'
      - id: total_number_of_bid_orders
        type: u4
        doc: 'Total Number of orders on the Bid side eligible to trade at the Opening Price'
      - id: ask_size_long
        type: u4
        doc: 'Total Ask Size eligible to trade at the Opening Price'
      - id: public_customer_ask_size
        type: u4
        doc: 'Total Public Customer Ask Size eligible to trade at the Opening Price'
      - id: market_on_opening_ask_size
        type: u4
        doc: 'Total MOO (Market on Opening) Ask Size eligible to trade at the Opening Price'
      - id: total_number_of_ask_orders
        type: u4
        doc: 'Total Number of orders on the Ask side eligible to trade at the Opening Price'
  opening_price_bit_field:
    meta:
      bit-endian: le
    seq:
      - id: moo_orders_on_bid_side
        type: b1
        doc: '1: MOO orders on Bid Side'
      - id: moo_orders_on_ask_side
        type: b1
        doc: '1: MOO orders on Ask Side'
      - id: public_customer_on_bid_side
        type: b1
        doc: '1: Public Customer on Bid Side'
      - id: public_customer_on_ask_side
        type: b1
        doc: '1: Public Customer on Ask Side'
      - id: reserved_4
        type: b4
        doc: 'Bit 4-7 Reserved for future use'
  option_market_depth_long_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: num_market_depth_long_level
        type: u1
        doc: 'Up to 7 levels. This is a repeating Block of 40 bytes for each Level'
      - id: market_depth_long_level
        type: market_depth_long_level
        repeat: expr
        repeat-expr: num_market_depth_long_level
        doc: 'Market Depth Long Level'
  market_depth_long_level:
    seq:
      - id: market_level
        type: u1
        enum: market_level
        doc: 'Market Depth Levels'
      - id: market_level_bitfield
        type: market_level_bitfield
        doc: 'Market Level Bitfield, Bit 0 first'
      - id: filler_6
        size: 6
        doc: 'Zero filled 0x00'
      - id: bid_price_long
        type: decimal_s8_4
        doc: 'Bid price for option (or complex order instrument) – represents the Top of Book Price. Implied decimal with scale 1e-4'
      - id: bid_size_long
        type: u4
        doc: 'Total Bid Size eligible to trade at the Opening Price'
      - id: number_of_bid_orders_long
        type: u4
        doc: 'Number of Bid orders at this Bid Price'
      - id: ask_price_long
        type: decimal_s8_4
        doc: 'Ask price for option (or complex order instrument) – represents the Top of Book Price. Implied decimal with scale 1e-4'
      - id: ask_size_long
        type: u4
        doc: 'Total Ask Size eligible to trade at the Opening Price'
      - id: number_of_ask_orders_long
        type: u4
        doc: 'Number of Ask orders at this Ask Price'
  market_level_bitfield:
    meta:
      bit-endian: le
    seq:
      - id: bid_price_changed
        type: b1
        doc: '1: Bid Price has changed'
      - id: bid_size_changed
        type: b1
        doc: '1: Bid Size has changed'
      - id: ask_price_changed
        type: b1
        doc: '1: Ask Price has changed'
      - id: ask_size_changed
        type: b1
        doc: '1: Ask Size has changed'
      - id: pc_presence_on_bid
        type: b1
        doc: '1: PC Presence on Bid (Level 1)'
      - id: pc_presence_on_ask
        type: b1
        doc: '1: PC Presence on Ask (Level 1)'
      - id: implied_on_bid_side
        type: b1
        doc: '1: Implied present on Bid Side'
      - id: implied_on_ask_side
        type: b1
        doc: '1: Implied present on Ask Side'
  complex_market_depth_long_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: num_market_depth_long_level
        type: u1
        doc: 'Up to 7 levels. This is a repeating Block of 40 bytes for each Level'
      - id: market_depth_long_level
        type: market_depth_long_level
        repeat: expr
        repeat-expr: num_market_depth_long_level
        doc: 'Market Depth Long Level'
  option_market_depth_short_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: num_market_depth_short_level
        type: u1
        doc: 'Up to 7 levels. This is a repeating Block of 40 bytes for each Level'
      - id: market_depth_short_level
        type: market_depth_short_level
        repeat: expr
        repeat-expr: num_market_depth_short_level
        doc: 'Market Depth Short Level'
  market_depth_short_level:
    seq:
      - id: market_level
        type: u1
        enum: market_level
        doc: 'Market Depth Levels'
      - id: market_level_bitfield
        type: market_level_bitfield
        doc: 'Market Level Bitfield, Bit 0 first'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: bid_price_short
        type: decimal_u2_2
        doc: 'Best Bid price for the option instrument (including Legging Price). Implied decimal with scale 1e-2'
      - id: bid_size_short
        type: u2
        doc: 'Aggregate size of contracts available at this Bid Price'
      - id: number_of_bid_orders_short
        type: u2
        doc: 'Number of Bid orders at this Bid Price'
      - id: ask_price_short
        type: decimal_u2_2
        doc: 'Best Ask price for the option instrument (including Legging Price). Implied decimal with scale 1e-2'
      - id: ask_size_short
        type: u2
        doc: 'Aggregate size of contracts available at this Ask Price'
      - id: number_of_ask_orders_short
        type: u2
        doc: 'Number of Ask orders at this Ask Price'
  option_2_sided_quote_long_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: quote_indicator_bitfield
        type: quote_indicator_bitfield
        doc: 'Quote Indicator Bitfield, Bit 0 first'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: bid_price_long
        type: decimal_s8_4
        doc: 'Bid price for option (or complex order instrument) – represents the Top of Book Price. Implied decimal with scale 1e-4'
      - id: bid_size_long
        type: u4
        doc: 'Total Bid Size eligible to trade at the Opening Price'
      - id: bid_public_customer_size_long
        type: u4
        doc: 'Aggregate size of Public Customer contracts at this Bid Price'
      - id: number_of_bid_orders_long
        type: u4
        doc: 'Number of Bid orders at this Bid Price'
      - id: filler_4
        size: 4
        doc: 'Zero-filled (0x00)'
      - id: ask_price_long
        type: decimal_s8_4
        doc: 'Ask price for option (or complex order instrument) – represents the Top of Book Price. Implied decimal with scale 1e-4'
      - id: ask_size_long
        type: u4
        doc: 'Total Ask Size eligible to trade at the Opening Price'
      - id: ask_public_customer_size_long
        type: u4
        doc: 'Aggregate size of Public Customer contracts at this Ask Price'
      - id: number_of_ask_orders_long
        type: u4
        doc: 'Number of Ask orders at this Ask Price'
      - id: second_filler_4
        size: 4
        doc: 'Zero-filled (0x00)'
  quote_indicator_bitfield:
    meta:
      bit-endian: le
    seq:
      - id: bid_price_changed
        type: b1
        doc: '1: Bid Price has changed'
      - id: bid_size_changed
        type: b1
        doc: '1: Bid Size has changed'
      - id: ask_price_changed
        type: b1
        doc: '1: Ask Price has changed'
      - id: ask_size_changed
        type: b1
        doc: '1: Ask Size has changed'
      - id: pc_presence_at_bid_price
        type: b1
        doc: '1: PC Presence at Bid Price'
      - id: pc_presence_at_ask_price
        type: b1
        doc: '1: PC Presence at Ask Price'
      - id: implied_bid_on_top_of_book
        type: b1
        doc: '1: Implied Bid present on Top of Book'
      - id: implied_ask_on_top_of_book
        type: b1
        doc: '1: Implied Ask present on Top of Book'
  complex_2_sided_quote_long_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: quote_indicator_bitfield
        type: quote_indicator_bitfield
        doc: 'Quote Indicator Bitfield, Bit 0 first'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: bid_price_long
        type: decimal_s8_4
        doc: 'Bid price for option (or complex order instrument) – represents the Top of Book Price. Implied decimal with scale 1e-4'
      - id: bid_size_long
        type: u4
        doc: 'Total Bid Size eligible to trade at the Opening Price'
      - id: bid_public_customer_size_long
        type: u4
        doc: 'Aggregate size of Public Customer contracts at this Bid Price'
      - id: number_of_bid_orders_long
        type: u4
        doc: 'Number of Bid orders at this Bid Price'
      - id: filler_4
        size: 4
        doc: 'Zero-filled (0x00)'
      - id: ask_price_long
        type: decimal_s8_4
        doc: 'Ask price for option (or complex order instrument) – represents the Top of Book Price. Implied decimal with scale 1e-4'
      - id: ask_size_long
        type: u4
        doc: 'Total Ask Size eligible to trade at the Opening Price'
      - id: ask_public_customer_size_long
        type: u4
        doc: 'Aggregate size of Public Customer contracts at this Ask Price'
      - id: number_of_ask_orders_long
        type: u4
        doc: 'Number of Ask orders at this Ask Price'
      - id: second_filler_4
        size: 4
        doc: 'Zero-filled (0x00)'
  option_2_sided_quote_short_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: quote_indicator_bitfield
        type: quote_indicator_bitfield
        doc: 'Quote Indicator Bitfield, Bit 0 first'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: bid_price_short
        type: decimal_u2_2
        doc: 'Best Bid price for the option instrument (including Legging Price). Implied decimal with scale 1e-2'
      - id: bid_size_short
        type: u2
        doc: 'Aggregate size of contracts available at this Bid Price'
      - id: bid_public_customer_size_short
        type: u2
        doc: 'Aggregate size of Public Customer contracts at this Bid Price'
      - id: number_of_bid_orders_short
        type: u2
        doc: 'Number of Bid orders at this Bid Price'
      - id: ask_price_short
        type: decimal_u2_2
        doc: 'Best Ask price for the option instrument (including Legging Price). Implied decimal with scale 1e-2'
      - id: ask_size_short
        type: u2
        doc: 'Aggregate size of contracts available at this Ask Price'
      - id: ask_public_customer_size_short
        type: u2
        doc: 'Aggregate size of Public Customer contracts at this Ask Price'
      - id: number_of_ask_orders_short
        type: u2
        doc: 'Number of Ask orders at this Ask Price'
  option_1_sided_quote_long_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: quote_indicator_bitfield
        type: quote_indicator_bitfield
        doc: 'Quote Indicator Bitfield, Bit 0 first'
      - id: filler_1
        size: 1
        doc: 'Zero-filled 0x00'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: price_long
        type: decimal_s8_4
        doc: 'Best Price of the option or complex order instrument – including Implied or Legging. Implied decimal with scale 1e-4'
      - id: size_long
        type: u4
        doc: 'Number of option (or complex order instrument) contracts represented at that Price'
      - id: customer_size_long
        type: u4
        doc: 'Number of option contracts (or complex order instrument) represented by Public Customer orders on this side and at that Price'
      - id: number_of_orders_long
        type: u4
        doc: 'Number of orders present at that Price for the above Side'
      - id: filler_4
        size: 4
        doc: 'Zero-filled (0x00)'
  complex_1_sided_quote_long_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: quote_indicator_bitfield
        type: quote_indicator_bitfield
        doc: 'Quote Indicator Bitfield, Bit 0 first'
      - id: filler_1
        size: 1
        doc: 'Zero-filled 0x00'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: price_long
        type: decimal_s8_4
        doc: 'Best Price of the option or complex order instrument – including Implied or Legging. Implied decimal with scale 1e-4'
      - id: size_long
        type: u4
        doc: 'Number of option (or complex order instrument) contracts represented at that Price'
      - id: customer_size_long
        type: u4
        doc: 'Number of option contracts (or complex order instrument) represented by Public Customer orders on this side and at that Price'
      - id: number_of_orders_long
        type: u4
        doc: 'Number of orders present at that Price for the above Side'
      - id: filler_4
        size: 4
        doc: 'Zero-filled (0x00)'
  option_1_sided_quote_short_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: quote_indicator_bitfield
        type: quote_indicator_bitfield
        doc: 'Quote Indicator Bitfield, Bit 0 first'
      - id: filler_1
        size: 1
        doc: 'Zero-filled 0x00'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: price_short
        type: decimal_u2_2
        doc: 'Best Price of the option (including Legging Price if any). Implied decimal with scale 1e-2'
      - id: size_short
        type: u2
        doc: 'Number of option contracts represented at that Price'
      - id: customer_size_short
        type: u2
        doc: 'Number of option contracts represented by Public Customer orders on this side and at that Price'
      - id: number_of_orders_short
        type: u2
        doc: 'Number of orders present at that Price for the above Side'
  option_request_for_quote_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: size_long
        type: u4
        doc: 'Number of option (or complex order instrument) contracts represented at that Price'
  option_trade_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: trade_number
        type: u4
        doc: 'Unique Trade Identifier for this Product ID'
      - id: trade_price
        type: decimal_s8_4
        doc: 'Price at which the trade took place (or trade cancel). Implied decimal with scale 1e-4'
      - id: trade_volume
        type: u4
        doc: 'Number of contracts of the trade (or trade cancel)'
      - id: trade_indicator_opra_code
        type: u1
        enum: trade_indicator_opra_code
        doc: 'Trade indicators use the OPRA Code. Refer to Section 5.2 for description of Trade Indicator'
      - id: customer_indicator
        type: u1
        enum: customer_indicator
        doc: 'Identifies if Trade is a Public Customer'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: match_number
        type: str
        size: 8
        encoding: ASCII
        doc: 'Unique Identifier to link all trades resulting from a Complex Order match'
      - id: auction_id
        type: u4
        doc: 'Used with ProductId to uniquely identify trades which results from an Auction (PIP, Solicitation, Facilitation)'
      - id: filler_12
        size: 12
        doc: 'Zero-filled (0x00)'
  option_trade_cancel_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: trade_number
        type: u4
        doc: 'Unique Trade Identifier for this Product ID'
      - id: trade_price
        type: decimal_s8_4
        doc: 'Price at which the trade took place (or trade cancel). Implied decimal with scale 1e-4'
      - id: trade_volume
        type: u4
        doc: 'Number of contracts of the trade (or trade cancel)'
      - id: trade_indicator_opra_code
        type: u1
        enum: trade_indicator_opra_code
        doc: 'Trade indicators use the OPRA Code. Refer to Section 5.2 for description of Trade Indicator'
      - id: customer_indicator
        type: u1
        enum: customer_indicator
        doc: 'Identifies if Trade is a Public Customer'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: match_number
        type: str
        size: 8
        encoding: ASCII
        doc: 'Unique Identifier to link all trades resulting from a Complex Order match'
      - id: auction_id
        type: u4
        doc: 'Used with ProductId to uniquely identify trades which results from an Auction (PIP, Solicitation, Facilitation)'
      - id: filler_12
        size: 12
        doc: 'Zero-filled (0x00)'
  complex_order_trade_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: trade_number
        type: u4
        doc: 'Unique Trade Identifier for this Product ID'
      - id: trade_price
        type: decimal_s8_4
        doc: 'Price at which the trade took place (or trade cancel). Implied decimal with scale 1e-4'
      - id: trade_volume
        type: u4
        doc: 'Number of contracts of the trade (or trade cancel)'
      - id: trade_indicator_opra_code
        type: u1
        enum: trade_indicator_opra_code
        doc: 'Trade indicators use the OPRA Code. Refer to Section 5.2 for description of Trade Indicator'
      - id: customer_indicator
        type: u1
        enum: customer_indicator
        doc: 'Identifies if Trade is a Public Customer'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: match_number
        type: str
        size: 8
        encoding: ASCII
        doc: 'Unique Identifier to link all trades resulting from a Complex Order match'
      - id: auction_id
        type: u4
        doc: 'Used with ProductId to uniquely identify trades which results from an Auction (PIP, Solicitation, Facilitation)'
      - id: filler_12
        size: 12
        doc: 'Zero-filled (0x00)'
  complex_order_trade_cancel_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: trade_number
        type: u4
        doc: 'Unique Trade Identifier for this Product ID'
      - id: trade_price
        type: decimal_s8_4
        doc: 'Price at which the trade took place (or trade cancel). Implied decimal with scale 1e-4'
      - id: trade_volume
        type: u4
        doc: 'Number of contracts of the trade (or trade cancel)'
      - id: trade_indicator_opra_code
        type: u1
        enum: trade_indicator_opra_code
        doc: 'Trade indicators use the OPRA Code. Refer to Section 5.2 for description of Trade Indicator'
      - id: customer_indicator
        type: u1
        enum: customer_indicator
        doc: 'Identifies if Trade is a Public Customer'
      - id: filler_2
        size: 2
        doc: 'Zero filled (0x00)'
      - id: match_number
        type: str
        size: 8
        encoding: ASCII
        doc: 'Unique Identifier to link all trades resulting from a Complex Order match'
      - id: auction_id
        type: u4
        doc: 'Used with ProductId to uniquely identify trades which results from an Auction (PIP, Solicitation, Facilitation)'
      - id: filler_12
        size: 12
        doc: 'Zero-filled (0x00)'
  option_auction_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: auction_id_or_order_id
        type: u4
        doc: 'Auction ID: Auction unique sequential number unique per ProductID and per trading day. Order ID: Exposed order unique sequential number unique per ProductID and per trading day'
      - id: type_field
        type: u1
        enum: type_field
        doc: 'Defined the type of auction or exposition'
      - id: auction_status
        type: u1
        enum: auction_status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: filler_5
        size: 5
        doc: 'Zero-filled 0x00'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: price_long
        type: decimal_s8_4
        doc: 'Best Price of the option or complex order instrument – including Implied or Legging. Implied decimal with scale 1e-4'
      - id: size_long
        type: u4
        doc: 'Number of option (or complex order instrument) contracts represented at that Price'
      - id: customer_indicator
        type: u1
        enum: customer_indicator
        doc: 'Identifies if Trade is a Public Customer'
      - id: filler_9
        size: 9
        doc: 'Zero-filled 0x00'
      - id: firm_id
        type: u2
        doc: 'May optionally contains the Identification of the Firm whose order is being exposed; zero-filled for Messages (100 and 105)'
      - id: end_time
        type: nanosecond_timestamp
        doc: 'Auction or Exposition End time in nanoseconds. Contains the number of nanoseconds from Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
  option_exposition_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: auction_id_or_order_id
        type: u4
        doc: 'Auction ID: Auction unique sequential number unique per ProductID and per trading day. Order ID: Exposed order unique sequential number unique per ProductID and per trading day'
      - id: type_field
        type: u1
        enum: type_field
        doc: 'Defined the type of auction or exposition'
      - id: auction_status
        type: u1
        enum: auction_status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: filler_5
        size: 5
        doc: 'Zero-filled 0x00'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: price_long
        type: decimal_s8_4
        doc: 'Best Price of the option or complex order instrument – including Implied or Legging. Implied decimal with scale 1e-4'
      - id: size_long
        type: u4
        doc: 'Number of option (or complex order instrument) contracts represented at that Price'
      - id: customer_indicator
        type: u1
        enum: customer_indicator
        doc: 'Identifies if Trade is a Public Customer'
      - id: filler_9
        size: 9
        doc: 'Zero-filled 0x00'
      - id: firm_id
        type: u2
        doc: 'May optionally contains the Identification of the Firm whose order is being exposed; zero-filled for Messages (100 and 105)'
      - id: end_time
        type: nanosecond_timestamp
        doc: 'Auction or Exposition End time in nanoseconds. Contains the number of nanoseconds from Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
  complex_order_auction_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: auction_id_or_order_id
        type: u4
        doc: 'Auction ID: Auction unique sequential number unique per ProductID and per trading day. Order ID: Exposed order unique sequential number unique per ProductID and per trading day'
      - id: type_field
        type: u1
        enum: type_field
        doc: 'Defined the type of auction or exposition'
      - id: auction_status
        type: u1
        enum: auction_status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: filler_5
        size: 5
        doc: 'Zero-filled 0x00'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: price_long
        type: decimal_s8_4
        doc: 'Best Price of the option or complex order instrument – including Implied or Legging. Implied decimal with scale 1e-4'
      - id: size_long
        type: u4
        doc: 'Number of option (or complex order instrument) contracts represented at that Price'
      - id: customer_indicator
        type: u1
        enum: customer_indicator
        doc: 'Identifies if Trade is a Public Customer'
      - id: filler_9
        size: 9
        doc: 'Zero-filled 0x00'
      - id: firm_id
        type: u2
        doc: 'May optionally contains the Identification of the Firm whose order is being exposed; zero-filled for Messages (100 and 105)'
      - id: end_time
        type: nanosecond_timestamp
        doc: 'Auction or Exposition End time in nanoseconds. Contains the number of nanoseconds from Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
  complex_order_exposition_message:
    seq:
      - id: product_id
        type: u4
        doc: 'System-wide unique identifier for the instrument'
      - id: auction_id_or_order_id
        type: u4
        doc: 'Auction ID: Auction unique sequential number unique per ProductID and per trading day. Order ID: Exposed order unique sequential number unique per ProductID and per trading day'
      - id: type_field
        type: u1
        enum: type_field
        doc: 'Defined the type of auction or exposition'
      - id: auction_status
        type: u1
        enum: auction_status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: filler_5
        size: 5
        doc: 'Zero-filled 0x00'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: price_long
        type: decimal_s8_4
        doc: 'Best Price of the option or complex order instrument – including Implied or Legging. Implied decimal with scale 1e-4'
      - id: size_long
        type: u4
        doc: 'Number of option (or complex order instrument) contracts represented at that Price'
      - id: customer_indicator
        type: u1
        enum: customer_indicator
        doc: 'Identifies if Trade is a Public Customer'
      - id: filler_9
        size: 9
        doc: 'Zero-filled 0x00'
      - id: firm_id
        type: u2
        doc: 'May optionally contains the Identification of the Firm whose order is being exposed; zero-filled for Messages (100 and 105)'
      - id: end_time
        type: nanosecond_timestamp
        doc: 'Auction or Exposition End time in nanoseconds. Contains the number of nanoseconds from Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
  trading_status_message:
    seq:
      - id: group
        type: str
        size: 2
        encoding: ASCII
        doc: 'Group identification within the Trading Slice'
      - id: unique_group_id
        type: u2
        doc: 'System-wide unique identifier of an Option Group related to an Underlying'
      - id: underlying_symbol
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying symbol represented by the Root Symbol of the option'
      - id: status
        type: u1
        enum: status
        doc: 'Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)'
      - id: opening_type
        type: u1
        enum: opening_type
        doc: 'Opening Type'
      - id: group_trading_eligibility
        type: group_trading_eligibility
        doc: 'Group Trading Eligibility, Bit 0 first'
      - id: current_trading_session
        type: u1
        enum: current_trading_session
        doc: 'Identifies the current trading session'
      - id: filler_6
        size: 6
        doc: 'Zero filled 0x00'
      - id: scheduled_opening_time
        type: nanosecond_timestamp_nullable
        doc: 'Opening Time in Nanoseconds (if Opening Type is 1:Scheduled) otherwise will be zero-filled. Time is number of nano seconds from epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch. Nullable, Not Scheduled = 0'
      - id: quoting_width
        type: decimal_u2_2
        doc: 'Maximum Quote Width (in $) allowed for this Group. Implied decimal with scale 1e-2'
      - id: quoting_width_type
        type: u1
        enum: quoting_width_type
        doc: 'Quoting Width Type'
      - id: filler_5
        size: 5
        doc: 'Zero-filled 0x00'
  group_trading_eligibility:
    meta:
      bit-endian: le
    seq:
      - id: rth
        type: b1
        doc: '1: Eligible for Regular Trading Hours (RTH)'
      - id: reserved_7
        type: b7
        doc: 'Future Use'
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
  decimal_s8_4:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 10000.0
  decimal_u2_2:
    seq:
      - id: mantissa
        type: u2
    instances:
      real:
        value: mantissa / 100.0
  nanosecond_timestamp_nullable:
    seq:
      - id: value
        type: nanosecond_timestamp
    instances:
      is_null:
        value: value.time == 0

enums:
  line_name:
    0x31:
      id: 'top_of_book'
      doc: 'Top Of Book'
    0x35:
      id: 'market_depth'
      doc: 'Market Depth'
    0x43:
      id: 'complex'
      doc: 'Complex'
    0x50:
      id: 'auction'
      doc: 'Auction'
    0x44:
      id: 'dictionary'
      doc: 'Dictionary'
    0x54:
      id: 'snapshot_top_of_book'
      doc: 'Snapshot Top Of Book'
    0x4d:
      id: 'snapshot_of_market_depth'
      doc: 'Snapshot Of Market Depth'
  message_type:
    1:
      id: 'login_message'
      doc: 'This message is used by Data Recipients to login to the TCP Retransmission Service.'
    2:
      id: 'login_acknowledgement_message'
      doc: 'On successful login, BOX returns an acknowledgement to the Data Recipient.'
    3:
      id: 'logout_message'
      doc: 'This message is used by Data Recipients to logout from the TCP Retransmission Service.'
    4:
      id: 'logout_acknowledgement_message'
      doc: 'This message acknowledges the successful logout of Data Recipient from the TCP Retransmission Service.'
    5:
      id: 'retransmission_request_message'
      doc: 'This message is used by Data Recipient to request retransmission of messages by Retransmission Request Types.'
    6:
      id: 'retransmission_begin_message'
      doc: 'This message is to inform Data Recipients about the beginning of a Retransmission.'
    7:
      id: 'retransmission_end_message'
      doc: 'This message is to inform Data Recipients about the End of a Retransmission.'
    8:
      id: 'retransmission_line_status_message'
      doc: 'Indicates the last message number sent for each line of that trading slice.'
    9:
      id: 'heartbeat_message'
      doc: 'The Heartbeat message is sent out if no messages are sent by BOX for more than one second after the broadcast has started.'
    11:
      id: 'end_of_transmission_message'
      doc: 'This message will be sent to indicate that the day''s transmission is complete.'
    12:
      id: 'error_message'
      doc: 'This message will be sent to indicate an error.'
    20:
      id: 'non_flex_option_instrument_message'
      doc: 'Non-FLEX Option Instrument'
    21:
      id: 'flex_option_instrument_message'
      doc: 'FLEX Option Instrument'
    25:
      id: 'complex_non_flex_instrument_message'
      doc: 'Complex Instrument with Non-FLEX Legs'
    26:
      id: 'complex_flex_instrument_message'
      doc: 'Complex Instrument with FLEX Legs'
    58:
      id: 'option_opening_price_message'
      doc: 'This message is used to disseminate the Opening Price on an Option instrument.'
    30:
      id: 'option_market_depth_long_message'
      doc: 'Option Market Depth Long'
    40:
      id: 'complex_market_depth_long_message'
      doc: 'Complex Market Depth Long'
    32:
      id: 'option_market_depth_short_message'
      doc: 'Market Depth (MD) Short message is applicable to Options only'
    50:
      id: 'option_2_sided_quote_long_message'
      doc: 'Option 2-Sided Quote - Long'
    60:
      id: 'complex_2_sided_quote_long_message'
      doc: 'Complex 2-Sided Quote - Long'
    52:
      id: 'option_2_sided_quote_short_message'
      doc: 'Option 2-Sided Quote - Short'
    70:
      id: 'option_1_sided_quote_long_message'
      doc: 'Option 1-Sided Quote Long'
    80:
      id: 'complex_1_sided_quote_long_message'
      doc: 'Complex 1-Sided Quote Long'
    72:
      id: 'option_1_sided_quote_short_message'
      doc: 'Option 1-Sided Quote Short'
    59:
      id: 'option_request_for_quote_message'
      doc: 'This message is sent out to Data Recipients to request a quote on a given Product ID.'
    90:
      id: 'option_trade_message'
      doc: 'Option Trade'
    91:
      id: 'option_trade_cancel_message'
      doc: 'Option Trade Cancel'
    95:
      id: 'complex_order_trade_message'
      doc: 'Complex Order Trade'
    96:
      id: 'complex_order_trade_cancel_message'
      doc: 'Complex Order Trade Cancel'
    100:
      id: 'option_auction_message'
      doc: 'Option Auction'
    101:
      id: 'option_exposition_message'
      doc: 'Option Exposition'
    105:
      id: 'complex_order_auction_message'
      doc: 'Complex Order Auction'
    106:
      id: 'complex_order_exposition_message'
      doc: 'Complex Order Exposition'
    110:
      id: 'trading_status_message'
      doc: 'The trading status of Options on a given Underlying.'
  error_code:
    1:
      id: 'unknown_message_type'
      doc: 'Unknown Message Type'
    2:
      id: 'invalid_message_length'
      doc: 'Invalid Message Length'
    3:
      id: 'invalid_characters'
      doc: 'Invalid Characters'
    4:
      id: 'invalid_protocol_version'
      doc: 'Invalid Protocol Version'
    5:
      id: 'invalid_line_name'
      doc: 'Invalid Line Name'
    6:
      id: 'maximum_number_of_concurrent_retransmission_request_reached'
      doc: 'Maximum Number Of Concurrent Retransmission Request Reached'
    7:
      id: 'invalid_sequence_number_range'
      doc: 'Invalid Sequence Number Range'
    8:
      id: 'continuous_feed_request_in_progress'
      doc: 'Continuous Feed Request In Progress'
  call_put_code:
    0:
      id: 'put'
      doc: 'Put'
    1:
      id: 'call'
      doc: 'Call'
  option_type:
    0:
      id: 'american_standard_option'
      doc: 'American Standard Option'
    1:
      id: 'american_flex_option_physical_delivery'
      doc: 'American Flex Option Physical Delivery'
    2:
      id: 'european_flex_option_physical_delivery'
      doc: 'European Flex Option Physical Delivery'
    3:
      id: 'american_flex_option_cash_delivery'
      doc: 'American Flex Option Cash Delivery'
    4:
      id: 'european_flex_option_cash_delivery'
      doc: 'European Flex Option Cash Delivery'
  posting_action:
    0:
      id: 'no_restriction'
      doc: 'No Restriction'
    1:
      id: 'closing_only_orders'
      doc: 'Closing Only Orders'
  status:
    0:
      id: 'initial'
      doc: 'Initial'
    1:
      id: 'pre_opening'
      doc: 'Pre Opening'
    2:
      id: 'opening'
      doc: 'Opening'
    3:
      id: 'normal_trading'
      doc: 'Normal Trading'
    4:
      id: 'forbidden'
      doc: 'Forbidden'
    5:
      id: 'trading_halted'
      doc: 'Trading Halted'
    6:
      id: 'reserved'
      doc: 'Reserved'
    7:
      id: 'suspended'
      doc: 'Suspended'
    8:
      id: 'surveillance_intervention'
      doc: 'Surveillance Intervention'
    9:
      id: 'closed'
      doc: 'Closed'
  market_level:
    0:
      id: 'public_customer_presence_at_level_1'
      doc: 'Public Customer Presence At Level 1'
    1:
      id: 'level_1'
      doc: 'Level 1'
    2:
      id: 'level_2'
      doc: 'Level 2'
    3:
      id: 'level_3'
      doc: 'Level 3'
    4:
      id: 'level_4'
      doc: 'Level 4'
    5:
      id: 'level_5'
      doc: 'Level 5'
    6:
      id: 'implied_or_legging'
      doc: 'Implied Or Legging'
  side:
    0:
      id: 'buy'
      doc: 'Buy'
    1:
      id: 'sell'
      doc: 'Sell'
  trade_indicator_opra_code:
    0x49:
      id: 'auto_field'
      doc: 'Auto'
    0x41:
      id: 'canc'
      doc: 'Canc'
    0x42:
      id: 'oseq'
      doc: 'Oseq'
    0x53:
      id: 'isoi'
      doc: 'Isoi'
    0x61:
      id: 'slan'
      doc: 'Slan'
    0x63:
      id: 'slcn'
      doc: 'Slcn'
    0x65:
      id: 'slft'
      doc: 'Slft'
    0x66:
      id: 'mlet'
      doc: 'Mlet'
    0x67:
      id: 'mlat'
      doc: 'Mlat'
    0x68:
      id: 'mlct'
      doc: 'Mlct'
    0x69:
      id: 'mlft'
      doc: 'Mlft'
    0x6a:
      id: 'mesl'
      doc: 'Mesl'
    0x6c:
      id: 'masl'
      doc: 'Masl'
    0x6d:
      id: 'mfsl'
      doc: 'Mfsl'
  customer_indicator:
    0:
      id: 'not_a_public_customer'
      doc: 'Not A Public Customer'
    1:
      id: 'public_customer'
      doc: 'Public Customer'
  type_field:
    0:
      id: 'price_improvement_process'
      doc: 'Price Improvement Process'
    1:
      id: 'facilitation_crossing_mechanism'
      doc: 'Facilitation Crossing Mechanism'
    2:
      id: 'solicitation_crossing_mechanism'
      doc: 'Solicitation Crossing Mechanism'
    3:
      id: 'exposition'
      doc: 'Exposition'
  auction_status:
    0: 'start'
    1: 'end'
  opening_type:
    0:
      id: 'auto_field'
      doc: 'Auto'
    1:
      id: 'scheduled'
      doc: 'Scheduled'
  current_trading_session:
    0:
      id: 'no_trading'
      doc: 'No Trading'
    1:
      id: 'regular_trading'
      doc: 'Regular Trading'
  quoting_width_type:
    0:
      id: 'standard_quoting_obligations'
      doc: 'Standard Quoting Obligations'
    1:
      id: 'special_quoting_relief_applied'
      doc: 'Special Quoting Relief Applied'

