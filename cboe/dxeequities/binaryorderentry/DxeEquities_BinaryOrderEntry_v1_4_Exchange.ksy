# ---------------------------------------------------------------------
# Kaitai struct definition for: Cboe DxeEquities BinaryOrderEntry Boe3 v1.4
#
# Protocol:
#   Organization: Chicago Board Options Exchange
#   Protocol: 
#   Encoding: Binary Order Entry 3
#   Version: 1.4
#   Date: 11/23/2026
#   Specification: Cboe_Europe_BOE3_Specification.pdf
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
  id: cboe_dxeequities_binaryorderentry_boe3_v1_4_exchange
  title: Cboe DxeEquities BinaryOrderEntry Boe3 v1.4
  license: MIT-0
  endian: le

doc: 'Chicago Board Options Exchange Cboe DXE Boe3 v1.4'
doc-ref: https://www.cboe.com/europe/equities/support/technical/

seq:
  - id: exchange_message_header
    type: exchange_message_header_struct
    doc: 'Message header of a packet sent by the exchange'
  - id: exchange_message
    type:
      switch-on: exchange_message_header.exchange_message_type
      cases:
        'exchange_message_type::login_response_message': login_response_message
        'exchange_message_type::logout_response_message': logout_response_message
        'exchange_message_type::order_acknowledgement_eu_equities_v_1': order_acknowledgement_eu_equities_v_1
        'exchange_message_type::order_rejected_eu_equities_v_1': order_rejected_eu_equities_v_1
        'exchange_message_type::order_cancelled_eu_equities_v_1': order_cancelled_eu_equities_v_1
        'exchange_message_type::cancel_rejected_eu_equities_v_1': cancel_rejected_eu_equities_v_1
        'exchange_message_type::order_modified_eu_equities_v_1': order_modified_eu_equities_v_1
        'exchange_message_type::modify_rejected_eu_equities_v_1': modify_rejected_eu_equities_v_1
        'exchange_message_type::order_execution_eu_equities_v_1': order_execution_eu_equities_v_1
        'exchange_message_type::purge_acknowledgement_eu_equities_v_1': purge_acknowledgement_eu_equities_v_1
        'exchange_message_type::purge_rejected_eu_equities_v_1': purge_rejected_eu_equities_v_1
        'exchange_message_type::order_restated_eu_equities_v_1': order_restated_eu_equities_v_1
        'exchange_message_type::trade_cancel_correct_eu_equities_v_1': trade_cancel_correct_eu_equities_v_1
        'exchange_message_type::done_for_day_eu_equities_v_1': done_for_day_eu_equities_v_1
        'exchange_message_type::purge_reset_acknowledgement_eu_equities_v_1': purge_reset_acknowledgement_eu_equities_v_1

types:
  exchange_message_header_struct:
    seq:
      - id: start_of_message
        type: u2
        doc: 'B0 E3 (58288)'
      - id: message_length
        type: u2
        doc: 'Number of bytes for the message, including this field but not including the two bytes of the StartOfMessage field'
      - id: exchange_message_type
        type: u2
        enum: exchange_message_type
        doc: 'type of message'
      - id: matching_unit
        type: u1
        doc: 'The matching unit which created this message. Matching units in BOE correspond to matching units on Multicast PITCH'
      - id: reserved_field
        size: 1
        doc: 'Reserved header field'
      - id: sequence_number
        type: u4
        doc: 'Last Received Sequence number for the unit'
  login_response_message:
    seq:
      - id: login_response_status
        type: u1
        enum: login_response_status
        doc: 'Accepted, or the reason for the rejection'
      - id: login_response_text
        type: str_60_nullable
        doc: 'Human-readable text with additional information about the reason for rejection. ASCII NUL (0x00) filled on the right, if necessary'
      - id: client_sequence
        type: u4
        doc: 'Last inbound (TPH to CFE) message sequence number processed by CFE on this port'
      - id: num_unit_sequence
        type: u1
        doc: 'The number (possibly 0) of unit/sequence pairs to follow, one per unit from which the TPH has received messages over this port. The value must be 0 or 1 since all BOEv3 ports are associated to a single unit'
      - id: unit_sequence
        type: unit_sequence
        repeat: expr
        repeat-expr: num_unit_sequence
        doc: 'Unit Sequence'
  unit_sequence:
    seq:
      - id: unit_number
        type: u1
        doc: 'A unit number'
      - id: sequence_number
        type: u4
        doc: 'Last Received Sequence number for the unit'
  logout_response_message:
    seq:
      - id: logout_reason
        type: u1
        enum: logout_reason
        doc: 'reason for the logout'
      - id: logout_reason_text
        type: str_60_nullable
        doc: 'Human-readable text with additional information about the reason for logout'
  order_acknowledgement_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: order_id
        type: u8
        doc: 'Order identifier supplied by Cboe'
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: clearing_account
        type: str_4_nullable
        doc: 'Supplemental identifier, recorded and made available in execution reports'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: symbol
        type: str_8_nullable
        doc: 'Uniform symbology identifier for the instrument'
      - id: order_qty
        type: u4
        doc: 'Order quantity'
      - id: price
        type: decimal_s8_4
        doc: 'Limit price, or an optional cap price for pegged orders. Implied decimal with scale 1e-4'
      - id: display_price
        type: decimal_s8_4
        doc: 'Price the order is displayed at; zero when the order is not booked. Implied decimal with scale 1e-4'
      - id: working_price
        type: decimal_s8_4
        doc: 'Price the order is working at; zero when the order is not booked. Implied decimal with scale 1e-4'
      - id: leaves_qty
        type: u4
        doc: 'Quantity still open for further execution; if zero, the order is complete'
      - id: side
        type: u1
        enum: side
        doc: 'Side of the order'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'Order type'
      - id: base_liquidity_indicator
        type: u1
        enum: base_liquidity_indicator
        doc: 'Whether the trade added or removed liquidity, or was routed to another market'
      - id: sub_liquidity_indicator
        type: u1
        enum: sub_liquidity_indicator
        doc: 'Additional information about an execution or an order acknowledgement; the meaning depends on the message and on BaseLiquidityIndicator. Nullable, No Additional Information = 0'
  order_rejected_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: order_reject_reason
        type: u1
        enum: order_reject_reason
        doc: 'Reason for an order rejection'
      - id: text
        type: str_60_nullable
        doc: 'Human-readable text with more information about the reject reason'
  order_cancelled_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: cancel_reason
        type: u1
        enum: cancel_reason
        doc: 'Reason for the order cancellation'
  cancel_rejected_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: cancel_reject_reason
        type: u1
        enum: cancel_reject_reason
        doc: 'Reason for a cancel rejection'
      - id: text
        type: str_60_nullable
        doc: 'Human-readable text with more information about the reject reason'
  order_modified_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: orig_cl_ord_id
        type: str_20_nullable
        doc: 'ClOrdID of the original order'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'Order type'
      - id: base_liquidity_indicator
        type: u1
        enum: base_liquidity_indicator
        doc: 'Whether the trade added or removed liquidity, or was routed to another market'
      - id: order_id
        type: u8
        doc: 'Order identifier supplied by Cboe'
      - id: secondary_order_id
        type: u8
        doc: 'Alternative OrderID present on Cboe market data feeds, or OrderID of the contra side of a prevented match'
      - id: price
        type: decimal_s8_4
        doc: 'Limit price, or an optional cap price for pegged orders. Implied decimal with scale 1e-4'
      - id: expire_time
        type: nanosecond_timestamp
        doc: 'Date and time (in UTC) that the order expires; required for GTD orders. Nanoseconds since Unix epoch'
      - id: display_price
        type: decimal_s8_4
        doc: 'Price the order is displayed at; zero when the order is not booked. Implied decimal with scale 1e-4'
      - id: working_price
        type: decimal_s8_4
        doc: 'Price the order is working at; zero when the order is not booked. Implied decimal with scale 1e-4'
      - id: order_qty
        type: u4
        doc: 'Order quantity'
      - id: leaves_qty
        type: u4
        doc: 'Quantity still open for further execution; if zero, the order is complete'
  modify_rejected_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: orig_cl_ord_id
        type: str_20_nullable
        doc: 'ClOrdID of the original order'
      - id: modify_reject_reason
        type: u1
        enum: modify_reject_reason
        doc: 'Reason for a modify rejection'
      - id: text
        type: str_60_nullable
        doc: 'Human-readable text with more information about the reject reason'
  order_execution_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: order_id
        type: u8
        doc: 'Order identifier supplied by Cboe'
      - id: secondary_order_id
        type: u8
        doc: 'Alternative OrderID present on Cboe market data feeds, or OrderID of the contra side of a prevented match'
      - id: exec_id
        type: u8
        doc: 'Execution ID, unique across all matching units on a given day'
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: clearing_account
        type: str_4_nullable
        doc: 'Supplemental identifier, recorded and made available in execution reports'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: symbol
        type: str_8_nullable
        doc: 'Uniform symbology identifier for the instrument'
      - id: last_shares
        type: u4
        doc: 'Executed share quantity'
      - id: last_px
        type: decimal_s8_4
        doc: 'Price of this fill. Implied decimal with scale 1e-4'
      - id: leaves_qty
        type: u4
        doc: 'Quantity still open for further execution; if zero, the order is complete'
      - id: side
        type: u1
        enum: side
        doc: 'Side of the order'
      - id: base_liquidity_indicator
        type: u1
        enum: base_liquidity_indicator
        doc: 'Whether the trade added or removed liquidity, or was routed to another market'
      - id: sub_liquidity_indicator
        type: u1
        enum: sub_liquidity_indicator
        doc: 'Additional information about an execution or an order acknowledgement; the meaning depends on the message and on BaseLiquidityIndicator. Nullable, No Additional Information = 0'
      - id: contra_broker
        type: str_4_nullable
        doc: 'Market of execution, by its ISO Market Identification Code (MIC)'
      - id: last_mkt
        type: str_4_nullable
        doc: 'Segment MIC of this fill'
      - id: fee_code
        type: str_2_nullable
        doc: 'Fee associated with an execution'
      - id: ccp
        type: u1
        enum: ccp
        doc: 'The CCP handling the trade'
      - id: waiver_type
        type: u1
        enum: waiver_type
        doc: 'The pre-trade transparency waiver the execution was made under'
  purge_acknowledgement_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: mass_cancel_id
        type: str_20_nullable
        doc: 'Unique identifier for this purge request'
      - id: cancelled_order_count
        type: u4
        doc: 'Number of orders cancelled by this purge'
  purge_rejected_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: mass_cancel_id
        type: str_20_nullable
        doc: 'Unique identifier for this purge request'
      - id: purge_reject_reason
        type: u1
        enum: purge_reject_reason
        doc: 'Reason for a purge rejection'
      - id: text
        type: str_60_nullable
        doc: 'Human-readable text with more information about the reject reason'
  order_restated_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: order_restatement_reason
        type: u1
        enum: order_restatement_reason
        doc: 'Reason for an Order Restated message'
      - id: base_liquidity_indicator
        type: u1
        enum: base_liquidity_indicator
        doc: 'Whether the trade added or removed liquidity, or was routed to another market'
      - id: order_id
        type: u8
        doc: 'Order identifier supplied by Cboe'
      - id: secondary_order_id
        type: u8
        doc: 'Alternative OrderID present on Cboe market data feeds, or OrderID of the contra side of a prevented match'
      - id: price
        type: decimal_s8_4
        doc: 'Limit price, or an optional cap price for pegged orders. Implied decimal with scale 1e-4'
      - id: display_price
        type: decimal_s8_4
        doc: 'Price the order is displayed at; zero when the order is not booked. Implied decimal with scale 1e-4'
      - id: working_price
        type: decimal_s8_4
        doc: 'Price the order is working at; zero when the order is not booked. Implied decimal with scale 1e-4'
      - id: order_qty
        type: u4
        doc: 'Order quantity'
      - id: leaves_qty
        type: u4
        doc: 'Quantity still open for further execution; if zero, the order is complete'
      - id: last_px
        type: decimal_s8_4
        doc: 'Price of this fill. Implied decimal with scale 1e-4'
      - id: last_shares
        type: u4
        doc: 'Executed share quantity'
  trade_cancel_correct_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: order_id
        type: u8
        doc: 'Order identifier supplied by Cboe'
      - id: exec_ref_id
        type: u8
        doc: 'ExecID of the fill being cancelled'
      - id: orig_time
        type: nanosecond_timestamp
        doc: 'Date and time of the original trade, in UTC. Nanoseconds since Unix epoch'
  done_for_day_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: transaction_time
        type: nanosecond_timestamp
        doc: 'The time the event occurred in the Cboe matching engine. Nanoseconds since Unix epoch'
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: symbol
        type: str_8_nullable
        doc: 'Uniform symbology identifier for the instrument'
  purge_reset_acknowledgement_eu_equities_v_1:
    seq:
      - id: in_flight
        type: u2
        doc: 'Total number of messages received by the order handler which have not yet been acknowledged by the matching engine'
      - id: purge_reset_id
        type: str_16_nullable
        doc: 'Identifier for a Purge Reset request, returned on the Purge Reset Acknowledgement'
      - id: purge_reset_result
        type: u1
        enum: purge_reset_result
        doc: 'Result of a Purge Reset request'
  str_60_nullable:
    seq:
      - id: value
        size: 60
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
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
  str_4_nullable:
    seq:
      - id: value
        size: 4
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_20_nullable:
    seq:
      - id: value
        size: 20
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_8_nullable:
    seq:
      - id: value
        size: 8
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  decimal_s8_4:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 10000.0
  str_2_nullable:
    seq:
      - id: value
        size: 2
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_16_nullable:
    seq:
      - id: value
        size: 16
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0

enums:
  firm_message_type:
    1:
      id: 'login_request_message'
      doc: 'A Login Request message must be sent as the first message upon connection'
    2:
      id: 'logout_request_message'
      doc: 'A Login Request message must be sent as the first message upon connection'
    3:
      id: 'client_heartbeat_message'
      doc: 'Client Heartbeat'
    7001:
      id: 'new_order_eu_equities_v_1'
      doc: 'Submits a new order; every field is fixed and must be present'
    7003:
      id: 'cancel_order_eu_equities_v_1'
      doc: 'Requests cancellation of a resting order'
    7002:
      id: 'modify_order_eu_equities_v_1'
      doc: 'Requests modification of the price, quantity, type or expiry of a resting order'
    7004:
      id: 'purge_orders_eu_equities_v_1'
      doc: 'Requests cancellation of a group of orders across all of the firm''s sessions; accepted only on purge ports'
    7005:
      id: 'purge_reset_eu_equities_v_1'
      doc: 'Releases a self-imposed lockout set by a Purge Orders message'
  replay_instruction:
    0x46:
      id: 'fail_if_unit_not_specified'
      doc: 'Fail If Unit Not Specified'
    0x52:
      id: 'replay_any_unspecified_unit_from_zero'
      doc: 'Replay Any Unspecified Unit From Zero'
    0x53:
      id: 'skip_replay_of_unspecified_units'
      doc: 'Skip Replay Of Unspecified Units'
  routing_inst_2:
    0:
      id: 'port_default'
      doc: 'A port-configured default is used (defaulting to Lit only)'
    0x0001:
      id: 'lit_only'
      doc: 'Lit only (default)'
    0x0002:
      id: 'dark_only'
      doc: 'Dark only'
    0x0003:
      id: 'periodic_auction_book_only'
      doc: 'Periodic Auction Book only'
    0x0004:
      id: 'closing_cross_only'
      doc: 'Closing Cross only'
    0x0021:
      id: 'dark_then_lit'
      doc: 'Dark then Lit'
    0x0023:
      id: 'dark_then_pab'
      doc: 'Dark then PAB'
    0x0031:
      id: 'pab_or_lit'
      doc: 'PAB or Lit'
    0x0231:
      id: 'dark_then_pab_or_lit'
      doc: 'Dark then PAB or Lit'
    0x0052:
      id: 'dark_sweep'
      doc: 'Dark Sweep (sequential interbook)'
    0x0051:
      id: 'lit_sweep'
      doc: 'Lit Sweep (sequential interbook)'
  side:
    0x31:
      id: 'buy'
      doc: 'Buy'
    0x32:
      id: 'sell'
      doc: 'Sell'
    0x35:
      id: 'sell_short'
      doc: 'Sell Short'
    0x36:
      id: 'sell_short_exempt'
      doc: 'Sell Short Exempt'
    0x48:
      id: 'sell_undisclosed'
      doc: 'Sell Undisclosed'
  ord_type:
    0x31:
      id: 'market'
      doc: 'Market'
    0x32:
      id: 'limit'
      doc: 'Limit'
    0x50:
      id: 'pegged'
      doc: 'Pegged'
  time_in_force:
    0x30:
      id: 'day'
      doc: 'Day'
    0x31:
      id: 'gtc'
      doc: 'GTC'
    0x32:
      id: 'at_the_open'
      doc: 'At The Open'
    0x33:
      id: 'ioc'
      doc: 'Portion not filled immediately is cancelled'
    0x36:
      id: 'gtd'
      doc: 'Expires at specified ExpireTime for a specific day'
    0x37:
      id: 'at_the_close'
      doc: 'At The Close'
    0x38:
      id: 'good_for_auction'
      doc: 'Only valid for Periodic Auction or Closing Cross routing'
  exec_inst:
    0x50:
      id: 'market_peg'
      doc: 'Peg buy to PBBO offer, peg sell to PBBO bid. Periodic Auction orders: far-touch peg, with offset specified in PegDifference'
    0x52:
      id: 'primary_peg'
      doc: 'Peg buy to PBBO bid, peg sell to PBBO offer. Periodic Auction orders: near-touch peg, with offset specified in PegDifference'
    0x4d:
      id: 'midpoint'
      doc: 'Peg to PBBO midpoint. Periodic Auction orders: peg to Cboe EBBO midpoint'
    0x4c:
      id: 'alternate_midpoint'
      doc: 'Less aggressive of midpoint and 1 tick inside PBBO'
    0x47:
      id: 'guarded_midpoint'
      doc: 'Periodic Auction orders: peg to Cboe EBBO midpoint but suspend order if primary market quote becomes one-sided or disappears'
  ext_exec_inst:
    0x4e:
      id: 'none'
      doc: 'None'
    0x52:
      id: 'retail_order'
      doc: 'Retail Order'
    0x4c:
      id: 'retail_liquidity_provision'
      doc: 'Retail Liquidity Provision'
  display_indicator:
    0x56:
      id: 'visible'
      doc: 'Visible'
    0x49:
      id: 'invisible'
      doc: 'Invisible'
  capacity:
    0x41:
      id: 'agency'
      doc: 'Agency (maps to ''AOTC'')'
    0x50:
      id: 'principal'
      doc: 'Principal (maps to ''DEAL'')'
    0x52:
      id: 'riskless_principal'
      doc: 'Riskless Principal (maps to ''MTCH'')'
  liquidity_provision:
    0x4e:
      id: 'not_liquidity_provision'
      doc: 'Not Liquidity Provision (default)'
    0x59:
      id: 'liquidity_provision'
      doc: 'Liquidity Provision'
  client_qualified_role:
    0:
      id: 'none'
      doc: 'Only applicable if using a reserved value for ClientID'
    23:
      id: 'firm_or_legal_entity'
      doc: 'Firm or Legal Entity (LEI)'
    24:
      id: 'natural_person'
      doc: 'Natural Person'
  investor_qualified_role:
    22:
      id: 'algorithm'
      doc: 'Algorithm'
    24:
      id: 'natural_person'
      doc: 'Natural Person'
  executor_qualified_role:
    0:
      id: 'none'
      doc: 'Only applicable if using a reserved value for ExecutorID'
    22:
      id: 'algorithm'
      doc: 'Algorithm'
    24:
      id: 'natural_person'
      doc: 'Natural Person'
  order_origination:
    0x30:
      id: 'non_dea'
      doc: 'Non-DEA (default)'
    0x35:
      id: 'dea'
      doc: 'Indicates DEA activity (as deemed by MiFID II) is involved in this order'
  algorithmic_indicator:
    0x4e:
      id: 'no_algorithm'
      doc: 'No algorithm was involved'
    0x59:
      id: 'algorithm'
      doc: 'Algorithm was involved'
  mtp_modifier:
    0x4e:
      id: 'cancel_newest'
      doc: 'Cancel Newest'
    0x4f:
      id: 'cancel_oldest'
      doc: 'Cancel Oldest'
    0x42:
      id: 'cancel_both'
      doc: 'Cancel Both'
    0x44:
      id: 'decrement_larger_cancel_smaller'
      doc: 'Decrement Larger/Cancel Smaller'
    0x64:
      id: 'decrement_larger_cancel_smaller_leaves_qty_only'
      doc: 'Same as D above, but only decrement LeavesQty. Do not restate OrderQty.'
  unique_id_level:
    0x4e:
      id: 'do_not_prevent_match'
      doc: 'Do Not Prevent Match'
    0x46:
      id: 'participant'
      doc: 'Prevent Match at Participant Level'
    0x4d:
      id: 'trading_firm'
      doc: 'Prevent Match at Trading Firm Level'
    0x50:
      id: 'port_owner'
      doc: 'Prevent Match at Port Owner Level'
  cancel_orig_on_reject:
    0x4e:
      id: 'leave_original_order'
      doc: 'Leave original order alone'
    0x59:
      id: 'cancel_original_order'
      doc: 'Cancel original order if modification fails'
  clearing_firm_filter:
    0x41:
      id: 'no_filtering'
      doc: 'No filtering by clearing firm relationship is performed'
    0x46:
      id: 'specified_clearing_firm'
      doc: 'All orders that were under the clearing relationship specified in ClearingFirm'
  acknowledgement_style:
    0x4d:
      id: 'order_cancelled_messages'
      doc: 'Order Cancelled messages are sent for each cancelled order (default)'
    0x53:
      id: 'single_purge_acknowledgement'
      doc: 'A single Purge Acknowledgement message is sent once all cancels have been processed'
    0x42:
      id: 'order_cancelled_and_purge_acknowledgement'
      doc: 'Both individual Order Cancelled and Purge Acknowledgement messages will be sent'
  lockout_instruction:
    0x4e:
      id: 'no_lockout'
      doc: 'No lockout (default)'
    0x4c:
      id: 'lockout'
      doc: 'Lockout until corresponding Purge Reset message received'
  lockout_reset:
    0x46:
      id: 'clearing_firm'
      doc: 'ClearingFirm lockout'
    0x53:
      id: 'symbol'
      doc: 'Symbol lockout'
    0x43:
      id: 'risk_group_id'
      doc: 'RiskGroupID lockout'
  exchange_message_type:
    501:
      id: 'login_response_message'
      doc: 'A Login Response message is sent in response to a Login Request message'
    502:
      id: 'replay_complete_message'
      doc: 'Replay Complete'
    503:
      id: 'logout_response_message'
      doc: 'A Logout Response is usually sent in response to a Logout Request'
    504:
      id: 'server_heartbeat_message'
      doc: 'Server Heartbeat'
    7501:
      id: 'order_acknowledgement_eu_equities_v_1'
      doc: 'Confirms that a new order has been accepted, or that a GTC or GTD order was carried from a previous day'
    7502:
      id: 'order_rejected_eu_equities_v_1'
      doc: 'Sent when a new order is rejected'
    7506:
      id: 'order_cancelled_eu_equities_v_1'
      doc: 'Confirms that an order has been cancelled, solicited or unsolicited'
    7507:
      id: 'cancel_rejected_eu_equities_v_1'
      doc: 'Sent when a cancel request is rejected'
    7503:
      id: 'order_modified_eu_equities_v_1'
      doc: 'Confirms that an order has been modified'
    7504:
      id: 'modify_rejected_eu_equities_v_1'
      doc: 'Sent when a modify request is rejected'
    7505:
      id: 'order_execution_eu_equities_v_1'
      doc: 'Sent when an order is partially or fully executed'
    7509:
      id: 'purge_acknowledgement_eu_equities_v_1'
      doc: 'Confirms that a purge request has been processed'
    7510:
      id: 'purge_rejected_eu_equities_v_1'
      doc: 'Sent when a purge request is rejected'
    7511:
      id: 'order_restated_eu_equities_v_1'
      doc: 'An order was modified without an explicit Modify Order request'
    7508:
      id: 'trade_cancel_correct_eu_equities_v_1'
      doc: 'Sent when a previously reported execution is cancelled (busted); trade corrections are not supported in Europe'
    7512:
      id: 'done_for_day_eu_equities_v_1'
      doc: 'Sent at the end of the trading day for each GTC or GTD order that persists to a later trading day'
    7513:
      id: 'purge_reset_acknowledgement_eu_equities_v_1'
      doc: 'Sent in response to every Purge Reset message'
  login_response_status:
    0x41:
      id: 'accepted'
      doc: 'Accepted'
    0x42:
      id: 'session_in_use'
      doc: 'Session In Use'
    0x44:
      id: 'disabled'
      doc: 'Disabled'
    0x49:
      id: 'invalid_unit'
      doc: 'Invalid Unit'
    0x4d:
      id: 'invalid_message'
      doc: 'Invalid Message'
    0x4e:
      id: 'not_authorized'
      doc: 'Not Authorized'
    0x51:
      id: 'sequence_ahead'
      doc: 'Sequence Ahead'
    0x53:
      id: 'invalid_session'
      doc: 'Invalid Session'
  logout_reason:
    0x55:
      id: 'user_requested'
      doc: 'User Requested'
    0x41:
      id: 'administrative'
      doc: 'Administrative'
    0x21:
      id: 'protocol_violation'
      doc: 'Protocol Violation'
  base_liquidity_indicator:
    0x41:
      id: 'added_liquidity'
      doc: 'Added Liquidity'
    0x52:
      id: 'removed_liquidity'
      doc: 'Removed Liquidity'
    0x58:
      id: 'routed_to_another_market'
      doc: 'Routed to Another Market'
    0x43:
      id: 'auction_trade'
      doc: 'Auction Trade'
  sub_liquidity_indicator:
    0x52:
      id: 'carried'
      doc: 'Order Acknowledgement: GTC/GTD order reinstated from a previous day'
    0x53:
      id: 'liquidity_a_lps_bbo'
      doc: 'Added or removed: Liquidity A-LPS BBO'
    0x4a:
      id: 'joined_best_price'
      doc: 'Added: joined the Cboe best price'
    0x4b:
      id: 'hidden_reserve'
      doc: 'Added: add liquidity from Hidden Reserve (Iceberg) order'
    0x49:
      id: 'hidden_price_improved'
      doc: 'Added: hidden order executed at an improved price'
    0x56:
      id: 'visible_price_improved_or_volatility_auction'
      doc: 'Added: visible order executed at an improved price. Auction trade: Volatility Auction'
    0x44:
      id: 'dark_pool_execution'
      doc: 'Added or removed: Cboe Dark Pool Execution'
    0x54:
      id: 'dark_pool_ioc'
      doc: 'Removed: removed liquidity from the Cboe Dark Pool by IOC order'
    0x50:
      id: 'periodic_auction'
      doc: 'Auction trade: Periodic Auction (including Broker Preferencing)'
    0x43:
      id: 'closing_cross'
      doc: 'Auction trade: Cboe Closing Cross (including Broker Preferencing)'
    0x4f:
      id: 'opening_auction'
      doc: 'Auction trade: Opening Auction'
    0x65:
      id: 'closing_auction'
      doc: 'Auction trade: Closing Auction'
    0x68:
      id: 'halt_auction'
      doc: 'Auction trade: Halt Auction'
  order_reject_reason:
    0x20:
      id: 'success'
      doc: 'Order accepted or operation completed successfully'
    0x41:
      id: 'administrative_rejection'
      doc: 'Administrative rejection. Covers validation failures, configuration issues, and trading hours violations'
    0x44:
      id: 'duplicate_identifier'
      doc: 'Duplicate identifier (e.g. duplicate ClOrdID)'
    0x48:
      id: 'halted'
      doc: 'Symbol is halted'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x4b:
      id: 'order_rate_threshold_exceeded'
      doc: 'Order rate threshold exceeded'
    0x4c:
      id: 'would_lock_or_cross'
      doc: 'Order would lock or cross the market, or price exceeds the collar or crossing range'
    0x4d:
      id: 'order_price_and_size_exceeded'
      doc: 'Order price and size exceeds the maximum permitted value'
    0x4e:
      id: 'no_liquidity_available'
      doc: 'No liquidity available for execution (e.g. IOC order with unfilled remainder)'
    0x4f:
      id: 'unknown_order'
      doc: 'Supplied order identifier does not match a known order'
    0x54:
      id: 'would_trade_through'
      doc: 'Order would cause a trade-through violation'
    0x55:
      id: 'user_requested'
      doc: 'User-requested cancellation'
    0x56:
      id: 'would_wash'
      doc: 'Execution would cause a wash trade'
    0x57:
      id: 'add_liquidity_only_would_remove'
      doc: 'Add-liquidity-only order would have removed liquidity'
    0x58:
      id: 'order_expired'
      doc: 'Order has expired'
    0x59:
      id: 'symbol_not_supported'
      doc: 'Symbol not supported'
    0x5a:
      id: 'unforeseen_reason'
      doc: 'Technical failure or other unforeseen reason'
    0x66:
      id: 'risk_management_firm_level'
      doc: 'Risk management trigger at firm level (clearing firm lockout)'
    0x6b:
      id: 'locked_in_periodic_auction'
      doc: 'Cannot cancel locked marketable order during an active periodic auction'
    0x6c:
      id: 'large_in_scale_check_failed'
      doc: 'Order fails the Large In Scale (LIS) size check'
    0x6d:
      id: 'risk_limit_exceeded'
      doc: 'Maximum notional value, pre-trade notional exposure, or an iceberg order below the minimum notional value'
    0x6f:
      id: 'max_open_orders_exceeded'
      doc: 'Maximum number of open orders exceeded'
    0x70:
      id: 'static_collar_breach_or_volatility_interrupt'
      doc: 'Static collar breach or volatility interrupt'
    0x73:
      id: 'risk_management_symbol_level'
      doc: 'Risk management trigger at symbol level (symbol lockout), or duplicative order protection'
    0x76:
      id: 'double_volume_cap'
      doc: 'Order rejected due to the double volume cap mechanism'
    0x79:
      id: 'received_during_replay'
      doc: 'Order received during replay'
    0x7a:
      id: 'session_end'
      doc: 'Trading session has ended'
    0x2b:
      id: 'risk_management_efid_group_level'
      doc: 'Risk management trigger at EFID group level'
  cancel_reason:
    0x20:
      id: 'success'
      doc: 'Order accepted or operation completed successfully'
    0x41:
      id: 'administrative_rejection'
      doc: 'Administrative rejection. Covers validation failures, configuration issues, and trading hours violations'
    0x44:
      id: 'duplicate_identifier'
      doc: 'Duplicate identifier (e.g. duplicate ClOrdID)'
    0x48:
      id: 'halted'
      doc: 'Symbol is halted'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x4b:
      id: 'order_rate_threshold_exceeded'
      doc: 'Order rate threshold exceeded'
    0x4c:
      id: 'would_lock_or_cross'
      doc: 'Order would lock or cross the market, or price exceeds the collar or crossing range'
    0x4d:
      id: 'order_price_and_size_exceeded'
      doc: 'Order price and size exceeds the maximum permitted value'
    0x4e:
      id: 'no_liquidity_available'
      doc: 'No liquidity available for execution (e.g. IOC order with unfilled remainder)'
    0x4f:
      id: 'unknown_order'
      doc: 'Supplied order identifier does not match a known order'
    0x54:
      id: 'would_trade_through'
      doc: 'Order would cause a trade-through violation'
    0x55:
      id: 'user_requested'
      doc: 'User-requested cancellation'
    0x56:
      id: 'would_wash'
      doc: 'Execution would cause a wash trade'
    0x57:
      id: 'add_liquidity_only_would_remove'
      doc: 'Add-liquidity-only order would have removed liquidity'
    0x58:
      id: 'order_expired'
      doc: 'Order has expired'
    0x59:
      id: 'symbol_not_supported'
      doc: 'Symbol not supported'
    0x5a:
      id: 'unforeseen_reason'
      doc: 'Technical failure or other unforeseen reason'
    0x66:
      id: 'risk_management_firm_level'
      doc: 'Risk management trigger at firm level (clearing firm lockout)'
    0x6b:
      id: 'locked_in_periodic_auction'
      doc: 'Cannot cancel locked marketable order during an active periodic auction'
    0x6c:
      id: 'large_in_scale_check_failed'
      doc: 'Order fails the Large In Scale (LIS) size check'
    0x6d:
      id: 'risk_limit_exceeded'
      doc: 'Maximum notional value, pre-trade notional exposure, or an iceberg order below the minimum notional value'
    0x6f:
      id: 'max_open_orders_exceeded'
      doc: 'Maximum number of open orders exceeded'
    0x70:
      id: 'static_collar_breach_or_volatility_interrupt'
      doc: 'Static collar breach or volatility interrupt'
    0x73:
      id: 'risk_management_symbol_level'
      doc: 'Risk management trigger at symbol level (symbol lockout), or duplicative order protection'
    0x76:
      id: 'double_volume_cap'
      doc: 'Order rejected due to the double volume cap mechanism'
    0x79:
      id: 'received_during_replay'
      doc: 'Order received during replay'
    0x7a:
      id: 'session_end'
      doc: 'Trading session has ended'
    0x2b:
      id: 'risk_management_efid_group_level'
      doc: 'Risk management trigger at EFID group level'
  cancel_reject_reason:
    0x20:
      id: 'success'
      doc: 'Order accepted or operation completed successfully'
    0x41:
      id: 'administrative_rejection'
      doc: 'Administrative rejection. Covers validation failures, configuration issues, and trading hours violations'
    0x44:
      id: 'duplicate_identifier'
      doc: 'Duplicate identifier (e.g. duplicate ClOrdID)'
    0x48:
      id: 'halted'
      doc: 'Symbol is halted'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x4b:
      id: 'order_rate_threshold_exceeded'
      doc: 'Order rate threshold exceeded'
    0x4c:
      id: 'would_lock_or_cross'
      doc: 'Order would lock or cross the market, or price exceeds the collar or crossing range'
    0x4d:
      id: 'order_price_and_size_exceeded'
      doc: 'Order price and size exceeds the maximum permitted value'
    0x4e:
      id: 'no_liquidity_available'
      doc: 'No liquidity available for execution (e.g. IOC order with unfilled remainder)'
    0x4f:
      id: 'unknown_order'
      doc: 'Supplied order identifier does not match a known order'
    0x54:
      id: 'would_trade_through'
      doc: 'Order would cause a trade-through violation'
    0x55:
      id: 'user_requested'
      doc: 'User-requested cancellation'
    0x56:
      id: 'would_wash'
      doc: 'Execution would cause a wash trade'
    0x57:
      id: 'add_liquidity_only_would_remove'
      doc: 'Add-liquidity-only order would have removed liquidity'
    0x58:
      id: 'order_expired'
      doc: 'Order has expired'
    0x59:
      id: 'symbol_not_supported'
      doc: 'Symbol not supported'
    0x5a:
      id: 'unforeseen_reason'
      doc: 'Technical failure or other unforeseen reason'
    0x66:
      id: 'risk_management_firm_level'
      doc: 'Risk management trigger at firm level (clearing firm lockout)'
    0x6b:
      id: 'locked_in_periodic_auction'
      doc: 'Cannot cancel locked marketable order during an active periodic auction'
    0x6c:
      id: 'large_in_scale_check_failed'
      doc: 'Order fails the Large In Scale (LIS) size check'
    0x6d:
      id: 'risk_limit_exceeded'
      doc: 'Maximum notional value, pre-trade notional exposure, or an iceberg order below the minimum notional value'
    0x6f:
      id: 'max_open_orders_exceeded'
      doc: 'Maximum number of open orders exceeded'
    0x70:
      id: 'static_collar_breach_or_volatility_interrupt'
      doc: 'Static collar breach or volatility interrupt'
    0x73:
      id: 'risk_management_symbol_level'
      doc: 'Risk management trigger at symbol level (symbol lockout), or duplicative order protection'
    0x76:
      id: 'double_volume_cap'
      doc: 'Order rejected due to the double volume cap mechanism'
    0x79:
      id: 'received_during_replay'
      doc: 'Order received during replay'
    0x7a:
      id: 'session_end'
      doc: 'Trading session has ended'
    0x2b:
      id: 'risk_management_efid_group_level'
      doc: 'Risk management trigger at EFID group level'
  modify_reject_reason:
    0x20:
      id: 'success'
      doc: 'Order accepted or operation completed successfully'
    0x41:
      id: 'administrative_rejection'
      doc: 'Administrative rejection. Covers validation failures, configuration issues, and trading hours violations'
    0x44:
      id: 'duplicate_identifier'
      doc: 'Duplicate identifier (e.g. duplicate ClOrdID)'
    0x48:
      id: 'halted'
      doc: 'Symbol is halted'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x4b:
      id: 'order_rate_threshold_exceeded'
      doc: 'Order rate threshold exceeded'
    0x4c:
      id: 'would_lock_or_cross'
      doc: 'Order would lock or cross the market, or price exceeds the collar or crossing range'
    0x4d:
      id: 'order_price_and_size_exceeded'
      doc: 'Order price and size exceeds the maximum permitted value'
    0x4e:
      id: 'no_liquidity_available'
      doc: 'No liquidity available for execution (e.g. IOC order with unfilled remainder)'
    0x4f:
      id: 'unknown_order'
      doc: 'Supplied order identifier does not match a known order'
    0x54:
      id: 'would_trade_through'
      doc: 'Order would cause a trade-through violation'
    0x55:
      id: 'user_requested'
      doc: 'User-requested cancellation'
    0x56:
      id: 'would_wash'
      doc: 'Execution would cause a wash trade'
    0x57:
      id: 'add_liquidity_only_would_remove'
      doc: 'Add-liquidity-only order would have removed liquidity'
    0x58:
      id: 'order_expired'
      doc: 'Order has expired'
    0x59:
      id: 'symbol_not_supported'
      doc: 'Symbol not supported'
    0x5a:
      id: 'unforeseen_reason'
      doc: 'Technical failure or other unforeseen reason'
    0x66:
      id: 'risk_management_firm_level'
      doc: 'Risk management trigger at firm level (clearing firm lockout)'
    0x6b:
      id: 'locked_in_periodic_auction'
      doc: 'Cannot cancel locked marketable order during an active periodic auction'
    0x6c:
      id: 'large_in_scale_check_failed'
      doc: 'Order fails the Large In Scale (LIS) size check'
    0x6d:
      id: 'risk_limit_exceeded'
      doc: 'Maximum notional value, pre-trade notional exposure, or an iceberg order below the minimum notional value'
    0x6f:
      id: 'max_open_orders_exceeded'
      doc: 'Maximum number of open orders exceeded'
    0x70:
      id: 'static_collar_breach_or_volatility_interrupt'
      doc: 'Static collar breach or volatility interrupt'
    0x73:
      id: 'risk_management_symbol_level'
      doc: 'Risk management trigger at symbol level (symbol lockout), or duplicative order protection'
    0x76:
      id: 'double_volume_cap'
      doc: 'Order rejected due to the double volume cap mechanism'
    0x79:
      id: 'received_during_replay'
      doc: 'Order received during replay'
    0x7a:
      id: 'session_end'
      doc: 'Trading session has ended'
    0x2b:
      id: 'risk_management_efid_group_level'
      doc: 'Risk management trigger at EFID group level'
  ccp:
    0x45:
      id: 'cboe_clear'
      doc: 'Cboe Clear'
    0x4c:
      id: 'lch_ltd'
      doc: 'LCH Ltd (London)'
    0x58:
      id: 'six_x_clear'
      doc: 'SIX x-clear'
    0x4e:
      id: 'none'
      doc: 'Clearing suppressed for self-match'
  waiver_type:
    0x2d:
      id: 'no_waiver'
      doc: 'No waiver'
    0x33:
      id: 'reference_price'
      doc: 'Reference Price (Dark Book) (RFPT)'
    0x39:
      id: 'large_in_scale'
      doc: 'Large In Scale'
    0x41:
      id: 'order_management_facility'
      doc: 'Order Management Facility (Iceberg)'
  purge_reject_reason:
    0x20:
      id: 'success'
      doc: 'Order accepted or operation completed successfully'
    0x41:
      id: 'administrative_rejection'
      doc: 'Administrative rejection. Covers validation failures, configuration issues, and trading hours violations'
    0x44:
      id: 'duplicate_identifier'
      doc: 'Duplicate identifier (e.g. duplicate ClOrdID)'
    0x48:
      id: 'halted'
      doc: 'Symbol is halted'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x4b:
      id: 'order_rate_threshold_exceeded'
      doc: 'Order rate threshold exceeded'
    0x4c:
      id: 'would_lock_or_cross'
      doc: 'Order would lock or cross the market, or price exceeds the collar or crossing range'
    0x4d:
      id: 'order_price_and_size_exceeded'
      doc: 'Order price and size exceeds the maximum permitted value'
    0x4e:
      id: 'no_liquidity_available'
      doc: 'No liquidity available for execution (e.g. IOC order with unfilled remainder)'
    0x4f:
      id: 'unknown_order'
      doc: 'Supplied order identifier does not match a known order'
    0x54:
      id: 'would_trade_through'
      doc: 'Order would cause a trade-through violation'
    0x55:
      id: 'user_requested'
      doc: 'User-requested cancellation'
    0x56:
      id: 'would_wash'
      doc: 'Execution would cause a wash trade'
    0x57:
      id: 'add_liquidity_only_would_remove'
      doc: 'Add-liquidity-only order would have removed liquidity'
    0x58:
      id: 'order_expired'
      doc: 'Order has expired'
    0x59:
      id: 'symbol_not_supported'
      doc: 'Symbol not supported'
    0x5a:
      id: 'unforeseen_reason'
      doc: 'Technical failure or other unforeseen reason'
    0x66:
      id: 'risk_management_firm_level'
      doc: 'Risk management trigger at firm level (clearing firm lockout)'
    0x6b:
      id: 'locked_in_periodic_auction'
      doc: 'Cannot cancel locked marketable order during an active periodic auction'
    0x6c:
      id: 'large_in_scale_check_failed'
      doc: 'Order fails the Large In Scale (LIS) size check'
    0x6d:
      id: 'risk_limit_exceeded'
      doc: 'Maximum notional value, pre-trade notional exposure, or an iceberg order below the minimum notional value'
    0x6f:
      id: 'max_open_orders_exceeded'
      doc: 'Maximum number of open orders exceeded'
    0x70:
      id: 'static_collar_breach_or_volatility_interrupt'
      doc: 'Static collar breach or volatility interrupt'
    0x73:
      id: 'risk_management_symbol_level'
      doc: 'Risk management trigger at symbol level (symbol lockout), or duplicative order protection'
    0x76:
      id: 'double_volume_cap'
      doc: 'Order rejected due to the double volume cap mechanism'
    0x79:
      id: 'received_during_replay'
      doc: 'Order received during replay'
    0x7a:
      id: 'session_end'
      doc: 'Trading session has ended'
    0x2b:
      id: 'risk_management_efid_group_level'
      doc: 'Risk management trigger at EFID group level'
  order_restatement_reason:
    0x4c:
      id: 'reload'
      doc: 'A reserve/iceberg order has replenished its displayed quantity'
    0x51:
      id: 'liquidity'
      doc: 'The order''s liquidity status has changed'
    0x57:
      id: 'wash'
      doc: 'The order''s remainder was reduced to prevent a wash trade'
  purge_reset_result:
    0x59:
      id: 'sent'
      doc: 'Sent to the matching units; it does not mean a lockout was in place'
    0x20:
      id: 'not_sent'
      doc: 'No release was requested (no F or S, or C without a RiskGroupID), an identical request within one second, or the order handler is not ready'
    0x45:
      id: 'empty_reset'
      doc: 'PurgeReset is empty'
    0x63:
      id: 'invalid_clearing_firm'
      doc: 'Invalid ClearingFirm'
    0x55:
      id: 'missing_or_unknown_symbol'
      doc: 'Missing or unknown Symbol'
    0x4d:
      id: 'invalid_matching_unit'
      doc: 'Invalid TargetMatchingUnit, or TargetMatchingUnit sent with S'
    0x46:
      id: 'clearing_firm_reset_rate_exceeded'
      doc: 'ClearingFirm reset rate exceeded'
    0x53:
      id: 'symbol_reset_rate_exceeded'
      doc: 'Symbol reset rate exceeded'
    0x43:
      id: 'risk_group_id_reset_rate_exceeded'
      doc: 'RiskGroupID reset rate exceeded'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x79:
      id: 'rejected_during_replay'
      doc: 'Rejected during replay'

