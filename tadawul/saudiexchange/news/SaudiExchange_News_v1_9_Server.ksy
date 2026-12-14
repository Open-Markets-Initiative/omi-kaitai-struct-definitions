# ---------------------------------------------------------------------
# Kaitai struct definition for: Tadawul SaudiExchange News Itch v1.9
#
# Protocol:
#   Organization: Saudi Exchange
#   Protocol: News Itch
#   Encoding: Itch
#   Version: 1.9
#   Date: 4/3/2025
#   Specification: Tadawul Specification - X-stream ITCH Specification v1-9_released.pdf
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
  id: tadawul_saudiexchange_news_itch_v1_9_server
  title: Tadawul SaudiExchange News Itch v1.9
  license: MIT-0
  endian: be

doc: 'Saudi Exchange Saudi Exchange News Itch Itch v1.9'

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
            'sequenced_message_type::timestamp_seconds_message': timestamp_seconds_message
            'sequenced_message_type::system_event_message': system_event_message
            'sequenced_message_type::price_tick_size_message': price_tick_size_message
            'sequenced_message_type::quantity_tick_size_message': quantity_tick_size_message
            'sequenced_message_type::orderbook_directory_message': orderbook_directory_message
            'sequenced_message_type::orderbook_trading_action_message': orderbook_trading_action_message
            'sequenced_message_type::news_message': news_message
  timestamp_seconds_message:
    seq:
      - id: second
        type: second_timestamp
        doc: 'Number of seconds since midnight of the start of the trading day (see section 5.1). Seconds since Midnight epoch'
  system_event_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanoseconds since last Time Stamp seconds message (see section 5.1). Nanoseconds since Second epoch'
      - id: group
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'ID for symbol grouping (i.e. Board). Will be blank (i.e. padded with spaces) if the event applies at system level (i.e. it does not apply to a Group)'
      - id: event_code
        type: u1
        enum: event_code
        doc: 'System Event Codes'
      - id: orderbook
        type: u4
        doc: 'Used to identify if the event applies to a single orderbook within the Group. Set to 0 if the event does not apply at Orderbook level'
  price_tick_size_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanoseconds since last Time Stamp seconds message (see section 5.1). Nanoseconds since Second epoch'
      - id: price_tick_size_table_id
        type: u4
        doc: 'Indicates the Tick Size Table id. Referenced by Orderbook Directory [R] messages'
      - id: price_tick_size
        type: u4
        doc: 'Size of the Price Tick. Uses Price Decimals'
      - id: price_start
        type: u4
        doc: 'Start of Price for this Tick Size (i.e. Tick Size applies at and above this Price). Uses Price Decimals'
  quantity_tick_size_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanoseconds since last Time Stamp seconds message (see section 5.1). Nanoseconds since Second epoch'
      - id: quantity_tick_size_table_id
        type: u4
        doc: 'Indicates the Tick Size Table id. Referenced by Orderbook Directory [R] messages'
      - id: quantity_tick_size
        type: u8
        doc: 'Size of the Quantity Tick'
      - id: quantity_start
        type: u8
        doc: 'Start of Quantity for this Tick Size (i.e. Tick Size applies at and above this Quantity)'
  orderbook_directory_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanoseconds since last Time Stamp seconds message (see section 5.1). Nanoseconds since Second epoch'
      - id: orderbook
        type: u4
        doc: 'Used to identify if the event applies to a single orderbook within the Group. Set to 0 if the event does not apply at Orderbook level'
      - id: isin
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN code'
      - id: sec_code
        type: str
        size: 100
        encoding: ASCII
        pad-right: 0x20
        doc: 'Security code'
      - id: currency
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading currency'
      - id: group
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'ID for symbol grouping (i.e. Board). Will be blank (i.e. padded with spaces) if the event applies at system level (i.e. it does not apply to a Group)'
      - id: minimum_quantity
        type: u8
        doc: 'Minimum Quantity'
      - id: quantity_tick_size_table_id
        type: u4
        doc: 'Indicates the Tick Size Table id. Referenced by Orderbook Directory [R] messages'
      - id: price_tick_size_table_id
        type: u4
        doc: 'Indicates the Tick Size Table id. Referenced by Orderbook Directory [R] messages'
      - id: price_decimals
        type: u4
        doc: 'The number of decimals for Price values in subsequent messages for this Orderbook'
      - id: delisting_or_maturity_date
        type: yyyymmdd_date_nullable
        doc: 'YYYYMMDD. Nullable, No Value = 0'
      - id: quotation_basis
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Quotation Basis indicator. Blank if not set'
      - id: instrument
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The instrument type code'
      - id: underlying_orderbook
        type: u4_x0_nullable
        doc: 'Unique orderbook for underlying market identifier. Nullable, No Value = 0'
      - id: strike_price
        type: u4_x7fffffff_nullable
        doc: 'The strike price for the Option. This field uses the StrikePriceDecimal field for decoding (Refer to section 2.1). Nullable, No Value = 2147483647'
      - id: strike_interval
        type: u4
        doc: 'The strike price interval for the Option. A strike price interval describes the minimum price step for strike price. A value of 0.05 means a strike price of 1.05 or 1.10 is valid, not 1.01. This field uses the StrikePriceDecimal field for decoding (Refer to section 2.1)'
      - id: strike_price_decimal
        type: u4
        doc: 'The number of decimals for the StrikePrice and StrikeInterval fields in this message'
      - id: put_call
        type: u1
        enum: put_call
        doc: '''P'' for put, ''C'' for call options. ''<space>'' for no put or call'
      - id: yield_decimals
        type: u4
        doc: 'The number of decimals for Yield values in subsequent messages for this Orderbook'
      - id: open_interest
        type: u4
        doc: 'The level of Open Interest for the security'
  orderbook_trading_action_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanoseconds since last Time Stamp seconds message (see section 5.1). Nanoseconds since Second epoch'
      - id: orderbook
        type: u4
        doc: 'Used to identify if the event applies to a single orderbook within the Group. Set to 0 if the event does not apply at Orderbook level'
      - id: trading_state
        type: u1
        enum: trading_state
        doc: 'Current trading state for orderbook'
      - id: trading_action_reason
        type: u1
        enum: trading_action_reason
        doc: 'Trading Action Reasons'
  news_message:
    seq:
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'Nanoseconds since last Time Stamp seconds message (see section 5.1). Nanoseconds since Second epoch'
      - id: orderbook
        type: u4
        doc: 'Used to identify if the event applies to a single orderbook within the Group. Set to 0 if the event does not apply at Orderbook level'
      - id: news_id
        type: u4
        doc: 'Unique news item identifier'
      - id: language_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Indicates the language in which the news is sent. ''AR'' = Arabic. ''EN'' = English'
      - id: title
        type: str
        terminator: 0
        encoding: ASCII
        doc: 'News Title. Maximum 80 characters plus null terminator'
      - id: reference
        type: str
        terminator: 0
        encoding: ASCII
        doc: 'Reference for news item associated object (e.g. a URL, file pathname). Maximum 200 characters plus null terminator'
      - id: news_text
        type: str
        terminator: 0
        encoding: ASCII
        doc: 'News data. Maximum 810 characters plus null terminator'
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
  yyyymmdd_date_nullable:
    seq:
      - id: value
        type: yyyymmdd_date
    instances:
      is_null:
        value: value.packed == 0
  u4_x0_nullable:
    seq:
      - id: value
        type: u4
    instances:
      is_null:
        value: value == 0
  u4_x7fffffff_nullable:
    seq:
      - id: value
        type: u4
    instances:
      is_null:
        value: value == 2147483647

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
      doc: 'Number of seconds since midnight of the start of the trading day.'
    0x53:
      id: 'system_event_message'
      doc: 'Trading system event has been triggered.'
    0x4c:
      id: 'price_tick_size_message'
      doc: 'Price tick table for one or more Orderbooks.'
    0x4d:
      id: 'quantity_tick_size_message'
      doc: 'Quantity tick table for one or more Orderbooks.'
    0x52:
      id: 'orderbook_directory_message'
      doc: 'Reference data for an Orderbook.'
    0x48:
      id: 'orderbook_trading_action_message'
      doc: 'Suspension/unsuspension of an Orderbook.'
    0x4e:
      id: 'news_message'
      doc: 'A News item has been published by the exchange.'
  event_code:
    0x4f:
      id: 'start_of_messages_this_is_the_first_message_sent'
      doc: 'Start Of Messages This Is The First Message Sent'
    0x53:
      id: 'start_of_system_hours'
      doc: 'Start Of System Hours'
    0x51:
      id: 'start_of_market_hours_trading_session_it_indicates_the_exchange_is_in_continuous_trading'
      doc: 'Start Of Market Hours Trading Session It Indicates The Exchange Is In Continuous Trading'
    0x4d:
      id: 'end_of_market_hours_end_of_trading_session'
      doc: 'End Of Market Hours End Of Trading Session'
    0x56:
      id: 'scheduled_auction_starts'
      doc: 'Scheduled Auction Starts'
    0x55:
      id: 'scheduled_auction_ends'
      doc: 'Scheduled Auction Ends'
    0x54:
      id: 'trade_at_last_session_starts'
      doc: 'Trade At Last Session Starts'
    0x45:
      id: 'end_of_system_hours_it_indicates_that_the_exchange_is_closed'
      doc: 'End Of System Hours It Indicates That The Exchange Is Closed'
    0x43:
      id: 'end_of_messages_last_message_sent'
      doc: 'End Of Messages Last Message Sent'
    0x42:
      id: 'start_of_buy_in_session'
      doc: 'Start Of Buy In Session'
    0x63:
      id: 'buy_in_cutoff_indicates_that_market_is_open_for_orders_to_match_buy_in_orders'
      doc: 'Buy In Cutoff Indicates That Market Is Open For Orders To Match Buy In Orders'
    0x62:
      id: 'end_of_buy_in_session'
      doc: 'End Of Buy In Session'
    0x4e:
      id: 'start_of_negdeal_only_session'
      doc: 'Start Of Negdeal Only Session'
    0x6e:
      id: 'start_of_nd_no_tplus_0_session'
      doc: 'Start Of Nd No Tplus 0 Session'
    0x49:
      id: 'rejoin_sent_for_an_order_book_that_is_synchronising_back_with_its_group_see_section_58_for_more_information'
      doc: 'Rejoin Sent For An Order Book That Is Synchronising Back With Its Group See Section 5.8 For More Information'
  put_call:
    0x50:
      id: 'put'
      doc: 'Put'
    0x43:
      id: 'call'
      doc: 'Call'
    0x20:
      id: 'no_put_or_call'
      doc: 'No Put Or Call'
  trading_state:
    0x56:
      id: 'suspended'
      doc: 'Suspended'
    0x54:
      id: 'not_suspended_active'
      doc: 'Not Suspended Active'
  trading_action_reason:
    0x4e:
      id: 'normal'
      doc: 'Normal'
    0x48:
      id: 'volatility_auction'
      doc: 'Volatility Auction'

