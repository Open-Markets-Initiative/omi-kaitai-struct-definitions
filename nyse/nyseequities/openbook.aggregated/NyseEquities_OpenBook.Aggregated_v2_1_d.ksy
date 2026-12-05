# ---------------------------------------------------------------------
# Kaitai struct definition for: Nyse NyseEquities OpenBook.Aggregated Xdp v2.1.d
#
# Protocol:
#   Organization: New York Stock Exchange
#   Protocol: Open Book Aggregated
#   Encoding: Exchange Data Publisher
#   Version: 2.1.d
#   Date: 02/22/2024
#   Specification: OpenBook_Aggregated_Client_Specification.pdf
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
  id: nyse_nyseequities_openbookaggregated_xdp_v2_1_d
  title: Nyse NyseEquities OpenBook.Aggregated Xdp v2.1.d
  license: MIT-0
  endian: le

doc: 'New York Stock Exchange New York Stock Exchange Equities Open Book Aggregated Xdp v2.1.d'
doc-ref: https://www.nyse.com/publicdocs/nyse/data/OpenBook_Aggregated_Client_Specification.pdf

seq:
  - id: packet_header
    type: packet_header_struct
  - id: message
    type: message_struct
    repeat: expr
    repeat-expr: packet_header.message_count

types:
  packet_header_struct:
    seq:
      - id: packet_size
        type: u2
        doc: 'The size of the packet in bytes, including this 16 byte packet header'
      - id: delivery_flag
        type: u1
        enum: delivery_flag
        doc: 'A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message'
      - id: message_count
        type: u1
        doc: 'The number of messages in this packet'
      - id: sequence_number
        type: u4
        doc: 'The message sequence number of the first message in this packet'
      - id: send_time
        type: send_time
        doc: 'The time when this packet was published to the multicast channel. Nanoseconds since Unix epoch'
  send_time:
    seq:
      - id: seconds
        type: second_timestamp
        doc: 'The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC. Seconds since Unix epoch'
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'The nanosecond offset from the Send Time. Nanoseconds since Second epoch'
  message_struct:
    seq:
      - id: message_header
        type: message_header
      - id: payload
        size: message_header.message_size - 4
        type:
          switch-on: message_header.message_type
          cases:
            'message_type::sequence_number_reset_message': sequence_number_reset_message
            'message_type::source_time_reference_message': source_time_reference_message
            'message_type::symbol_index_mapping_message': symbol_index_mapping_message
            'message_type::symbol_clear_message': symbol_clear_message
            'message_type::security_status_message': security_status_message
            'message_type::retransmission_request_message': retransmission_request_message
            'message_type::symbol_index_mapping_request_message': symbol_index_mapping_request_message
            'message_type::refresh_request_message': refresh_request_message
            'message_type::message_unavailable_message': message_unavailable_message
            'message_type::refresh_header_message': refresh_header_message
            'message_type::request_response_message': request_response_message
            'message_type::heartbeat_response_message': heartbeat_response_message
            'message_type::orderbook_snapshot_message': orderbook_snapshot_message
            'message_type::orderbook_delta_update_message': orderbook_delta_update_message
  message_header:
    seq:
      - id: message_size
        type: u2
        doc: 'The size of this message in bytes'
      - id: message_type
        type: u2
        enum: message_type
        doc: 'The type of this message'
  sequence_number_reset_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond portion within the second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: product_id
        type: u1
        doc: 'The unique ID of the feed for which the request was made (listed in the feed''s client specification)'
      - id: channel_id
        type: u1
        doc: 'The ID of the multicast channel for which the request was made'
  source_time_reference_message:
    seq:
      - id: id
        type: u4
        doc: 'ID of the originating Matching Engine partition to which this message applies'
      - id: symbol_seq_num
        type: u4
        doc: 'Reserved for future use. Ignore any content'
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
  symbol_index_mapping_message:
    seq:
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol
        type: str
        size: 11
        encoding: ASCII
        doc: 'This field contains the full symbol in NYSE Symbology. A sequence of characters representing the symbol, padded with NULLs'
      - id: reserved_1
        size: 1
        doc: 'This field is reserved for future use'
      - id: market_id
        type: u2
        enum: market_id
        doc: 'ID of the Originating Market'
      - id: system_id
        type: u1
        doc: 'ID of the Originating matching engine server'
      - id: exchange_code
        type: u1
        enum: exchange_code
        doc: 'For listed equity markets, the market where this symbol is listed'
      - id: price_scale_code
        type: u1
        doc: 'Price scale for price conversion of the symbol'
      - id: security_type
        type: u1
        enum: security_type
        doc: 'Type of Security used by Pillar-powered markets'
      - id: lot_size
        type: u2
        doc: 'Round lot size in shares'
      - id: prev_close_price
        type: u4
        doc: 'The previous day''s closing price for this security'
      - id: prev_close_volume
        type: u4
        doc: 'The previous day''s closing volume for the security'
      - id: price_resolution
        type: u1
        enum: price_resolution
        doc: 'Minimum price increment: 0 - All Penny, 1 - Penny/Nickel, 5 - Nickel/Dime'
      - id: round_lot
        type: u1
        enum: round_lot
        doc: 'Round Lots Accepted: Y - Yes, N - No'
      - id: mpv
        type: u2
        doc: 'This field contains the minimum price variation'
      - id: unit_of_trade
        type: u2
        doc: 'This field specifies the security Unit of Trade in shares. Valid values are 1, 10, 50 and 100'
      - id: reserved_2
        size: 2
        doc: 'Reserved for future use. Disregard any content'
  symbol_clear_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond portion within the second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: next_source_seq_num
        type: u4
        doc: 'The sequence number in the next message for this symbol'
  security_status_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond portion within the second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'Reserved for future use. Ignore any content'
      - id: security_status
        type: u1
        enum: security_status
        doc: 'The new status that this security is transitioning to'
      - id: halt_condition
        type: u1
        enum: halt_condition
        doc: 'The halt or other condition associated with the security status change'
      - id: reserved_4
        size: 4
        doc: 'Future use. Any field content should be ignored'
      - id: price_1
        type: u4
        doc: 'Default value is 0. If securityStatus = A and this security is listed on this exchange, then this field is the SSR Triggering Trade Price. If securityStatus = G or I, then this field is the Indication Low Price'
      - id: price_2
        type: u4
        doc: 'Default value is 0. If securityStatus = G or I, then this field is the Indication High Price'
      - id: ssr_triggering_exchange_id
        type: u1
        enum: ssr_triggering_exchange_id
        doc: 'This field is only populated when securityStatus = A and this security is listed on this exchange. Otherwise it is defaulted to 0x20'
      - id: ssr_triggering_volume
        type: u4
        doc: 'Default value is 0. This field is only populated when securityStatus = A and this security is listed on this exchange'
      - id: time
        type: hhmmssmmm_time_nullable
        doc: 'Default value is 0. Format: HHMMSSmmm (mmm = milliseconds). If securityStatus = A and this security is listed on this exchange, then this field is the SSR Trigger Time. Nullable, Not Applicable = 0'
      - id: ssr_state
        type: u1
        enum: ssr_state
        doc: 'The current SSR state, which this msg updates if the Security Status field contains an SSR Code'
      - id: market_state
        type: u1
        enum: market_state
        doc: 'The current Market State, which this msg updates if the Security Status field contains a Market State Code'
      - id: session_state
        type: str_1_nullable
        doc: 'Unused. Defaulted to 0x00'
  retransmission_request_message:
    seq:
      - id: begin_seq_num
        type: u4
        doc: 'The beginning sequence number of the range of messages to be retransmitted'
      - id: end_seq_num
        type: u4
        doc: 'The end sequence number of the range of messages to be retransmitted'
      - id: source_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'The ID of the client making the request. This field is up to 9 characters, null terminated'
      - id: product_id
        type: u1
        doc: 'The unique ID of the feed for which the request was made (listed in the feed''s client specification)'
      - id: channel_id
        type: u1
        doc: 'The ID of the multicast channel for which the request was made'
  symbol_index_mapping_request_message:
    seq:
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: source_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'The ID of the client making the request. This field is up to 9 characters, null terminated'
      - id: product_id
        type: u1
        doc: 'The unique ID of the feed for which the request was made (listed in the feed''s client specification)'
      - id: channel_id
        type: u1
        doc: 'The ID of the multicast channel for which the request was made'
      - id: retransmit_method
        type: u1
        enum: retransmit_method
        doc: 'The delivery method for the requested symbol index mapping information. Valid values: 0 - deliver via UDP'
  refresh_request_message:
    seq:
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: source_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'The ID of the client making the request. This field is up to 9 characters, null terminated'
      - id: product_id
        type: u1
        doc: 'The unique ID of the feed for which the request was made (listed in the feed''s client specification)'
      - id: channel_id
        type: u1
        doc: 'The ID of the multicast channel for which the request was made'
  message_unavailable_message:
    seq:
      - id: begin_seq_num
        type: u4
        doc: 'The beginning sequence number of the range of messages to be retransmitted'
      - id: end_seq_num
        type: u4
        doc: 'The end sequence number of the range of messages to be retransmitted'
      - id: product_id
        type: u1
        doc: 'The unique ID of the feed for which the request was made (listed in the feed''s client specification)'
      - id: channel_id
        type: u1
        doc: 'The ID of the multicast channel for which the request was made'
  refresh_header_message:
    seq:
      - id: current_refresh_pkt
        type: u2
        doc: 'The current refresh packet in the update'
      - id: total_refresh_pkts
        type: u2
        doc: 'The total number of refresh packets you should expect in the update'
      - id: full_refresh_header
        type: full_refresh_header
        if: current_refresh_pkt == 1
        doc: 'Sequence number fields that only the full Refresh Header carries'
  full_refresh_header:
    seq:
      - id: last_seq_num
        type: u4
        doc: 'The last sequence number sent on the channel for any symbol. The refresh is the state of the order book as of this sequence number'
      - id: last_symbol_seq_num
        type: u4
        doc: 'The last symbol sequence number sent for this symbol. The refresh is the symbol state of this symbol as of this symbol sequence number'
  request_response_message:
    seq:
      - id: request_seq_num
        type: u4
        doc: 'The sequence number of the request message sent by the client. This can be used by the client to couple this response with the original request message'
      - id: source_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'The ID of the client making the request. This field is up to 9 characters, null terminated'
      - id: product_id
        type: u1
        doc: 'The unique ID of the feed for which the request was made (listed in the feed''s client specification)'
      - id: channel_id
        type: u1
        doc: 'The ID of the multicast channel for which the request was made'
      - id: status
        type: u1
        enum: status
        doc: 'The reason why the request was rejected'
  heartbeat_response_message:
    seq:
      - id: source_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'The ID of the client making the request. This field is up to 9 characters, null terminated'
  orderbook_snapshot_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond portion within the second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: ultra_last_seq_num
        type: u4
        doc: 'To ease recovery of OpenBook Ultra customers, This field contains the last sequence number of the last message sent out of the OpenBook Ultra feed'
      - id: symbol
        type: str
        size: 11
        encoding: ASCII
        doc: 'This field contains the full symbol in NYSE Symbology. A sequence of characters representing the symbol, padded with NULLs'
      - id: price_scale_code
        type: u1
        doc: 'Price scale for price conversion of the symbol'
      - id: trading_status
        type: u1
        enum: trading_status
        doc: 'This field indicates the market condition of the security'
      - id: remaining_count
        type: u2
        doc: 'Number of updates remaining in the event'
      - id: mpv
        type: u2
        doc: 'This field contains the minimum price variation'
      - id: num_snapshot_price_point
        type: u1
        doc: 'Number of updates. Indicates number of times the following group of fields (Price, Volume, Side, NumOrders) will be repeated in the message. Default value is 1'
      - id: snapshot_price_point
        type: snapshot_price_point
        repeat: expr
        repeat-expr: num_snapshot_price_point
        doc: 'Snapshot Message Price Point'
  snapshot_price_point:
    seq:
      - id: price
        type: u4
        doc: 'This field contains the price point. Use the Price scale from the symbol mapping index'
      - id: volume
        type: u4
        doc: 'This field contains the total interest quantity in shares at a price point'
      - id: side
        type: u1
        enum: side
        doc: 'This field indicates the side of the order'
      - id: num_orders
        type: u2
        doc: 'This field contains the number of orders at the current price point'
  orderbook_delta_update_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond portion within the second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: ultra_last_seq_num
        type: u4
        doc: 'To ease recovery of OpenBook Ultra customers, This field contains the last sequence number of the last message sent out of the OpenBook Ultra feed'
      - id: trading_status
        type: u1
        enum: trading_status
        doc: 'This field indicates the market condition of the security'
      - id: remaining_count
        type: u2
        doc: 'Number of updates remaining in the event'
      - id: num_delta_price_point
        type: u1
        doc: 'Number of updates. Indicates number of times the following group of fields (Price, Volume, Side, NumOrders) will be repeated in the message. Default value is 1'
      - id: delta_price_point
        type: delta_price_point
        repeat: expr
        repeat-expr: num_delta_price_point
        doc: 'Delta Message Price Point'
  delta_price_point:
    seq:
      - id: price
        type: u4
        doc: 'This field contains the price point. Use the Price scale from the symbol mapping index'
      - id: volume
        type: u4
        doc: 'This field contains the total interest quantity in shares at a price point'
      - id: side
        type: u1
        enum: side
        doc: 'This field indicates the side of the order'
      - id: num_orders
        type: u2
        doc: 'This field contains the number of orders at the current price point'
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
  hhmmssmmm_time:
    seq:
      - id: time
        type: s4
    instances:
      hour:
        value: time / 10000000 % 100
      minute:
        value: time / 100000 % 100
      second:
        value: time / 1000 % 100
      millisecond:
        value: time % 1000
  hhmmssmmm_time_nullable:
    seq:
      - id: value
        type: hhmmssmmm_time
    instances:
      is_null:
        value: value.time == 0
  str_1_nullable:
    seq:
      - id: value
        size: 1
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0

enums:
  delivery_flag:
    1:
      id: 'heartbeat'
      doc: 'Xdp Heartbeat Message'
    10:
      id: 'xdp_failover'
      doc: 'XDP Failover'
    11:
      id: 'original_message'
      doc: 'Original Message'
    12:
      id: 'sequence_number_reset_message'
      doc: 'Sequence Number Reset Message'
    13:
      id: 'one_retransmission_packet'
      doc: 'Only one packet in retransmission sequence'
    15:
      id: 'retransmission_sequence_message'
      doc: 'Part of a retransmission sequence'
    17:
      id: 'one_refresh_packet'
      doc: 'one packet in Refresh sequence'
    18:
      id: 'refresh_sequence_start'
      doc: 'Start of Refresh sequence'
    19:
      id: 'refresh_sequence_message'
      doc: 'Part of a Refresh sequence'
    20:
      id: 'refresh_sequence_end'
      doc: 'End of Refresh Sequence'
    21:
      id: 'message_unavailable'
      doc: 'Message Unavailable'
  message_type:
    1:
      id: 'sequence_number_reset_message'
      doc: 'This message is sent to reset the Message Sequence Number at start of day, or in response to failures.'
    2:
      id: 'source_time_reference_message'
      doc: 'For high-volume feeds, this message is sent at the start of every second during periods of active data publication. The client can concatenate the SourceTime field with the SourceTimeNS field in subsequent market data messages to get full 8-byte Matching Engine event timestamps.'
    3:
      id: 'symbol_index_mapping_message'
      doc: 'This message is published over the real-time data channels at system startup or in the context of a refresh sequence after a Matching Engine or Pillar Publisher failover. It provides referential data for a single specified symbol.'
    32:
      id: 'symbol_clear_message'
      doc: 'In case of a failure and recovery of a Matching Engine or an Pillar Publisher, the publisher may send a full state refresh for every symbol affected. This unrequested refresh is preceded by a Symbol Clear message. The client should react to receipt of a Symbol Clear message by clearing all state information for the specified symbol in anticipation of receiving a full state refresh.'
    34:
      id: 'security_status_message'
      doc: 'This message informs clients of changes in the status of a specific security, such as Trading Halts, Short Sale Restriction state changes, etc.'
    10:
      id: 'retransmission_request_message'
      doc: 'Clients who have experienced a sequence number gap and need a retransmission of the missed messages should send a Retransmission Request message via TCP to the Request Controller.'
    13:
      id: 'symbol_index_mapping_request_message'
      doc: 'This message is sent by clients via TCP/IP requesting the Symbol Index Mapping messages for one or all symbols in a specified channel.'
    15:
      id: 'refresh_request_message'
      doc: 'Clients who have experienced a failure and need a refresh of the state of one or all symbols in a specific channel should send a Refresh Request message via TCP to the Request Controller.'
    31:
      id: 'message_unavailable_message'
      doc: 'This message will be sent over the Retransmission multicast channels to inform clients of unavailability of a range of messages (or part of a range) for which they may have requested a retransmission.'
    35:
      id: 'refresh_header_message'
      doc: 'The first message in each packet of refresh messages published over the Refresh multicast channels is of this type.'
    11:
      id: 'request_response_message'
      doc: 'Request Response messages from the Aggregated Request Server differ in format from that shown in the Common Client Specification.'
    12:
      id: 'heartbeat_response_message'
      doc: 'Clients who remain connected to the Retransmission Server intraday must respond to a Heartbeat with a Heartbeat Response message within 5 seconds. If no timely client response is received, the connection will be closed.'
    110:
      id: 'orderbook_snapshot_message'
      doc: 'A Snapshot Update message provides the full depth of book for the symbol.'
    111:
      id: 'orderbook_delta_update_message'
      doc: 'A Delta Update message provides information about price updates for symbol.'
  market_id:
    1:
      id: 'nyse_equities'
      doc: 'NYSE Equities'
    3:
      id: 'nyse_arca_equities'
      doc: 'NYSE Arca Equities'
    4:
      id: 'nyse_arca_options'
      doc: 'NYSE Arca Options'
    5:
      id: 'nyse_bonds'
      doc: 'NYSE Bonds'
    8:
      id: 'nyse_american_options'
      doc: 'NYSE American Options'
    9:
      id: 'nyse_american_equities'
      doc: 'NYSE American Equities'
    10:
      id: 'nyse_national_equities'
      doc: 'NYSE National Equities'
    11:
      id: 'nyse_chicago'
      doc: 'NYSE Chicago'
  exchange_code:
    0x41:
      id: 'nyse_american'
      doc: 'Nyse American'
    0x4c:
      id: 'ltse'
      doc: 'Ltse'
    0x4e:
      id: 'nyse'
      doc: 'Nyse'
    0x50:
      id: 'nyse_arca'
      doc: 'Nyse Arca'
    0x51:
      id: 'nasdaq'
      doc: 'Nasdaq'
    0x56:
      id: 'iex'
      doc: 'Iex'
    0x5a:
      id: 'cboe'
      doc: 'Cboe'
  security_type:
    0x41:
      id: 'adr'
      doc: 'Adr'
    0x43:
      id: 'common_stock'
      doc: 'Common Stock'
    0x44:
      id: 'debentures'
      doc: 'Debentures'
    0x45:
      id: 'etf'
      doc: 'Etf'
    0x46:
      id: 'foreign'
      doc: 'Foreign'
    0x48:
      id: 'us_depositary_shares'
      doc: 'Us Depositary Shares'
    0x49:
      id: 'units'
      doc: 'Units'
    0x4c:
      id: 'index_linked_notes'
      doc: 'Index Linked Notes'
    0x4d:
      id: 'miscliquid_trust'
      doc: 'Miscliquid Trust'
    0x4f:
      id: 'ordinary_shares'
      doc: 'Ordinary Shares'
    0x50:
      id: 'preferred_stock'
      doc: 'Preferred Stock'
    0x52:
      id: 'rights'
      doc: 'Rights'
    0x53:
      id: 'shares_of_beneficiary_interest'
      doc: 'Shares Of Beneficiary Interest'
    0x54:
      id: 'test'
      doc: 'Test'
    0x55:
      id: 'closed_end_fund'
      doc: 'Closed End Fund'
    0x57:
      id: 'warrant'
      doc: 'Warrant'
  price_resolution:
    0:
      id: 'all_penny'
      doc: 'All Penny'
    1:
      id: 'penny_nickel'
      doc: 'Penny Nickel'
    5:
      id: 'nickel_dime'
      doc: 'Nickel Dime'
  round_lot:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  security_status:
    0x34:
      id: 'trading_halt'
      doc: 'Trading Halt'
    0x35:
      id: 'resume'
      doc: 'Resume'
    0x36:
      id: 'suspend'
      doc: 'Suspend'
    0x41:
      id: 'short_sale_restriction_activated_day_1'
      doc: 'Short Sale Restriction Activated Day 1'
    0x43:
      id: 'short_sale_restriction_continued_day_2'
      doc: 'Short Sale Restriction Continued Day 2'
    0x44:
      id: 'short_sale_restriction_deactivated'
      doc: 'Short Sale Restriction Deactivated'
    0x50:
      id: 'pre_opening'
      doc: 'Pre Opening'
    0x42:
      id: 'begin_accepting_orders'
      doc: 'Begin Accepting Orders'
    0x45:
      id: 'early_session'
      doc: 'Early Session'
    0x4f:
      id: 'core_session'
      doc: 'Core Session'
    0x4c:
      id: 'late_session_non_nyse_only'
      doc: 'Late Session Non Nyse Only'
    0x58:
      id: 'closed'
      doc: 'Closed'
    0x49:
      id: 'halt_resume_price_indication'
      doc: 'Halt Resume Price Indication'
    0x47:
      id: 'pre_opening_price_indication'
      doc: 'Pre Opening Price Indication'
  halt_condition:
    0x7e:
      id: 'security_not_delayedhalted'
      doc: 'Security Not Delayedhalted'
    0x44:
      id: 'news_released_news_dissemination'
      doc: 'News Released News Dissemination'
    0x49:
      id: 'order_imbalance'
      doc: 'Order Imbalance'
    0x50:
      id: 'news_pending'
      doc: 'News Pending'
    0x4d:
      id: 'luld_pause'
      doc: 'Luld Pause'
    0x58:
      id: 'equipment_changeover'
      doc: 'Equipment Changeover'
    0x41:
      id: 'additional_information_requested'
      doc: 'Additional Information Requested'
    0x43:
      id: 'regulatory_concern'
      doc: 'Regulatory Concern'
    0x45:
      id: 'merger_effective'
      doc: 'Merger Effective'
    0x46:
      id: 'etf_component_prices_not_available'
      doc: 'Etf Component Prices Not Available'
    0x4e:
      id: 'corporate_action'
      doc: 'Corporate Action'
    0x4f:
      id: 'new_security_offering'
      doc: 'New Security Offering'
    0x56:
      id: 'intraday_indicative_value_not_available'
      doc: 'Intraday Indicative Value Not Available'
    0x36:
      id: 'suspend'
      doc: 'Suspend'
    0x31:
      id: 'market_wide_circuit_breaker_halt_level_1'
      doc: 'Market Wide Circuit Breaker Halt Level 1'
    0x32:
      id: 'market_wide_circuit_breaker_halt_level_2'
      doc: 'Market Wide Circuit Breaker Halt Level 2'
    0x33:
      id: 'market_wide_circuit_breaker_halt_level_3'
      doc: 'Market Wide Circuit Breaker Halt Level 3'
  ssr_triggering_exchange_id:
    0x41:
      id: 'nyse_american'
      doc: 'Nyse American'
    0x42:
      id: 'nasdaq_omx_bx'
      doc: 'Nasdaq Omx Bx'
    0x43:
      id: 'nyse_national'
      doc: 'Nyse National'
    0x44:
      id: 'finra'
      doc: 'Finra'
    0x48:
      id: 'miami_peral'
      doc: 'Miami Peral'
    0x49:
      id: 'nasdaq_ise'
      doc: 'Nasdaq Ise'
    0x4a:
      id: 'cboe_edga'
      doc: 'Cboe Edga'
    0x4b:
      id: 'cboe_edgx'
      doc: 'Cboe Edgx'
    0x4c:
      id: 'ltse'
      doc: 'Ltse'
    0x4d:
      id: 'nyse_chicago'
      doc: 'Nyse Chicago'
    0x4e:
      id: 'nyse'
      doc: 'Nyse'
    0x50:
      id: 'nyse_arca'
      doc: 'Nyse Arca'
    0x51:
      id: 'nasdaq'
      doc: 'Nasdaq'
    0x54:
      id: 'nasdaq_omx'
      doc: 'Nasdaq Omx'
    0x55:
      id: 'memx'
      doc: 'Memx'
    0x56:
      id: 'iex'
      doc: 'Iex'
    0x57:
      id: 'cbsx'
      doc: 'Cbsx'
    0x58:
      id: 'nasdaq_omx_psx'
      doc: 'Nasdaq Omx Psx'
    0x59:
      id: 'cboe_byx'
      doc: 'Cboe Byx'
    0x5a:
      id: 'cboe_bzx'
      doc: 'Cboe Bzx'
    0x20:
      id: 'no_value'
      doc: 'Default (0x20) when the field is not populated'
  ssr_state:
    0x7e:
      id: 'no_short_sale_restriction_in_effect'
      doc: 'No Short Sale Restriction In Effect'
    0x45:
      id: 'short_sale_restriction_in_effect'
      doc: 'Short Sale Restriction In Effect'
  market_state:
    0x50:
      id: 'pre_opening'
      doc: 'Pre Opening'
    0x45:
      id: 'early_session'
      doc: 'Early Session'
    0x4f:
      id: 'core_session'
      doc: 'Core Session'
    0x4c:
      id: 'late_session_non_nyse_only'
      doc: 'Late Session Non Nyse Only'
    0x58:
      id: 'closed'
      doc: 'Closed'
  retransmit_method:
    0:
      id: 'deliver_via_udp'
      doc: 'Deliver Via Udp'
  status:
    0x30:
      id: 'message_was_accepted'
      doc: 'Message Was Accepted'
    0x31:
      id: 'rejected_due_to_an_invalid_source_id'
      doc: 'Rejected Due To An Invalid Source Id'
    0x33:
      id: 'rejected_due_to_maximum_sequence_range_see_threshold_limits'
      doc: 'Rejected Due To Maximum Sequence Range See Threshold Limits'
    0x34:
      id: 'rejected_due_to_maximum_request_in_a_day'
      doc: 'Rejected Due To Maximum Request In A Day'
    0x35:
      id: 'rejected_due_to_maximum_number_of_refresh_requests_in_a_day'
      doc: 'Rejected Due To Maximum Number Of Refresh Requests In A Day'
    0x36:
      id: 'rejected_request_message_seq_num_ttl_time_to_live_is_too_old_use_refresh_to_recover_current_state_if_necessary'
      doc: 'Rejected Request Message Seq Num Ttl Time To Live Is Too Old Use Refresh To Recover Current State If Necessary'
    0x37:
      id: 'rejected_due_to_an_invalid_channel_id'
      doc: 'Rejected Due To An Invalid Channel Id'
    0x38:
      id: 'rejected_due_to_an_invalid_product_id'
      doc: 'Rejected Due To An Invalid Product Id'
    0x39:
      id: 'rejected_due_to_1_invalid_msg_type_or_2_mismatch_between_msg_type_and_msg_size'
      doc: 'Rejected Due To 1 Invalid Msg Type Or 2 Mismatch Between Msg Type And Msg Size'
    0x32:
      id: 'rejected_due_to_invalid_sequence_range'
      doc: 'Rejected Due To Invalid Sequence Range'
  trading_status:
    0x50:
      id: 'pre_opening'
      doc: 'Pre Opening'
    0x42:
      id: 'begin_accepting_orders'
      doc: 'Begin Accepting Orders'
    0x45:
      id: 'early_session'
      doc: 'Early Session'
    0x4f:
      id: 'core_session'
      doc: 'Core Session'
    0x4c:
      id: 'late_session'
      doc: 'Late Session'
    0x43:
      id: 'closed'
      doc: 'Closed'
    0x48:
      id: 'halted'
      doc: 'Halted'
    0x36:
      id: 'suspended'
      doc: 'Suspended'
  side:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'

