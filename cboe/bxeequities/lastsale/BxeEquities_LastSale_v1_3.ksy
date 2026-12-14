# ---------------------------------------------------------------------
# Kaitai struct definition for: Cboe BxeEquities LastSale AsciiPitch v1.3
#
# Protocol:
#   Organization: Chicago Board Options Exchange
#   Protocol: Last Sale
#   Encoding: Ascii Pitch
#   Version: 1.3
#   Date: 10/2/2023
#   Specification: BATS_Europe_Last_Sale_Specification.pdf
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
  id: cboe_bxeequities_lastsale_asciipitch_v1_3
  title: Cboe BxeEquities LastSale AsciiPitch v1.3
  license: MIT-0
  endian: be

doc: 'Chicago Board Options Exchange Cboe BXE Last Sale AsciiPitch v1.3'
doc-ref: https://www.cboe.com/europe/equities/support/technical

seq:
  - id: frame
    type: frame_struct
    repeat: eos
    doc: 'Soup 2.0 Lf terminated record'

types:
  frame_struct:
    seq:
      - id: packet_type
        type: u1
        enum: packet_type
        doc: 'Code identifying this packet type'
      - id: payload
        type:
          switch-on: packet_type
          cases:
            'packet_type::debug_packet': debug_packet
            'packet_type::login_accepted_packet': login_accepted_packet
            'packet_type::login_rejected_packet': login_rejected_packet
            'packet_type::sequenced_data_packet': sequenced_data_packet
            'packet_type::login_request_packet': login_request_packet
            'packet_type::unsequenced_data_packet': unsequenced_data_packet
      - id: soup_lf
        type: u1
        doc: 'Terminating line feed character'
  debug_packet:
    seq:
      - id: text
        type: str
        size: 1
        encoding: ASCII
        doc: 'Free form human readable text'
  login_accepted_packet:
    seq:
      - id: session
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The session ID of the session that is now logged into. Left padded with spaces'
      - id: sequence_number
        type: str
        size: 10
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
        doc: 'Sequenced Message Header'
      - id: sequenced_message
        type:
          switch-on: sequenced_message_header.sequenced_message_type
          cases:
            'sequenced_message_type::last_sale_europe_message': last_sale_europe_message
  sequenced_message_header:
    seq:
      - id: timestamp
        type: millisecond_ascii_timestamp
        doc: 'Timestamp. Milliseconds since Midnight epoch'
      - id: sequenced_message_type
        type: u1
        enum: sequenced_message_type
        doc: 'Alphanumeric'
  last_sale_europe_message:
    seq:
      - id: trading_date_time
        type: str
        size: 27
        encoding: ASCII
        doc: 'Date and time the trade occurred'
      - id: symbol
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN Code that identifies the financial instrument'
      - id: price
        type: str
        size: 18
        encoding: ASCII
        doc: 'Price of the trade. This may be zero if the price is pending, as denoted by the “Price Discovery Process” field'
      - id: price_currency
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISO 3-letter Currency code'
      - id: executed_shares
        type: str
        size: 12
        encoding: ASCII
        doc: 'Number of shares executed'
      - id: execution_venue
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISO 10383 segment MIC, and SINT for Systematic internalisers, XOFF for OTC trades'
      - id: publication_date_time
        type: str
        size: 27
        encoding: ASCII
        doc: 'Date and time the trade was published'
      - id: trade_id
        type: str
        size: 12
        encoding: ASCII
        doc: 'Cboe generated day-unique execution/trade identifier'
      - id: transaction_category
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Corresponds to MMT v3 Level 3.1'
      - id: negotiation_flag
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Corresponds to MMT v3 Level 3.2'
      - id: agency_cross_trade
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Corresponds to MMT v3 Level 3.3'
      - id: modification_indicator
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Corresponds to MMT v3 Level 3.4'
      - id: benchmark_reference_indicator
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Corresponds to MMT v3 Level 3.5'
      - id: special_dividend
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Corresponds to MMT v3 Level 3.6'
      - id: price_discovery_process
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Corresponds to MMT v3 Level 3.8'
      - id: algorithmic_indicator
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Corresponds to MMT v3 Level 3.9'
      - id: post_trade_deferral_reason
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Corresponds to MMT v3 Level 4.1'
      - id: duplicative_indicator
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Corresponds to MMT v3 Level 5'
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
        size: 10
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
  millisecond_ascii_timestamp:
    seq:
      - id: text
        type: str
        size: 8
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
  packet_type:
    0x2b:
      id: 'debug_packet'
      doc: 'Soup 2.0 Debug Packet'
    0x41:
      id: 'login_accepted_packet'
      doc: 'Soup 2.0 Login Accepted Packet'
    0x4a:
      id: 'login_rejected_packet'
      doc: 'Soup 2.0 Login Rejected Packet'
    0x53:
      id: 'sequenced_data_packet'
      doc: 'Sequenced Data Packet'
    0x48:
      id: 'server_heartbeat_packet'
      doc: 'Soup 2.0 Server Heartbeat Packet'
    0x4c:
      id: 'login_request_packet'
      doc: 'Soup 2.0 Login Request Packet'
    0x55:
      id: 'unsequenced_data_packet'
      doc: 'Soup 2.0 Unsequenced Data Packet'
    0x52:
      id: 'client_heartbeat_packet'
      doc: 'Soup 2.0 Client Heartbeat Packet'
    0x4f:
      id: 'logout_request_packet'
      doc: 'Soup 2.0 Logout Request Packet'
  sequenced_message_type:
    0x75:
      id: 'last_sale_europe_message'
      doc: 'Last Sale Europe Messages are sent when an order on a Cboe order book is executed in whole or in part, or when a reported trade is submitted to Cboe'

