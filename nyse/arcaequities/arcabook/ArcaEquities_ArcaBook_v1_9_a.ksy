# ---------------------------------------------------------------------
# Kaitai struct definition for: Nyse ArcaEquities ArcaBook Xdp v1.9.a
#
# Protocol:
#   Organization: New York Stock Exchange
#   Protocol: ArcaBook
#   Encoding: Exchange Data Publisher
#   Version: 1.9.a
#   Date: 03/24/2014
#   Specification: XDP_Depth_of_Book_Client_Spec.pdf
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
  id: nyse_arcaequities_arcabook_xdp_v1_9_a
  title: Nyse ArcaEquities ArcaBook Xdp v1.9.a
  license: MIT-0
  endian: le

doc: 'New York Stock Exchange Nyse Arca Equities ArcaBook Xdp v1.9.a'
doc-ref:
  - https://www.nyse.com/market-data/real-time/openbook-ultra
  - https://www.nyse.com/market-data/real-time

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
            'message_type::heartbeat_response_message': heartbeat_response_message
            'message_type::retransmission_request_message': retransmission_request_message
            'message_type::refresh_request_message': refresh_request_message
            'message_type::request_response_message': request_response_message
            'message_type::symbol_index_mapping_request_message': symbol_index_mapping_request_message
            'message_type::symbol_index_mapping_message': symbol_index_mapping_message
            'message_type::vendor_mapping_message': vendor_mapping_message
            'message_type::message_unavailable_message': message_unavailable_message
            'message_type::symbol_clear_message': symbol_clear_message
            'message_type::trading_session_change_message': trading_session_change_message
            'message_type::security_status_message': security_status_message
            'message_type::refresh_header_message': refresh_header_message
            'message_type::add_order_message': add_order_message
            'message_type::attributed_add_order_message': attributed_add_order_message
            'message_type::modify_order_message': modify_order_message
            'message_type::delete_order_message': delete_order_message
            'message_type::execution_message': execution_message
            'message_type::add_order_refresh_message': add_order_refresh_message
            'message_type::attributed_add_order_refresh_message': attributed_add_order_refresh_message
            'message_type::imbalance_message': imbalance_message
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
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: product_id
        type: u1
        doc: 'The product ID used in the XDP header to identify the NYSE Euronext feed'
      - id: channel_id
        type: u1
        doc: 'This field contains the multicast channel ID over which the packet was sent'
  source_time_reference_message:
    seq:
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
  heartbeat_response_message:
    seq:
      - id: source_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'This field represents the name of the source requesting retransmission. This field is 9 characters, null terminated'
  retransmission_request_message:
    seq:
      - id: begin_seq_num
        type: u4
        doc: 'The beginning sequence number of the requested range of messages to be retransmitted'
      - id: end_seq_num
        type: u4
        doc: 'The end sequence number of the requested range of messages to be retransmitted'
      - id: source_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'This field represents the name of the source requesting retransmission. This field is 9 characters, null terminated'
      - id: product_id
        type: u1
        doc: 'The product ID used in the XDP header to identify the NYSE Euronext feed'
      - id: channel_id
        type: u1
        doc: 'This field contains the multicast channel ID over which the packet was sent'
  refresh_request_message:
    seq:
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: source_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'This field represents the name of the source requesting retransmission. This field is 9 characters, null terminated'
      - id: product_id
        type: u1
        doc: 'The product ID used in the XDP header to identify the NYSE Euronext feed'
      - id: channel_id
        type: u1
        doc: 'This field contains the multicast channel ID over which the packet was sent'
  request_response_message:
    seq:
      - id: request_seq_num
        type: u4
        doc: 'This field contains the request message sequence number assigned by the client. It is used by the client to couple the request with the response message'
      - id: begin_seq_num
        type: u4
        doc: 'The beginning sequence number of the requested range of messages to be retransmitted'
      - id: end_seq_num
        type: u4
        doc: 'The end sequence number of the requested range of messages to be retransmitted'
      - id: source_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'This field represents the name of the source requesting retransmission. This field is 9 characters, null terminated'
      - id: product_id
        type: u1
        doc: 'The product ID used in the XDP header to identify the NYSE Euronext feed'
      - id: channel_id
        type: u1
        doc: 'This field contains the multicast channel ID over which the packet was sent'
      - id: status
        type: u1
        enum: status
        doc: 'This is a flag that indicates the reason why the request was rejected. Valid values:'
  symbol_index_mapping_request_message:
    seq:
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: source_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'This field represents the name of the source requesting retransmission. This field is 9 characters, null terminated'
      - id: product_id
        type: u1
        doc: 'The product ID used in the XDP header to identify the NYSE Euronext feed'
      - id: channel_id
        type: u1
        doc: 'This field contains the multicast channel ID over which the packet was sent'
      - id: retransmit_method
        type: u1
        enum: retransmit_method
        doc: 'This field identifies the Retransmission method for the symbol index mapping. Valid values:'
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
      - id: filler
        size: 1
        doc: 'This field is reserved for future use'
      - id: market_id
        type: u2
        enum: market_id
        doc: 'ID of the Originating Market'
      - id: system_id
        type: u1
        doc: 'ID of the Originating System. This field is not yet applicable to the NYSE & NYSE MKT equities market'
      - id: exchange_code
        type: u1
        enum: exchange_code
        doc: 'Exchanges where it is listed'
      - id: price_scale_code
        type: u1
        doc: 'Price scale for price conversion of the symbol'
      - id: security_type
        type: u1
        enum: security_type
        doc: 'Type of Security'
      - id: uot
        type: u2
        doc: 'Lot Size requirement'
      - id: prev_close_price
        type: u4
        doc: 'This field contains the previous day''s closing price for the security'
      - id: prev_close_volume
        type: u4
        doc: 'This field contains the previous day''s closing volume for the security'
      - id: price_resolution
        type: u1
        enum: price_resolution
        doc: 'All Penny, Penny/Nickel, Nickel/Dime'
      - id: round_lot
        type: u1
        enum: round_lot
        doc: 'Round Lot Accepted'
  vendor_mapping_message:
    seq:
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: vendor_id
        type: u8
        doc: 'See Vendor Mapping Table below'
      - id: vendor_id_2
        type: str
        size: 20
        encoding: ASCII
        doc: 'See Vendor Mapping Table below'
      - id: vendor
        type: u1
        enum: vendor
        doc: 'This field identifies which vendor this mapping applies to:'
  message_unavailable_message:
    seq:
      - id: begin_seq_num
        type: u4
        doc: 'The beginning sequence number of the requested range of messages to be retransmitted'
      - id: end_seq_num
        type: u4
        doc: 'The end sequence number of the requested range of messages to be retransmitted'
      - id: product_id
        type: u1
        doc: 'The product ID used in the XDP header to identify the NYSE Euronext feed'
      - id: channel_id
        type: u1
        doc: 'This field contains the multicast channel ID over which the packet was sent'
  symbol_clear_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: next_source_seq_num
        type: u4
        doc: 'This field contains the source sequence number value that the recipient should expect in the immediately succeeding data packet for the specific symbol'
  trading_session_change_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: trading_session
        type: trading_session
        doc: 'A Trading session can be a combination of the three-bit values'
  trading_session:
    meta:
      bit-endian: le
    seq:
      - id: ok_for_morning_hours
        type: b1
        doc: 'Ok for morning hours'
      - id: ok_for_national_hours_core
        type: b1
        doc: 'Ok for national hours (core)'
      - id: ok_for_late_hours
        type: b1
        doc: 'Ok for late hours'
      - id: reserved
        type: b5
        doc: 'Reserved'
  security_status_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: security_status
        type: u1
        enum: security_status
        doc: 'Halt Status Codes and Short Sale Restriction Codes. Note: For NYSE Arca, only the following values are valid: ''4'', ''5'' and ''E'''
      - id: halt_condition
        type: u1
        enum: halt_condition
        doc: 'Halt Condition'
  refresh_header_message:
    seq:
      - id: current_refresh_pkt
        type: u2
        doc: 'This field represents the current refresh packet in the update'
      - id: total_refresh_pkts
        type: u2
        doc: 'This field represents the total number of refresh packets you should expect in the update'
      - id: full_refresh_header
        type: full_refresh_header
        if: current_refresh_pkt == 1
        doc: 'Sequence number fields that only the full Refresh Header carries'
  full_refresh_header:
    seq:
      - id: last_seq_num
        type: u4
        doc: 'This field contains the last sequence number sent on the feed. The refresh is the state of the book as of this sequence number'
      - id: last_symbol_seq_num
        type: u4
        doc: 'This field contains the last symbol sequence number sent on the feed. The refresh is the symbol state of the book as of this sequence number'
  add_order_message:
    seq:
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: order_id
        type: u4
        doc: 'The Order ID identifies a unique order'
      - id: price
        type: u4
        doc: 'This field contains the price point. Use the Price scale from the symbol-mapping index'
      - id: volume
        type: u4
        doc: 'This field contains the order quantity in shares'
      - id: side
        type: u1
        enum: side
        doc: 'This field indicates the side of the order Buy/Sell'
      - id: order_idgtc_indicator
        type: u1
        enum: order_idgtc_indicator
        doc: 'This field specifies if Trade Order ID is a GTC order'
      - id: trade_session
        type: u1
        enum: trade_session
        doc: 'Trading sessions the order is eligible for. For NYSE and NYSE MKT, only 2 is applicable'
  attributed_add_order_message:
    seq:
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: order_id
        type: u4
        doc: 'The Order ID identifies a unique order'
      - id: price
        type: u4
        doc: 'This field contains the price point. Use the Price scale from the symbol-mapping index'
      - id: volume
        type: u4
        doc: 'This field contains the order quantity in shares'
      - id: side
        type: u1
        enum: side
        doc: 'This field indicates the side of the order Buy/Sell'
      - id: order_idgtc_indicator
        type: u1
        enum: order_idgtc_indicator
        doc: 'This field specifies if Trade Order ID is a GTC order'
      - id: trade_session
        type: u1
        enum: trade_session
        doc: 'Trading sessions the order is eligible for. For NYSE and NYSE MKT, only 2 is applicable'
      - id: firm_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field provides market participant''s firm ID'
  modify_order_message:
    seq:
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: order_id
        type: u4
        doc: 'The Order ID identifies a unique order'
      - id: price
        type: u4
        doc: 'This field contains the price point. Use the Price scale from the symbol-mapping index'
      - id: volume
        type: u4
        doc: 'This field contains the order quantity in shares'
      - id: side
        type: u1
        enum: side
        doc: 'This field indicates the side of the order Buy/Sell'
      - id: order_idgtc_indicator
        type: u1
        enum: order_idgtc_indicator
        doc: 'This field specifies if Trade Order ID is a GTC order'
      - id: reason_code
        type: u1
        doc: 'Modify Reason: 5 - Change (lost position in book), 6 - Routed (keep position in book), 7 - Modify Fill keep position. Reason Code 7 not applicable to NYSE or NYSE MKT. This field is left as a future enhancement. The default value is currently set as 0, which has no underlying meaning'
  delete_order_message:
    seq:
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: order_id
        type: u4
        doc: 'The Order ID identifies a unique order'
      - id: side
        type: u1
        enum: side
        doc: 'This field indicates the side of the order Buy/Sell'
      - id: order_idgtc_indicator
        type: u1
        enum: order_idgtc_indicator
        doc: 'This field specifies if Trade Order ID is a GTC order'
      - id: reason_code
        type: u1
        doc: 'Modify Reason: 5 - Change (lost position in book), 6 - Routed (keep position in book), 7 - Modify Fill keep position. Reason Code 7 not applicable to NYSE or NYSE MKT. This field is left as a future enhancement. The default value is currently set as 0, which has no underlying meaning'
  execution_message:
    seq:
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: order_id
        type: u4
        doc: 'The Order ID identifies a unique order'
      - id: price
        type: u4
        doc: 'This field contains the price point. Use the Price scale from the symbol-mapping index'
      - id: volume
        type: u4
        doc: 'This field contains the order quantity in shares'
      - id: order_idgtc_indicator
        type: u1
        enum: order_idgtc_indicator
        doc: 'This field specifies if Trade Order ID is a GTC order'
      - id: reason_code
        type: u1
        doc: 'Modify Reason: 5 - Change (lost position in book), 6 - Routed (keep position in book), 7 - Modify Fill keep position. Reason Code 7 not applicable to NYSE or NYSE MKT. This field is left as a future enhancement. The default value is currently set as 0, which has no underlying meaning'
      - id: trade_id
        type: u4
        doc: 'The TradeID identifies a unique transaction in the matching engine and allows clients to correlate execution reports to the last sale'
  add_order_refresh_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: order_id
        type: u4
        doc: 'The Order ID identifies a unique order'
      - id: price
        type: u4
        doc: 'This field contains the price point. Use the Price scale from the symbol-mapping index'
      - id: volume
        type: u4
        doc: 'This field contains the order quantity in shares'
      - id: side
        type: u1
        enum: side
        doc: 'This field indicates the side of the order Buy/Sell'
      - id: order_idgtc_indicator
        type: u1
        enum: order_idgtc_indicator
        doc: 'This field specifies if Trade Order ID is a GTC order'
      - id: trade_session
        type: u1
        enum: trade_session
        doc: 'Trading sessions the order is eligible for. For NYSE and NYSE MKT, only 2 is applicable'
  attributed_add_order_refresh_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: order_id
        type: u4
        doc: 'The Order ID identifies a unique order'
      - id: price
        type: u4
        doc: 'This field contains the price point. Use the Price scale from the symbol-mapping index'
      - id: volume
        type: u4
        doc: 'This field contains the order quantity in shares'
      - id: side
        type: u1
        enum: side
        doc: 'This field indicates the side of the order Buy/Sell'
      - id: order_idgtc_indicator
        type: u1
        enum: order_idgtc_indicator
        doc: 'This field specifies if Trade Order ID is a GTC order'
      - id: trade_session
        type: u1
        enum: trade_session
        doc: 'Trading sessions the order is eligible for. For NYSE and NYSE MKT, only 2 is applicable'
      - id: firm_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field provides market participant''s firm ID'
  imbalance_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH). Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'This field represents the nanosecond offset from the time reference second in UTC time (EPOCH). Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'This field identifies the numerical representation of the symbol'
      - id: symbol_seq_num
        type: u4
        doc: 'This field contains the symbol sequence number'
      - id: reference_price
        type: u4
        doc: 'The Reference Price is the Last Sale if the last sale is at or between the current best quote. Otherwise the Reference Price is the Bid Price if last sale is lower than Bid price, or the Offer price if last sale is higher than Offer price'
      - id: paired_qty
        type: u4
        doc: 'This field contains the paired off quantity at the reference price point'
      - id: total_imbalance_qty
        type: s4
        doc: 'This field contains the total imbalance quantity at the reference price point. For NYSE Arca, positive or negative Imbalance Quantities denote a Buy or Sell imbalance, respectively'
      - id: market_imbalance_qty
        type: s4
        doc: 'This field indicates the total market order imbalance at the reference price. For NYSE Arca, positive or negative Imbalance Quantities denote a Buy or Sell imbalance, respectively'
      - id: auction_time
        type: u2
        doc: 'Projected Auction Time (hhmm)'
      - id: auction_type
        type: u1
        enum: auction_type
        doc: 'Auction type. For the NYSE / NYSE MKT, the opening imbalance will have an "M" Auction Type'
      - id: imbalance_side
        type: u1
        enum: imbalance_side
        doc: 'This field indicates the side of the imbalance Buy/sell. This field is a future enhancement for NYSE Arca and will have a ''0'' value until such time. This field is not yet implemented and is left as a future release. Nullable, No Value = 0'
      - id: continuous_book_clearing_price
        type: u4
        doc: 'The Continuous Book Clearing Price is defined as the price closest to last sale where imbalance is zero. If a Book Clearing Price is not reached, a zero will be published. This field is a future enhancement for NYSE Arca and will have a ''0'' value until such time. This field is not yet implemented and is left as a future release'
      - id: closing_only_clearing_price
        type: u4
        doc: 'This field contains the indicative price against closing only order only. This field is a future enhancement for NYSE Arca and will have a ''0'' value until such time. This field is not yet implemented and is left as a future release'
      - id: ssr_filing_price
        type: u4
        doc: 'This field contains the SSR Filing Price, the price at which Sell Short interest will be filed in the matching in the event a Sell Short Restriction is in effect for the security. It is based on the National Best Bid at 9:30am and remains static after it has been determined. This field is a future enhancement for NYSE Arca and will have a ''0'' value until such time. This field is not yet implemented and is left as a future release'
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
      doc: 'This message is sent to ‘reset’ the Packet Sequence Number at start of day, in response to failures, and so forth. Note that this message will contain a valid sequence number.'
    2:
      id: 'source_time_reference_message'
      doc: 'Time Reference messages are sent only in the production multicast streams and represent the whole number of seconds in UTC time from the Matching Engines. These messages are sent out when required, not during specific time intervals.'
    12:
      id: 'heartbeat_response_message'
      doc: 'Clients that choose to establish and remain connected to the Retransmission Server intraday must respond to a heartbeat message with a heartbeat response message.'
    10:
      id: 'retransmission_request_message'
      doc: 'This message is sent by clients requesting missing messages identified by a sequence number gap. Upon receipt of a valid retransmission request message, the requested message(s) will be sent. The requested message(s) have the same message format and content as the original sent by the system.'
    15:
      id: 'refresh_request_message'
      doc: 'This message is sent by clients requesting a refresh. The system will provide the appropriate message(s) in response.'
    11:
      id: 'request_response_message'
      doc: 'This message will be sent immediately via TCP/IP in response to the client’s request for retransmission, refresh or symbol mapping messages.'
    13:
      id: 'symbol_index_mapping_request_message'
      doc: 'This message is sent by Subscribers via TCP/IP requesting the Symbol index mapping'
    3:
      id: 'symbol_index_mapping_message'
      doc: 'This message is sent to Subscribers via TCP/IP or Multicast upon request of the Symbol index mapping. A Binary zero in any field (including ASCII) unless specified represents that the information is not currently available.'
    4:
      id: 'vendor_mapping_message'
      doc: 'This message will be sent to inform the subscribers of other vendor symbology that maps to NYSE Symbols'
    31:
      id: 'message_unavailable_message'
      doc: 'This message will be sent to inform the subscribers of unavailability of a range of messages for which they may have requested retransmission via the Retransmission Multicast channels.'
    32:
      id: 'symbol_clear_message'
      doc: 'The following table describes the body fields of a Symbol Clear message. This message is sent by NYSE Euronext in response to issues with a specific symbol, i.e. system problems that corrupt order book, a local failover, or DR situation.'
    33:
      id: 'trading_session_change_message'
      doc: 'This message is sent in response to a trading session change for a specific symbol. All open order that is not in the same Trading Session should be deleted for that symbol.'
    34:
      id: 'security_status_message'
      doc: 'This message will be sent to inform the subscribers of Trading Halts on the securities traded.'
    35:
      id: 'refresh_header_message'
      doc: 'This message is the first message type sent each refresh packet and will never been sent out as its own packet.'
    100:
      id: 'add_order_message'
      doc: 'Order Book Add Order message. Size of the message: 31 bytes (NYSE, NYSE MKT and NYSE Arca).'
    107:
      id: 'attributed_add_order_message'
      doc: 'Order Book Attribution Add Order message. Size of the message: NYSE 31 bytes, NYSE MKT 31 bytes, NYSE Arca 36 bytes.'
    101:
      id: 'modify_order_message'
      doc: 'Sent when an order in the Order Book is modified: the price or the size of the order changes, or the order is routed to an away market with some shares remaining in the Order Book. The Order ID refers to the original order sent in the add order message. Size of the message: 31 bytes (NYSE, NYSE MKT and NYSE Arca).'
    102:
      id: 'delete_order_message'
      doc: 'Sent when an order is taken off of the order book: the order is cancelled, expires, or is routed to an away market. Size of the message: 23 bytes (NYSE, NYSE MKT and NYSE Arca).'
    103:
      id: 'execution_message'
      doc: 'Order Book Execution message. With reason codes set to zero, a partial fill is followed by a modify message and a full fill by a delete message for the executed OrderID; with reason codes in use, only the execution message is sent, with reason code 7 (reduce the order''s volume) or 3 (remove the order). Size of the message: 34 bytes (NYSE, NYSE MKT and NYSE Arca).'
    106:
      id: 'add_order_refresh_message'
      doc: 'Sent only during a refresh or after a symbol clear which will result in a book refresh. Size of the message: 35 bytes (NYSE, NYSE MKT and NYSE Arca).'
    108:
      id: 'attributed_add_order_refresh_message'
      doc: 'Sent by NYSE Arca only during a refresh or after a symbol clear which will result in a book refresh. Size of the message: NYSE 35 bytes, NYSE MKT 35 bytes, NYSE Arca 40 bytes.'
    105:
      id: 'imbalance_message'
      doc: 'Imbalance message. Size of the message: 52 bytes (NYSE, NYSE MKT and NYSE Arca).'
  status:
    0x30:
      id: 'message_was_accepted'
      doc: 'Message was accepted'
    0x31:
      id: 'rejected_due_to_an_invalid_source_id'
      doc: 'Rejected due to an Invalid Source ID'
    0x32:
      id: 'rejected_due_to_invalid_sequence_range'
      doc: 'Rejected due to invalid sequence range'
    0x33:
      id: 'rejected_due_to_maximum_sequence_range_see_threshold_limits'
      doc: 'Rejected due to maximum sequence range (see threshold limits)'
    0x34:
      id: 'rejected_due_to_maximum_request_in_a_day'
      doc: 'Rejected due to maximum request in a day'
    0x35:
      id: 'rejected_due_to_maximum_number_of_refresh_requests_in_a_day'
      doc: 'Rejected due to maximum number of refresh requests in a day'
    0x36:
      id: 'rejected_request_message_seq_num_ttl_time_to_live_is_too_old_use_refresh_to_recover_current_state_if_necessary'
      doc: 'Rejected. Request message SeqNum TTL (Time to live) is too old. Use refresh to recover current state if necessary.'
    0x37:
      id: 'rejected_due_to_an_invalid_channel_id'
      doc: 'Rejected due to an Invalid Channel ID'
    0x38:
      id: 'rejected_due_to_an_invalid_product_id'
      doc: 'Rejected due to an Invalid Product ID'
    0x39:
      id: 'rejected_due_to_1_invalid_msg_type_or_2_mismatch_between_msg_type_and_msg_size'
      doc: 'Rejected due to: 1) Invalid MsgType, or 2) Mismatch between MsgType and MsgSize'
  retransmit_method:
    0:
      id: 'retransmit_via_udp'
      doc: 'retransmit via UDP'
  market_id:
    1:
      id: 'nyse_cash'
      doc: 'NYSE Cash'
    2:
      id: 'europe_cash'
      doc: 'Europe Cash'
    3:
      id: 'nyse_arca_cash'
      doc: 'NYSE Arca Cash'
    4:
      id: 'nyse_arca_options'
      doc: 'NYSE/Arca Options'
    5:
      id: 'nyse_arca_bonds'
      doc: 'NYSE/Arca Bonds'
    6:
      id: 'arca_edge'
      doc: 'ArcaEdge'
    7:
      id: 'liffe'
      doc: 'LIFFE'
    8:
      id: 'nyse_amex_options'
      doc: 'NYSE Amex Options'
    9:
      id: 'nyse_mkt_cash'
      doc: 'NYSE MKT Cash'
  exchange_code:
    0x4e:
      id: 'nyse'
      doc: 'NYSE'
    0x50:
      id: 'nyse_arca'
      doc: 'NYSE Arca'
    0x51:
      id: 'nasdaq'
      doc: 'NASDAQ'
    0x41:
      id: 'nyse_mkt'
      doc: 'NYSE MKT'
    0x5a:
      id: 'bats'
      doc: 'BATS'
  security_type:
    0x41:
      id: 'adr'
      doc: 'ADR'
    0x43:
      id: 'common_stock'
      doc: 'COMMON STOCK'
    0x44:
      id: 'debentures'
      doc: 'DEBENTURES'
    0x45:
      id: 'etf'
      doc: 'ETF'
    0x46:
      id: 'foreign'
      doc: 'FOREIGN'
    0x48:
      id: 'american_depositary_shares'
      doc: 'AMERICAN DEPOSITARY SHARES'
    0x49:
      id: 'units_i'
      doc: 'UNITS'
    0x4c:
      id: 'index_linked_notes'
      doc: 'INDEX LINKED NOTES'
    0x4d:
      id: 'miscliquid_trust'
      doc: 'MISC/LIQUID TRUST'
    0x4f:
      id: 'ordinary_shares'
      doc: 'ORDINARY SHARES'
    0x50:
      id: 'preferred_stock'
      doc: 'PREFERRED STOCK'
    0x52:
      id: 'rights'
      doc: 'RIGHTS'
    0x53:
      id: 'shares_of_beneficiary_interest'
      doc: 'SHARES OF BENEFICIARY INTEREST'
    0x54:
      id: 'test'
      doc: 'TEST'
    0x55:
      id: 'units_u'
      doc: 'UNITS'
    0x57:
      id: 'warrant'
      doc: 'WARRANT'
  price_resolution:
    0:
      id: 'all_penny'
      doc: 'All Penny'
    1:
      id: 'penny_nickel'
      doc: 'Penny/Nickel'
    5:
      id: 'nickel_dime'
      doc: 'Nickel/Dime'
  round_lot:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  vendor:
    0:
      id: 'comstock'
      doc: 'Comstock'
    1:
      id: 'bloomberg'
      doc: 'Bloomberg'
  security_status:
    0x33:
      id: 'opening_delay'
      doc: 'Opening Delay'
    0x34:
      id: 'trading_halt'
      doc: 'Trading Halt'
    0x35:
      id: 'resume'
      doc: 'Resume'
    0x36:
      id: 'no_openno_resume'
      doc: 'No open/no resume'
    0x41:
      id: 'short_sale_restriction_activated_day_1'
      doc: 'Short Sale Restriction Activated (Day 1)'
    0x43:
      id: 'short_sale_restriction_continued_day_2'
      doc: 'Short Sale Restriction Continued (Day 2)'
    0x44:
      id: 'short_sale_restriction_deactivated'
      doc: 'Short Sale Restriction Deactivated'
    0x7e:
      id: 'no_short_sale_in_effect'
      doc: 'No Short Sale in Effect. Only in the event of a prior day correction/cancel affecting the Short Sale Restriction'
    0x45:
      id: 'short_sale_restriction_in_effect'
      doc: 'Short Sale restriction in Effect. Only in the event of a prior day correction/cancel affecting the Short Sale Restriction'
  halt_condition:
    0x20:
      id: 'not_applicable'
      doc: 'Not applicable'
    0x7e:
      id: 'security_not_delayedhalted'
      doc: 'Security not delayed/halted'
    0x41:
      id: 'as_of_update'
      doc: 'As of Update'
    0x44:
      id: 'news_dissemination'
      doc: 'News dissemination'
    0x49:
      id: 'order_imbalance'
      doc: 'Order imbalance'
    0x50:
      id: 'news_pending'
      doc: 'News pending'
    0x4a:
      id: 'due_to_related_security_news_dissemination'
      doc: 'Due to related security - news dissemination'
    0x4b:
      id: 'due_to_related_security_news_pending'
      doc: 'Due to related security - news pending'
    0x4d:
      id: 'volatility_trading_pause'
      doc: 'Volatility Trading Pause'
    0x51:
      id: 'due_to_related_security'
      doc: 'Due to related security'
    0x53:
      id: 'related_security_not_used'
      doc: 'Related security (not used)'
    0x56:
      id: 'in_view_of_common'
      doc: 'In view of common'
    0x58:
      id: 'equipment_changeover'
      doc: 'Equipment changeover'
    0x59:
      id: 'sub_penny_trading'
      doc: 'Sub penny Trading'
    0x5a:
      id: 'no_open_no_resume'
      doc: 'No open/No resume'
  side:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'
  order_idgtc_indicator:
    0:
      id: 'day_order'
      doc: 'Day Order'
    1:
      id: 'gtc_order'
      doc: 'Gtc Order'
  trade_session:
    1:
      id: 'ok_for_morning_hours'
      doc: 'Ok For Morning Hours'
    2:
      id: 'ok_for_national_hours_core'
      doc: 'Ok For National Hours Core'
    3:
      id: 'ok_for_morning_and_core'
      doc: 'Ok For Morning And Core'
    4:
      id: 'ok_for_late_hours'
      doc: 'Ok For Late Hours'
    6:
      id: 'ok_for_core_and_late'
      doc: 'Ok For Core And Late'
    7:
      id: 'ok_for_morning_core_and_late'
      doc: 'Ok For Morning Core And Late'
  auction_type:
    0x4f:
      id: 'open_4_am_arca_only'
      doc: 'Open 4 Am Arca Only'
    0x4d:
      id: 'market_930_am'
      doc: 'Market 930 Am'
    0x48:
      id: 'halt'
      doc: 'Halt'
    0x43:
      id: 'closing'
      doc: 'Closing'
    0x52:
      id: 'regulatory_imbalance'
      doc: 'Regulatory Imbalance'
  imbalance_side:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'
    0x20:
      id: 'no_imbalance'
      doc: 'No Imbalance'

