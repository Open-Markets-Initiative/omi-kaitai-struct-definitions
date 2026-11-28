# ---------------------------------------------------------------------
# Kaitai struct definition for: Imperative Snapshot Aspen v1.08
#
# Protocol:
#   Organization: Imperative Execution
#   Protocol: Intelligent Cross Tcp Snapshot
#   Encoding: Aspen
#   Version: 1.08
#   Date: 12/14/2021
#   Specification: IntelligentCross IQX Market Data Rerequest Specification v1.08.pdf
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
  id: imperative_intelligentcross_snapshot_aspen_v1_08_client
  title: Imperative Snapshot Aspen v1.08
  license: MIT-0
  endian: le

doc: 'Imperative Execution Intelligent Cross Intelligent Cross Tcp Snapshot Aspen v1.08'
doc-ref: https://www.imperativex.com/market-data

seq:
  - id: client_packet_header
    type: client_packet_header_struct
    doc: 'Header of a TCPOut message sent by the client'
  - id: client_payload
    size: client_packet_header.length - 3
    type:
      switch-on: client_packet_header.client_message_type
      cases:
        'client_message_type::login': login_message

types:
  client_packet_header_struct:
    seq:
      - id: length
        type: u2
        doc: 'Length of the message, this field included'
      - id: client_message_type
        type: u1
        enum: client_message_type
        doc: 'Code identifying the TCPOut message sent by the client'
  login_message:
    seq:
      - id: user
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Username'
      - id: pass_field
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Password'
      - id: market_day_identifier
        type: str
        size: 9
        encoding: ASCII
        doc: 'Unique identifier for trading day'
      - id: feed_identifier
        type: str
        size: 1
        encoding: ASCII
        doc: 'Unique code for feed'
      - id: login_sequence
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'Requested starting sequence, or with Successful Login the sequence number of the next Binary Data message, in ASCII; 0 starts at the latest message and a snapshot connection must specify 1'

enums:
  client_message_type:
    0x4c:
      id: 'login'
      doc: 'Login'
    0x52:
      id: 'heartbeat'
      doc: 'Heartbeat'
  server_message_type:
    0x41:
      id: 'successful_login'
      doc: 'Successful Login'
    0x4a:
      id: 'login_reject'
      doc: 'Login Reject'
    0x48:
      id: 'heartbeat'
      doc: 'Heartbeat'
    0x53:
      id: 'binary_data'
      doc: 'Binary Data'
  reason_code:
    0x41:
      id: 'invalid_user_password'
      doc: 'Invalid User/Password'
    0x42:
      id: 'invalid_sequence'
      doc: 'Invalid Sequence'
    0x53:
      id: 'invalid_market_day_feed_id'
      doc: 'Invalid Market Day/Feed Id'
  message_type:
    0x58:
      id: 'end_of_snapshot_message'
      doc: 'End of Snapshot Message'
    0x41:
      id: 'market_event_message'
      doc: 'This message appears on all quote channels and indicates the beginning of a spin message cycle'
    0x42:
      id: 'symbol_information_message'
      doc: 'Symbol Information'
    0x43:
      id: 'symbol_state_message'
      doc: 'Symbol State'
    0x44:
      id: 'new_order_add_message'
      doc: 'New Order Add'
    0x46:
      id: 'order_partial_cancel_message'
      doc: 'Order Partial Cancel'
    0x47:
      id: 'order_cancel_all_message'
      doc: 'Order Cancel All'
    0x48:
      id: 'order_updated_message'
      doc: 'Order Updated'
    0x4a:
      id: 'order_executed_message'
      doc: 'Sent when a visible order is executed'
  event_field:
    0x4f:
      id: 'start_of_session'
      doc: 'Start Of Session'
    0x53:
      id: 'market_accepting_orders'
      doc: 'Market Accepting Orders'
    0x51:
      id: 'market_open_for_trading'
      doc: 'Market Open For Trading'
    0x45:
      id: 'market_trading_ended_for_day'
      doc: 'Market Trading Ended For Day'
    0x43:
      id: 'end_of_session'
      doc: 'End Of Session'
  listing_market:
    0x4e:
      id: 'nyse'
      doc: 'Nyse'
    0x51:
      id: 'nasdaq'
      doc: 'Nasdaq'
    0x50:
      id: 'arca'
      doc: 'Arca'
    0x5a:
      id: 'bats_z'
      doc: 'Bats Z'
    0x41:
      id: 'amex'
      doc: 'Amex'
    0x56:
      id: 'iex'
      doc: 'Iex'
    0x46:
      id: 'txse'
      doc: 'Txse'
    0x4d:
      id: 'xchi'
      doc: 'Xchi'
    0x42:
      id: 'xbox'
      doc: 'Xbox'
  state:
    0x49:
      id: 'matching_inactive'
      doc: 'Matching Inactive'
    0x41:
      id: 'matching_active'
      doc: 'Matching Active'
    0x44:
      id: 'disabled'
      doc: 'Disabled'
    0x45:
      id: 'enabled'
      doc: 'Enabled'
  side:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'

