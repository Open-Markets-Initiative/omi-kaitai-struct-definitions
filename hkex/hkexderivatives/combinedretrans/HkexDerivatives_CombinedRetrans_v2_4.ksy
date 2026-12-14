# ---------------------------------------------------------------------
# Kaitai struct definition for: Hkex HkexDerivatives CombinedRetrans Omd v2.4
#
# Protocol:
#   Organization: Hong Kong Exchanges and Clearing
#   Protocol: Orion Market Data Derivatives Combined Retransmission
#   Encoding: Orion Market Data
#   Version: 2.4
#   Date: 12/4/2026
#   Specification: HKEX_OMD_Derivatives_Binary_Interface_Specifications_v2_4.pdf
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
  id: hkex_hkexderivatives_combinedretrans_omd_v2_4
  title: Hkex HkexDerivatives CombinedRetrans Omd v2.4
  license: MIT-0
  endian: le

doc: 'Hong Kong Exchanges and Clearing Hkex Derivatives Market Orion Market Data Derivatives Combined Retransmission Omd v2.4'
doc-ref:
  - https://www.hkex.com.hk/Services/Market-Data-Services/Infrastructure/HKEX-Orion-Market-Data-Platform-Derivatives-Market-OMD-D?sc_lang=en
  - https://www.hkex.com.hk/Mutual-Market/Stock-Connect/Reference-Materials/Technical-Documents

seq:
  - id: packet_header
    type: packet_header_struct
    doc: 'Omd packet header (byte-identical to the Udp form; SeqNum and SendTime set to 0 on Tcp per §3.5)'
  - id: message_buffer
    type: message_buffer_struct
    size-eos: true
    if: not (packet_header.compression_mode == compression_mode::compression_applied)
    doc: 'The packet''s message area: the messages it counts, or one ZliB block holding them'
  - id: message_buffer_zlib
    size-eos: true
    process: zlib
    type: message_buffer_struct
    if: packet_header.compression_mode == compression_mode::compression_applied
    doc: 'Message Buffer, Zlib compressed when packet_header.compression_mode == compression_mode::compression_applied: inflated and read as Message Buffer'

types:
  packet_header_struct:
    seq:
      - id: pkt_size
        type: u2
        doc: 'Size of the packet including this field'
      - id: msg_count
        type: u1
        doc: 'Number of messages included in the packet'
      - id: compression_mode
        type: u1
        enum: compression_mode
        doc: 'Indicates if compression is applied on messages in the packet'
      - id: seq_num
        type: u4
        doc: 'Sequence number field — set to 0 on Tcp retrans per §3.5'
      - id: send_time
        type: nanosecond_timestamp
        doc: 'Send time field — set to 0 on Tcp retrans per §3.5. Nanoseconds since Unix epoch'
  message_buffer_struct:
    seq:
      - id: message
        type: message
        repeat: expr
        repeat-expr: _root.packet_header.msg_count
  message:
    seq:
      - id: msg_header
        type: msg_header
        doc: 'Omd message header'
      - id: payload
        size: msg_header.msg_size - 4
        type:
          switch-on: msg_header.msg_type
          cases:
            'msg_type::add_order': add_order
            'msg_type::aggregate_implied_quantity': aggregate_implied_quantity
            'msg_type::aggregate_order_book_update_message': aggregate_order_book_update_message
            'msg_type::calculated_opening_price_message': calculated_opening_price_message
            'msg_type::sequence_reset': sequence_reset
            'msg_type::disaster_recovery_signal_message': disaster_recovery_signal_message
            'msg_type::delete_order': delete_order
            'msg_type::implied_volatility_message': implied_volatility_message
            'msg_type::market_alert_message': market_alert_message
            'msg_type::modify_order': modify_order
            'msg_type::open_interest_message': open_interest_message
            'msg_type::orderbook_clear_message': orderbook_clear_message
            'msg_type::quote_request': quote_request
            'msg_type::commodity_definition': commodity_definition
            'msg_type::class_definition': class_definition
            'msg_type::instrument_definition': instrument_definition
            'msg_type::combination_definition': combination_definition
            'msg_type::refresh_complete': refresh_complete
            'msg_type::logon': logon
            'msg_type::logon_response': logon_response
            'msg_type::retransmission_request': retransmission_request
            'msg_type::retransmission_response': retransmission_response
            'msg_type::market_status': market_status
            'msg_type::instrument_status': instrument_status
            'msg_type::commodity_and_class_status': commodity_and_class_status
            'msg_type::vcm_trigger': vcm_trigger
            'msg_type::thm_trigger': thm_trigger
            'msg_type::trade': trade
            'msg_type::trade_amendment_message': trade_amendment_message
            'msg_type::trade_statistics_message': trade_statistics_message
  msg_header:
    seq:
      - id: msg_size
        type: u2
        doc: 'Length of the message'
      - id: msg_type
        type: u2
        enum: msg_type
        doc: 'Code identifying this message type'
  add_order:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: order_id
        type: u8
        doc: 'Unique identifier per instrument and side for each order'
      - id: price
        type: s8_nullable
        doc: 'Price. Decimal places determined from Class Definition field DecimalInPrice. Null means N/A. Nullable, No Value = -9223372036854775808'
      - id: quantity
        type: u4
        doc: 'Number of contracts'
      - id: side
        type: u1
        enum: side
        doc: 'Side of the order'
      - id: lot_type
        type: u1
        enum: lot_type
        doc: 'Lot Type'
      - id: order_type
        type: u1
        enum: order_type
        doc: 'Additional order attributes'
      - id: order_book_position
        type: u4
        doc: 'Order rank information for the order position within the order book'
      - id: business_time
        type: nanosecond_timestamp
        doc: 'Transaction time. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond. Null means N/A. Nanoseconds since Unix epoch'
      - id: filler_1
        size: 1
        doc: 'Padding'
  aggregate_implied_quantity:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: implied_price
        type: s8_nullable
        doc: 'Implied Price. Decimal places determined from Class Definition field “DecimalInPrice”. Null means N/A. Nullable, No Value = -9223372036854775808'
      - id: implied_quantity
        type: u8
        doc: 'Aggregated Implied Quantity at Implied Price'
      - id: side
        type: u1
        enum: side
        doc: 'Side of the order'
      - id: filler_1
        size: 1
        doc: 'Padding'
  aggregate_order_book_update_message:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: filler_3
        size: 3
        doc: 'Padding'
      - id: num_book_entry
        type: u1
        doc: 'Number of book entries within the message'
      - id: book_entry
        type: book_entry
        repeat: expr
        repeat-expr: num_book_entry
        doc: 'The aggregate order book is sent whenever there is a orderbook change'
  book_entry:
    seq:
      - id: aggregate_quantity
        type: u4
        doc: 'Aggregated quantity of normal order at this Price Level'
      - id: aggregate_imp_quantity
        type: u4
        doc: 'Aggregated implied quantity at this Price Level'
      - id: price
        type: s8_nullable
        doc: 'Price. Decimal places determined from Class Definition field DecimalInPrice. Null means N/A. Nullable, No Value = -9223372036854775808'
      - id: number_of_orders
        type: u2
        doc: 'Number of normal orders; 0 when only implied quantity is presented, but no normal order, at this Price Level'
      - id: book_entry_side
        type: u1
        enum: book_entry_side
        doc: 'Side of the order'
      - id: filler_1
        size: 1
        doc: 'Padding'
      - id: price_level
        type: u1
        doc: 'Indicates the price level (within top 10) of the information carried in the message'
      - id: update_action
        type: u1
        enum: update_action
        doc: 'Type of market data update action'
  calculated_opening_price_message:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: calculated_opening_price
        type: s8_nullable
        doc: 'Calculated Opening Price. Nullable, No Value = -9223372036854775808'
      - id: filler_4
        size: 4
        doc: 'Padding'
      - id: calculated_opening_quantity
        type: u8
        doc: 'Shows the quantity available at Calculated Opening Price'
  sequence_reset:
    seq:
      - id: new_seq_no
        type: u4
        doc: 'New sequence number'
  disaster_recovery_signal_message:
    seq:
      - id: dr_status
        type: u4
        enum: dr_status
        doc: 'Status during site failover'
  delete_order:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: order_id
        type: u8
        doc: 'Unique identifier per instrument and side for each order'
      - id: side
        type: u1
        enum: side
        doc: 'Side of the order'
      - id: business_time
        type: nanosecond_timestamp
        doc: 'Transaction time. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond. Null means N/A. Nanoseconds since Unix epoch'
      - id: filler_1
        size: 1
        doc: 'Padding'
  implied_volatility_message:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: implied_volatility
        type: decimal_u4_4
        doc: 'Implied Volatility. 4 implied decimal places. Implied decimal with scale 1e-4'
  market_alert_message:
    seq:
      - id: alert_id
        type: u8
        doc: 'The reference ID for this alert, unique for any given day'
      - id: source
        type: u1
        enum: source
        doc: 'Source ID for this alert message'
      - id: header
        type: str
        size: 320
        encoding: UTF-16LE
        doc: 'Header. In the case of multiple fragments, this field is only populated in the first fragment'
      - id: last_fragment
        type: u1
        enum: last_fragment
        doc: 'Indicates whether this message is the last in a sequence of messages'
      - id: info_type
        type: u1
        enum: info_type
        doc: 'Information Type'
      - id: priority
        type: u1
        enum: priority
        doc: 'Priority'
      - id: num_content
        type: u1
        doc: 'Maximum 3 lines'
      - id: content
        type: str
        size: 320
        encoding: UTF-16LE
        repeat: expr
        repeat-expr: num_content
        doc: 'Market Alert Content'
  modify_order:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: order_id
        type: u8
        doc: 'Unique identifier per instrument and side for each order'
      - id: price
        type: s8_nullable
        doc: 'Price. Decimal places determined from Class Definition field DecimalInPrice. Null means N/A. Nullable, No Value = -9223372036854775808'
      - id: quantity
        type: u4
        doc: 'Number of contracts'
      - id: side
        type: u1
        enum: side
        doc: 'Side of the order'
      - id: filler_2
        size: 2
        doc: 'Padding'
      - id: order_type
        type: u1
        enum: order_type
        doc: 'Additional order attributes'
      - id: order_book_position
        type: u4
        doc: 'Order rank information for the order position within the order book'
      - id: business_time
        type: nanosecond_timestamp
        doc: 'Transaction time. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond. Null means N/A. Nanoseconds since Unix epoch'
  open_interest_message:
    seq:
      - id: day_indicator
        type: u2
        enum: day_indicator
        doc: 'Session indicator used to distinguish between the previous and current business days for Settlement, GrossOI and NetOI'
      - id: filler_6
        size: 6
        doc: 'Padding'
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: settlement_price
        type: s8_nullable
        doc: 'If DayIndicator = 1, Settlement Price determined after the T session of the previous business day; if DayIndicator = 0, Settlement Price determined after the T session of the current business day. Nullable, No Value = -9223372036854775808'
      - id: gross_oi
        type: s4_nullable
        doc: 'If DayIndicator = 1, Gross Open Interest right before the start of the current business day; if DayIndicator = 0, Gross Open Interest up to the close of the T session of the current business day. Nullable, No Value = -2147483648'
      - id: net_oi
        type: s4_nullable
        doc: 'If DayIndicator = 1, Net Open Interest right before the start of the current business day; if DayIndicator = 0, Net Open Interest up to the close of the T session of the current business day. Nullable, No Value = -2147483648'
  orderbook_clear_message:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
  quote_request:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: quote_quantity
        type: s4
        doc: 'Quantity'
      - id: bid_ask_flag
        type: u1
        enum: bid_ask_flag
        doc: 'Indicates if the quote request is for a Bid or Ask or both'
      - id: filler_3
        size: 3
        doc: 'Padding'
  commodity_definition:
    seq:
      - id: commodity_code
        type: u4
        doc: 'Numerical identifier of the Underlying'
      - id: commodity_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Descriptive Name of the underlying'
      - id: commodity_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Commodity ID of the underlying'
      - id: underlying_code
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying Code of the Commodity'
      - id: underlying_type
        type: u1
        enum: underlying_type
        doc: 'Type of the underlying'
      - id: decimal_in_underlying_price
        type: u1
        doc: 'Number of implicit decimals in the underlying price'
      - id: base_currency
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Defines the trading currency'
      - id: underlying_source
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying Code Reference source'
      - id: ca_created
        type: u1
        enum: ca_created
        doc: 'Whether it is created by Capital Adjustment (CA) process'
      - id: effective_tomorrow
        type: u1
        enum: effective_tomorrow
        doc: 'Declaration for instrument to be traded the next day'
      - id: filler_6
        size: 6
        doc: 'Padding'
  class_definition:
    seq:
      - id: instrument_class_id
        type: str
        size: 14
        encoding: ASCII
        pad-right: 0x20
        doc: 'The ASCII representation of the instrument class'
      - id: instrument_class_key
        type: u4
        doc: 'A short-cut key of the Instrument Class'
      - id: instrument_class_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'The full ASCII representation'
      - id: exchange
        type: u2
        doc: 'Exchange Identifier'
      - id: market
        type: u2
        enum: market
        doc: 'Market Code'
      - id: instrument_group
        type: u2
        enum: instrument_group
        doc: 'Instrument Group'
      - id: modifier
        type: u1
        doc: 'Value is incremented by one each time the instrument is involved in an issue, split, etc'
      - id: commodity_code
        type: u4
        doc: 'Numerical identifier of the Underlying'
      - id: filler_3
        size: 3
        doc: 'Padding'
      - id: price_quotation_factor
        type: u4
        doc: 'Implies the contracted value of the product'
      - id: contract_size
        type: u4
        doc: 'Number of Underlying entities per contract'
      - id: decimal_in_contract_size
        type: u1
        doc: 'Implicit decimals in Contract Size and Price Quotation Factor'
      - id: decimal_in_strike_price
        type: u1
        doc: 'Number of implicit decimals in the Strike Price'
      - id: decimal_in_price
        type: u1
        doc: 'Number of implicit decimals in Price fields and Tick Size'
      - id: tick_size
        type: s8
        doc: 'Minimum Fluctuation of the product'
      - id: tradable
        type: u1
        enum: tradable
        doc: 'Defines if the instrument is a tradable instrument'
      - id: base_currency
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Defines the trading currency'
      - id: settlement_currency_id
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Full descriptive name of the Settlement Currency'
      - id: effective_tomorrow
        type: u1
        enum: effective_tomorrow
        doc: 'Declaration for instrument to be traded the next day'
      - id: filler_7
        size: 7
        doc: 'Padding'
  instrument_definition:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: symbol
        type: str
        size: 32
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol'
      - id: instrument_class_key
        type: u4
        doc: 'A short-cut key of the Instrument Class'
      - id: exchange
        type: u2
        doc: 'Exchange Identifier'
      - id: market
        type: u2
        enum: market
        doc: 'Market Code'
      - id: instrument_group
        type: u2
        enum: instrument_group
        doc: 'Instrument Group'
      - id: modifier
        type: u1
        doc: 'Value is incremented by one each time the instrument is involved in an issue, split, etc'
      - id: commodity_code
        type: u4
        doc: 'Numerical identifier of the Underlying'
      - id: last_trading_date
        type: yyyymmdd_date_nullable
        doc: 'Last trading date of the instrument. Nullable, Not Available = 0'
      - id: strike_price
        type: s8
        doc: 'Price at which a specific options instrument can be exercised'
      - id: filler_3
        size: 3
        doc: 'Padding'
      - id: date_time_last_trading
        type: nanosecond_timestamp
        doc: 'The last trading time of the instrument in UTC timestamp (nanoseconds since 1970). Nanoseconds since Unix epoch'
      - id: effective_last_trading_date
        type: yyyymmdd_date_nullable
        doc: 'Sets the effective last trading date. Nullable, Not Available = 0'
      - id: date_time_first_trading
        type: nanosecond_timestamp
        doc: 'The first trading time of the instrument in UTC timestamp (nanoseconds since 1970). Nanoseconds since Unix epoch'
      - id: instrument_definition_status_code
        type: u1
        enum: instrument_definition_status_code
        doc: 'The actual status of the instrument at start of the day'
      - id: decimal_in_strike_price
        type: u1
        doc: 'Number of implicit decimals in the Strike Price'
      - id: decimal_in_price
        type: u1
        doc: 'Number of implicit decimals in Price fields and Tick Size'
      - id: financial_product
        type: u1
        enum: financial_product
        doc: 'Financial Product'
      - id: put_or_call
        type: u1
        enum: put_or_call
        doc: 'Identifies whether the series is a put or call type'
      - id: instrument_contract_size
        type: u4
        doc: 'Number of Underlying entities per contract'
      - id: instrument_price_quotation_factor
        type: u4
        doc: 'Implies the contracted value of the product'
      - id: number_of_legs
        type: u1
        doc: 'Number of legs in the instrument'
      - id: vcm_flag
        type: u1
        enum: vcm_flag
        doc: 'Indicate whether Volatility Control Mechanism (VCM) is applicable'
      - id: isin_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'International Securities Identification Number. Null If Not Available'
      - id: effective_tomorrow
        type: u1
        enum: effective_tomorrow
        doc: 'Declaration for instrument to be traded the next day'
      - id: filler_4
        size: 4
        doc: 'Padding'
  combination_definition:
    seq:
      - id: combo_orderbook_id
        type: u4
        doc: 'Uniquely identifies a combination instrument'
      - id: leg_orderbook_id
        type: u4
        doc: 'Uniquely identifies a leg instrument'
      - id: filler_3
        size: 3
        doc: 'Padding'
      - id: leg_side
        type: u1
        enum: leg_side
        doc: 'Identifies the leg side within the combination'
      - id: leg_ratio
        type: s4
        doc: 'Relative numbers of bid and ask contracts between legs'
  refresh_complete:
    seq:
      - id: last_seq_num
        type: u4
        doc: 'Sequence number with which'
  logon:
    seq:
      - id: username
        type: str
        size: 12
        encoding: ASCII
        doc: 'Username to log on, padded'
  logon_response:
    seq:
      - id: session_status
        type: u1
        enum: session_status
        doc: 'Status of the session'
      - id: filler_3
        size: 3
        doc: 'Padding'
  retransmission_request:
    seq:
      - id: channel_id
        type: u2
        doc: 'Multicast Channel ID to which'
      - id: filler_2
        size: 2
        doc: 'Padding'
      - id: begin_seq_num
        type: u4
        doc: 'Beginning of sequence'
      - id: end_seq_num
        type: u4
        doc: 'Message sequence number of'
  retransmission_response:
    seq:
      - id: channel_id
        type: u2
        doc: 'Multicast Channel ID to which'
      - id: retrans_status
        type: u1
        enum: retrans_status
        doc: 'Status of the Retransmission response'
      - id: filler_1
        size: 1
        doc: 'Padding'
      - id: begin_seq_num
        type: u4
        doc: 'Beginning of sequence'
      - id: end_seq_num
        type: u4
        doc: 'Message sequence number of'
  market_status:
    seq:
      - id: state_level
        type: u1
        enum: state_level
        doc: 'Indicates the level which a state applies to'
      - id: instrument_class_key
        type: u4
        doc: 'A short-cut key of the Instrument Class'
      - id: market
        type: u2
        enum: market
        doc: 'Market Code'
      - id: instrument_group
        type: u2
        enum: instrument_group
        doc: 'Instrument Group'
      - id: commodity_code
        type: u4
        doc: 'Numerical identifier of the Underlying'
      - id: filler_8
        size: 8
        doc: 'Padding'
      - id: actual_start_date
        type: yyyymmdd_ascii_date
        doc: 'UTC Start Date'
      - id: actual_start_time
        type: hhmmss_ascii_time
        doc: 'UTC Start Time'
      - id: planned_start_date
        type: yyyymmdd_ascii_date
        doc: 'UTC next planned Date'
      - id: planned_start_time
        type: hhmmss_ascii_time
        doc: 'UTC next planned time'
      - id: trading_session
        type: u1
        enum: trading_session
        doc: 'Business Trading State'
      - id: state
        type: u2
        enum: state
        doc: 'Numeric identification of the State Type'
      - id: filler_2
        size: 2
        doc: 'Padding'
  instrument_status:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: suspension_indicator
        type: u1
        enum: suspension_indicator
        doc: 'Indicates if the instrument is suspended or not'
      - id: instrument_status_code
        type: u1
        enum: instrument_status_code
        doc: 'The actual status of the instrument at start of the day'
      - id: filler_2
        size: 2
        doc: 'Padding'
  commodity_and_class_status:
    seq:
      - id: commodity_code
        type: u4
        doc: 'Numerical identifier of the Underlying'
      - id: instrument_class_key
        type: u4
        doc: 'A short-cut key of the Instrument Class'
      - id: suspended
        type: u1
        enum: suspended
        doc: 'Defines if the commodity or instrument class is suspended or not'
      - id: filler_1
        size: 1
        doc: 'Padding'
  vcm_trigger:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: cooling_off_start_time
        type: nanosecond_timestamp
        doc: 'Time when the cooling off period starts (UTC timestamp). Nanoseconds since Unix epoch'
      - id: cooling_off_end_time
        type: nanosecond_timestamp
        doc: 'Time when the cooling off period ends (UTC timestamp). Nanoseconds since Unix epoch'
      - id: vcm_reference_price
        type: s8
        doc: 'Reference Price'
      - id: vcm_lower_price
        type: s8
        doc: 'Lower price in the price band allowed during the cooling off period'
      - id: vcm_upper_price
        type: s8
        doc: 'Upper price in the price band allowed during the cooling off period'
      - id: filler_2
        size: 2
        doc: 'Padding'
  thm_trigger:
    seq:
      - id: instrument_class_key
        type: u4
        doc: 'A short-cut key of the Instrument Class'
      - id: market
        type: u2
        enum: market
        doc: 'Market Code'
      - id: instrument_group
        type: u2
        enum: instrument_group
        doc: 'Instrument Group'
      - id: modifier
        type: u1
        doc: 'Value is incremented by one each time the instrument is involved in an issue, split, etc'
      - id: commodity_code
        type: u4
        doc: 'Numerical identifier of the Underlying'
      - id: thm_status
        type: u1
        enum: thm_status
        doc: 'Status of the THM'
      - id: filler_2
        size: 2
        doc: 'Padding'
  trade:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: order_id
        type: u8
        doc: 'Unique identifier per instrument and side for each order'
      - id: price
        type: s8_nullable
        doc: 'Price. Decimal places determined from Class Definition field DecimalInPrice. Null means N/A. Nullable, No Value = -9223372036854775808'
      - id: trade_id
        type: u8
        doc: 'Unique trade identification'
      - id: combo_trade
        type: u1
        enum: combo_trade
        doc: 'Indicates whether the trade is involved in a combo trade execution'
      - id: statistics_update
        type: u1
        enum: statistics_update
        doc: 'Statistics update indicator'
      - id: match_type
        type: u1
        enum: match_type
        doc: 'Match Type'
      - id: trade_type
        type: u1
        enum: trade_type
        doc: 'Trade Type'
      - id: trade_subtype
        type: u1
        enum: trade_subtype
        doc: 'The condition in which a trade was executed'
      - id: filler_7
        size: 7
        doc: 'Padding'
      - id: quantity
        type: u4
        doc: 'Number of contracts'
      - id: trade_time
        type: nanosecond_timestamp
        doc: 'Date and time of the trade. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond. Nanoseconds since Unix epoch'
  trade_amendment_message:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: trade_id
        type: u8
        doc: 'Unique trade identification'
      - id: price
        type: s8_nullable
        doc: 'Price. Decimal places determined from Class Definition field DecimalInPrice. Null means N/A. Nullable, No Value = -9223372036854775808'
      - id: quantity
        type: u4
        doc: 'Number of contracts'
      - id: amendment_execution_time
        type: nanosecond_timestamp
        doc: 'Date and time of the trade amendment execution. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond. Nanoseconds since Unix epoch'
      - id: trade_state
        type: u1
        enum: trade_state
        doc: 'Trade State'
      - id: filler_3
        size: 3
        doc: 'Padding'
  trade_statistics_message:
    seq:
      - id: orderbook_id
        type: u4
        doc: 'Uniquely identifies an instrument available for trading'
      - id: last_price
        type: s8_nullable
        doc: 'Last Traded Price. Nullable, No Value = -9223372036854775808'
      - id: session
        type: u1
        enum: session
        doc: 'Session indicator used to distinguish between the T and T+1 sessions'
      - id: open_price
        type: s8_nullable
        doc: 'Price of the first committed Trade in the instrument during the respective Session. Nullable, No Value = -9223372036854775808'
      - id: high_price
        type: s8_nullable
        doc: 'Highest price of normal trades in the session. Nullable, No Value = -9223372036854775808'
      - id: low_price
        type: s8_nullable
        doc: 'Lowest price of normal trades in the session. Nullable, No Value = -9223372036854775808'
      - id: block_trade_turnover
        type: u8
        doc: 'Total turnover of block trades for the respective Session'
      - id: turnover
        type: u8
        doc: 'Cumulative turnover for the respective Session'
      - id: filler_3
        size: 3
        doc: 'Padding'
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
  s8_nullable:
    seq:
      - id: value
        type: s8
    instances:
      is_null:
        value: value == -9223372036854775808
  decimal_u4_4:
    seq:
      - id: mantissa
        type: u4
    instances:
      real:
        value: mantissa / 10000.0
  s4_nullable:
    seq:
      - id: value
        type: s4
    instances:
      is_null:
        value: value == -2147483648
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
  yyyymmdd_ascii_date:
    seq:
      - id: text
        type: str
        size: 8
        encoding: ASCII
    instances:
      year:
        value: text.substring(0, 4).to_i
      month:
        value: text.substring(4, 6).to_i
      day:
        value: text.substring(6, 8).to_i
  hhmmss_ascii_time:
    seq:
      - id: text
        type: str
        size: 6
        encoding: ASCII
    instances:
      hour:
        value: text.substring(0, 2).to_i
      minute:
        value: text.substring(2, 4).to_i
      second:
        value: text.substring(4, 6).to_i

enums:
  compression_mode:
    0:
      id: 'no_compression_applied'
      doc: 'No compression applied on messages in the packet'
    1:
      id: 'compression_applied'
      doc: 'Compression applied on messages in the packet'
  msg_type:
    330:
      id: 'add_order'
      doc: 'Generated when a new normal order is inserted into the order book.'
    337:
      id: 'aggregate_implied_quantity'
      doc: 'Generated whenever there is an update on implied order at the given implied price.'
    353:
      id: 'aggregate_order_book_update_message'
      doc: 'The aggregate order book is sent whenever there is a orderbook change'
    364:
      id: 'calculated_opening_price_message'
      doc: 'The Calculated Opening Price (COP) message indicates an instrument''s theoretical opening price during the pre-opening phases of the market prior to an auction'
    100:
      id: 'sequence_reset'
      doc: 'The Sequence Reset message is sent on each multicast channel at start of day'
    105:
      id: 'disaster_recovery_signal_message'
      doc: 'The Disaster Recovery Signal message is sent on a dedicated multicast channel whenever a site failover scenario is triggered'
    332:
      id: 'delete_order'
      doc: 'Generated when an existing normal order identified by OrderBookID, OrderID and Side is deleted.'
    367:
      id: 'implied_volatility_message'
      doc: 'Contains implied volitility'
    323:
      id: 'market_alert_message'
      doc: 'The Market Alert message is generated periodically to relay market announcements and alerts.'
    331:
      id: 'modify_order'
      doc: 'Generated when an existing normal order identified by the OrderID is modified.'
    366:
      id: 'open_interest_message'
      doc: 'Issued to show the Previous Day settlement price and open interest'
    335:
      id: 'orderbook_clear_message'
      doc: 'The Orderbook Clear message is used to inform clients that all existing orders should be removed from both the bid and ask sides of the specified orderbook'
    336:
      id: 'quote_request'
      doc: 'The Quote Request message is generated whenever market participants request a new quotation'
    301:
      id: 'commodity_definition'
      doc: 'Describes individual commodities available from the OMD-D system'
    302:
      id: 'class_definition'
      doc: 'Describes individual instrument classes available from the OMD-D system.'
    303:
      id: 'instrument_definition'
      doc: 'Describes instrument static data.'
    305:
      id: 'combination_definition'
      doc: 'Describes the composition of a combination instrument.'
    203:
      id: 'refresh_complete'
      doc: 'RefreshComplete'
    101:
      id: 'logon'
      doc: 'Logon'
    102:
      id: 'logon_response'
      doc: 'LogonResponse'
    201:
      id: 'retransmission_request'
      doc: 'RetransmissionRequest'
    202:
      id: 'retransmission_response'
      doc: 'RetransmissionResponse'
    320:
      id: 'market_status'
      doc: 'Indicates the state of the Market, Instrument Type, or Class.'
    321:
      id: 'instrument_status'
      doc: 'Generated whenever there is a change to suspension indicator or instrument status.'
    322:
      id: 'commodity_and_class_status'
      doc: 'Generated whenever a commodity and / or instrument class status changes.'
    324:
      id: 'vcm_trigger'
      doc: 'Generated when VCM is triggered on a particular instrument.'
    325:
      id: 'thm_trigger'
      doc: 'Generated when trading halt is triggered on a particular instrument class.'
    350:
      id: 'trade'
      doc: 'The trade message is generated each time a trade has been performed.'
    356:
      id: 'trade_amendment_message'
      doc: 'Represents a trade amendment or cancellation.'
    360:
      id: 'trade_statistics_message'
      doc: 'Trade information for completed deals'
  side:
    0:
      id: 'bid'
      doc: 'Bid'
    1:
      id: 'ask'
      doc: 'Ask'
  lot_type:
    2:
      id: 'round_lot'
      doc: 'Round Lot'
  order_type:
    1:
      id: 'market'
      doc: 'Market'
    2:
      id: 'limit'
      doc: 'Limit'
    3:
      id: 'market_to_limit'
      doc: 'Market to Limit – M2L'
  book_entry_side:
    0: 'bid'
    1: 'ask'
    2:
      id: 'bid_ask'
      doc: 'Bid & Ask (for UpdateAction = 74)'
  update_action:
    0:
      id: 'new_field'
      doc: 'New'
    1:
      id: 'change'
      doc: 'Change'
    2:
      id: 'delete_field'
      doc: 'Delete'
    74:
      id: 'clear'
      doc: 'Clear'
  dr_status:
    1:
      id: 'dr_in_progress'
      doc: 'Dr In Progress'
    2:
      id: 'dr_completed'
      doc: 'Dr Completed'
  source:
    0x4e:
      id: 'news'
      doc: 'News'
    0x4d:
      id: 'other_market_alerts'
      doc: 'Other Market Alerts'
  last_fragment:
    0x59:
      id: 'complete'
      doc: 'Complete'
    0x4e:
      id: 'not_complete'
      doc: 'Not Complete'
  info_type:
    0:
      id: 'not_specified'
      doc: 'Not Specified'
    1:
      id: 'market_message'
      doc: 'Market Message'
  priority:
    0x43:
      id: 'critical'
      doc: 'Critical'
    0x49:
      id: 'important'
      doc: 'Important'
    0x4e:
      id: 'normal'
      doc: 'Normal'
  day_indicator:
    0:
      id: 'current_business_day'
      doc: 'Current Business Day'
    1:
      id: 'previous_business_day'
      doc: 'Previous Business Day'
  bid_ask_flag:
    0:
      id: 'bid'
      doc: 'Bid'
    1:
      id: 'ask'
      doc: 'Ask'
    2:
      id: 'bid_and_ask'
      doc: 'Bid and Ask'
  underlying_type:
    0x53:
      id: 'stock'
      doc: 'Stock'
    0x43:
      id: 'currency'
      doc: 'Currency'
    0x49:
      id: 'fixed_income'
      doc: 'Fixed Income'
    0x45:
      id: 'energy_power'
      doc: 'Energy Power'
    0x41:
      id: 'commodity'
      doc: 'Commodity'
    0x4d:
      id: 'metal'
      doc: 'Metal'
  ca_created:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  effective_tomorrow:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  market:
    1:
      id: 'cesc_index_futures_options'
      doc: 'CESC Index Futures / Options'
    2:
      id: 'stock_futures_market_2'
      doc: 'Stock Futures'
    16:
      id: 'mini_hang_seng_index_futures_options'
      doc: 'Mini Hang Seng Index Futures / Options'
    18:
      id: 'weekly_stock_options_market_18'
      doc: 'Weekly Stock Options'
    20:
      id: 'stock_options_market_20'
      doc: 'Stock Options'
    24:
      id: 'hibor'
      doc: 'HIBOR'
    27:
      id: 'dividend_futures'
      doc: 'Dividend Futures'
    32:
      id: 'physically_settled_options_on_futures_contracts_on_hang_seng_index_futures'
      doc: 'Physically Settled Options on Futures Contracts on Hang Seng Index Futures'
    34:
      id: 'hang_seng_index_futures_options'
      doc: 'Hang Seng Index Futures / Options'
    35:
      id: 'flexible_hang_seng_index_options'
      doc: 'Flexible Hang Seng Index Options'
    37:
      id: 'flexible_hang_seng_china_enterprises_index_options'
      doc: 'Flexible Hang Seng China Enterprises Index Options'
    38:
      id: 'hang_seng_china_enterprises_index_futures_options'
      doc: 'Hang Seng China Enterprises Index Futures / Options'
    39:
      id: 'weekly_hang_seng_index_options'
      doc: 'Weekly Hang Seng Index Options'
    40:
      id: 'physically_settled_options_on_futures_contracts_on_hang_seng_china_enterprises_index_futures'
      doc: 'Physically Settled Options on Futures Contracts on Hang Seng China Enterprises Index Futures'
    51:
      id: 'hsi_volatility_index_futures'
      doc: 'HSI Volatility Index Futures'
    60:
      id: 'sector_index_futures'
      doc: 'Sector Index Futures'
    70:
      id: 'renminbi_currency_futures_options'
      doc: 'Renminbi Currency Futures / Options'
    80:
      id: 'hang_seng_biotech_index_futures'
      doc: 'Hang Seng Biotech Index Futures'
    83:
      id: 'physically_settled_options_on_futures_contracts_on_hang_seng_tech_index_futures_options'
      doc: 'Physically Settled Options on Futures Contracts on Hang Seng TECH Index Futures Options'
    84:
      id: 'weekly_hang_seng_tech_index_options'
      doc: 'Weekly Hang Seng TECH Index Options'
    86:
      id: 'hang_seng_tech_index_futures_options_hang_seng_index_hang_seng_china_enterprises_index_gross_net_total_return_index_futures'
      doc: 'Hang Seng TECH Index Futures & Options & Hang Seng Index / Hang Seng China Enterprises Index (Gross / Net Total Return Index) Futures'
    87:
      id: 'weekly_hang_seng_china_enterprises_index_options'
      doc: 'Weekly Hang Seng China Enterprises Index Options'
    108:
      id: 'msci_ax_j_futures_ntr'
      doc: 'MSCI AxJ Futures (NTR)'
    111:
      id: 'physically_settled_usd_silver_futures'
      doc: 'Physically settled USD Silver Futures'
    112:
      id: 'physically_settled_cnh_silver_futures'
      doc: 'Physically settled CNH Silver Futures'
    115:
      id: 'physically_settled_cnh_gold_futures'
      doc: 'Physically Settled CNH Gold Futures'
    116:
      id: 'physically_settled_usd_gold_futures'
      doc: 'Physically Settled USD Gold Futures'
    117:
      id: 'china_5_year_government_bond_futures'
      doc: '5-Year China Government Bond Futures'
    118:
      id: 'usd_base_and_ferrous_futures'
      doc: 'USD Base and Ferrous Futures'
    120:
      id: 'cnh_london_metal_mini_futures'
      doc: 'CNH London Metal Mini Futures'
    122:
      id: 'cash_settled_rmb_currency_futures'
      doc: 'Cash-Settled RMB Currency Futures'
    125:
      id: 'cash_settled_cnhusd_futures'
      doc: 'Cash-Settled CNHUSD Futures'
    141:
      id: 'stock_futures_market_141'
      doc: 'Stock Futures'
    143:
      id: 'stock_options_market_143'
      doc: 'Stock Options'
    145:
      id: 'weekly_stock_options_market_145'
      doc: 'Weekly Stock Options'
    153:
      id: 'msci_china_a_50_connect_index_futures'
      doc: 'MSCI China A 50 Connect Index Futures'
    161:
      id: 'msci_usd_index_futures_ntr'
      doc: 'MSCI USD Index Futures (NTR)'
    163:
      id: 'msci_usd_index_futures_options_price_market_163'
      doc: 'MSCI USD Index Futures & Options (Price)'
    164:
      id: 'msci_usd_index_futures_options_price_market_164'
      doc: 'MSCI USD Index Futures & Options (Price)'
    166:
      id: 'msci_usd_index_futures_options_price_market_166'
      doc: 'MSCI USD Index Futures & Options (Price)'
    168:
      id: 'msci_usd_index_futures_options_price_market_168'
      doc: 'MSCI USD Index Futures & Options (Price)'
    170:
      id: 'msci_sgd_index_futures_price'
      doc: 'MSCI SGD Index Futures (Price)'
  instrument_group:
    4:
      id: 'futures'
      doc: 'Futures'
    6:
      id: 'call_american_style'
      doc: 'Call (American style)'
    7:
      id: 'put_american_style'
      doc: 'Put (American style)'
    22:
      id: 'call_european_style'
      doc: 'Call (European style)'
    23:
      id: 'put_european_style'
      doc: 'Put (European style)'
    170:
      id: 'options_straddle'
      doc: 'Options Straddle'
    171:
      id: 'options_strangle'
      doc: 'Options Strangle'
    172:
      id: 'standard_combination_instrument_for_stock_options_market_som_synthetic_futures'
      doc: 'Standard Combination Instrument for Stock Options Market (SOM) – Synthetic Futures'
    201:
      id: 'time_spread_level_01'
      doc: 'Time Spread (level = 01)'
    202:
      id: 'time_spread_level_02'
      doc: 'Time Spread (level = 02)'
    203:
      id: 'time_spread_level_03'
      doc: 'Time Spread (level = 03)'
    204:
      id: 'time_spread_level_04'
      doc: 'Time Spread (level = 04)'
    205:
      id: 'time_spread_level_05'
      doc: 'Time Spread (level = 05)'
    206:
      id: 'time_spread_level_06'
      doc: 'Time Spread (level = 06)'
    207:
      id: 'time_spread_level_07'
      doc: 'Time Spread (level = 07)'
    208:
      id: 'time_spread_level_08'
      doc: 'Time Spread (level = 08)'
    209:
      id: 'time_spread_level_09'
      doc: 'Time Spread (level = 09)'
    210:
      id: 'time_spread_level_10'
      doc: 'Time Spread (level = 10)'
    211:
      id: 'time_spread_level_11'
      doc: 'Time Spread (level = 11)'
    212:
      id: 'time_spread_level_12'
      doc: 'Time Spread (level = 12)'
    213:
      id: 'time_spread_level_13'
      doc: 'Time Spread (level = 13)'
    214:
      id: 'time_spread_level_14'
      doc: 'Time Spread (level = 14)'
    215:
      id: 'time_spread_level_15'
      doc: 'Time Spread (level = 15)'
    216:
      id: 'time_spread_level_16'
      doc: 'Time Spread (level = 16)'
    217:
      id: 'time_spread_level_17'
      doc: 'Time Spread (level = 17)'
    218:
      id: 'time_spread_level_18'
      doc: 'Time Spread (level = 18)'
    219:
      id: 'time_spread_level_19'
      doc: 'Time Spread (level = 19)'
    220:
      id: 'time_spread_level_20'
      doc: 'Time Spread (level = 20)'
    221:
      id: 'time_spread_level_21'
      doc: 'Time Spread (level = 21)'
    222:
      id: 'time_spread_level_22'
      doc: 'Time Spread (level = 22)'
    223:
      id: 'time_spread_level_23'
      doc: 'Time Spread (level = 23)'
    250:
      id: 'tailor_made_combination'
      doc: 'Tailor-made combination'
    254:
      id: 'exchange_rate'
      doc: 'Exchange Rate'
    255:
      id: 'payment_currency'
      doc: 'Payment Currency'
  tradable:
    1:
      id: 'yes_field'
      doc: 'Yes'
    2:
      id: 'no_field'
      doc: 'No'
  instrument_definition_status_code:
    0: 'if_not_applicable'
    1: 'active'
    2: 'suspended'
  financial_product:
    0x4f:
      id: 'options'
      doc: 'Options'
    0x46:
      id: 'forward'
      doc: 'Forward'
    0x55:
      id: 'futures'
      doc: 'Futures'
    0x41:
      id: 'fra'
      doc: 'Fra'
    0x43:
      id: 'cash'
      doc: 'Cash'
    0x50:
      id: 'payment'
      doc: 'Payment'
    0x45:
      id: 'exchange_rate'
      doc: 'Exchange Rate'
    0x53:
      id: 'interest_rate_swap'
      doc: 'Interest Rate Swap'
    0x20:
      id: 'not_available'
      doc: 'Not Available'
  put_or_call:
    0:
      id: 'undefined'
      doc: 'Undefined'
    1:
      id: 'call'
      doc: 'Call'
    2:
      id: 'put'
      doc: 'Put'
  vcm_flag:
    0:
      id: 'not_applicable'
      doc: 'Not Applicable'
    1:
      id: 'applicable'
      doc: 'Applicable'
  leg_side:
    0:
      id: 'same_direction'
      doc: 'Same Direction'
    1:
      id: 'opposite_direction'
      doc: 'Opposite Direction'
  session_status:
    0:
      id: 'session_active'
      doc: 'Session Active'
    5:
      id: 'invalid_username_or_ip_address'
      doc: 'Invalid Username Or Ip Address'
    100:
      id: 'user_already_connected'
      doc: 'User Already Connected'
  retrans_status:
    0:
      id: 'request_accepted'
      doc: 'Request Accepted'
    1:
      id: 'unknown_unauthorized_channel_id'
      doc: 'Unknown Unauthorized Channel Id'
    2:
      id: 'messages_not_available'
      doc: 'Messages Not Available'
    100:
      id: 'exceeds_maximum_sequence_range'
      doc: 'Exceeds Maximum Sequence Range'
    101:
      id: 'exceeds_maximum_requests_in_a_day'
      doc: 'Exceeds Maximum Requests In A Day'
  state_level:
    0x4d:
      id: 'market'
      doc: 'Market'
    0x54:
      id: 'instrument_type'
      doc: 'Instrument Type'
    0x74:
      id: 'combo_type'
      doc: 'Combo Type'
    0x43:
      id: 'instrument_class'
      doc: 'Instrument Class'
    0x63:
      id: 'combo_class'
      doc: 'Combo Class'
  trading_session:
    1:
      id: 'morning'
      doc: 'Morning'
    2:
      id: 'afternoon'
      doc: 'Afternoon'
    3:
      id: 'day'
      doc: 'Day'
    4:
      id: 'after_hours'
      doc: 'After Hours'
  state:
    1:
      id: 'sod'
      doc: 'START OF DAY'
    2:
      id: 'intervention'
      doc: 'MARKET PAUSE'
    3:
      id: 'dayend'
      doc: 'END OF DAY'
    11:
      id: 'aht_pre_mkt_act'
      doc: 'AHT PRE-MARKET ACTIVITIES'
    12:
      id: 'pre_mkt_act'
      doc: 'PRE-MARKET ACTIVITIES'
    13:
      id: 'preopen'
      doc: 'PREOPEN SESSION'
    14:
      id: 'preopenalloc'
      doc: 'PREOPEN ALLOCATION SESSION'
    15:
      id: 'openalloc'
      doc: 'OPEN ALLOCATION SESSION'
    16:
      id: 'uncross'
      doc: 'ORDER MATCHING FOR PRE-MARKET OPENING PERIOD'
    17:
      id: 'blk_trade_only'
      doc: 'BLOCK TRADE ONLY'
    18:
      id: 'open'
      doc: 'MARKET OPEN'
    19:
      id: 'open_dpl_vcm_am'
      doc: 'MARKET OPEN'
    20:
      id: 'open_dpl_vcm'
      doc: 'MARKET OPEN'
    21:
      id: 'aht_open'
      doc: 'AHT MARKET OPEN'
    22:
      id: 'aht_open_pl'
      doc: 'AHT MARKET OPEN'
    23:
      id: 'close'
      doc: 'MARKET CLOSED'
    24:
      id: 'pause'
      doc: 'MARKET PAUSE'
  suspension_indicator:
    1:
      id: 'not_suspended'
      doc: 'Not Suspended'
    2:
      id: 'suspended_for_trading'
      doc: 'Suspended For Trading'
  instrument_status_code:
    1:
      id: 'active'
      doc: 'Active'
    2:
      id: 'suspended'
      doc: 'Suspended'
    4:
      id: 'delisted'
      doc: 'Delisted'
  suspended:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  thm_status:
    0:
      id: 'trading_halted'
      doc: 'Trading Halted'
  combo_trade:
    1:
      id: 'yes_field'
      doc: 'Yes'
    2:
      id: 'no_field'
      doc: 'No'
  statistics_update:
    0:
      id: 'no_update'
      doc: 'No Update'
    1:
      id: 'open_high_low_last_price_and_turnover_update'
      doc: 'Open High Low Last Price And Turnover Update'
    2:
      id: 'turnover_update_only'
      doc: 'Turnover Update Only'
  match_type:
    0:
      id: 'continuous_match'
      doc: 'Continuous Match'
    1:
      id: 'opening_uncross'
      doc: 'Opening Uncross'
    2:
      id: 'block_trade'
      doc: 'Block Trade'
  trade_type:
    0:
      id: 't_session_trade'
      doc: 'T Session Trade'
    10:
      id: 't_plus_one_aht_session_trade'
      doc: 'T+1 (i.e. AHT) Session Trade'
  trade_subtype:
    0:
      id: 'not_available'
      doc: 'N/A'
    1:
      id: 'explicit_order_vs_explicit_order'
      doc: 'Explicit Order Vs Explicit Order'
    2:
      id: 'explicit_order_vs_implied_order'
      doc: 'Explicit Order Vs Implied Order'
  trade_state:
    1:
      id: 'cancelled'
      doc: 'Cancelled'
    2:
      id: 'amended'
      doc: 'Amended'
    3:
      id: 'partial_cancelled'
      doc: 'Partial Cancelled'
  session:
    0:
      id: 'statistics_for_t_session'
      doc: 'Statistics for T Session'
    1:
      id: 'statistics_for_t_plus_one_session'
      doc: 'Statistics for T+1 Session'

