# ---------------------------------------------------------------------
# Kaitai struct definition for: Nasdaq PsxEquities TotalView Glimpse v3.2
#
# Protocol:
#   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
#   Protocol: TotalView Itch
#   Encoding: Glimpse
#   Version: 3.2
#   Date: 01/08/2013
#   Specification: PSXGLIMPSE-V3_2.pdf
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
  id: nasdaq_psxequities_totalview_glimpse_v3_2_server
  title: Nasdaq PsxEquities TotalView Glimpse v3.2
  license: MIT-0
  endian: be

doc: 'National Association of Securities Dealers Automated Quotations (Nasdaq) Nasdaq PSX TotalView Itch Glimpse v3.2'
doc-ref: https://www.nasdaqtrader.com/content/technicalsupport/specifications/dataproducts/PSXGLIMPSE-V3_2.pdf

seq:
  - id: server_frame
    type: server_frame_struct
    repeat: eos
    doc: 'One SoupTcp packet sent by the server, closed by a line feed'

types:
  server_frame_struct:
    seq:
      - id: server_packet_header
        type: server_packet_header
        doc: 'SoupTcp Packet Header sent by the server'
      - id: server_payload
        type:
          switch-on: server_packet_header.server_packet_type
          cases:
            'server_packet_type::debug_packet': debug_packet
            'server_packet_type::login_accepted_packet': login_accepted_packet
            'server_packet_type::login_rejected_packet': login_rejected_packet
            'server_packet_type::sequenced_data_packet': sequenced_data_packet
      - id: soup_lf
        type: u1
        doc: 'Terminating line feed character'
  server_packet_header:
    seq:
      - id: server_packet_type
        type: u1
        enum: server_packet_type
        doc: 'Code identifying this packet type'
  debug_packet:
    seq:
      - id: text
        type: str
        size: scan_text.size - 1
        encoding: ASCII
        doc: 'Free form human readable text'
    instances:
      scan_text:
        pos: _io.pos
        type: u1
        repeat: until
        repeat-until: _ == 10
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
        type: str
        size: 1
        encoding: ASCII
        doc: 'Login Reject Codes'
  sequenced_data_packet:
    seq:
      - id: sequenced_message_header
        type: sequenced_message_header
        doc: 'Time and type carried ahead of every sequenced Itch message'
      - id: sequenced_message
        type:
          switch-on: sequenced_message_header.message_type
          cases:
            'message_type::seconds_message': seconds_message
            'message_type::milliseconds_message': milliseconds_message
            'message_type::system_event_message': system_event_message
            'message_type::add_order_message': add_order_message
            'message_type::add_order_mpid_attribution_message': add_order_mpid_attribution_message
            'message_type::stock_directory_message': stock_directory_message
            'message_type::stock_trading_action_message': stock_trading_action_message
            'message_type::reg_sho_restriction_message': reg_sho_restriction_message
            'message_type::end_of_snapshot_message': end_of_snapshot_message
  sequenced_message_header:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'Code identifying this message type'
  seconds_message:
    seq:
      - id: second
        type: second_ascii_timestamp
        doc: 'Number of second since midnight. Seconds since Midnight epoch'
  milliseconds_message:
    seq:
      - id: millisecond
        type: millisecond_ascii_timestamp
        doc: 'Number of milliseconds since last second. Milliseconds since Second epoch'
  system_event_message:
    seq:
      - id: event_code
        type: u1
        enum: event_code
        doc: 'See System Event Codes below'
  add_order_message:
    seq:
      - id: order_reference_number
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The unique reference number assigned to the new order. The order reference number is Increasing, but not necessarily sequential'
      - id: buy_sell_indicator
        type: u1
        enum: buy_sell_indicator
        doc: 'The type of order being added'
      - id: shares
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'The total number of shares associated with the order being added to the book'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'The security symbol for which the order is being added'
      - id: price
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The display price of the new order. Refer to Data Types for field processing notes. Implied decimal with scale 1e-4'
  add_order_mpid_attribution_message:
    seq:
      - id: order_reference_number
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The unique reference number assigned to the new order. The order reference number is Increasing, but not necessarily sequential'
      - id: buy_sell_indicator
        type: u1
        enum: buy_sell_indicator
        doc: 'The type of order being added'
      - id: shares
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'The total number of shares associated with the order being added to the book'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'The security symbol for which the order is being added'
      - id: price
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The display price of the new order. Refer to Data Types for field processing notes. Implied decimal with scale 1e-4'
      - id: attribution
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'PSX market participant identifier associated with the entered order'
  stock_directory_message:
    seq:
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'The security symbol for which the order is being added'
      - id: market_category
        type: u1
        enum: market_category
        doc: 'Indicates listing market center or listing market tier for the issue'
      - id: financial_status_indicator
        type: u1
        enum: financial_status_indicator
        doc: 'For NASDAQ-listed issues, this field indicates when a firm is not in compliance with NASDAQ continued listing requirements'
      - id: round_lot_size
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Indicates the number of shares that represent a round lot for the issue'
      - id: round_lots_only
        type: u1
        enum: round_lots_only
        doc: 'Indicates if NASDAQ or PSX system limits order entry for issue'
  stock_trading_action_message:
    seq:
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'The security symbol for which the order is being added'
      - id: trading_state
        type: u1
        enum: trading_state
        doc: 'Indicates the trading state for the issue at the time of the GLIMPSE transmission'
      - id: reserved_1
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Reserved'
      - id: reason
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading Action reason'
  reg_sho_restriction_message:
    seq:
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'The security symbol for which the order is being added'
      - id: reg_sho_action
        type: u1
        enum: reg_sho_action
        doc: 'Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination'
  end_of_snapshot_message:
    seq:
      - id: itch_sequence_number
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'PSX TotalView-ITCH 3.2 sequence number when the PSX GLIMPSE 3.2 snapshot was taken. To keep the order book current, firms should process real-time PSX TotalView-ITCH 3.2 messages beginning with the message sequence number reflected in this snapshot message'
  second_ascii_timestamp:
    seq:
      - id: text
        type: str
        size: 5
        encoding: ASCII
    instances:
      hour:
        value: text.to_i / 3600 % 24
      minute:
        value: text.to_i / 60 % 60
      second:
        value: text.to_i % 60
  millisecond_ascii_timestamp:
    seq:
      - id: text
        type: str
        size: 3
        encoding: ASCII
    instances:
      hour:
        value: text.to_i / 3600000 % 24
      minute:
        value: text.to_i / 60000 % 60
      second:
        value: text.to_i / 1000 % 60
      millisecond:
        value: text.to_i % 1000

enums:
  client_packet_type:
    0x2b:
      id: 'debug_packet'
      doc: 'SoupTcp Debug Packet'
    0x4c:
      id: 'login_request_packet'
      doc: 'SoupTcp Login Request Packet'
    0x55:
      id: 'unsequenced_data_packet'
      doc: 'SoupTcp Unsequenced Data Packet'
    0x52:
      id: 'client_heartbeat_packet'
      doc: 'SoupTcp Client Heartbeat Packet'
    0x4f:
      id: 'logout_request_packet'
      doc: 'SoupTcp Logout Request Packet'
  server_packet_type:
    0x2b:
      id: 'debug_packet'
      doc: 'SoupTcp Debug Packet'
    0x41:
      id: 'login_accepted_packet'
      doc: 'SoupTcp Login Accepted Packet'
    0x4a:
      id: 'login_rejected_packet'
      doc: 'SoupTcp Login Rejected Packet'
    0x53:
      id: 'sequenced_data_packet'
      doc: 'Sequenced Data Packet'
    0x48:
      id: 'server_heartbeat_packet'
      doc: 'SoupTcp Server Heartbeat Packet'
  message_type:
    0x54:
      id: 'seconds_message'
      doc: 'This message is sent every second for which at least one PSX GLIMPSE 3.2 / PSX TotalView-ITCH 3.2 message is being generated.'
    0x4d:
      id: 'milliseconds_message'
      doc: 'This message is sent every millisecond for which at least one PSX GLIMPSE 3.2 / PSX TotalView-ITCH 3.2 message is being generated.'
    0x53:
      id: 'system_event_message'
      doc: 'PSX GLIMPSE product is designed to support the same system event messages as the PSX TotalView-ITCH feed. On PSX GLIMPSE, PSX will send out system event messages for those events that occurred up to the time of the PSX GLIMPSE snapshot request.'
    0x41:
      id: 'add_order_message'
      doc: 'An Add Order Message indicates that a new order has been accepted by the PSX system and was added to the displayable book. This message will be generated for unattributed orders in the PSX system.'
    0x46:
      id: 'add_order_mpid_attribution_message'
      doc: 'This message will be generated for attributed orders and quotations entered into the PSX system. Note: This message will not be supported for NASDAQ OMX PSX for initial market launch.'
    0x52:
      id: 'stock_directory_message'
      doc: 'At the start of each trading day, NASDAQ OMX PSX disseminates stock directory messages for all active symbols in the system for the current trading day. Please note that the Symbol Directory spin may include halted issues.'
    0x48:
      id: 'stock_trading_action_message'
      doc: 'In the GLIMPSE transmission, PSX will send out a Stock Trading Action message for only those NASDAQ, NYSE, NYSE Amex, NYSE Arca and BATS issues that were eligible for trading during the current trading session.'
    0x59:
      id: 'reg_sho_restriction_message'
      doc: 'Reg SHO Short Sale Price Test Restricted Indicator'
    0x47:
      id: 'end_of_snapshot_message'
      doc: 'The Snapshot message reflects the PSX TotalView-ITCH 3.2 sequence number at the time that the PSX GLIMPSE 3.2 spin was requested.'
  event_code:
    0x4f:
      id: 'start_of_messages'
      doc: 'Outside of time stamp messages, the start of day message is the first message sent in any trading day.'
    0x53:
      id: 'start_of_system_hours'
      doc: 'This message indicates that PSX is open and ready to start accepting orders.'
    0x51:
      id: 'start_of_market_hours'
      doc: 'This message is intended to indicate that Market Hours orders are available for execution.'
    0x4d:
      id: 'end_of_market_hours'
      doc: 'This message is intended to indicate that Market Hours orders are no longer available for execution.'
    0x45:
      id: 'end_of_system_hours'
      doc: 'It indicates that PSX is now closed and will not accept any new orders today. It is still possible to receive Broken Trade messages and Order Delete messages after the End of Day.'
    0x43:
      id: 'end_of_messages'
      doc: 'This is always the last message sent in any trading day.'
    0x41:
      id: 'emergency_market_condition_halt'
      doc: 'This message is sent to inform PSX market participants that the EMC is in effect. No trading is allowed during the EMC.'
    0x52:
      id: 'emergency_market_condition_quote_only_period'
      doc: 'This message is sent to inform PSX market participants that the EMC quotation only period is in effect.'
    0x42:
      id: 'emergency_market_condition_resumption'
      doc: 'This message is sent to inform PSX market participants that EMC is no longer in effect.'
  buy_sell_indicator:
    0x42:
      id: 'buy_order'
      doc: 'buy order'
    0x53:
      id: 'sell_order'
      doc: 'sell order'
  market_category:
    0x4e:
      id: 'new_york_stock_exchange'
      doc: 'New York Stock Exchange (NYSE)'
    0x41:
      id: 'nyse_amex'
      doc: 'NYSE Amex'
    0x50:
      id: 'nyse_arca'
      doc: 'NYSE Arca'
    0x51:
      id: 'nasdaq_global_select_market'
      doc: 'NASDAQ Global Select Market'
    0x47:
      id: 'nasdaq_global_market'
      doc: 'NASDAQ Global Market'
    0x53:
      id: 'nasdaq_capital_market'
      doc: 'NASDAQ Capital Market'
    0x5a:
      id: 'bats_bzx_exchange'
      doc: 'BATS BZX Exchange'
    0x20:
      id: 'not_available'
      doc: 'Not available'
  financial_status_indicator:
    0x44:
      id: 'deficient'
      doc: 'Deficient'
    0x45:
      id: 'delinquent'
      doc: 'Delinquent'
    0x51:
      id: 'bankrupt'
      doc: 'Bankrupt'
    0x53:
      id: 'suspended'
      doc: 'Suspended'
    0x47:
      id: 'deficient_and_bankrupt'
      doc: 'Deficient and Bankrupt'
    0x48:
      id: 'deficient_and_delinquent'
      doc: 'Deficient and Delinquent'
    0x4a:
      id: 'delinquent_and_bankrupt'
      doc: 'Delinquent and Bankrupt'
    0x4b:
      id: 'deficient_delinquent_and_bankrupt'
      doc: 'Deficient, Delinquent and Bankrupt'
    0x20:
      id: 'in_compliance'
      doc: 'Company is in compliance, if NASDAQ-listed issue. For NYSE, NYSE Amex, NYSE Arca and BATS issues, this field will also be space-filled.'
  round_lots_only:
    0x59:
      id: 'only_round_lots_are_accepted'
      doc: 'Only round lots are accepted in this stock'
    0x4e:
      id: 'odd_and_mixed_lots_are_allowed'
      doc: 'Odd/mixed lots are allowed'
  trading_state:
    0x48:
      id: 'halted_or_paused_across_all_us_equity_markets'
      doc: 'Halted/paused across all U.S. equity markets'
    0x51:
      id: 'quotation_only_period'
      doc: 'Quotation only period for cross-market halt or pause'
    0x54:
      id: 'trading_on_psx'
      doc: 'Trading on PSX'
  reg_sho_action:
    0x30:
      id: 'no_price_test_in_place'
      doc: 'No price test in place'
    0x31:
      id: 'restriction_in_effect'
      doc: 'Reg SHO Short Sale Price Test Restriction in effect due to an intra-day price drop in security'
    0x32:
      id: 'restriction_remains_in_effect'
      doc: 'Reg SHO Short Sale Price Test Restriction remains in effect'

