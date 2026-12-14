# ---------------------------------------------------------------------
# Kaitai struct definition for: Nasdaq PsxEquities Drop AsciiDrop v2.2
#
# Protocol:
#   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
#   Protocol: Drop
#   Encoding: Ascii Drop
#   Version: 2.2
#   Date: 11/07/2011
#   Specification: psxdrop.pdf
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
  id: nasdaq_psxequities_drop_asciidrop_v2_2_server
  title: Nasdaq PsxEquities Drop AsciiDrop v2.2
  license: MIT-0
  endian: be

doc: 'National Association of Securities Dealers Automated Quotations (Nasdaq) Nasdaq PSX Drop AsciiDrop v2.2'
doc-ref: https://www.nasdaqtrader.com/content/technicalsupport/specifications/TradingProducts/psxdrop.pdf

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
        doc: 'Time Stamp and Type opening every Drop message line'
      - id: sequenced_message
        type:
          switch-on: sequenced_message_header.message_type
          cases:
            'message_type::new_order_accepted_message': new_order_accepted_message
            'message_type::existing_order_executed_message': existing_order_executed_message
            'message_type::existing_order_canceled_message': existing_order_canceled_message
            'message_type::previous_execution_broken_message': previous_execution_broken_message
            'message_type::existing_order_replaced_message': existing_order_replaced_message
  sequenced_message_header:
    seq:
      - id: time_stamp
        type: str
        size: 9
        encoding: ASCII
        pad-right: 0x20
        doc: 'The time the event occurred, seconds past midnight Eastern with a written decimal point and three decimals (milliseconds)'
      - id: comma
        type: str
        size: 1
        encoding: ASCII
        doc: 'Field separator'
      - id: message_type
        type: u1
        enum: message_type
        doc: 'The event the line reports'
  new_order_accepted_message:
    seq:
      - id: separator_1
        size: 1
        doc: 'Field separator'
      - id: source
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'The source of the order. Typically the account of the OUCH port used to enter the order, but can also have the special value "$PHON " for orders received via the phone desk'
      - id: separator_2
        size: 1
        doc: 'Field separator'
      - id: user
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form User field as specified by the order entry firm when the order was entered'
      - id: separator_3
        size: 1
        doc: 'Field separator'
      - id: token
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form Token field as specified by the order entry firm when the order was entered'
      - id: separator_4
        size: 1
        doc: 'Field separator'
      - id: replaced_token
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form Token field as specified by the order entry firm when the order was entered. Only used on a replaced message'
      - id: separator_5
        size: 1
        doc: 'Field separator'
      - id: buy_sell
        type: u1
        enum: buy_sell
        doc: 'The side of the trade executed'
      - id: separator_6
        size: 1
        doc: 'Field separator'
      - id: shares
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'For a new order accept, the total number of shares entered; for a cancel, the incremental number of shares canceled; for an execution, the incremental number of shares executed in this trade; for a broken execution, the number of shares in the previously transmitted execution'
      - id: separator_7
        size: 1
        doc: 'Field separator'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'The stock symbol'
      - id: separator_8
        size: 1
        doc: 'Field separator'
      - id: price
        type: str
        size: 11
        encoding: ASCII
        pad-right: 0x20
        doc: 'For a new order accepted, the limit price of the order; for an execution, the execution price; for a cancel, the limit price of the open order'
      - id: separator_9
        size: 1
        doc: 'Field separator'
      - id: firm
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'The order entry firm'
      - id: separator_10
        size: 1
        doc: 'Field separator'
      - id: reference
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The order unique reference number assigned by Nasdaq to this order'
      - id: separator_11
        size: 1
        doc: 'Field separator'
      - id: match_number
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The match number assigned by Nasdaq to this trade. Each match consists of an execution between a buy order and a sell order'
      - id: separator_12
        size: 1
        doc: 'Field separator'
      - id: capacity
        type: u1
        enum: capacity
        doc: 'The capacity as specified by the order entry firm'
      - id: separator_13
        size: 1
        doc: 'Field separator'
      - id: liquidity_code
        type: u1
        enum: liquidity_code
        doc: 'For execution messages, the liquidity code value'
      - id: separator_14
        size: 1
        doc: 'Field separator'
      - id: clearing_code
        type: u1
        enum: clearing_code
        doc: 'The clearing path this trade will take'
  existing_order_executed_message:
    seq:
      - id: separator_1
        size: 1
        doc: 'Field separator'
      - id: source
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'The source of the order. Typically the account of the OUCH port used to enter the order, but can also have the special value "$PHON " for orders received via the phone desk'
      - id: separator_2
        size: 1
        doc: 'Field separator'
      - id: user
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form User field as specified by the order entry firm when the order was entered'
      - id: separator_3
        size: 1
        doc: 'Field separator'
      - id: token
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form Token field as specified by the order entry firm when the order was entered'
      - id: separator_4
        size: 1
        doc: 'Field separator'
      - id: replaced_token
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form Token field as specified by the order entry firm when the order was entered. Only used on a replaced message'
      - id: separator_5
        size: 1
        doc: 'Field separator'
      - id: buy_sell
        type: u1
        enum: buy_sell
        doc: 'The side of the trade executed'
      - id: separator_6
        size: 1
        doc: 'Field separator'
      - id: shares
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'For a new order accept, the total number of shares entered; for a cancel, the incremental number of shares canceled; for an execution, the incremental number of shares executed in this trade; for a broken execution, the number of shares in the previously transmitted execution'
      - id: separator_7
        size: 1
        doc: 'Field separator'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'The stock symbol'
      - id: separator_8
        size: 1
        doc: 'Field separator'
      - id: price
        type: str
        size: 11
        encoding: ASCII
        pad-right: 0x20
        doc: 'For a new order accepted, the limit price of the order; for an execution, the execution price; for a cancel, the limit price of the open order'
      - id: separator_9
        size: 1
        doc: 'Field separator'
      - id: firm
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'The order entry firm'
      - id: separator_10
        size: 1
        doc: 'Field separator'
      - id: reference
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The order unique reference number assigned by Nasdaq to this order'
      - id: separator_11
        size: 1
        doc: 'Field separator'
      - id: match_number
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The match number assigned by Nasdaq to this trade. Each match consists of an execution between a buy order and a sell order'
      - id: separator_12
        size: 1
        doc: 'Field separator'
      - id: capacity
        type: u1
        enum: capacity
        doc: 'The capacity as specified by the order entry firm'
      - id: separator_13
        size: 1
        doc: 'Field separator'
      - id: liquidity_code
        type: u1
        enum: liquidity_code
        doc: 'For execution messages, the liquidity code value'
      - id: separator_14
        size: 1
        doc: 'Field separator'
      - id: clearing_code
        type: u1
        enum: clearing_code
        doc: 'The clearing path this trade will take'
  existing_order_canceled_message:
    seq:
      - id: separator_1
        size: 1
        doc: 'Field separator'
      - id: source
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'The source of the order. Typically the account of the OUCH port used to enter the order, but can also have the special value "$PHON " for orders received via the phone desk'
      - id: separator_2
        size: 1
        doc: 'Field separator'
      - id: user
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form User field as specified by the order entry firm when the order was entered'
      - id: separator_3
        size: 1
        doc: 'Field separator'
      - id: token
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form Token field as specified by the order entry firm when the order was entered'
      - id: separator_4
        size: 1
        doc: 'Field separator'
      - id: replaced_token
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form Token field as specified by the order entry firm when the order was entered. Only used on a replaced message'
      - id: separator_5
        size: 1
        doc: 'Field separator'
      - id: buy_sell
        type: u1
        enum: buy_sell
        doc: 'The side of the trade executed'
      - id: separator_6
        size: 1
        doc: 'Field separator'
      - id: shares
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'For a new order accept, the total number of shares entered; for a cancel, the incremental number of shares canceled; for an execution, the incremental number of shares executed in this trade; for a broken execution, the number of shares in the previously transmitted execution'
      - id: separator_7
        size: 1
        doc: 'Field separator'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'The stock symbol'
      - id: separator_8
        size: 1
        doc: 'Field separator'
      - id: price
        type: str
        size: 11
        encoding: ASCII
        pad-right: 0x20
        doc: 'For a new order accepted, the limit price of the order; for an execution, the execution price; for a cancel, the limit price of the open order'
      - id: separator_9
        size: 1
        doc: 'Field separator'
      - id: firm
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'The order entry firm'
      - id: separator_10
        size: 1
        doc: 'Field separator'
      - id: reference
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The order unique reference number assigned by Nasdaq to this order'
      - id: separator_11
        size: 1
        doc: 'Field separator'
      - id: match_number
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The match number assigned by Nasdaq to this trade. Each match consists of an execution between a buy order and a sell order'
      - id: separator_12
        size: 1
        doc: 'Field separator'
      - id: capacity
        type: u1
        enum: capacity
        doc: 'The capacity as specified by the order entry firm'
      - id: separator_13
        size: 1
        doc: 'Field separator'
      - id: liquidity_code
        type: u1
        enum: liquidity_code
        doc: 'For execution messages, the liquidity code value'
      - id: separator_14
        size: 1
        doc: 'Field separator'
      - id: clearing_code
        type: u1
        enum: clearing_code
        doc: 'The clearing path this trade will take'
  previous_execution_broken_message:
    seq:
      - id: separator_1
        size: 1
        doc: 'Field separator'
      - id: source
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'The source of the order. Typically the account of the OUCH port used to enter the order, but can also have the special value "$PHON " for orders received via the phone desk'
      - id: separator_2
        size: 1
        doc: 'Field separator'
      - id: user
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form User field as specified by the order entry firm when the order was entered'
      - id: separator_3
        size: 1
        doc: 'Field separator'
      - id: token
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form Token field as specified by the order entry firm when the order was entered'
      - id: separator_4
        size: 1
        doc: 'Field separator'
      - id: replaced_token
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form Token field as specified by the order entry firm when the order was entered. Only used on a replaced message'
      - id: separator_5
        size: 1
        doc: 'Field separator'
      - id: buy_sell
        type: u1
        enum: buy_sell
        doc: 'The side of the trade executed'
      - id: separator_6
        size: 1
        doc: 'Field separator'
      - id: shares
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'For a new order accept, the total number of shares entered; for a cancel, the incremental number of shares canceled; for an execution, the incremental number of shares executed in this trade; for a broken execution, the number of shares in the previously transmitted execution'
      - id: separator_7
        size: 1
        doc: 'Field separator'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'The stock symbol'
      - id: separator_8
        size: 1
        doc: 'Field separator'
      - id: price
        type: str
        size: 11
        encoding: ASCII
        pad-right: 0x20
        doc: 'For a new order accepted, the limit price of the order; for an execution, the execution price; for a cancel, the limit price of the open order'
      - id: separator_9
        size: 1
        doc: 'Field separator'
      - id: firm
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'The order entry firm'
      - id: separator_10
        size: 1
        doc: 'Field separator'
      - id: reference
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The order unique reference number assigned by Nasdaq to this order'
      - id: separator_11
        size: 1
        doc: 'Field separator'
      - id: match_number
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The match number assigned by Nasdaq to this trade. Each match consists of an execution between a buy order and a sell order'
      - id: separator_12
        size: 1
        doc: 'Field separator'
      - id: capacity
        type: u1
        enum: capacity
        doc: 'The capacity as specified by the order entry firm'
      - id: separator_13
        size: 1
        doc: 'Field separator'
      - id: liquidity_code
        type: u1
        enum: liquidity_code
        doc: 'For execution messages, the liquidity code value'
      - id: separator_14
        size: 1
        doc: 'Field separator'
      - id: clearing_code
        type: u1
        enum: clearing_code
        doc: 'The clearing path this trade will take'
  existing_order_replaced_message:
    seq:
      - id: separator_1
        size: 1
        doc: 'Field separator'
      - id: source
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'The source of the order. Typically the account of the OUCH port used to enter the order, but can also have the special value "$PHON " for orders received via the phone desk'
      - id: separator_2
        size: 1
        doc: 'Field separator'
      - id: user
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form User field as specified by the order entry firm when the order was entered'
      - id: separator_3
        size: 1
        doc: 'Field separator'
      - id: token
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form Token field as specified by the order entry firm when the order was entered'
      - id: separator_4
        size: 1
        doc: 'Field separator'
      - id: replaced_token
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The free form Token field as specified by the order entry firm when the order was entered. Only used on a replaced message'
      - id: separator_5
        size: 1
        doc: 'Field separator'
      - id: buy_sell
        type: u1
        enum: buy_sell
        doc: 'The side of the trade executed'
      - id: separator_6
        size: 1
        doc: 'Field separator'
      - id: shares
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'For a new order accept, the total number of shares entered; for a cancel, the incremental number of shares canceled; for an execution, the incremental number of shares executed in this trade; for a broken execution, the number of shares in the previously transmitted execution'
      - id: separator_7
        size: 1
        doc: 'Field separator'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'The stock symbol'
      - id: separator_8
        size: 1
        doc: 'Field separator'
      - id: price
        type: str
        size: 11
        encoding: ASCII
        pad-right: 0x20
        doc: 'For a new order accepted, the limit price of the order; for an execution, the execution price; for a cancel, the limit price of the open order'
      - id: separator_9
        size: 1
        doc: 'Field separator'
      - id: firm
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'The order entry firm'
      - id: separator_10
        size: 1
        doc: 'Field separator'
      - id: reference
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The order unique reference number assigned by Nasdaq to this order'
      - id: separator_11
        size: 1
        doc: 'Field separator'
      - id: match_number
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'The match number assigned by Nasdaq to this trade. Each match consists of an execution between a buy order and a sell order'
      - id: separator_12
        size: 1
        doc: 'Field separator'
      - id: capacity
        type: u1
        enum: capacity
        doc: 'The capacity as specified by the order entry firm'
      - id: separator_13
        size: 1
        doc: 'Field separator'
      - id: liquidity_code
        type: u1
        enum: liquidity_code
        doc: 'For execution messages, the liquidity code value'
      - id: separator_14
        size: 1
        doc: 'Field separator'
      - id: clearing_code
        type: u1
        enum: clearing_code
        doc: 'The clearing path this trade will take'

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
    0x41:
      id: 'new_order_accepted_message'
      doc: 'New order accepted.'
    0x45:
      id: 'existing_order_executed_message'
      doc: 'Existing order executed.'
    0x58:
      id: 'existing_order_canceled_message'
      doc: 'Existing order canceled.'
    0x42:
      id: 'previous_execution_broken_message'
      doc: 'Previous execution broken.'
    0x55:
      id: 'existing_order_replaced_message'
      doc: 'Existing order replaced.'
  buy_sell:
    0x42:
      id: 'bought'
      doc: 'B = Bought'
    0x53:
      id: 'sold'
      doc: 'S = Sold'
    0x54:
      id: 'sold_short'
      doc: 'T = Sold Short'
    0x45:
      id: 'sold_short_exempt'
      doc: 'E = Sold Short Exempt'
  capacity:
    0x41:
      id: 'agency'
      doc: 'A = Agency'
    0x50:
      id: 'principal'
      doc: 'P = Principal'
    0x52:
      id: 'riskless'
      doc: 'R = Riskless'
  liquidity_code:
    0x41:
      id: 'added'
      doc: 'A = Added'
    0x52:
      id: 'removed'
      doc: 'R = Removed'
    0x56:
      id: 'displayed_added_liquidity_with_original_order_size_of_greater_than_or_equal_to_2000_shares'
      doc: 'V = Displayed added liquidity with original order size of greater than or equal to 2,000 shares'
    0x58:
      id: 'routed'
      doc: 'X = Routed'
    0x44:
      id: 'dot'
      doc: 'D = DOT'
    0x46:
      id: 'added_or_opening_trade_on_nyse'
      doc: 'F = Added or Opening Trade (on NYSE)'
    0x47:
      id: 'odd_lot_or_on_close_order_on_nyse'
      doc: 'G = Odd Lot or On-Close order (on NYSE)'
    0x4f:
      id: 'opening_cross_billable'
      doc: 'O = Opening Cross (billable)'
    0x4d:
      id: 'opening_cross_non_billable'
      doc: 'M = Opening Cross (non-billable)'
    0x43:
      id: 'closing_cross_billable'
      doc: 'C = Closing Cross (billable)'
    0x4c:
      id: 'closing_cross_non_billable'
      doc: 'L = Closing Cross (non-billable)'
    0x48:
      id: 'halt_ipo_cross_billable'
      doc: 'H = Halt/IPO Cross (billable)'
    0x4b:
      id: 'halt_ipo_cross_non_billable'
      doc: 'K = Halt/IPO Cross (non-billable)'
    0x49:
      id: 'intraday_and_post_market_crosses'
      doc: 'I = Intraday and post-market crosses'
    0x4a:
      id: 'non_displayed_and_added_liquidity'
      doc: 'J = Non-displayed and added liquidity'
    0x59:
      id: 're_routed_by_nyse'
      doc: 'Y = Re-Routed by NYSE'
    0x53:
      id: 'odd_lot_execution_on_nyse'
      doc: 'S = Odd Lot Execution (on NYSE)'
    0x55:
      id: 'added_liquidity_on_nyse'
      doc: 'U = Added Liquidity (On NYSE)'
    0x42:
      id: 'routed_to_bx'
      doc: 'B = Routed to BX'
    0x45:
      id: 'nyse_other'
      doc: 'E = NYSE Other'
    0x50:
      id: 'routed_to_psx'
      doc: 'P = Routed to PSX'
    0x54:
      id: 'opening_trade_on_arca'
      doc: 'T = Opening Trade (on ARCA)'
    0x5a:
      id: 'on_close_order_on_arca'
      doc: 'Z = On-Close order (on ARCA)'
    0x39:
      id: 'added_displayed_using_minimum_life_order_type'
      doc: '9 = Added (displayed) using Minimum Life Order Type'
  clearing_code:
    0x51:
      id: 'qsr'
      doc: 'Q = QSR'

