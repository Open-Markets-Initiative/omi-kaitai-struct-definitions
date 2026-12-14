# ---------------------------------------------------------------------
# Kaitai struct definition for: Asx AsxSecurities Trade Ouch v2.0
#
# Protocol:
#   Organization: Australian Securities Exchange
#   Protocol: Asx Trade
#   Encoding: Ouch
#   Version: 2.0
#   Date: 04/01/2015
#   Specification: asx_036435.pdf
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
  id: asx_asxsecurities_trade_ouch_v2_0_server
  title: Asx AsxSecurities Trade Ouch v2.0
  license: MIT-0
  endian: be

doc: 'Australian Securities Exchange Asx Securities Asx Trade Ouch v2.0'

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
            'sequenced_message_type::order_accepted_message': order_accepted_message
            'sequenced_message_type::order_rejected_message': order_rejected_message
            'sequenced_message_type::order_replaced_message': order_replaced_message
            'sequenced_message_type::order_cancelled_message': order_cancelled_message
            'sequenced_message_type::order_executed_message': order_executed_message
  order_accepted_message:
    seq:
      - id: timestamp_nanoseconds
        type: nanosecond_timestamp
        doc: 'UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC). Nanoseconds since Unix epoch'
      - id: order_token
        type: str_iso_8859_1_14_nullable
        doc: 'Client-generated order identifier'
      - id: order_book_id
        type: u4
        doc: 'Order book identifier (i.e. the instrument identifier)'
      - id: side
        type: u1
        enum: side
        doc: 'The type of order being entered'
      - id: order_id
        type: u8
        doc: 'The order identifier assigned to the order by ASX Trade'
      - id: quantity
        type: u8
        doc: 'Order quantity'
      - id: price
        type: decimal_s4_2
        doc: 'Price of the order (signed integer). Implied decimal with scale 1e-2'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'The time validity of the order'
      - id: open_close
        type: u1
        doc: 'Not used by ASX. Set to zero'
      - id: client_account
        type: str
        size: 10
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Client – a free text field typically used by the customer to indicate the ultimate client making the order'
      - id: order_state
        type: u1
        enum: order_state
        doc: 'Current state of the order'
      - id: customer_info
        type: str
        size: 15
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Customer information – a free text field typically used by the customer to indicate the own order identifier'
      - id: exchange_info
        type: str
        size: 32
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'A free text field used at the customer''s discretion'
      - id: clearing_participant
        type: str
        size: 1
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Clearing participant identifier'
      - id: crossing_key
        type: u4
        doc: 'Crossing key for Unintentional Crossing Prevention. When two orders from the same customer with the same crossing key trade out, the resulting trade is treated like a booked transaction and not published to the market as a trade. 0 (zero) means no Unintentional Crossing Prevention for this order'
      - id: capacity_of_participant
        type: u1
        enum: capacity_of_participant
        doc: 'Capacity of the participant'
      - id: directed_wholesale
        type: u1
        enum: directed_wholesale
        doc: 'Directed wholesale indicator for agency orders and transactions'
      - id: execution_venue
        type: str_iso_8859_1_4_nullable
        doc: 'Execution venue'
      - id: intermediary_id
        type: str
        size: 10
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Intermediary identifier for agency orders and transactions'
      - id: order_origin
        type: str
        size: 20
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Origin or order information for agency orders and transactions'
      - id: filler
        type: str
        size: 8
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Ignore, not currently used'
      - id: ouch_order_type
        type: u1
        enum: ouch_order_type
        doc: 'OUCH order type'
      - id: short_sell_quantity
        type: u8
        doc: 'For short sell orders, the portion of the quantity that is short'
      - id: minimum_acceptable_quantity
        type: u8
        doc: 'MAQ of Centre Point Block order, Any Price Block order or Limit Sweep order when executing in Centre Point. Specifies the minimum quantity that must be traded in each execution cycle'
  order_rejected_message:
    seq:
      - id: timestamp_nanoseconds
        type: nanosecond_timestamp
        doc: 'UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC). Nanoseconds since Unix epoch'
      - id: order_token
        type: str_iso_8859_1_14_nullable
        doc: 'Client-generated order identifier'
      - id: reject_code
        type: u4
        doc: 'ASX Trade error code'
  order_replaced_message:
    seq:
      - id: timestamp_nanoseconds
        type: nanosecond_timestamp
        doc: 'UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC). Nanoseconds since Unix epoch'
      - id: replacement_order_token
        type: str
        size: 14
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'The original order token used when the order was entered, or the replacement order token from any prior amendments'
      - id: previous_order_token
        type: str
        size: 14
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'The original order token used when the order was entered, not from any prior amendments'
      - id: order_book_id
        type: u4
        doc: 'Order book identifier (i.e. the instrument identifier)'
      - id: side
        type: u1
        enum: side
        doc: 'The type of order being entered'
      - id: order_id
        type: u8
        doc: 'The order identifier assigned to the order by ASX Trade'
      - id: quantity
        type: u8
        doc: 'Order quantity'
      - id: price
        type: decimal_s4_2
        doc: 'Price of the order (signed integer). Implied decimal with scale 1e-2'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'The time validity of the order'
      - id: open_close
        type: u1
        doc: 'Not used by ASX. Set to zero'
      - id: client_account
        type: str
        size: 10
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Client – a free text field typically used by the customer to indicate the ultimate client making the order'
      - id: order_state
        type: u1
        enum: order_state
        doc: 'Current state of the order'
      - id: customer_info
        type: str
        size: 15
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Customer information – a free text field typically used by the customer to indicate the own order identifier'
      - id: exchange_info
        type: str
        size: 32
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'A free text field used at the customer''s discretion'
      - id: clearing_participant
        type: str
        size: 1
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Clearing participant identifier'
      - id: crossing_key
        type: u4
        doc: 'Crossing key for Unintentional Crossing Prevention. When two orders from the same customer with the same crossing key trade out, the resulting trade is treated like a booked transaction and not published to the market as a trade. 0 (zero) means no Unintentional Crossing Prevention for this order'
      - id: capacity_of_participant
        type: u1
        enum: capacity_of_participant
        doc: 'Capacity of the participant'
      - id: directed_wholesale
        type: u1
        enum: directed_wholesale
        doc: 'Directed wholesale indicator for agency orders and transactions'
      - id: execution_venue
        type: str_iso_8859_1_4_nullable
        doc: 'Execution venue'
      - id: intermediary_id
        type: str
        size: 10
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Intermediary identifier for agency orders and transactions'
      - id: order_origin
        type: str
        size: 20
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Origin or order information for agency orders and transactions'
      - id: filler
        type: str
        size: 8
        encoding: ISO-8859-1
        pad-right: 0x20
        doc: 'Ignore, not currently used'
      - id: ouch_order_type
        type: u1
        enum: ouch_order_type
        doc: 'OUCH order type'
      - id: short_sell_quantity
        type: u8
        doc: 'For short sell orders, the portion of the quantity that is short'
      - id: minimum_acceptable_quantity
        type: u8
        doc: 'MAQ of Centre Point Block order, Any Price Block order or Limit Sweep order when executing in Centre Point. Specifies the minimum quantity that must be traded in each execution cycle'
  order_cancelled_message:
    seq:
      - id: timestamp_nanoseconds
        type: nanosecond_timestamp
        doc: 'UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC). Nanoseconds since Unix epoch'
      - id: order_token
        type: str_iso_8859_1_14_nullable
        doc: 'Client-generated order identifier'
      - id: order_book_id
        type: u4
        doc: 'Order book identifier (i.e. the instrument identifier)'
      - id: side
        type: u1
        enum: side
        doc: 'The type of order being entered'
      - id: order_id
        type: u8
        doc: 'The order identifier assigned to the order by ASX Trade'
      - id: reason
        type: u1
        enum: reason
        doc: 'The reason for the cancellation'
  order_executed_message:
    seq:
      - id: timestamp_nanoseconds
        type: nanosecond_timestamp
        doc: 'UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC). Nanoseconds since Unix epoch'
      - id: order_token
        type: str_iso_8859_1_14_nullable
        doc: 'Client-generated order identifier'
      - id: order_book_id
        type: u4
        doc: 'Order book identifier (i.e. the instrument identifier)'
      - id: traded_quantity
        type: u8
        doc: 'Quantity that traded'
      - id: trade_price
        type: decimal_s4_2
        doc: 'Price that the order traded at (signed integer). Note: Number of decimals is specified in the ITCH Order Book Directory message: ASX Trade ITCH and Glimpse Specification. The number of decimal places for prices in ASX Trade OUCH is universally set to two decimal places, regardless of the configured number of decimal places for the instrument in ASX Trade. Implied decimal with scale 1e-2'
      - id: match_id
        size: 12
        doc: 'Assigned by ASX Trade to each match executed'
      - id: deal_source
        type: u2
        enum: deal_source
        doc: 'The deal source is a numeric code that gives information about how the execution took place. The code matches the deal_source_c variable disseminated in the ASX Trade Open Interface. Applicable values for OUCH: 1 = Single series to single series auto-matched during continuous trading. 20 = Single series to single series auto-matched during an auction. 36 = Tailor made combination match. 43 = Combination order matched against outright legs. 44 = Booked transaction resulting from Unintentional Crossing Prevention. 45 = Booked transaction resulting from Unintentional Crossing Prevention during an auction. 46 = Centre Point Preference Matched trade. 47 = Centre Point trade. 48 = Centre Point booked transaction resulting from Unintentional Crossing Prevention. 49 = Reserved for future use. 50 = Block Trade. 51 = Preference Block Trade. 52 = Reserved for future use)'
      - id: match_attributes
        type: match_attributes
        doc: 'Match attributes of the executed order'
  match_attributes:
    seq:
      - id: reserved
        type: b5
        doc: 'Reserved'
      - id: crossing_dealing_capacity
        type: b2
        doc: 'Crossing Dealing Capacity'
      - id: passive_aggressive_indicator
        type: b1
        doc: 'Last Traded Price'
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
  str_iso_8859_1_14_nullable:
    seq:
      - id: value
        size: 14
    instances:
      text:
        value: value.to_s("ISO-8859-1")
      is_null:
        value: value[0] == 32
  decimal_s4_2:
    seq:
      - id: mantissa
        type: s4
    instances:
      real:
        value: mantissa / 100.0
  str_iso_8859_1_4_nullable:
    seq:
      - id: value
        size: 4
    instances:
      text:
        value: value.to_s("ISO-8859-1")
      is_null:
        value: value[0] == 32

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
  unsequenced_message_type:
    0x4f:
      id: 'enter_order_message'
      doc: 'The Enter Order message is used to enter a new order into the market. The response to a successful Enter Order message is an Order Accepted message. If the order is rejected, the Order Rejected message will be returned.'
    0x55:
      id: 'replace_order_message'
      doc: 'The Replace Order message is used to amend an existing order that was entered with ASX Trade OUCH. The response to a successful Replace Order message is an Order Replaced message. If the amendment is rejected, the Order Rejected message will be returned.'
    0x58:
      id: 'cancel_order_message'
      doc: 'The Cancel Order message is used to cancel an existing order that was entered with ASX Trade OUCH, using the order token to identify the order being cancelled. The response to a successful Cancel Order message is an Order Cancelled message. If the cancellation is rejected, the Order Rejected message will be returned.'
    0x59:
      id: 'cancel_by_order_id_message'
      doc: 'The Cancel By Order ID message is used to cancel an existing own customer order that was entered with ASX Trade OUCH or another protocol (for example the OMNet API), using the order ID to identify the order being cancelled. The response to a successful Cancel By Order ID message is an Order Cancelled message. If the cancellation is rejected, the Order Rejected message will be returned.'
  side:
    0x42:
      id: 'buy_order'
      doc: 'Buy order'
    0x53:
      id: 'sell_order'
      doc: 'Sell order'
    0x54:
      id: 'short_sell_order'
      doc: 'Short Sell order'
    0x43:
      id: 'buy_order_in_a_combination'
      doc: 'Buy order in a Combination where the sell leg(s) are short sell(s).'
  time_in_force:
    0:
      id: 'day'
      doc: 'Day'
    3:
      id: 'fill_and_kill'
      doc: 'Fill and Kill'
    4:
      id: 'fill_or_kill'
      doc: 'Fill or Kill'
  capacity_of_participant:
    0x41:
      id: 'agency'
      doc: 'Agency'
    0x50:
      id: 'principal'
      doc: 'Principal'
    0x4d:
      id: 'mixed_agency_and_principal'
      doc: 'Mixed Agency and Principal'
  directed_wholesale:
    0x59:
      id: 'true_field'
      doc: 'True'
    0x4e:
      id: 'false_default'
      doc: 'False (default)'
  ouch_order_type:
    0x59:
      id: 'limit_order'
      doc: 'Limit order'
    0x4e:
      id: 'centre_point_order_mid_point_only'
      doc: 'Centre Point order (mid-point only)'
    0x44:
      id: 'centre_point_order_dark_limit_order'
      doc: 'Centre Point order (dark limit order)'
    0x53:
      id: 'sweep_order'
      doc: 'Sweep order (can be dual-posted if entered price is at half-tick)'
    0x50:
      id: 'dual_posted_sweep_order'
      doc: 'Dual-posted Sweep order (mid-tick flag enabled)'
    0x42:
      id: 'centre_point_block_order_with_single_fill_maq'
      doc: 'Centre Point Block order (mid-point only) with single fill MAQ'
    0x46:
      id: 'centre_point_order_with_single_fill_maq'
      doc: 'Centre Point order (dark limit order) with single fill MAQ'
    0x54:
      id: 'limit_sweep_order_with_single_fill_maq'
      doc: 'Limit Sweep order (can be dual-posted if entered price is at half-tick) with single fill MAQ'
    0x43:
      id: 'any_price_block_order'
      doc: 'Any Price Block order'
    0x45:
      id: 'any_price_block_order_with_single_fill_maq'
      doc: 'Any Price Block order with single fill MAQ.'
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
    0x41:
      id: 'order_accepted_message'
      doc: 'The Order Accepted message acknowledges the receipt and acceptance of a valid Enter Order message. The data fields from the Enter Order message are echoed back in the Order Accepted message, but some of the accepted values may differ from the entered values for some fields, depending on the state of the order. If the order for example traded immediately at entry, the Order Accepted message will show the state of the order after the trade.'
    0x4a:
      id: 'order_rejected_message'
      doc: 'This message is returned when an Enter Order, Replace Order, Cancel Order or Cancel By Order ID message is rejected'
    0x55:
      id: 'order_replaced_message'
      doc: 'The Order Replaced message acknowledges the receipt and acceptance of a valid Replace Order message.'
    0x43:
      id: 'order_cancelled_message'
      doc: 'The Order Cancelled message informs the ASX Trade OUCH user that an order has been cancelled. This could be to acknowledge a Cancel Order or Cancel By Order Id message, or it could be as a result of system cancellation of an order.'
    0x45:
      id: 'order_executed_message'
      doc: 'The Order Executed message is returned when an order partially or fully trades.'
  order_state:
    1:
      id: 'on_book'
      doc: 'On book'
    2:
      id: 'not_on_book'
      doc: 'Not on book'
    99:
      id: 'ouch_ownership_lost'
      doc: 'OUCH ownership lost'
  reason:
    1:
      id: 'cancelled_by_user'
      doc: 'Cancelled by user'
    4:
      id: 'order_inactivated_due_to_connection_loss'
      doc: 'Order inactivated due to connection loss'
    9:
      id: 'fill_and_kill_order_that_was_deleted_in_an_auction'
      doc: 'Fill and Kill order that was deleted in an auction'
    10:
      id: 'order_deleted_by_asx_on_behalf_of_the_customer'
      doc: 'Order deleted by ASX on behalf of the customer'
    20:
      id: 'deleted_by_system_due_to_instrument_session_change'
      doc: 'Deleted by system due to instrument session change'
    21:
      id: 'inactivated_by_system_due_to_instrument_session_change'
      doc: 'Inactivated by system due to instrument session change'
    24:
      id: 'inactivated_day_order'
      doc: 'Inactivated Day order'
  deal_source:
    1:
      id: 'continuous_auto_match'
      doc: 'Single series to single series auto-matched during continuous trading'
    20:
      id: 'auction_auto_match'
      doc: 'Single series to single series auto-matched during an auction'
    36:
      id: 'tailor_made_combination_match'
      doc: 'Tailor made combination match'
    43:
      id: 'combination_order_matched_against_outright_legs'
      doc: 'Combination order matched against outright legs'
    44:
      id: 'booked_ucp_transaction'
      doc: 'Booked transaction resulting from Unintentional Crossing Prevention'
    45:
      id: 'booked_ucp_auction_transaction'
      doc: 'Booked transaction resulting from Unintentional Crossing Prevention during an auction'
    46:
      id: 'centre_point_preference_matched_trade'
      doc: 'Centre Point Preference Matched trade'
    47:
      id: 'centre_point_trade'
      doc: 'Centre Point trade'
    48:
      id: 'centre_point_booked_ucp'
      doc: 'Centre Point booked transaction resulting from Unintentional Crossing Prevention'
    49:
      id: 'reserved_49'
      doc: 'Reserved for future use'
    50:
      id: 'block_trade'
      doc: 'Block Trade'
    51:
      id: 'preference_block_trade'
      doc: 'Preference Block Trade'
    52:
      id: 'reserved_52'
      doc: 'Reserved for future use'

