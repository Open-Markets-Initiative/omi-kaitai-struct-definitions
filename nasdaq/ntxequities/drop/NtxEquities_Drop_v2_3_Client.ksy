# ---------------------------------------------------------------------
# Kaitai struct definition for: Nasdaq NtxEquities Drop AsciiDrop v2.3
#
# Protocol:
#   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
#   Protocol: Drop
#   Encoding: Ascii Drop
#   Version: 2.3
#   Date: 04/23/2018
#   Specification: NQBXDROP2.3.pdf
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
  id: nasdaq_ntxequities_drop_asciidrop_v2_3_client
  title: Nasdaq NtxEquities Drop AsciiDrop v2.3
  license: MIT-0
  endian: be

doc: 'National Association of Securities Dealers Automated Quotations (Nasdaq) Nasdaq Texas Drop AsciiDrop v2.3'
doc-ref: https://www.nasdaqtrader.com/content/technicalsupport/specifications/tradingproducts/NQBXDROP2.3.pdf

seq:
  - id: client_frame
    type: client_frame_struct
    repeat: eos
    doc: 'One SoupTcp packet sent by the client, closed by a line feed'

types:
  client_frame_struct:
    seq:
      - id: client_packet_header
        type: client_packet_header
        doc: 'SoupTcp Packet Header sent by the client'
      - id: client_payload
        type:
          switch-on: client_packet_header.client_packet_type
          cases:
            'client_packet_type::debug_packet': debug_packet
            'client_packet_type::login_request_packet': login_request_packet
            'client_packet_type::unsequenced_data_packet': unsequenced_data_packet
      - id: soup_lf
        type: u1
        doc: 'Terminating line feed character'
  client_packet_header:
    seq:
      - id: client_packet_type
        type: u1
        enum: client_packet_type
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
      - id: unsequenced_message
        size: scan_unsequenced_message.size - 1
        doc: 'Raw unsequenced message bytes'
    instances:
      scan_unsequenced_message:
        pos: _io.pos
        type: u1
        repeat: until
        repeat-until: _ == 10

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
    0x4d:
      id: 'existing_order_modified_message'
      doc: 'Existing order modified.'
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
      id: 'added_liquidity'
      doc: 'A = Added Liquidity'
    0x52:
      id: 'reduced_liquidity'
      doc: 'R = Reduced Liquidity'
    0x4a:
      id: 'non_displayed_and_added_liquidity'
      doc: 'J = Non-displayed and Added Liquidity'
    0x58:
      id: 'routed'
      doc: 'X = Routed'
    0x44:
      id: 'dot_routed'
      doc: 'D = DOT Routed'
    0x46:
      id: 'opening_trade_on_nyse'
      doc: 'F = Opening Trade (on NYSE)'
    0x47:
      id: 'on_close_order_on_nyse'
      doc: 'G = On-Close order (on NYSE)'
    0x59:
      id: 're_routed_by_nyse'
      doc: 'Y = Re-Routed by NYSE'
    0x53:
      id: 'odd_lot_executions_on_nyse'
      doc: 'S = Odd Lot Executions (on NYSE)'
    0x55:
      id: 'added_liquidity_on_nyse'
      doc: 'U = Added Liquidity (on NYSE)'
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
    0x51:
      id: 'routed_to_nasdaq'
      doc: 'Q = Routed to Nasdaq'
    0x6d:
      id: 'removed_liquidity_at_a_midpoint'
      doc: 'm = Removed liquidity at a midpoint'
    0x6b:
      id: 'added_liquidity_via_a_midpoint_order'
      doc: 'k = Added liquidity via a midpoint order'
    0x6a:
      id: 'rpi_retail_price_improving_order_provides_liquidity'
      doc: 'j = RPI (Retail Price Improving) order provides liquidity'
    0x72:
      id: 'rmo_retail_order_removes_rpi_liquidity'
      doc: 'r = RMO Retail Order removes RPI liquidity'
    0x74:
      id: 'rmo_retail_order_removes_price_improving_non_displayed_liquidity_other_than_rpi_liquidity'
      doc: 't = RMO Retail Order removes price improving non-displayed liquidity other than RPI liquidity'
    0x71:
      id: 'rmo_retail_order_removes_non_rpi_midpoint_liquidity'
      doc: 'q = RMO Retail Order removes non-RPI mid-point liquidity'
    0x37:
      id: 'displayed_liquidity_adding_order_improves_the_nbbo'
      doc: '7 = Displayed, liquidity-adding order improves the NBBO'
    0x38:
      id: 'displayed_liquidity_adding_order_sets_the_ntxbbo_while_joining_the_nbbo'
      doc: '8 = Displayed, liquidity-adding order sets the NTXBBO while joining the NBBO'
    0x70:
      id: 'removed_price_improving_non_displayed_liquidity'
      doc: 'p = Removed price improving non-displayed liquidity'
    0x4e:
      id: 'passive_midpoint_execution'
      doc: 'N = Passive Midpoint Execution'
  clearing_code:
    0x51:
      id: 'qsr'
      doc: 'Q = QSR'
  iso_flag:
    0x59:
      id: 'eligible'
      doc: 'Y = Eligible'
    0x4e:
      id: 'not_eligible'
      doc: 'N = Not Eligible'
  bbo_weighting_indicator:
    0x30:
      id: 'zero_to_point_two_percent'
      doc: '0 = 0-0.2%'
    0x31:
      id: 'point_two_to_one_percent'
      doc: '1 = 0.2%-1%'
    0x32:
      id: 'one_to_two_percent'
      doc: '2 = 1%-2%'
    0x33:
      id: 'greater_than_two_percent'
      doc: '3 = greater than 2%'

