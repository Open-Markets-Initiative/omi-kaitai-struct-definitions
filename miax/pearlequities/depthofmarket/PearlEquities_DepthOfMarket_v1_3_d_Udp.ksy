# ---------------------------------------------------------------------
# Kaitai struct definition for: Miax PearlEquities DepthOfMarket Mach v1.3.d
#
# Protocol:
#   Organization: Miami International Holdings
#   Protocol: Depth Of Market
#   Encoding: Mach
#   Version: 1.3.d
#   Date: 02/04/2026
#   Specification: pearl_equities_dom_feed.pdf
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
  id: miax_pearlequities_depthofmarket_mach_v1_3_d_udp
  title: Miax PearlEquities DepthOfMarket Mach v1.3.d
  license: MIT-0
  endian: le

doc: 'Miami International Holdings MIAX Pearl Equities Depth Of Market Mach v1.3.d'
doc-ref:
  - https://www.miaxglobal.com/markets/us-equities/pearl-equities/interface-specifications
  - https://www.miaxequities.com/interface-specifications/pearl-equities

seq:
  - id: mach_message
    type: mach_message_struct
    repeat: eos

types:
  mach_message_struct:
    seq:
      - id: mach_packet_header
        type: mach_packet_header
        doc: 'Mach packet header (12 bytes)'
      - id: payload
        size: mach_packet_header.mach_packet_length - 12
        type:
          switch-on: mach_packet_header.mach_packet_type
          cases:
            'mach_packet_type::application_message': application_message
  mach_packet_header:
    seq:
      - id: sequence_number
        type: u8
        doc: 'For Symbol Update/Trading Status/System State refreshes this is the original sequence number from the live feed; for Order Book refresh this is the last sequence number on the live feed at the time of the refresh request'
      - id: mach_packet_length
        type: u2
        doc: 'Length of the packet'
      - id: mach_packet_type
        type: u1
        enum: mach_packet_type
        doc: 'Mach packet type'
      - id: session_number
        type: u1
        doc: 'The Session this packet was generated from'
  application_message:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'Code identifying this message type'
      - id: data
        size: _parent.mach_packet_header.mach_packet_length - 12 - 1
        type:
          switch-on: message_type
          cases:
            'message_type::system_time_message': system_time_message
            'message_type::symbol_update_message': symbol_update_message
            'message_type::system_state_message': system_state_message
            'message_type::security_trading_status_notification_message': security_trading_status_notification_message
            'message_type::symbol_clear_message': symbol_clear_message
            'message_type::add_order_message': add_order_message
            'message_type::modify_order_message': modify_order_message
            'message_type::delete_order_message': delete_order_message
            'message_type::order_execution_message': order_execution_message
            'message_type::trade_message': trade_message
            'message_type::trade_cancel_message': trade_cancel_message
  system_time_message:
    seq:
      - id: seconds
        type: second_timestamp
        doc: 'Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again. Seconds since Unix epoch'
  symbol_update_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanosecond part of Matching Engine time. Nanoseconds since Second epoch'
      - id: symbol_id
        type: u4
        doc: 'Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session'
      - id: ticker_symbol
        type: str
        size: 11
        encoding: ASCII
        pad-right: 0x20
        doc: 'Ticker symbol for the security in NASDAQ Integrated Platform format'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use'
      - id: test_security_indicator
        type: u1
        enum: test_security_indicator
        doc: 'Y - Yes, N - No'
      - id: second_reserved_1
        size: 1
        doc: 'Reserved for future use'
      - id: lot_size
        type: u2
        doc: 'Round Lot size in shares'
      - id: opening_time
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Expressed in HH:MM:SS format. Eg: 04:00:00'
      - id: closing_time
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Expressed in HH:MM:SS format. Eg: 20:00:00'
      - id: primary_market_code
        type: u1
        enum: primary_market_code
        doc: 'Primary listing exchange code for the security'
  system_state_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanosecond part of Matching Engine time. Nanoseconds since Second epoch'
      - id: do_m_version
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Eg: DoM1.0'
      - id: session_id
        type: u1
        doc: 'Current trading session identifier'
      - id: system_status
        type: u1
        enum: system_status
        doc: 'Current state of the system'
  security_trading_status_notification_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanosecond part of Matching Engine time. Nanoseconds since Second epoch'
      - id: symbol_id
        type: u4
        doc: 'Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session'
      - id: trading_status
        type: u1
        enum: trading_status
        doc: 'Current trading status of the security'
      - id: market_state
        type: u1
        enum: market_state
        doc: 'Current market state'
      - id: short_sale_restriction
        type: u1
        enum: short_sale_restriction
        doc: 'Current state of short sale restriction'
  symbol_clear_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanosecond part of Matching Engine time. Nanoseconds since Second epoch'
      - id: symbol_id
        type: u4
        doc: 'Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session'
  add_order_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanosecond part of Matching Engine time. Nanoseconds since Second epoch'
      - id: symbol_id
        type: u4
        doc: 'Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session'
      - id: order_id
        type: u8
        doc: 'Matching engine assigned Order ID'
      - id: order_side
        type: u1
        enum: order_side
        doc: 'Side of order. B - Buy, S - Sell'
      - id: price
        type: decimal_u8_6
        doc: 'Displayed price. Implied decimal with scale 1e-6'
      - id: size
        type: u4
        doc: 'Number of displayed shares of the order'
      - id: attributable_id
        type: str_4_nullable
        doc: 'MPID of the firm if attributed; "RTAL" if attributed as such; space-filled if no attribution specified'
  modify_order_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanosecond part of Matching Engine time. Nanoseconds since Second epoch'
      - id: symbol_id
        type: u4
        doc: 'Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session'
      - id: order_id
        type: u8
        doc: 'Matching engine assigned Order ID'
      - id: price
        type: decimal_u8_6
        doc: 'Displayed price. Implied decimal with scale 1e-6'
      - id: size
        type: u4
        doc: 'Number of displayed shares of the order'
      - id: modify_order_flags
        type: modify_order_flags
        doc: 'Modify Order flags. Bit 0 indicates Order Position; bits 1-7 are undefined'
  modify_order_flags:
    meta:
      bit-endian: le
    seq:
      - id: order_position
        type: b1
        doc: '0 - Order kept its position in the book; 1 - Order lost its position in the book'
      - id: reserved_7
        type: b7
        doc: 'Undefined'
  delete_order_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanosecond part of Matching Engine time. Nanoseconds since Second epoch'
      - id: symbol_id
        type: u4
        doc: 'Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session'
      - id: order_id
        type: u8
        doc: 'Matching engine assigned Order ID'
  order_execution_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanosecond part of Matching Engine time. Nanoseconds since Second epoch'
      - id: symbol_id
        type: u4
        doc: 'Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session'
      - id: order_id
        type: u8
        doc: 'Matching engine assigned Order ID'
      - id: trade_id
        type: u8
        doc: 'Unique ID assigned by the Matching Engine'
      - id: price
        type: decimal_u8_6
        doc: 'Displayed price. Implied decimal with scale 1e-6'
      - id: size
        type: u4
        doc: 'Number of displayed shares of the order'
      - id: order_execution_flags
        type: order_execution_flags
        doc: 'Order Execution flags. Bit 0 indicates SIP reportability; bit 1 indicates Traded Against Retail; bits 2-7 are reserved'
  order_execution_flags:
    meta:
      bit-endian: le
    seq:
      - id: sip_reporting
        type: b1
        doc: '0 - Not reportable to the SIP; 1 - Reportable to the SIP'
      - id: traded_against_retail
        type: b1
        doc: '0 - Did not trade against Retail; 1 - Traded against Retail'
      - id: reserved_6
        type: b6
        doc: 'Reserved for future use'
  trade_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanosecond part of Matching Engine time. Nanoseconds since Second epoch'
      - id: symbol_id
        type: u4
        doc: 'Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session'
      - id: trade_id
        type: u8
        doc: 'Unique ID assigned by the Matching Engine'
      - id: correction_number
        type: u1
        doc: 'Trade correction number. Set to zero for new trades. Increments by 1 for each subsequent correction'
      - id: price
        type: decimal_u8_6
        doc: 'Displayed price. Implied decimal with scale 1e-6'
      - id: size
        type: u4
        doc: 'Number of displayed shares of the order'
      - id: trade_flags
        type: trade_flags
        doc: 'Trade flags. Bit 0 indicates SIP reportability; bit 1 indicates Retail Trade participation; bits 2-7 are reserved'
  trade_flags:
    meta:
      bit-endian: le
    seq:
      - id: sip_reporting
        type: b1
        doc: '0 - Not reportable to the SIP; 1 - Reportable to the SIP'
      - id: retail_trade_indicator
        type: b1
        doc: '0 - Neither side is Retail; 1 - At least one side is Retail'
      - id: reserved_6
        type: b6
        doc: 'Reserved for future use'
  trade_cancel_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanosecond part of Matching Engine time. Nanoseconds since Second epoch'
      - id: symbol_id
        type: u4
        doc: 'Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session'
      - id: trade_id
        type: u8
        doc: 'Unique ID assigned by the Matching Engine'
      - id: correction_number
        type: u1
        doc: 'Trade correction number. Set to zero for new trades. Increments by 1 for each subsequent correction'
      - id: price
        type: decimal_u8_6
        doc: 'Displayed price. Implied decimal with scale 1e-6'
      - id: size
        type: u4
        doc: 'Number of displayed shares of the order'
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
  decimal_u8_6:
    seq:
      - id: mantissa
        type: u8
    instances:
      real:
        value: mantissa / 1000000.0
  str_4_nullable:
    seq:
      - id: value
        size: 4
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32

enums:
  mach_packet_type:
    0:
      id: 'heartbeat'
      doc: 'Mach Heartbeat Message'
    1:
      id: 'start_of_session'
      doc: 'Mach Start Of Session Message; Sequence Number is set to 0'
    2:
      id: 'end_of_session'
      doc: 'Mach end of session Message'
    3:
      id: 'application_message'
      doc: 'Mach Application Message'
  message_type:
    49:
      id: 'system_time_message'
      doc: 'This message is used to disseminate the "seconds" part of the timestamp that is applicable to all messages that are sent in the current second.'
    1:
      id: 'symbol_update_message'
      doc: 'This is the message format that will be used to disseminate all security symbols traded on MIAX Pearl Equities for the current trading session. The Symbol ID sent in this message will be disseminated in Depth of Market messages.'
    83:
      id: 'system_state_message'
      doc: 'This is the message format that will be used to notify firms of the state changes of the system. This is a notification that applies to all symbols on the feed.'
    4:
      id: 'security_trading_status_notification_message'
      doc: 'This message is used to notify firms of changes to the trading status of a particular security.'
    5:
      id: 'symbol_clear_message'
      doc: 'This message format is used to indicate that the MIAX Pearl Equities book for a symbol has been cleared of all orders.'
    20:
      id: 'add_order_message'
      doc: 'This is the message format that will be used when a displayed order is received and added to MIAX Pearl Equities book. It includes an Order ID that is unique to the order across the exchange and across trading days.'
    21:
      id: 'modify_order_message'
      doc: 'This message format is used to publish price/size changes for an existing displayed order on MIAX Pearl Equities book.'
    23:
      id: 'delete_order_message'
      doc: 'This message format is used to indicate that a displayed order has been removed from the MIAX Pearl Equities book.'
    24:
      id: 'order_execution_message'
      doc: 'This message format is used when a displayed order on the book executes in whole or in part. The execution is identified by a unique Trade ID that is unique across the exchange for the trading day. Subsequent partial executions of the order would be published with the same Order ID but different Trade ID.'
    10:
      id: 'trade_message'
      doc: 'This message format is used to publish trade executions for orders not displayed on the book. Executions for orders routed and executed in another trading center and trade corrections are also published using this message.'
    11:
      id: 'trade_cancel_message'
      doc: 'This message format is used to publish cancellation of a trade which was previously published via an Order Execution Message or a Trade Message.'
  test_security_indicator:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  primary_market_code:
    0x41:
      id: 'nyse_american'
      doc: 'Nyse American'
    0x42:
      id: 'nasdaq_texas'
      doc: 'Nasdaq Texas'
    0x43:
      id: 'nyse_national'
      doc: 'Nyse National'
    0x46:
      id: 'texas_stock_exchange'
      doc: 'Texas Stock Exchange'
    0x47:
      id: 'n24x_exchange'
      doc: '24 X Exchange'
    0x48:
      id: 'miax_pearl_equities'
      doc: 'Miax Pearl Equities'
    0x49:
      id: 'nasdaq_ise'
      doc: 'Nasdaq Ise'
    0x4a:
      id: 'cboe_edga_exchange'
      doc: 'Cboe Edga Exchange'
    0x4b:
      id: 'cboe_edgx_exchange'
      doc: 'Cboe Edgx Exchange'
    0x4c:
      id: 'long_term_stock_exchange'
      doc: 'Long Term Stock Exchange'
    0x4d:
      id: 'nyse_texas'
      doc: 'Nyse Texas'
    0x4e:
      id: 'new_york_stock_exchange'
      doc: 'New York Stock Exchange'
    0x50:
      id: 'nyse_arca'
      doc: 'Nyse Arca'
    0x51:
      id: 'nasdaq'
      doc: 'Nasdaq'
    0x55:
      id: 'members_exchange'
      doc: 'Members Exchange'
    0x56:
      id: 'investors_exchange'
      doc: 'Investors Exchange'
    0x57:
      id: 'cboe_stock_exchange'
      doc: 'Cboe Stock Exchange'
    0x58:
      id: 'nasdaq_phlx'
      doc: 'Nasdaq Phlx'
    0x59:
      id: 'cboe_byx_exchange'
      doc: 'Cboe Byx Exchange'
    0x5a:
      id: 'cboe_bzx_exchange'
      doc: 'Cboe Bzx Exchange'
  system_status:
    0x53:
      id: 'start_of_system_hours'
      doc: 'Start Of System Hours'
    0x43:
      id: 'end_of_system_hours'
      doc: 'End Of System Hours'
    0x31:
      id: 'start_of_test_session'
      doc: 'Sent before tests.'
    0x32:
      id: 'end_of_test_session'
      doc: 'End Of Test Session'
  trading_status:
    1:
      id: 'pre_open'
      doc: 'Pre Open'
    2:
      id: 'trading'
      doc: 'Trading'
    3:
      id: 'halt'
      doc: 'Halt'
    4:
      id: 'operational_halt'
      doc: 'Operational Halt'
    5:
      id: 'closed'
      doc: 'Closed'
  market_state:
    1:
      id: 'pre_opening'
      doc: 'Pre Opening'
    2:
      id: 'early_trading_session'
      doc: 'Early Trading Session'
    3:
      id: 'regular_trading_session'
      doc: 'Regular Trading Session'
    4:
      id: 'late_trading_session'
      doc: 'Late Trading Session'
  short_sale_restriction:
    0x59:
      id: 'short_sale_restriction_is_in_effect'
      doc: 'Short Sale Restriction Is In Effect'
    0x4e:
      id: 'short_sale_restriction_is_not_in_effect'
      doc: 'Short Sale Restriction Is Not In Effect'
  order_side:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'
  order_position:
    0:
      id: 'kept_position'
      doc: 'Order kept its position in the book'
    1:
      id: 'lost_position'
      doc: 'Order lost its position in the book'
  esesm_packet_type:
    0x73:
      id: 'sequenced_data_packet'
      doc: 'ESesM sequenced data packet'
    0x55:
      id: 'unsequenced_data_packet'
      doc: 'ESesM unsequenced data packet'
    0x6c:
      id: 'login_request'
      doc: 'ESesM Login Request'
    0x72:
      id: 'login_response'
      doc: 'ESesM Login Response'
    0x63:
      id: 'synchronization_complete'
      doc: 'ESesM Synchronization Complete'
    0x61:
      id: 'retransmission_request'
      doc: 'ESesM Retransmission Request'
    0x58:
      id: 'logout_request'
      doc: 'ESesM Logout Request'
    0x47:
      id: 'goodbye_packet'
      doc: 'ESesM GoodBye Packet'
    0x75:
      id: 'trading_session_update'
      doc: 'ESesM Trading Session Update'
    0x30:
      id: 'server_heartbeat'
      doc: 'ESesM Server Heartbeat'
    0x31:
      id: 'client_heartbeat'
      doc: 'ESesM Client Heartbeat'
    0x54:
      id: 'test_packet'
      doc: 'ESesM Test Packet'
  unsequenced_message_type:
    0x52:
      id: 'refresh_request_message'
      doc: 'Sent by the firm over the DoM Retransmission Interface (ESeSM Unsequenced Data Packet) to request a Last Value Refresh of a particular data set identified by Refresh Message Type.'
    0x72:
      id: 'refresh_response_message'
      doc: 'Sent by MIAX Pearl Equities over the DoM Retransmission Interface (ESeSM Unsequenced Data Packet) carrying one Application Message that satisfies a previous Refresh Request.'
    0x45:
      id: 'end_of_refresh_notification_message'
      doc: 'Sent by MIAX Pearl Equities over the DoM Retransmission Interface (ESeSM Unsequenced Data Packet) when the refresh response is complete.'
  refresh_message_type:
    0x53:
      id: 'symbol_update_refresh'
      doc: 'Symbol Update Refresh'
    0x74:
      id: 'security_trading_status_refresh'
      doc: 'Security Trading Status Refresh'
    0x73:
      id: 'system_state_refresh'
      doc: 'System State Refresh'
    0x4f:
      id: 'order_book_refresh'
      doc: 'Order Book Refresh'
  login_status:
    0x20:
      id: 'successful'
      doc: 'Successful'
    0x53:
      id: 'invalid_trading_session_requested'
      doc: 'Invalid trading session requested for the Matching Engine'
    0x4e:
      id: 'invalid_start_sequence_number_requested'
      doc: 'Invalid start sequence number requested for the Matching Engine'
    0x55:
      id: 'no_active_trading_session_exists'
      doc: 'No active trading session exists for the Matching Engine, Matching Engine unavailable'
    0x58:
      id: 'rejected'
      doc: 'Invalid Username/Computer ID combination'
    0x49:
      id: 'incompatible_session_protocol_version'
      doc: 'Incompatible Session protocol version'
    0x41:
      id: 'incompatible_application_protocol_version'
      doc: 'Incompatible Application protocol version'
    0x43:
      id: 'invalid_number_of_matching_engines_specified_in_login_request'
      doc: 'Invalid Number of Matching Engines specified in Login Request'
    0x4c:
      id: 'request_rejected_because_client_already_logged_in'
      doc: 'Request rejected because client already logged in'
  logout_reason:
    0x20:
      id: 'graceful_logout'
      doc: 'Graceful Logout (Done for now)'
    0x42:
      id: 'bad_packet'
      doc: 'Bad ESesM Packet'
    0x4c:
      id: 'timed_out'
      doc: 'Timed out waiting for Login Packet'
    0x41:
      id: 'application_terminating_connection'
      doc: 'Application terminating connection'
  goodbye_reason:
    0x42:
      id: 'bad_packet'
      doc: 'Bad ESesM Packet'
    0x4c:
      id: 'timed_out'
      doc: 'Timed out waiting for Login Packet'
    0x41:
      id: 'application_terminating_connection'
      doc: 'Application terminating connection'

