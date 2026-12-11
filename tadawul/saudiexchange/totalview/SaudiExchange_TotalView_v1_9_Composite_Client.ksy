# ---------------------------------------------------------------------
# Kaitai struct definition for: Tadawul SaudiExchange TotalView Itch v1.9.Composite
#
# Protocol:
#   Organization: Saudi Exchange
#   Protocol: TotalView Itch
#   Encoding: Itch
#   Version: 1.9.Composite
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
  id: tadawul_saudiexchange_totalview_itch_v1_9_composite_client
  title: Tadawul SaudiExchange TotalView Itch v1.9.Composite
  license: MIT-0
  endian: be

doc: 'Saudi Exchange Saudi Exchange TotalView Itch Itch v1.9.Composite'

seq:
  - id: client_soup_bin_tcp_packet
    type: client_soup_bin_tcp_packet_struct
    repeat: eos
    doc: 'Soup Bin Tcp Packet sent by the client'

types:
  client_soup_bin_tcp_packet_struct:
    seq:
      - id: client_packet_header
        type: client_packet_header
        doc: 'Packet header of a packet sent by the client'
      - id: client_payload
        size: client_packet_header.packet_length + 2 - 3
        type:
          switch-on: client_packet_header.client_packet_type
          cases:
            'client_packet_type::debug_packet': debug_packet
            'client_packet_type::login_request_packet': login_request_packet
            'client_packet_type::unsequenced_data_packet': unsequenced_data_packet
  client_packet_header:
    seq:
      - id: packet_length
        type: u2
        doc: 'Length of data message not including this field'
      - id: client_packet_type
        type: u1
        enum: client_packet_type
        doc: 'Code identifying this packet type sent by the client'
  debug_packet:
    seq:
      - id: debug_text
        type: str
        size: _parent.client_packet_header.packet_length - 1
        encoding: ASCII
        doc: 'Free form human readable text'
  login_request_packet:
    seq:
      - id: username
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Session username'
      - id: password
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Login password'
      - id: requested_session
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Specifies the session the client would like to log into, or all blanks to log into the currently active session'
      - id: requested_sequence_number
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message'
  unsequenced_data_packet:
    seq:
      - id: unsequenced_message_type
        type: str
        size: 1
        encoding: ASCII
        doc: 'Value identifying unsequenced message type'
      - id: unsequenced_message
        size: _parent.client_packet_header.packet_length - 2
        doc: 'The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it'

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
    0x41:
      id: 'add_order_message'
      doc: 'An order has been added to the book.'
    0x45:
      id: 'order_executed_message'
      doc: 'An order in the book has been traded at its resting Price.'
    0x43:
      id: 'order_executed_with_price_message'
      doc: 'An order in the book has been traded at the specified Price.'
    0x50:
      id: 'trade_message'
      doc: 'A quantity not published in the book has been traded.'
    0x44:
      id: 'order_delete_message'
      doc: 'An order in the book has been removed.'
    0x55:
      id: 'order_replace_message'
      doc: 'An order in the book has been updated.'
    0x49:
      id: 'indicative_price_quantity_message'
      doc: 'Theoretical Opening Price has changed for a book.'
    0x58:
      id: 'orderbook_price_message'
      doc: 'A reference/close/settlement price has changed for a book.'
    0x59:
      id: 'index_member_directory_message'
      doc: 'Provides a member of an Index.'
    0x5a:
      id: 'index_value_message'
      doc: 'The value of an Index has been updated.'
    0x51:
      id: 'best_bid_offer_message'
      doc: 'The top-of-book has changed for an Orderbook.'
    0x4e:
      id: 'news_message'
      doc: 'A News item has been published by the exchange.'
  event_code:
    0x4f:
      id: 'start_of_messages'
      doc: 'This is the first message sent'
    0x53:
      id: 'start_of_system_hours'
      doc: 'Start Of System Hours'
    0x51:
      id: 'start_of_market_hours'
      doc: 'Indicates the Exchange is in continuous trading'
    0x4d:
      id: 'end_of_market_hours'
      doc: 'End of Trading session'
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
      id: 'end_of_system_hours'
      doc: 'It indicates that the Exchange is closed'
    0x43:
      id: 'end_of_messages'
      doc: 'Last message sent'
    0x42:
      id: 'start_of_buy_in_session'
      doc: 'Start Of Buy In Session'
    0x63:
      id: 'buy_in_cutoff'
      doc: 'Indicates that Market is open for orders to match Buy-in orders'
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
      id: 'rejoin'
      doc: 'Sent for an OrderBook that is synchronising back with its group'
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
      id: 'active'
      doc: 'Active'
  trading_action_reason:
    0x4e:
      id: 'normal'
      doc: 'Normal'
    0x48:
      id: 'volatility_auction'
      doc: 'Volatility Auction'
  side:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'
  trade_indicator:
    0x41:
      id: 'auto_match'
      doc: 'Auto Match'
    0x42:
      id: 'auto_match_small_trade'
      doc: 'Auto Match Small Trade'
    0x50:
      id: 'non_crossing_off_market_trade'
      doc: 'Non Crossing Off Market Trade'
    0x70:
      id: 'crossing_off_market_trade'
      doc: 'Crossing Off Market Trade'
    0x53:
      id: 'non_crossing_off_market_small_trade'
      doc: 'Non Crossing Off Market Small Trade'
    0x73:
      id: 'crossing_off_market_small_trade'
      doc: 'Crossing Off Market Small Trade'
    0x4f:
      id: 'non_crossing_on_market_negotiated_deal'
      doc: 'Non Crossing On Market Negotiated Deal'
    0x6f:
      id: 'crossing_on_market_negotiated_deal'
      doc: 'Crossing On Market Negotiated Deal'
  printable:
    0x4e:
      id: 'non_printable'
      doc: 'Non Printable'
    0x59:
      id: 'printable'
      doc: 'Printable'
  cross_type:
    0x4f:
      id: 'opening_auction_pre_open'
      doc: 'Opening Auction Pre Open'
    0x49:
      id: 'intraday_auction'
      doc: 'Intraday Auction'
    0x43:
      id: 'closing_auction_pre_close'
      doc: 'Closing Auction Pre Close'
    0x20:
      id: 'no_auction'
      doc: 'No Auction'
  price_type:
    0x43:
      id: 'close_price'
      doc: 'Close Price'
    0x52:
      id: 'reference_price'
      doc: 'Reference Price'
    0x53:
      id: 'static_reference_price'
      doc: 'Static Reference Price'
    0x64:
      id: 'static_limit_price_down'
      doc: 'Static Limit Price Down'
    0x75:
      id: 'static_limit_price_up'
      doc: 'Static Limit Price Up'
    0x4c:
      id: 'settlement_price'
      doc: 'Settlement Price'
    0x54:
      id: 'last_trade_price'
      doc: 'Last Trade Price'
  orderbook_price_reason:
    0x20:
      id: 'reserved_for_future_use'
      doc: 'Reserved For Future Use'

