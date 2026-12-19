# ---------------------------------------------------------------------
# Kaitai struct definition for: Nyse AmexEquities OpenBook Ultra v2.1.b
#
# Protocol:
#   Organization: New York Stock Exchange
#   Protocol: Open Book
#   Encoding: Openbook Ultra
#   Version: 2.1.b
#   Date: 03/9/2018
#   Specification: OpenBook_Ultra_Client_Spec_v2.1b.pdf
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
  id: nyse_amexequities_openbook_ultra_v2_1_b
  title: Nyse AmexEquities OpenBook Ultra v2.1.b
  license: MIT-0
  endian: be

doc: 'New York Stock Exchange Nyse Amex Equities Open Book Ultra v2.1.b'
doc-ref: https://www.nyse.com/market-data/real-time/openbook-ultra

seq:
  - id: packet_header
    type: packet_header_struct
  - id: payload
    size: packet_header.packet_size + 2 - 16
    type:
      switch-on: packet_header.message_type
      cases:
        'message_type::symbol_index_mapping_response_message': symbol_index_mapping_response_messages
        'message_type::sequence_number_reset_message': sequence_number_reset_message
        'message_type::unavailable_message': unavailable_message
        'message_type::request_response_message': request_response_message
        'message_type::retransmission_request_message': retransmission_request_message
        'message_type::book_refresh_request_message': book_refresh_request_message
        'message_type::heartbeat_response_message': heartbeat_response_message
        'message_type::extended_book_refresh_request_message': extended_book_refresh_request_message
        'message_type::symbol_index_mapping_request_message': symbol_index_mapping_request_message
        'message_type::full_update_message': full_update_messages
        'message_type::delta_update_message': delta_update_messages

types:
  packet_header_struct:
    seq:
      - id: packet_size
        type: u2
        doc: 'The size of the packet in bytes, excluding these two bytes'
      - id: message_type
        type: u2
        enum: message_type
        doc: 'This field identifies the type of message'
      - id: sequence_number
        type: u4
        doc: 'The packet sequence number. Incremented by 1 for each packet published in this channel except heartbeat packets'
      - id: timestamp
        type: millisecond_timestamp
        doc: 'The time this packet was published, in milliseconds since midnight. Milliseconds since Midnight epoch'
      - id: product_id
        type: u1
        doc: 'Product identifier: 12 NYSE OpenBook Ultra, 62 NYSE American OpenBook Ultra'
      - id: retransmission_flag
        type: u1
        doc: 'Indicates whether this packet contains original, retransmitted, or refresh message'
      - id: message_count
        type: u1
        doc: 'The number of messages following this header in the packet'
      - id: link_flag
        type: u1
        doc: 'The sequence number of this packet in a refresh sequence. If RetransFlag is not 5 or 6, this field is set to 0'
  symbol_index_mapping_response_messages:
    seq:
      - id: symbol_index_mapping_response_message
        type: symbol_index_mapping_response_message
        repeat: expr
        repeat-expr: _root.packet_header.message_count
        doc: 'This message is sent by the NYSE in response to a Symbol Index Request. When requesting Symbol Index Mapping, the request must be sent to the symbol''s corresponding channel, otherwise it will not be honored'
  symbol_index_mapping_response_message:
    seq:
      - id: symbol_11
        type: str
        size: 11
        encoding: ASCII
        doc: 'The stock symbol in NYSE Symbology (the root, optionally followed by a space and a suffix), right-padded with NULLs'
      - id: filler_1
        size: 1
        doc: 'Ignore any content'
      - id: symbol_index
        type: s4
        doc: 'The ID (from the last Full Refresh Update) of the symbol for which information is requested. 0 = Requesting all symbols in this channel'
  sequence_number_reset_message:
    seq:
      - id: next_sequence_number
        type: s4
        doc: 'The sequence number that will follow in the next packet. Always = 2'
  unavailable_message:
    seq:
      - id: begin_seq_num
        type: s4
        doc: 'The beginning sequence number of the requested range of packets to be retransmitted'
      - id: end_seq_num
        type: s4
        doc: 'The ending sequence number of the requested range of packets to be retransmitted'
  request_response_message:
    seq:
      - id: source_seq_num
        type: s4
        doc: 'The sequence number assigned by the client to the original request. It is returned by NYSE in this message for the client''s identification purposes'
      - id: source_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'The ID of the client that sent the request, left justified and null padded'
      - id: status
        type: u1
        enum: status
        doc: 'Status of the request'
      - id: reject_reason
        type: u1
        enum: reject_reason
        doc: 'The reason why the request was rejected'
      - id: filler_2
        size: 2
        doc: 'Reserved for future use'
  retransmission_request_message:
    seq:
      - id: begin_seq_num
        type: s4
        doc: 'The beginning sequence number of the requested range of packets to be retransmitted'
      - id: end_seq_num
        type: s4
        doc: 'The ending sequence number of the requested range of packets to be retransmitted'
      - id: source_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'The ID of the client that sent the request, left justified and null padded'
  book_refresh_request_message:
    seq:
      - id: symbol_16
        type: str
        size: 16
        encoding: ASCII
        doc: 'A sequence of characters representing the symbol, padded with NULLs. The symbol contains the root, optionally followed by a space and an optional suffix in host format, for example "IBM PRA"'
      - id: source_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'The ID of the client that sent the request, left justified and null padded'
  heartbeat_response_message:
    seq:
      - id: source_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'The ID of the client that sent the request, left justified and null padded'
  extended_book_refresh_request_message:
    seq:
      - id: source_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'The ID of the client that sent the request, left justified and null padded'
      - id: symbol_index
        type: s4
        doc: 'The ID (from the last Full Refresh Update) of the symbol for which information is requested. 0 = Requesting all symbols in this channel'
      - id: msg_type
        type: s2
        doc: 'Unused. Any content will be ignored'
  symbol_index_mapping_request_message:
    seq:
      - id: source_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'The ID of the client that sent the request, left justified and null padded'
      - id: symbol_index
        type: s4
        doc: 'The ID (from the last Full Refresh Update) of the symbol for which information is requested. 0 = Requesting all symbols in this channel'
  full_update_messages:
    seq:
      - id: full_update_message
        type: full_update_message
        repeat: expr
        repeat-expr: _root.packet_header.message_count
        doc: 'This message contains the complete order book for a single symbol, with all price points, an aggregated quantity at each price point and symbol mapping information'
  full_update_message:
    seq:
      - id: update_size
        type: s2
        doc: 'The number of bytes in this message including this field'
      - id: full_update_message_body
        type: full_update_message_body
        size: update_size - 2
        doc: 'This message contains the complete order book for a single symbol, with all price points, an aggregated quantity at each price point and symbol mapping information'
  full_update_message_body:
    seq:
      - id: symbol_index
        type: s4
        doc: 'The ID (from the last Full Refresh Update) of the symbol for which information is requested. 0 = Requesting all symbols in this channel'
      - id: source_time
        type: millisecond_timestamp
        doc: 'The time the event occurred in the matching engine, in milliseconds since midnight. Milliseconds since Midnight epoch'
      - id: source_time_micro_secs
        type: s2
        doc: 'The number of microseconds that have elapsed within the millisecond published in the SourceTime field. If the ME event occurred at 13:12:56, 170 millisecs and 30 microsecs, this field will contain 30'
      - id: symbol_seq_num
        type: s4
        doc: 'The sequence number of this message in the set of all messages for this symbol'
      - id: source_session_id
        type: s1
        doc: 'Unused. Ignore any content'
      - id: symbol_11
        type: str
        size: 11
        encoding: ASCII
        doc: 'The stock symbol in NYSE Symbology (the root, optionally followed by a space and a suffix), right-padded with NULLs'
      - id: price_scale_code
        type: s1
        doc: 'The number of digits after the decimal place in all prices for this symbol'
      - id: quote_condition
        type: u1
        enum: quote_condition
        doc: 'The current quote condition for the symbol'
      - id: trading_status
        type: u1
        enum: trading_status
        doc: 'The current trading status of the equity'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use'
      - id: mpv
        type: s2
        doc: 'The minimum price variation, also known as Tick, the minimum amount by which prices can differ'
      - id: full_price_point
        type: full_price_point
        repeat: eos
        doc: 'Full Message Price Point'
  full_price_point:
    seq:
      - id: price_numerator
        type: s4
        doc: 'The price (numerator) of this price point. Use the PriceScaleCode to determine the true dollar value of the price point'
      - id: volume
        type: s4
        doc: 'The total interest quantity at this price point'
      - id: num_orders
        type: s2
        doc: 'The number of orders at this price point'
      - id: side
        type: u1
        enum: side
        doc: 'The side of the order, Buy vs Sell'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use'
  delta_update_messages:
    seq:
      - id: delta_update_message
        type: delta_update_message
        repeat: expr
        repeat-expr: _root.packet_header.message_count
        doc: 'A Delta Update message is published in response to events that occur in the book such as interest being added, executions, cancellations and interest routed to a different market'
  delta_update_message:
    seq:
      - id: delta_size
        type: s2
        doc: 'The number of bytes in this message including this field'
      - id: delta_update_message_body
        type: delta_update_message_body
        size: delta_size - 2
        doc: 'A Delta Update message is published in response to events that occur in the book such as interest being added, executions, cancellations and interest routed to a different market'
  delta_update_message_body:
    seq:
      - id: symbol_index
        type: s4
        doc: 'The ID (from the last Full Refresh Update) of the symbol for which information is requested. 0 = Requesting all symbols in this channel'
      - id: source_time
        type: millisecond_timestamp
        doc: 'The time the event occurred in the matching engine, in milliseconds since midnight. Milliseconds since Midnight epoch'
      - id: source_time_micro_secs
        type: s2
        doc: 'The number of microseconds that have elapsed within the millisecond published in the SourceTime field. If the ME event occurred at 13:12:56, 170 millisecs and 30 microsecs, this field will contain 30'
      - id: source_seq_num
        type: s4
        doc: 'The sequence number assigned by the client to the original request. It is returned by NYSE in this message for the client''s identification purposes'
      - id: source_session_id
        type: s1
        doc: 'Unused. Ignore any content'
      - id: quote_condition
        type: u1
        enum: quote_condition
        doc: 'The current quote condition for the symbol'
      - id: trading_status
        type: u1
        enum: trading_status
        doc: 'The current trading status of the equity'
      - id: price_scale_code
        type: s1
        doc: 'The number of digits after the decimal place in all prices for this symbol'
      - id: delta_price_point
        type: delta_price_point
        repeat: eos
        doc: 'Delta Message Price Point'
  delta_price_point:
    seq:
      - id: price_numerator
        type: s4
        doc: 'The price (numerator) of this price point. Use the PriceScaleCode to determine the true dollar value of the price point'
      - id: volume
        type: s4
        doc: 'The total interest quantity at this price point'
      - id: chg_qty
        type: s4
        doc: 'The volume of the event taking place (i.e. size of the order, cancel or execution)'
      - id: num_orders
        type: s2
        doc: 'The number of orders at this price point'
      - id: side
        type: u1
        enum: side
        doc: 'The side of the order, Buy vs Sell'
      - id: reason_code
        type: u1
        enum: reason_code
        doc: 'This field identifies why the volume at the price point was modified'
      - id: link_id_1
        type: s4
        doc: 'Unique ID for an execution. Correlates to the Deal ID in the gateway Execution Report msg'
      - id: link_id_2
        type: s4
        doc: 'Unused. Ignore any content'
      - id: link_id_3
        type: s4
        doc: 'Unused. Ignore any content'
  millisecond_timestamp:
    seq:
      - id: time
        type: s4
    instances:
      hour:
        value: time / 3600000 % 24
      minute:
        value: time / 60000 % 60
      second:
        value: time / 1000 % 60
      millisecond:
        value: time % 1000

enums:
  message_type:
    1:
      id: 'sequence_number_reset_message'
      doc: 'This message is sent to reset the Packet Sequence Number.'
    2:
      id: 'heartbeat_message'
      doc: 'Ultra heartbeat message.'
    5:
      id: 'unavailable_message'
      doc: 'This message will be sent over the Retransmission multicast channels to inform the clients of unavailability of a range of messages for which they have requested a retransmission.'
    10:
      id: 'request_response_message'
      doc: 'This message will be sent immediately via TCP/IP in response to the client''s request for a retransmission, refresh, or Symbol Index information. The requested information will follow in the appropriate retransmission or refresh channel.'
    19:
      id: 'heartbeat_subscription_message'
      doc: 'Heartbeat Subscription message.'
    20:
      id: 'retransmission_request_message'
      doc: 'This message is sent by clients to request a retransmission of missed packets. In response, a Request Response message (type 10) will be sent back over the Request TCP connection, and the retransmitted packets will be delivered over the Retransmission channels.'
    22:
      id: 'book_refresh_request_message'
      doc: 'This message is sent by clients requesting a full book refresh.'
    24:
      id: 'heartbeat_response_message'
      doc: 'Clients that remain connected to the Request server intraday must respond within 120 seconds to any heartbeat received with a single message of this type in its own packet. This response demonstrates that the TCP connection is still alive and prevents the Request Server from closing the connection.'
    27:
      id: 'extended_book_refresh_request_message'
      doc: 'The Extended Book Refresh Request message allows the client to request a refresh by symbol index as opposed to symbol, and to request a refresh of all symbols in a channel.'
    34:
      id: 'symbol_index_mapping_request_message'
      doc: 'This message is sent by clients requesting a refresh of Symbol Index mapping information only.'
    35:
      id: 'symbol_index_mapping_response_message'
      doc: 'This message is sent by the NYSE in response to a Symbol Index Request. When requesting Symbol Index Mapping, the request must be sent to the symbol''s corresponding channel, otherwise it will not be honored.'
    230:
      id: 'full_update_message'
      doc: 'This message contains the complete order book for a single symbol, with all price points, an aggregated quantity at each price point and symbol mapping information.'
    231:
      id: 'delta_update_message'
      doc: 'A Delta Update message is published in response to events that occur in the book such as interest being added, executions, cancellations and interest routed to a different market.'
  status:
    0x41:
      id: 'accepted'
      doc: 'Accepted'
    0x52:
      id: 'rejected'
      doc: 'Rejected'
  reject_reason:
    0x30:
      id: 'request_accepted'
      doc: 'Request Accepted'
    0x31:
      id: 'rejected_due_to_permissions'
      doc: 'Rejected Due To Permissions'
    0x32:
      id: 'invalid_sequence_range_eg_low_high'
      doc: 'Invalid Sequence Range Eg Low High'
    0x33:
      id: 'exceeded_max_sequence_range_1000'
      doc: 'Exceeded Max Sequence Range 1000'
    0x34:
      id: 'exceeded_max_retrans_requests_in_a_day'
      doc: 'Exceeded Max Retrans Requests In A Day'
    0x35:
      id: 'exceeded_max_refresh_requests_in_a_day'
      doc: 'Exceeded Max Refresh Requests In A Day'
    0x36:
      id: 'rejected_requested_seqnum_1000000_packets_in_the_past_use_refresh_to_recover_current_state_if_necessary'
      doc: 'Rejected Requested Seqnum 1000000 Packets In The Past Use Refresh To Recover Current State If Necessary'
  quote_condition:
    0x20:
      id: 'no_special_quote_condition'
      doc: 'No Special Quote Condition'
    0x57:
      id: 'slow_quote'
      doc: 'Slow Quote'
  trading_status:
    0x50:
      id: 'pre_opening'
      doc: 'Pre Opening'
    0x45:
      id: 'early_session'
      doc: 'Early Session'
    0x42:
      id: 'begin_accepting_orders'
      doc: 'Begin Accepting Orders'
    0x4f:
      id: 'core_session'
      doc: 'Core Session'
    0x4c:
      id: 'late_session'
      doc: 'Late Session'
    0x58:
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
  reason_code:
    0x4f:
      id: 'new_orderadditional_interest_added'
      doc: 'New Orderadditional Interest Added'
    0x43:
      id: 'cancel'
      doc: 'Cancel'
    0x45:
      id: 'execution'
      doc: 'Execution'
    0x58:
      id: 'multiple_events'
      doc: 'Multiple Events'

