# ---------------------------------------------------------------------
# Kaitai struct definition for: Nasdaq NomOptions DepthOfMarket Itch v2.1
#
# Protocol:
#   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
#   Protocol: Depth Of Market
#   Encoding: Itch
#   Version: 2.1
#   Date: 02/25/2026
#   Specification: 0340-26_Options_Depth_of_Market_Feed_2.1.pdf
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
  id: nasdaq_nomoptions_depthofmarket_itch_v2_1_server
  title: Nasdaq NomOptions DepthOfMarket Itch v2.1
  license: MIT-0
  endian: be

doc: 'National Association of Securities Dealers Automated Quotations (Nasdaq) Nasdaq Options Market Depth Of Market Itch v2.1'
doc-ref: https://data.nasdaq.com/market-data-specifications

seq:
  - id: server_soup_bin_tcp_packet
    type: server_soup_bin_tcp_packet_struct
    repeat: eos
    doc: 'Soup Bin Tcp Packet sent by the server'

types:
  server_soup_bin_tcp_packet_struct:
    seq:
      - id: server_packet_header
        type: server_packet_header
        doc: 'Packet header of a packet sent by the server'
      - id: server_payload
        size: server_packet_header.packet_length + 2 - 3
        type:
          switch-on: server_packet_header.server_packet_type
          cases:
            'server_packet_type::debug_packet': debug_packet
            'server_packet_type::login_accepted_packet': login_accepted_packet
            'server_packet_type::login_rejected_packet': login_rejected_packet
            'server_packet_type::sequenced_data_packet': sequenced_data_packet
  server_packet_header:
    seq:
      - id: packet_length
        type: u2
        doc: 'Length of data message not including this field'
      - id: server_packet_type
        type: u1
        enum: server_packet_type
        doc: 'Code identifying this packet type sent by the server'
  debug_packet:
    seq:
      - id: debug_text
        type: str
        size: _parent.server_packet_header.packet_length - 1
        encoding: ASCII
        doc: 'Free form human readable text'
  login_accepted_packet:
    seq:
      - id: accepted_session
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The session ID of the session that is now logged into. Left padded with spaces'
      - id: accepted_sequence_number
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces'
  login_rejected_packet:
    seq:
      - id: reject_reason_code
        type: u1
        enum: reject_reason_code
        doc: 'Login Reject Codes'
  sequenced_data_packet:
    seq:
      - id: sequenced_message_type
        type: u1
        enum: sequenced_message_type
        doc: 'Value identifying sequenced message type'
      - id: sequenced_message
        size: _parent.server_packet_header.packet_length - 2
        type:
          switch-on: sequenced_message_type
          cases:
            'sequenced_message_type::system_event_message': system_event_message
            'sequenced_message_type::derivative_directory_message': derivative_directory_message
            'sequenced_message_type::trading_action_message': trading_action_message
            'sequenced_message_type::add_order_short_form_message': add_order_short_form_message
            'sequenced_message_type::add_order_long_form_message': add_order_long_form_message
            'sequenced_message_type::add_quote_short_form_message': add_quote_short_form_message
            'sequenced_message_type::add_quote_long_form_message': add_quote_long_form_message
            'sequenced_message_type::single_side_executed_message': single_side_executed_message
            'sequenced_message_type::single_side_executed_with_price_message': single_side_executed_with_price_message
            'sequenced_message_type::order_cancel_message': order_cancel_message
            'sequenced_message_type::single_side_replace_short_form_message': single_side_replace_short_form_message
            'sequenced_message_type::single_side_replace_long_form_message': single_side_replace_long_form_message
            'sequenced_message_type::single_side_delete_message': single_side_delete_message
            'sequenced_message_type::single_side_update_message': single_side_update_message
            'sequenced_message_type::quote_replace_short_form_message': quote_replace_short_form_message
            'sequenced_message_type::quote_replace_long_form_message': quote_replace_long_form_message
            'sequenced_message_type::quote_delete_message': quote_delete_message
            'sequenced_message_type::trade_message': trade_message
            'sequenced_message_type::net_order_imbalance_message': net_order_imbalance_message
            'sequenced_message_type::end_of_replay_sequence_message': end_of_replay_sequence_message
  system_event_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: event_code
        type: u1
        enum: event_code
        doc: 'Refer to System Event Codes below'
  derivative_directory_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: security_symbol
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Denotes the option root symbol (security symbol)'
      - id: expiration_year
        type: u1
        doc: 'Last two digits of the year of the option expiration'
      - id: expiration_month
        type: u1
        doc: 'Expiration Month of the option (1-12)'
      - id: expiration_day
        type: u1
        doc: 'Day of the Month of expiration (1-31)'
      - id: explicit_strike_price
        type: decimal_s4_4
        doc: 'Explicit strike price. Refer to Data Types for field processing notes. Implied decimal with scale 1e-4'
      - id: option_type
        type: u1
        enum: option_type
        doc: 'Option Type'
      - id: underlying_symbol
        type: str
        size: 13
        encoding: ASCII
        pad-right: 0x20
        doc: 'Denotes the unique symbol assigned to the underlying security within the Exchange System'
      - id: closing_type
        type: u1
        enum: closing_type
        doc: 'Closing Type'
      - id: tradable
        type: u1
        enum: tradable
        doc: 'Tradable'
      - id: mpv
        type: u1
        enum: mpv
        doc: 'Minimum Price Variation'
      - id: reserved_16
        size: 16
        doc: 'Reserved for future use'
  trading_action_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: current_trading_state
        type: u1
        enum: current_trading_state
        doc: 'Current Trading State'
  add_order_short_form_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: order_capacity
        type: u1
        enum: order_capacity
        doc: 'Order Capacity'
      - id: price_short
        type: decimal_u2_2
        doc: 'The display price of the new order being added to the book. Implied decimal with scale 1e-2'
      - id: volume_short
        type: u2
        doc: 'The total quantity of the new order being added to the book'
      - id: reserved_4
        size: 4
        doc: 'Reserved for future use'
  add_order_long_form_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: order_capacity
        type: u1
        enum: order_capacity
        doc: 'Order Capacity'
      - id: price_long
        type: decimal_s4_4
        doc: 'The display price of the new order being added to the book. Implied decimal with scale 1e-4'
      - id: volume_long
        type: u4
        doc: 'The total quantity of the new order being added to the book'
      - id: reserved_4
        size: 4
        doc: 'Reserved for future use'
  add_quote_short_form_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: bid_reference_number
        type: u8
        doc: 'The bid reference number associated with the new quote'
      - id: ask_reference_number
        type: u8
        doc: 'The ask reference number associated with the new quote'
      - id: bid_price_short
        type: decimal_u2_2
        doc: 'The display bid price of the new quote. Implied decimal with scale 1e-2'
      - id: bid_size_short
        type: u2
        doc: 'The bid quantity of the new quote'
      - id: ask_price_short
        type: decimal_u2_2
        doc: 'The display ask price of the new quote. Implied decimal with scale 1e-2'
      - id: ask_size_short
        type: u2
        doc: 'The ask quantity of the new quote'
  add_quote_long_form_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: bid_reference_number
        type: u8
        doc: 'The bid reference number associated with the new quote'
      - id: ask_reference_number
        type: u8
        doc: 'The ask reference number associated with the new quote'
      - id: bid_price_long
        type: decimal_s4_4
        doc: 'The display bid price of the new quote. Implied decimal with scale 1e-4'
      - id: bid_size_long
        type: u4
        doc: 'The bid quantity of the new quote'
      - id: ask_price_long
        type: decimal_s4_4
        doc: 'The display ask price of the new quote. Implied decimal with scale 1e-4'
      - id: ask_size_long
        type: u4
        doc: 'The ask quantity of the new quote'
  single_side_executed_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: strategy_id
        type: u4_nullable
        doc: 'Complex Strategy ID in case of a leg execution. Not supported on ISE or MRX Options at this time. Not relevant for GEMX, always set to ''0''. Nullable, Not Supported = 0'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order'
      - id: executed_volume
        type: u4
        doc: 'The total quantity executed'
      - id: trade_condition
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Trade Condition as defined in the OPRA specification'
      - id: auction_id
        type: u4
        doc: 'Uniquely identifies the Auction for the trading day'
      - id: cross_number
        type: u4
        doc: 'Trade Group Id. Ties together all trades of a given atomic transaction in the matching engine'
      - id: match_number
        type: u4
        doc: 'Execution Id. Identifies the component of an execution. Unique for a given day'
  single_side_executed_with_price_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: strategy_id
        type: u4_nullable
        doc: 'Complex Strategy ID in case of a leg execution. Not supported on ISE or MRX Options at this time. Not relevant for GEMX, always set to ''0''. Nullable, Not Supported = 0'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order'
      - id: cross_number
        type: u4
        doc: 'Trade Group Id. Ties together all trades of a given atomic transaction in the matching engine'
      - id: match_number
        type: u4
        doc: 'Execution Id. Identifies the component of an execution. Unique for a given day'
      - id: printable
        type: u1
        enum: printable
        doc: 'Printable'
      - id: price_long
        type: decimal_s4_4
        doc: 'The display price of the new order being added to the book. Implied decimal with scale 1e-4'
      - id: volume_long
        type: u4
        doc: 'The total quantity of the new order being added to the book'
      - id: trade_condition
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Trade Condition as defined in the OPRA specification'
      - id: auction_id
        type: u4
        doc: 'Uniquely identifies the Auction for the trading day'
  order_cancel_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order'
      - id: cancelled_volume
        type: u4
        doc: 'Volume to be removed from the display size of the order as the result of a cancellation'
  single_side_replace_short_form_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order'
      - id: new_reference_number
        type: u8
        doc: 'The new reference number associated with the new order'
      - id: price_short
        type: decimal_u2_2
        doc: 'The display price of the new order being added to the book. Implied decimal with scale 1e-2'
      - id: volume_short
        type: u2
        doc: 'The total quantity of the new order being added to the book'
  single_side_replace_long_form_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order'
      - id: new_reference_number
        type: u8
        doc: 'The new reference number associated with the new order'
      - id: price_long
        type: decimal_s4_4
        doc: 'The display price of the new order being added to the book. Implied decimal with scale 1e-4'
      - id: volume_long
        type: u4
        doc: 'The total quantity of the new order being added to the book'
  single_side_delete_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order'
  single_side_update_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order'
      - id: change_reason
        type: u1
        enum: change_reason
        doc: 'Change Reason'
      - id: price_long
        type: decimal_s4_4
        doc: 'The display price of the new order being added to the book. Implied decimal with scale 1e-4'
      - id: volume_long
        type: u4
        doc: 'The total quantity of the new order being added to the book'
  quote_replace_short_form_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: original_bid_reference_number
        type: u8
        doc: 'The original bid reference number associated with the order being replaced'
      - id: bid_reference_number
        type: u8
        doc: 'The bid reference number associated with the new quote'
      - id: original_ask_reference_number
        type: u8
        doc: 'The original ask reference number that is replaced'
      - id: ask_reference_number
        type: u8
        doc: 'The ask reference number associated with the new quote'
      - id: bid_price_short
        type: decimal_u2_2
        doc: 'The display bid price of the new quote. Implied decimal with scale 1e-2'
      - id: bid_size_short
        type: u2
        doc: 'The bid quantity of the new quote'
      - id: ask_price_short
        type: decimal_u2_2
        doc: 'The display ask price of the new quote. Implied decimal with scale 1e-2'
      - id: ask_size_short
        type: u2
        doc: 'The ask quantity of the new quote'
  quote_replace_long_form_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: original_bid_reference_number
        type: u8
        doc: 'The original bid reference number associated with the order being replaced'
      - id: bid_reference_number
        type: u8
        doc: 'The bid reference number associated with the new quote'
      - id: original_ask_reference_number
        type: u8
        doc: 'The original ask reference number that is replaced'
      - id: ask_reference_number
        type: u8
        doc: 'The ask reference number associated with the new quote'
      - id: bid_price_long
        type: decimal_s4_4
        doc: 'The display bid price of the new quote. Implied decimal with scale 1e-4'
      - id: bid_size_long
        type: u4
        doc: 'The bid quantity of the new quote'
      - id: ask_price_long
        type: decimal_s4_4
        doc: 'The display ask price of the new quote. Implied decimal with scale 1e-4'
      - id: ask_size_long
        type: u4
        doc: 'The ask quantity of the new quote'
  quote_delete_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: bid_reference_number
        type: u8
        doc: 'The bid reference number associated with the new quote'
      - id: ask_reference_number
        type: u8
        doc: 'The ask reference number associated with the new quote'
  trade_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: cross_number
        type: u4
        doc: 'Trade Group Id. Ties together all trades of a given atomic transaction in the matching engine'
      - id: match_number
        type: u4
        doc: 'Execution Id. Identifies the component of an execution. Unique for a given day'
      - id: strategy_id
        type: u4_nullable
        doc: 'Complex Strategy ID in case of a leg execution. Not supported on ISE or MRX Options at this time. Not relevant for GEMX, always set to ''0''. Nullable, Not Supported = 0'
      - id: cross_type
        type: u1
        enum: cross_type
        doc: 'Cross Type'
      - id: price_long
        type: decimal_s4_4
        doc: 'The display price of the new order being added to the book. Implied decimal with scale 1e-4'
      - id: volume_long
        type: u4
        doc: 'The total quantity of the new order being added to the book'
      - id: trade_condition
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Trade Condition as defined in the OPRA specification'
      - id: auction_id
        type: u4
        doc: 'Uniquely identifies the Auction for the trading day'
      - id: printable
        type: u1
        enum: printable
        doc: 'Printable'
      - id: trade_type
        type: u1
        enum: trade_type
        doc: 'Trade Type'
      - id: reserved_16
        size: 16
        doc: 'Reserved for future use'
  net_order_imbalance_message:
    seq:
      - id: tracking_number
        type: u2
        doc: 'Internal system tracking number'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Nanoseconds since midnight. Nanoseconds since Midnight epoch'
      - id: instrument_id
        type: u4
        doc: 'Integer ID of the option, as defined in the Options Directory Message'
      - id: auction_id
        type: u4
        doc: 'Uniquely identifies the Auction for the trading day'
      - id: auction_type
        type: u1
        enum: auction_type
        doc: 'Auction Type'
      - id: paired_quantity
        type: u4
        doc: 'The total amount that are eligible to be matched at the Current Reference Price'
      - id: side_imbalance_direction
        type: u1
        enum: side_imbalance_direction
        doc: 'Indicates the market side of the imbalance in case of Opening or the direction of the auction in case of Auction'
      - id: price_imbalance_price
        type: decimal_s4_4
        doc: 'Price in fixed point format with 6 whole number places followed by 4 decimal digits. Implied decimal with scale 1e-4'
      - id: imbalance_volume
        type: u4
        doc: 'Imbalance volume for opening auction. Will be 0 for other auctions'
      - id: order_capacity
        type: u1
        enum: order_capacity
        doc: 'Order Capacity'
  end_of_replay_sequence_message:
    seq:
      - id: end_of_replay_sequence_number
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'Sequence number once the replay is complete'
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
  decimal_s4_4:
    seq:
      - id: mantissa
        type: s4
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
  u4_nullable:
    seq:
      - id: value
        type: u4
    instances:
      is_null:
        value: value == 0

enums:
  client_packet_type:
    0x2b:
      id: 'debug_packet'
      doc: 'SoupbinTcp Debug Packet'
    0x4c:
      id: 'login_request_packet'
      doc: 'SoupbinTcp Login Request Packet'
    0x55:
      id: 'unsequenced_data_packet'
      doc: 'Soupbin Tcp Unsequenced Data Packet'
    0x52:
      id: 'client_heartbeat_packet'
      doc: 'SoupbinTcp Client Heartbeat Packet'
    0x4f:
      id: 'logout_request_packet'
      doc: 'SoupbinTcp Logout Request Packet'
  server_packet_type:
    0x2b:
      id: 'debug_packet'
      doc: 'SoupbinTcp Debug Packet'
    0x41:
      id: 'login_accepted_packet'
      doc: 'SoupbinTcp Login Accepted Packet'
    0x4a:
      id: 'login_rejected_packet'
      doc: 'SoupbinTcp Login Rejected Packet'
    0x53:
      id: 'sequenced_data_packet'
      doc: 'Sequenced Data Packet'
    0x48:
      id: 'server_heartbeat_packet'
      doc: 'SoupbinTcp Server Heartbeat Packet'
    0x5a:
      id: 'end_of_session_packet'
      doc: 'SoupbinTcp Login End of Session Packet'
  reject_reason_code:
    0x41:
      id: 'not_authorized'
      doc: 'The Login Request Packet''s username and password combination was invalid'
    0x53:
      id: 'session_not_available'
      doc: 'The Login Request Packet''s requested session was invalid or not available'
  sequenced_message_type:
    0x53:
      id: 'system_event_message'
      doc: 'The system event message type is used to signal a market or data feed handler event.'
    0x6d:
      id: 'derivative_directory_message'
      doc: 'Derivative Directory Message for active options symbols.'
    0x48:
      id: 'trading_action_message'
      doc: 'The options system uses this administrative message to indicate the current trading status of an index or equity option within the options market.'
    0x72:
      id: 'add_order_short_form_message'
      doc: 'An Add Order Message indicates that a new order has been accepted and was added to the displayable book.'
    0x6f:
      id: 'add_order_long_form_message'
      doc: 'An Add Order Message indicates that a new order has been accepted and was added to the displayable book.'
    0x6a:
      id: 'add_quote_short_form_message'
      doc: 'An Add Quote Message indicates that a new quote has been accepted and was added to the displayable book.'
    0x4a:
      id: 'add_quote_long_form_message'
      doc: 'An Add Quote Message indicates that a new quote has been accepted and was added to the displayable book.'
    0x65:
      id: 'single_side_executed_message'
      doc: 'This message is sent whenever a Side order is executed in whole or in part.'
    0x63:
      id: 'single_side_executed_with_price_message'
      doc: 'This message is sent whenever an incoming Side order is executed against the book in whole or in part at a price different from the initial display price.'
    0x58:
      id: 'order_cancel_message'
      doc: 'This message is sent whenever an order on the book is modified as a result of a partial cancellation.'
    0x75:
      id: 'single_side_replace_short_form_message'
      doc: 'This message is sent whenever an order or one side of a quote on the book is replaced.'
    0x55:
      id: 'single_side_replace_long_form_message'
      doc: 'This message is sent whenever an order or one side of a quote on the book is replaced.'
    0x44:
      id: 'single_side_delete_message'
      doc: 'The message is sent when an order or a side of a quote is being cancelled. All remaining contracts are no longer accessible so the side should be removed from the book.'
    0x47:
      id: 'single_side_update_message'
      doc: 'This message is sent whenever an order or a side of a quote is being updated for price and (or) contracts.'
    0x6b:
      id: 'quote_replace_short_form_message'
      doc: 'This message is sent whenever a quote on the book is replaced.'
    0x4b:
      id: 'quote_replace_long_form_message'
      doc: 'This message is sent whenever a quote on the book is replaced.'
    0x59:
      id: 'quote_delete_message'
      doc: 'The message is sent when a single quote is being cancelled.'
    0x71:
      id: 'trade_message'
      doc: 'This Options Trade Message is designed to provide execution details for normal match events involving non-displayable order types.'
    0x4f:
      id: 'net_order_imbalance_message'
      doc: 'This message is used to announce opening and re-opening auctions only.'
    0x4d:
      id: 'end_of_replay_sequence_message'
      doc: 'The End of replay Sequence message reflects the sequence number at the time replay of existing messages is complete.'
  event_code:
    0x4f:
      id: 'start_of_messages'
      doc: 'Start of Messages'
    0x53:
      id: 'start_of_system_hours'
      doc: 'Start of System Hours'
    0x51:
      id: 'start_of_opening_process'
      doc: 'Start of Opening Process'
    0x4e:
      id: 'start_of_normal_hours_closing_process'
      doc: 'Start of Normal Hours Closing Process'
    0x4c:
      id: 'start_of_late_hours_closing_process'
      doc: 'Start of Late Hours Closing Process'
    0x45:
      id: 'end_of_system_hours'
      doc: 'End of System Hours'
    0x43:
      id: 'end_of_messages'
      doc: 'End of Messages'
    0x57:
      id: 'end_of_wco_early_closing'
      doc: 'End of WCO Early Closing'
  option_type:
    0x43:
      id: 'call'
      doc: 'Call'
    0x50:
      id: 'put'
      doc: 'Put'
    0x4e:
      id: 'not_applicable'
      doc: 'Not Applicable'
  closing_type:
    0x4e:
      id: 'normal_hours'
      doc: 'Normal Hours'
    0x4c:
      id: 'late_hours'
      doc: 'Late Hours'
    0x57:
      id: 'wco_early_closing'
      doc: 'WCO Early Closing'
  tradable:
    0x59:
      id: 'tradable'
      doc: 'Tradable'
    0x4e:
      id: 'not_tradable'
      doc: 'Not Tradable'
  mpv:
    0x45:
      id: 'penny_everywhere'
      doc: 'Penny Everywhere'
    0x53:
      id: 'scaled'
      doc: 'Scaled'
    0x50:
      id: 'penny_pilot'
      doc: 'Penny Pilot'
  current_trading_state:
    0x42:
      id: 'buy_side_suspended'
      doc: 'Buy Side Suspended'
    0x53:
      id: 'sell_side_suspended'
      doc: 'Sell-Side Suspended'
    0x48:
      id: 'halt_in_effect'
      doc: 'Halt in Effect'
    0x54:
      id: 'continuous_trading'
      doc: 'Continuous Trading'
    0x49:
      id: 'pre_open'
      doc: 'Pre-Open'
    0x4f:
      id: 'opening_auction'
      doc: 'Opening Auction'
    0x52:
      id: 're_opening'
      doc: 'Re-Opening'
    0x58:
      id: 'closed'
      doc: 'Closed'
  side:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'
    0x4d:
      id: 'buy_implied'
      doc: 'Buy Implied'
    0x4e:
      id: 'sell_implied'
      doc: 'Sell Implied'
  order_capacity:
    0x43:
      id: 'customer_order'
      doc: 'Customer Order'
    0x46:
      id: 'firm_order'
      doc: 'Firm Order'
    0x4d:
      id: 'market_maker_order'
      doc: 'Market Maker Order'
    0x42:
      id: 'broker_dealer_order'
      doc: 'Broker Dealer Order'
    0x50:
      id: 'professional_order'
      doc: 'Professional Order'
    0x4f:
      id: 'other_exchange_market_maker_order'
      doc: 'Other Exchange Market Maker Order'
    0x20:
      id: 'na'
      doc: 'N/A'
    0x30:
      id: 'anonymous_venue'
      doc: 'NOM and NTX Options are anonymous venues and field is set to "0"'
  printable:
    0x4e:
      id: 'non_printable'
      doc: 'Non-Printable'
    0x59:
      id: 'printable'
      doc: 'Printable'
  change_reason:
    0x55:
      id: 'user'
      doc: 'User'
    0x52:
      id: 'reprice'
      doc: 'Reprice'
    0x53:
      id: 'suspend'
      doc: 'Suspend'
  cross_type:
    0x42:
      id: 'block_auction'
      doc: 'Block Auction'
    0x4f:
      id: 'opening_auction'
      doc: 'Opening Auction'
    0x52:
      id: 're_opening_auction'
      doc: 'Re-Opening Auction'
    0x50:
      id: 'price_improvement_auction'
      doc: 'Price Improvement Auction'
    0x43:
      id: 'facilitation'
      doc: 'Facilitation'
    0x53:
      id: 'solicitation'
      doc: 'Solicitation'
    0x58:
      id: 'flex_auction'
      doc: 'Flex Auction'
    0x4e:
      id: 'none'
      doc: 'None'
    0x45:
      id: 'complex_exposure_auction'
      doc: 'Complex Exposure Auction'
  trade_type:
    0x45:
      id: 'electronic_trade'
      doc: 'Electronic Trade'
  auction_type:
    0x4f:
      id: 'opening'
      doc: 'Opening'
    0x52:
      id: 'reopening'
      doc: 'Reopening'
  side_imbalance_direction:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'
  message_type:
    0x53:
      id: 'system_event_message'
      doc: 'The system event message type is used to signal a market or data feed handler event.'
    0x6d:
      id: 'derivative_directory_message'
      doc: 'Derivative Directory Message for active options symbols.'
    0x48:
      id: 'trading_action_message'
      doc: 'The options system uses this administrative message to indicate the current trading status of an index or equity option within the options market.'
    0x72:
      id: 'add_order_short_form_message'
      doc: 'An Add Order Message indicates that a new order has been accepted and was added to the displayable book.'
    0x6f:
      id: 'add_order_long_form_message'
      doc: 'An Add Order Message indicates that a new order has been accepted and was added to the displayable book.'
    0x6a:
      id: 'add_quote_short_form_message'
      doc: 'An Add Quote Message indicates that a new quote has been accepted and was added to the displayable book.'
    0x4a:
      id: 'add_quote_long_form_message'
      doc: 'An Add Quote Message indicates that a new quote has been accepted and was added to the displayable book.'
    0x65:
      id: 'single_side_executed_message'
      doc: 'This message is sent whenever a Side order is executed in whole or in part.'
    0x63:
      id: 'single_side_executed_with_price_message'
      doc: 'This message is sent whenever an incoming Side order is executed against the book in whole or in part at a price different from the initial display price.'
    0x58:
      id: 'order_cancel_message'
      doc: 'This message is sent whenever an order on the book is modified as a result of a partial cancellation.'
    0x75:
      id: 'single_side_replace_short_form_message'
      doc: 'This message is sent whenever an order or one side of a quote on the book is replaced.'
    0x55:
      id: 'single_side_replace_long_form_message'
      doc: 'This message is sent whenever an order or one side of a quote on the book is replaced.'
    0x44:
      id: 'single_side_delete_message'
      doc: 'The message is sent when an order or a side of a quote is being cancelled. All remaining contracts are no longer accessible so the side should be removed from the book.'
    0x47:
      id: 'single_side_update_message'
      doc: 'This message is sent whenever an order or a side of a quote is being updated for price and (or) contracts.'
    0x6b:
      id: 'quote_replace_short_form_message'
      doc: 'This message is sent whenever a quote on the book is replaced.'
    0x4b:
      id: 'quote_replace_long_form_message'
      doc: 'This message is sent whenever a quote on the book is replaced.'
    0x59:
      id: 'quote_delete_message'
      doc: 'The message is sent when a single quote is being cancelled.'
    0x71:
      id: 'trade_message'
      doc: 'This Options Trade Message is designed to provide execution details for normal match events involving non-displayable order types.'
    0x4f:
      id: 'net_order_imbalance_message'
      doc: 'This message is used to announce opening and re-opening auctions only.'

