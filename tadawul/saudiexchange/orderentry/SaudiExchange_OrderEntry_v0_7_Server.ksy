# ---------------------------------------------------------------------
# Kaitai struct definition for: Tadawul SaudiExchange OrderEntry Ouch v0.7
#
# Protocol:
#   Organization: Saudi Exchange
#   Protocol: X-stream Ouch Order Entry
#   Encoding: Ouch
#   Version: 0.7
#   Date: 3/6/2026
#   Specification: Tadawul - X-stream OUCH Specification v0-7.pdf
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
  id: tadawul_saudiexchange_orderentry_ouch_v0_7_server
  title: Tadawul SaudiExchange OrderEntry Ouch v0.7
  license: MIT-0
  endian: be

doc: 'Saudi Exchange Saudi Exchange X-stream Ouch Order Entry Ouch v0.7'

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
            'sequenced_message_type::accepted_message': accepted_message
            'sequenced_message_type::replaced_message': replaced_message
            'sequenced_message_type::cancelled_message': cancelled_message
            'sequenced_message_type::executed_order_message': executed_order_message
            'sequenced_message_type::rejected_order_message': rejected_order_message
  system_event_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp reflected as number of nanoseconds past midnight. Nanoseconds since Midnight epoch'
      - id: event_code
        type: u1
        enum: event_code
        doc: 'S = Start of system hours, E = End of system hours'
  accepted_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp reflected as number of nanoseconds past midnight. Nanoseconds since Midnight epoch'
      - id: order_token
        type: u4
        doc: 'Token must be unique for each OUCH user per trading cycle'
      - id: account
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Investor account for the order'
      - id: csd_account
        type: str
        size: 11
        encoding: ASCII
        pad-right: 0x20
        doc: 'Assigned by the Participant. Forwarded to clearing and settlement venues. First 3 characters must be alphanumeric; remaining 8 must be numeric'
      - id: order_verb
        type: u1
        enum: order_verb
        doc: 'B = Buy, S = Sell, T = Short Sell'
      - id: quantity
        type: u8
        doc: 'Total number of shares. Maximum value 9223372036854775807'
      - id: orderbook
        type: u4
        doc: 'Unique orderbook identifier'
      - id: price
        type: decimal_u4_2
        doc: 'The price of this order. 2147483647 represents a `market` order. Implied decimal with scale 1e-2'
      - id: time_in_force
        type: u4
        enum: time_in_force
        doc: '0 = immediate, 99997 = at the opening (session order), 99998 = market hours (i.e. day). Any other values are not supported and the order will be rejected'
      - id: client_id
        type: u4
        doc: 'Client all-purpose identifier for this order. Not validated by the exchange and simply returned to the client via the Accepted Order [A] sequenced message'
      - id: order_reference_number
        type: u8
        doc: 'The unique order reference number generated by the trading system. Format is YYYYMMDDnnnnnnnnnn'
      - id: minimum_quantity
        type: u8
        doc: 'If Time-in-force is 0, specifies the minimum acceptable quantity to execute. Non-0 values are only supported for immediate orders'
      - id: order_state
        type: u1
        enum: order_state
        doc: 'Live or Dead. Order Accepted message is sent with value Dead for an IOC order which is accepted but then fails to execute. No further Cancelled message will be received for such an order'
      - id: self_match_prevention_key
        type: u8
        doc: 'The self-match prevention key of the order (0 .. 4294967295). Echoed back via the Accepted Order [A] sequenced message. If 0 is specified, it will be treated as no SMP key specified in the order. Default value 0 indicates SMP ID is not provided in the request'
  replaced_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp reflected as number of nanoseconds past midnight. Nanoseconds since Midnight epoch'
      - id: replacement_order_token
        type: u4
        doc: 'Token must be unique for each OUCH user per trading cycle'
      - id: order_verb
        type: u1
        enum: order_verb
        doc: 'B = Buy, S = Sell, T = Short Sell'
      - id: quantity
        type: u8
        doc: 'Total number of shares. Maximum value 9223372036854775807'
      - id: orderbook
        type: u4
        doc: 'Unique orderbook identifier'
      - id: price
        type: decimal_u4_2
        doc: 'The price of this order. 2147483647 represents a `market` order. Implied decimal with scale 1e-2'
      - id: order_reference_number
        type: u8
        doc: 'The unique order reference number generated by the trading system. Format is YYYYMMDDnnnnnnnnnn'
      - id: order_state
        type: u1
        enum: order_state
        doc: 'Live or Dead. Order Accepted message is sent with value Dead for an IOC order which is accepted but then fails to execute. No further Cancelled message will be received for such an order'
      - id: previous_order_token
        type: u4
        doc: 'The Order Token of the order that was replaced'
  cancelled_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp reflected as number of nanoseconds past midnight. Nanoseconds since Midnight epoch'
      - id: order_token
        type: u4
        doc: 'Token must be unique for each OUCH user per trading cycle'
      - id: quantity
        type: u8
        doc: 'Total number of shares. Maximum value 9223372036854775807'
      - id: cancelled_reason
        type: u1
        enum: cancelled_reason
        doc: 'Reason the order was cancelled. See enum for Cancel Order, unsolicited and Replace Order response codes'
  executed_order_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp reflected as number of nanoseconds past midnight. Nanoseconds since Midnight epoch'
      - id: order_token
        type: u4
        doc: 'Token must be unique for each OUCH user per trading cycle'
      - id: executed_quantity
        type: u8
        doc: 'Incremental quantity executed, i.e. the quantity for this execution only'
      - id: executed_price
        type: decimal_u4_2
        doc: 'The executed price at the Executed Quantity. Implied decimal with scale 1e-2'
      - id: liquidity_flag
        type: u1
        enum: liquidity_flag
        doc: 'Added if the order was the passive (resting) order in the execution. Removed if the order was the aggressor (incoming) order. Uncross for all auction executions'
      - id: match_number
        type: u8
        doc: 'The unique trade identifier generated by the trading system. Same for buy/sell sides. Format is YYYYMMDDnnnnnnnnnn'
  rejected_order_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp reflected as number of nanoseconds past midnight. Nanoseconds since Midnight epoch'
      - id: order_token
        type: u4
        doc: 'Token must be unique for each OUCH user per trading cycle'
      - id: rejected_reason
        type: u1
        enum: rejected_reason
        doc: 'The reason the order was rejected. Refer to reason codes enum'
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
  decimal_u4_2:
    seq:
      - id: mantissa
        type: u4
    instances:
      real:
        value: mantissa / 100.0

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
      doc: 'Client-generated enter order request'
    0x55:
      id: 'replace_order_message'
      doc: 'Client-generated replace order request. New Price and Quantity for the order must be specified in the message (these are the only values that can be amended)'
    0x58:
      id: 'cancel_order_message'
      doc: 'Client-generated cancel order request'
  order_verb:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'
    0x54:
      id: 'short_sell'
      doc: 'Short Sell'
  time_in_force:
    0:
      id: 'immediate'
      doc: 'Immediate'
    99997:
      id: 'at_the_opening_session_order'
      doc: 'At The Opening Session Order'
    99998:
      id: 'market_hours_ie_day'
      doc: 'Market Hours Ie Day'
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
      doc: 'Indicates the start and end of OUCH operation. Market events (e.g. pre-open, open) are sent via the ITCH protocol'
    0x41:
      id: 'accepted_message'
      doc: 'Acknowledges the receipt and acceptance of a valid Enter Order Message. A successfully entered order will result in an OUCH Accepted Message being sent by the exchange. For an IOC order that expires immediately without trading, the Accepted message has the state Dead'
    0x55:
      id: 'replaced_message'
      doc: 'A successfully replaced order will result in an OUCH Replaced Message being sent by the exchange. For an order replaced with a new quantity equal to the total executed quantity, the replace is accepted and the Replaced message has the state Dead'
    0x43:
      id: 'cancelled_message'
      doc: 'Sent by the exchange when an order is cancelled or reduced. May be sent in response to a Cancel Order or Replace Order request, or unsolicited'
    0x45:
      id: 'executed_order_message'
      doc: 'Sent by the exchange when a portion of an order is executed'
    0x4a:
      id: 'rejected_order_message'
      doc: 'Sent by the exchange when an Enter Order or Replace Order request is rejected'
  event_code:
    0x53:
      id: 'start_of_system_hours'
      doc: 'Start Of System Hours'
    0x45:
      id: 'end_of_system_hours'
      doc: 'End Of System Hours'
  order_state:
    0x4c:
      id: 'live'
      doc: 'Live'
    0x44:
      id: 'dead'
      doc: 'Dead'
  cancelled_reason:
    0x55:
      id: 'user_requested'
      doc: 'User Requested'
    0x4c:
      id: 'user_logged_off'
      doc: 'User Logged Off'
    0x53:
      id: 'supervisory_cancel_by_market_control'
      doc: 'Supervisory Cancel By Market Control'
    0x49:
      id: 'immediate_order_expired'
      doc: 'Immediate Order Expired'
    0x54:
      id: 'timeout_order_expired'
      doc: 'Timeout Order Expired'
    0x52:
      id: 'order_not_allowed_at_this_time'
      doc: 'Order Not Allowed At This Time'
    0x48:
      id: 'orderbook_is_not_tradeable'
      doc: 'Orderbook Is Not Tradeable'
    0x58:
      id: 'invalid_price'
      doc: 'Invalid Price'
    0x5a:
      id: 'invalid_quantity'
      doc: 'Invalid Quantity'
    0x46:
      id: 'flow_control'
      doc: 'Flow Control'
    0x6e:
      id: 'no_change_in_order'
      doc: 'No Change In Order'
    0x43:
      id: 'self_match_prevention'
      doc: 'Self Match Prevention'
    0x57:
      id: 'unknown_contact_support'
      doc: 'Unknown Contact Support'
  liquidity_flag:
    0x41:
      id: 'added_passive_resting_order_in_the_execution'
      doc: 'Added Passive Resting Order In The Execution'
    0x52:
      id: 'removed_aggressor_incoming_order_in_the_execution'
      doc: 'Removed Aggressor Incoming Order In The Execution'
    0x55:
      id: 'uncross_for_all_auction_executions'
      doc: 'Uncross For All Auction Executions'
  rejected_reason:
    0x52:
      id: 'order_not_allowed_at_this_time'
      doc: 'Order Not Allowed At This Time'
    0x59:
      id: 'invalid_order_type_eg_bad_time_in_force'
      doc: 'Invalid Order Type Eg Bad Time In Force'
    0x61:
      id: 'invalid_account'
      doc: 'Invalid Account'
    0x63:
      id: 'invalid_csd_account'
      doc: 'Invalid Csd Account'
    0x48:
      id: 'orderbook_is_not_tradeable'
      doc: 'Orderbook Is Not Tradeable'
    0x53:
      id: 'invalid_orderbook_identifier'
      doc: 'Invalid Orderbook Identifier'
    0x4e:
      id: 'invalid_minimum_quantity'
      doc: 'Invalid Minimum Quantity'
    0x58:
      id: 'invalid_price'
      doc: 'Invalid Price'
    0x5a:
      id: 'invalid_quantity'
      doc: 'Invalid Quantity'
    0x46:
      id: 'flow_control_throttled'
      doc: 'Flow Control Throttled'
    0x73:
      id: 'invalid_self_match_prevention_id'
      doc: 'Invalid Self Match Prevention Id'
    0x4d:
      id: 'market_maker_restriction'
      doc: 'Market Maker Restriction'
    0x57:
      id: 'unknown'
      doc: 'Unknown'

