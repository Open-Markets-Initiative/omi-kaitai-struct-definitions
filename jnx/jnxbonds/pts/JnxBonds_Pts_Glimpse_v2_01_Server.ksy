# ---------------------------------------------------------------------
# Kaitai struct definition for: Jnx JnxBonds Pts Glimpse v2.01
#
# Protocol:
#   Organization: Japannext Securities
#   Protocol: Proprietary Trading System
#   Encoding: Glimpse
#   Version: 2.01
#   Date: 1/16/2026
#   Specification: JNX_GLIMPSE_Market_Data_Specification_Bonds_2.01.pdf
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
  id: jnx_jnxbonds_pts_glimpse_v2_01_server
  title: Jnx JnxBonds Pts Glimpse v2.01
  license: MIT-0
  endian: be

doc: 'Japannext Securities Japannext Bonds Proprietary Trading System Glimpse v2.01'
doc-ref: https://www.japannext.co.jp/library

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
            'sequenced_message_type::timestamp_seconds_message': seconds_message
            'sequenced_message_type::system_event_message': system_event_message
            'sequenced_message_type::price_tick_size_message': price_tick_size_message
            'sequenced_message_type::orderbook_directory_message': orderbook_directory_message
            'sequenced_message_type::trading_state_message': trading_state_message
            'sequenced_message_type::order_added_message': order_added_message
            'sequenced_message_type::end_of_snapshot_message': end_of_snapshot_message
  seconds_message:
    seq:
      - id: seconds
        type: second_timestamp
        doc: 'Number of seconds past midnight of the day that the trading session started. Seconds since Midnight epoch'
  system_event_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Number of nanoseconds since last Timestamp – Seconds Message. Nanoseconds since Second epoch'
      - id: group
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Order book group identifier. Blank if system-wide event'
      - id: system_event
        type: u1
        enum: system_event
        doc: 'Refer to Table 1 below'
  price_tick_size_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Number of nanoseconds since last Timestamp – Seconds Message. Nanoseconds since Second epoch'
      - id: price_tick_size_table_id
        type: u4
        doc: 'Price tick size table identifier'
      - id: price_tick_size
        type: decimal_u4_3
        doc: 'Yield tick size. Implied decimal with scale 1e-3'
      - id: price_start
        type: decimal_s4_3
        doc: 'Start of yield range for this yield tick size. Implied decimal with scale 1e-3'
  orderbook_directory_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Number of nanoseconds since last Timestamp – Seconds Message. Nanoseconds since Second epoch'
      - id: orderbook_id
        type: u4
        doc: 'Bond code per SICC definition'
      - id: orderbook_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'International Securities Identification Number (ISIN)'
      - id: group
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Order book group identifier. Blank if system-wide event'
      - id: round_lot_size
        type: u4
        doc: 'Number of shares that represent a round lot'
      - id: price_tick_size_table_id
        type: u4
        doc: 'Price tick size table identifier'
      - id: price_decimals
        type: u4
        doc: 'Number of decimal places in price fields. Value is 3'
      - id: upper_price_limit
        type: decimal_s4_3
        doc: 'Maximum tradable yield. Implied decimal with scale 1e-3'
      - id: lower_price_limit
        type: decimal_s4_3
        doc: 'Minimum tradable yield. Implied decimal with scale 1e-3'
  trading_state_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Number of nanoseconds since last Timestamp – Seconds Message. Nanoseconds since Second epoch'
      - id: orderbook_id
        type: u4
        doc: 'Bond code per SICC definition'
      - id: group
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Order book group identifier. Blank if system-wide event'
      - id: trading_state
        type: u1
        enum: trading_state
        doc: 'Current trading state'
  order_added_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Number of nanoseconds since last Timestamp – Seconds Message. Nanoseconds since Second epoch'
      - id: order_number
        type: u8
        doc: 'Reference number of accepted order'
      - id: buy_sell_indicator
        type: u1
        enum: buy_sell_indicator
        doc: 'Side of order'
      - id: quantity
        type: u4
        doc: 'Total number of shares added to order book'
      - id: orderbook_id
        type: u4
        doc: 'Bond code per SICC definition'
      - id: group
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Order book group identifier. Blank if system-wide event'
      - id: price
        type: decimal_s4_3
        doc: 'Order yield. Implied decimal with scale 1e-3'
  end_of_snapshot_message:
    seq:
      - id: sequence_number
        type: u8
        doc: 'ITCH market data feed sequence number'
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
  decimal_u4_3:
    seq:
      - id: mantissa
        type: u4
    instances:
      real:
        value: mantissa / 1000.0
  decimal_s4_3:
    seq:
      - id: mantissa
        type: s4
    instances:
      real:
        value: mantissa / 1000.0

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
    0x54:
      id: 'timestamp_seconds_message'
      doc: 'A Timestamp – Seconds Message is sent for every second in which at least one other message type is sent.'
    0x53:
      id: 'system_event_message'
      doc: 'System Event Messages denote data feed, system, and market events.'
    0x4c:
      id: 'price_tick_size_message'
      doc: 'Price Tick Size Messages define a set of price tick size tables.'
    0x52:
      id: 'orderbook_directory_message'
      doc: 'Orderbook Directory Messages provide information about order books available in the Japannext PTS execution system.'
    0x48:
      id: 'trading_state_message'
      doc: 'A Trading State Message indicates the current trading state of an order book.'
    0x41:
      id: 'order_added_message'
      doc: 'An Order Added Message indicates that a new order has been accepted by the Japannext PTS execution system and has been added to the displayable order book.'
    0x47:
      id: 'end_of_snapshot_message'
      doc: 'The End of Snapshot Message provides the next sequence number of the real-time ITCH market data feed at the time the snapshot was taken.'
  system_event:
    0x4f:
      id: 'start_of_messages'
      doc: 'Always the first message (except for Timestamp – Seconds Messages) sent on any trading day.'
    0x43:
      id: 'end_of_messages'
      doc: 'Always the last message sent on any trading day.'
  trading_state:
    0x54:
      id: 'trading'
      doc: 'Trading'
    0x56:
      id: 'suspended'
      doc: 'Suspended'
  buy_sell_indicator:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'

