# ---------------------------------------------------------------------
# Kaitai struct definition for: Binance BinanceSpot FixApi Sbe v1.2
#
# Protocol:
#   Organization: Binance
#   Protocol: Fix Api
#   Encoding: Simple Binary Encoding
#   Version: 1.2
#   Date: 2026-11-11
#   Specification: fix-api (2026-11-24).md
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
  id: binance_binancespot_fixapi_sbe_v1_2
  title: Binance BinanceSpot FixApi Sbe v1.2
  license: MIT-0
  endian: le

doc: 'Binance Binance Spot Fix Api Sbe v1.2'

seq:
  - id: message
    type: message_struct
    repeat: eos
    doc: 'One FIX SBE message: the unit the Tcp stream repeats'

types:
  message_struct:
    seq:
      - id: simple_open_framing_header
        type: simple_open_framing_header
        doc: 'Framing header so that FIX SBE servers and clients know the length of each message'
      - id: message_header
        type: message_header
        doc: 'Template ID and length of message root'
      - id: payload
        size: simple_open_framing_header.message_length - 26
        type:
          switch-on: message_header.template_id
          cases:
            'template_id::heartbeat_message': heartbeat_message
            'template_id::test_request_message': test_request_message
            'template_id::reject_message': reject_message
            'template_id::logout_message': logout_message
            'template_id::execution_report_ack_message': execution_report_ack_message
            'template_id::execution_report_message': execution_report_message
            'template_id::order_cancel_reject_message': order_cancel_reject_message
            'template_id::order_cancel_request_and_new_order_single_message': order_cancel_request_and_new_order_single_message
            'template_id::logon_message': logon_message
            'template_id::logon_ack_message': logon_ack_message
            'template_id::new_order_single_message': new_order_single_message
            'template_id::new_order_list_message': new_order_list_message
            'template_id::order_cancel_request_message': order_cancel_request_message
            'template_id::list_status_message': list_status_message
            'template_id::order_mass_cancel_request_message': order_mass_cancel_request_message
            'template_id::order_mass_cancel_report_message': order_mass_cancel_report_message
            'template_id::order_amend_keep_priority_request_message': order_amend_keep_priority_request_message
            'template_id::order_amend_reject_message': order_amend_reject_message
            'template_id::limit_query_message': limit_query_message
            'template_id::limit_response_message': limit_response_message
            'template_id::instrument_list_request_message': instrument_list_request_message
            'template_id::instrument_list_message': instrument_list_message
            'template_id::market_data_request_message': market_data_request_message
            'template_id::market_data_request_reject_message': market_data_request_reject_message
            'template_id::market_data_snapshot_message': market_data_snapshot_message
            'template_id::market_data_incremental_trade_message': market_data_incremental_trade_message
            'template_id::market_data_incremental_book_ticker_message': market_data_incremental_book_ticker_message
            'template_id::market_data_incremental_depth_message': market_data_incremental_depth_message
            'template_id::news_message': news_message
  simple_open_framing_header:
    seq:
      - id: message_length
        type: u4
        doc: 'Length of the message, the framing header included'
      - id: encoding_type
        type: u2
        enum: encoding_type
        doc: 'Sbe little endian encoding type: only 0xEB50 is supported'
  message_header:
    seq:
      - id: block_length
        type: u2
        doc: 'Length of the root block of the message'
      - id: template_id
        type: u2
        enum: template_id
        doc: 'Template id of the message'
      - id: schema_id
        type: u2
        doc: 'Id of the schema the message belongs to'
      - id: version
        type: u2
        doc: 'Version of the schema'
      - id: seq_num
        type: u4
        doc: 'Message sequence number'
      - id: sending_time
        type: microsecond_timestamp
        doc: 'UTC timestamp in microseconds of the message. Microseconds since Unix epoch'
  heartbeat_message:
    seq:
      - id: test_req_id
        type: test_req_id
        doc: 'TestReqID data struct'
  test_req_id:
    seq:
      - id: len_test_req_id_data
        type: u1
      - id: test_req_id_data
        type: str
        size: len_test_req_id_data
        encoding: ASCII
        if: len_test_req_id_data > 0
  test_request_message:
    seq:
      - id: test_req_id
        type: test_req_id
        doc: 'TestReqID data struct'
  reject_message:
    seq:
      - id: ref_seq_num
        type: u4_nullable
        doc: 'RefSeqNum. Nullable, No Value = 4294967295'
      - id: ref_tag_id
        type: u4_nullable
        doc: 'RefTagID. Nullable, No Value = 4294967295'
      - id: session_reject_reason
        type: u1_nullable
        doc: 'SessionRejectReason. Nullable, No Value = 255'
      - id: error_code_optional
        type: s4_nullable
        doc: 'ErrorCode. Nullable, No Value = -2147483648'
      - id: block_extension
        size: _parent.message_header.block_length - 13
        doc: 'Bytes the stated block holds beyond the 13 this version reads'
      - id: ref_msg_type
        type: ref_msg_type
        doc: 'RefMsgType data struct'
      - id: text
        type: text
        doc: 'Text data struct'
  ref_msg_type:
    seq:
      - id: len_ref_msg_type_data
        type: u1
      - id: ref_msg_type_data
        type: str
        size: len_ref_msg_type_data
        encoding: ASCII
        if: len_ref_msg_type_data > 0
  text:
    seq:
      - id: len_text_data
        type: u2
      - id: text_data
        type: str
        size: len_text_data
        encoding: ASCII
        if: len_text_data > 0
  logout_message:
    seq:
      - id: text
        type: text
        doc: 'Text data struct'
  execution_report_ack_message:
    seq:
      - id: order_id
        type: s8_nullable
        doc: 'OrderID. Nullable, No Value = -9223372036854775808'
      - id: list_id
        type: s8_nullable
        doc: 'ListID. Nullable, No Value = -9223372036854775808'
      - id: transact_time_optional
        type: microsecond_timestamp_nullable
        doc: 'TransactTime. Microseconds since Unix epoch. Nullable, No Value = -9223372036854775808'
      - id: exec_type
        type: u1
        enum: exec_type
        doc: 'ExecType'
      - id: ord_status
        type: u1
        enum: ord_status
        doc: 'OrdStatus'
      - id: ord_rej_reason
        type: u1_nullable
        doc: 'OrdRejReason. Nullable, No Value = 255'
      - id: error_code_optional
        type: s4_nullable
        doc: 'ErrorCode. Nullable, No Value = -2147483648'
      - id: block_extension
        size: _parent.message_header.block_length - 31
        doc: 'Bytes the stated block holds beyond the 31 this version reads'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
      - id: error_text
        type: error_text
        doc: 'ErrorText data struct'
  cl_ord_id:
    seq:
      - id: len_cl_ord_id_data
        type: u1
      - id: cl_ord_id_data
        type: str
        size: len_cl_ord_id_data
        encoding: ASCII
        if: len_cl_ord_id_data > 0
  symbol:
    seq:
      - id: len_symbol_data
        type: u1
      - id: symbol_data
        type: str
        size: len_symbol_data
        encoding: ASCII
        if: len_symbol_data > 0
  error_text:
    seq:
      - id: len_error_text_data
        type: u2
      - id: error_text_data
        type: str
        size: len_error_text_data
        encoding: ASCII
        if: len_error_text_data > 0
  execution_report_message:
    seq:
      - id: price_exponent
        type: s1
        doc: 'PriceExponent'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: exec_id
        type: s8_nullable
        doc: 'ExecID. Nullable, No Value = -9223372036854775808'
      - id: order_id
        type: s8_nullable
        doc: 'OrderID. Nullable, No Value = -9223372036854775808'
      - id: order_qty_optional
        type: s8_nullable
        doc: 'OrderQty. Nullable, No Value = -9223372036854775808'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'OrdType'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: exec_inst
        type: u1
        enum: exec_inst
        doc: 'ExecInst. Nullable, No Value = 0'
      - id: price
        type: s8_nullable
        doc: 'Price. Nullable, No Value = -9223372036854775808'
      - id: trigger_type
        type: u1
        enum: trigger_type
        doc: 'TriggerType. Nullable, No Value = 0'
      - id: trigger_action
        type: u1
        enum: trigger_action
        doc: 'TriggerAction. Nullable, No Value = 0'
      - id: trigger_price
        type: s8_nullable
        doc: 'TriggerPrice. Nullable, No Value = -9223372036854775808'
      - id: trigger_price_type
        type: u1
        enum: trigger_price_type
        doc: 'TriggerPriceType. Nullable, No Value = 0'
      - id: trigger_price_direction
        type: u1
        enum: trigger_price_direction
        doc: 'TriggerPriceDirection. Nullable, No Value = 0'
      - id: trigger_trailing_delta_bips
        type: u8_nullable
        doc: 'TriggerTrailingDeltaBips. Nullable, No Value = 18446744073709551615'
      - id: peg_offset_value
        type: u1_nullable
        doc: 'PegOffsetValue. Nullable, No Value = 255'
      - id: peg_price_type
        type: u1
        enum: peg_price_type
        doc: 'PegPriceType. Nullable, No Value = 0'
      - id: peg_move_type
        type: u1_nullable
        doc: 'PegMoveType. Nullable, No Value = 255'
      - id: peg_offset_type
        type: u1
        enum: peg_offset_type
        doc: 'PegOffsetType. Nullable, No Value = 0'
      - id: pegged_price
        type: s8_nullable
        doc: 'PeggedPrice. Nullable, No Value = -9223372036854775808'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'TimeInForce. Nullable, No Value = 0'
      - id: transact_time_optional
        type: microsecond_timestamp_nullable
        doc: 'TransactTime. Microseconds since Unix epoch. Nullable, No Value = -9223372036854775808'
      - id: order_creation_time
        type: microsecond_timestamp_nullable
        doc: 'OrderCreationTime. Microseconds since Unix epoch. Nullable, No Value = -9223372036854775808'
      - id: max_floor
        type: s8_nullable
        doc: 'MaxFloor. Nullable, No Value = -9223372036854775808'
      - id: list_id
        type: s8_nullable
        doc: 'ListID. Nullable, No Value = -9223372036854775808'
      - id: cash_order_qty
        type: s8_nullable
        doc: 'CashOrderQty. Nullable, No Value = -9223372036854775808'
      - id: target_strategy
        type: s4_nullable
        doc: 'TargetStrategy. Nullable, No Value = -2147483648'
      - id: strategy_id
        type: s8_nullable
        doc: 'StrategyID. Nullable, No Value = -9223372036854775808'
      - id: order_capacity
        type: u1
        enum: order_capacity
        doc: 'OrderCapacity. Nullable, No Value = 0'
      - id: self_trade_prevention_mode
        type: u1
        enum: self_trade_prevention_mode
        doc: 'SelfTradePreventionMode. Nullable, No Value = 0'
      - id: exec_type
        type: u1
        enum: exec_type
        doc: 'ExecType'
      - id: cum_qty
        type: s8
        doc: 'CumQty'
      - id: leaves_qty
        type: s8_nullable
        doc: 'LeavesQty. Nullable, No Value = -9223372036854775808'
      - id: cum_quote_qty
        type: s8_nullable
        doc: 'CumQuoteQty. Nullable, No Value = -9223372036854775808'
      - id: aggressor_indicator
        type: u1_nullable
        doc: 'AggressorIndicator. Nullable, No Value = 255'
      - id: trade_id_optional
        type: s8_nullable
        doc: 'TradeID. Nullable, No Value = -9223372036854775808'
      - id: last_px
        type: s8_nullable
        doc: 'LastPx. Nullable, No Value = -9223372036854775808'
      - id: last_qty
        type: s8
        doc: 'LastQty'
      - id: ord_status
        type: u1
        enum: ord_status
        doc: 'OrdStatus'
      - id: secondary_order_id
        type: s8_nullable
        doc: 'SecondaryOrderID. Nullable, No Value = -9223372036854775808'
      - id: secondary_external_account_id
        type: s8_nullable
        doc: 'SecondaryExternalAccountID. Nullable, No Value = -9223372036854775808'
      - id: alloc_id
        type: s8_nullable
        doc: 'AllocID. Nullable, No Value = -9223372036854775808'
      - id: match_type
        type: u1
        enum: match_type
        doc: 'MatchType. Nullable, No Value = 0'
      - id: working_floor
        type: u1_nullable
        doc: 'WorkingFloor. Nullable, No Value = 255'
      - id: working_indicator
        type: u1_nullable
        doc: 'WorkingIndicator. Nullable, No Value = 255'
      - id: working_time
        type: microsecond_timestamp_nullable
        doc: 'WorkingTime. Microseconds since Unix epoch. Nullable, No Value = -9223372036854775808'
      - id: trailing_time
        type: microsecond_timestamp_nullable
        doc: 'TrailingTime. Microseconds since Unix epoch. Nullable, No Value = -9223372036854775808'
      - id: prevented_match_id
        type: s8_nullable
        doc: 'PreventedMatchID. Nullable, No Value = -9223372036854775808'
      - id: prevented_execution_price
        type: s8_nullable
        doc: 'PreventedExecutionPrice. Nullable, No Value = -9223372036854775808'
      - id: prevented_execution_qty
        type: s8_nullable
        doc: 'PreventedExecutionQty. Nullable, No Value = -9223372036854775808'
      - id: trade_group_id
        type: s8_nullable
        doc: 'TradeGroupID. Nullable, No Value = -9223372036854775808'
      - id: counter_order_id
        type: s8_nullable
        doc: 'CounterOrderID. Nullable, No Value = -9223372036854775808'
      - id: prevented_qty
        type: s8_nullable
        doc: 'PreventedQty. Nullable, No Value = -9223372036854775808'
      - id: last_prevented_qty
        type: s8_nullable
        doc: 'LastPreventedQty. Nullable, No Value = -9223372036854775808'
      - id: sor
        type: u1_nullable
        doc: 'SOR. Nullable, No Value = 255'
      - id: ord_rej_reason
        type: u1_nullable
        doc: 'OrdRejReason. Nullable, No Value = 255'
      - id: error_code_optional
        type: s4_nullable
        doc: 'ErrorCode. Nullable, No Value = -2147483648'
      - id: expiry_reason
        type: u1_nullable
        doc: 'ExpiryReason. Nullable, No Value = 255'
      - id: quote_notional_limit
        type: s8_nullable
        doc: 'QuoteNotionalLimit. Nullable, No Value = -9223372036854775808'
      - id: effective_self_trade_prevention_mode
        type: u1
        enum: effective_self_trade_prevention_mode
        doc: 'EffectiveSelfTradePreventionMode. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 290
        doc: 'Bytes the stated block holds beyond the 290 this version reads'
      - id: execution_report_message_misc_fees_groups
        type: execution_report_message_misc_fees_groups
        doc: 'MiscFees Block'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: orig_cl_ord_id
        type: orig_cl_ord_id
        doc: 'OrigClOrdID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
      - id: secondary_symbol
        type: secondary_symbol
        doc: 'SecondarySymbol data struct'
      - id: counter_symbol
        type: counter_symbol
        doc: 'CounterSymbol data struct'
      - id: error_text
        type: error_text
        doc: 'ErrorText data struct'
  execution_report_message_misc_fees_groups:
    seq:
      - id: small_group_size_16_encoding
        type: small_group_size_16_encoding
        doc: 'smallGroupSize16Encoding'
      - id: execution_report_message_misc_fees_group
        type: execution_report_message_misc_fees_group
        repeat: expr
        repeat-expr: small_group_size_16_encoding.num_in_group_uint_16
        doc: 'MiscFees'
  small_group_size_16_encoding:
    seq:
      - id: block_length_uint_8
        type: u1
        doc: 'blockLength'
      - id: num_in_group_uint_16
        type: u2
        doc: 'numInGroup'
  execution_report_message_misc_fees_group:
    seq:
      - id: exponent
        type: s1
        doc: 'Exponent'
      - id: misc_fee_amt
        type: s8
        doc: 'MiscFeeAmt'
      - id: misc_fee_type
        type: u1
        enum: misc_fee_type
        doc: 'MiscFeeType'
      - id: block_extension
        size: _parent.small_group_size_16_encoding.block_length_uint_8 - 10
        doc: 'Bytes the stated block holds beyond the 10 this version reads'
      - id: misc_fee_curr
        type: misc_fee_curr
        doc: 'MiscFeeCurr data struct'
  misc_fee_curr:
    seq:
      - id: len_misc_fee_curr_data
        type: u1
      - id: misc_fee_curr_data
        type: str
        size: len_misc_fee_curr_data
        encoding: ASCII
        if: len_misc_fee_curr_data > 0
  orig_cl_ord_id:
    seq:
      - id: len_orig_cl_ord_id_data
        type: u1
      - id: orig_cl_ord_id_data
        type: str
        size: len_orig_cl_ord_id_data
        encoding: ASCII
        if: len_orig_cl_ord_id_data > 0
  secondary_symbol:
    seq:
      - id: len_secondary_symbol_data
        type: u1
      - id: secondary_symbol_data
        type: str
        size: len_secondary_symbol_data
        encoding: ASCII
        if: len_secondary_symbol_data > 0
  counter_symbol:
    seq:
      - id: len_counter_symbol_data
        type: u1
      - id: counter_symbol_data
        type: str
        size: len_counter_symbol_data
        encoding: ASCII
        if: len_counter_symbol_data > 0
  order_cancel_reject_message:
    seq:
      - id: order_id
        type: s8_nullable
        doc: 'OrderID. Nullable, No Value = -9223372036854775808'
      - id: list_id
        type: s8_nullable
        doc: 'ListID. Nullable, No Value = -9223372036854775808'
      - id: cancel_restrictions
        type: u1_nullable
        doc: 'CancelRestrictions. Nullable, No Value = 255'
      - id: cxl_rej_response_to
        type: u1
        enum: cxl_rej_response_to
        doc: 'CxlRejResponseTo'
      - id: error_code
        type: s4
        doc: 'ErrorCode'
      - id: block_extension
        size: _parent.message_header.block_length - 22
        doc: 'Bytes the stated block holds beyond the 22 this version reads'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: orig_cl_ord_id
        type: orig_cl_ord_id
        doc: 'OrigClOrdID data struct'
      - id: orig_cl_list_id
        type: orig_cl_list_id
        doc: 'OrigClListID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
      - id: error_text
        type: error_text
        doc: 'ErrorText data struct'
  orig_cl_list_id:
    seq:
      - id: len_orig_cl_list_id_data
        type: u1
      - id: orig_cl_list_id_data
        type: str
        size: len_orig_cl_list_id_data
        encoding: ASCII
        if: len_orig_cl_list_id_data > 0
  order_cancel_request_and_new_order_single_message:
    seq:
      - id: order_cancel_request_and_new_order_single_mode
        type: u1
        enum: order_cancel_request_and_new_order_single_mode
        doc: 'OrderCancelRequestAndNewOrderSingleMode'
      - id: order_rate_limit_exceeded_mode
        type: u1_nullable
        doc: 'OrderRateLimitExceededMode. Nullable, No Value = 255'
      - id: order_id
        type: s8_nullable
        doc: 'OrderID. Nullable, No Value = -9223372036854775808'
      - id: cancel_restrictions
        type: u1_nullable
        doc: 'CancelRestrictions. Nullable, No Value = 255'
      - id: price_exponent
        type: s1
        doc: 'PriceExponent'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: order_qty_optional
        type: s8_nullable
        doc: 'OrderQty. Nullable, No Value = -9223372036854775808'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'OrdType'
      - id: exec_inst
        type: u1
        enum: exec_inst
        doc: 'ExecInst. Nullable, No Value = 0'
      - id: price
        type: s8_nullable
        doc: 'Price. Nullable, No Value = -9223372036854775808'
      - id: trigger_type
        type: u1
        enum: trigger_type
        doc: 'TriggerType. Nullable, No Value = 0'
      - id: trigger_action
        type: u1
        enum: trigger_action
        doc: 'TriggerAction. Nullable, No Value = 0'
      - id: trigger_price
        type: s8_nullable
        doc: 'TriggerPrice. Nullable, No Value = -9223372036854775808'
      - id: trigger_price_type
        type: u1
        enum: trigger_price_type
        doc: 'TriggerPriceType. Nullable, No Value = 0'
      - id: trigger_price_direction
        type: u1
        enum: trigger_price_direction
        doc: 'TriggerPriceDirection. Nullable, No Value = 0'
      - id: trigger_trailing_delta_bips
        type: u8_nullable
        doc: 'TriggerTrailingDeltaBips. Nullable, No Value = 18446744073709551615'
      - id: peg_offset_value
        type: u1_nullable
        doc: 'PegOffsetValue. Nullable, No Value = 255'
      - id: peg_price_type
        type: u1
        enum: peg_price_type
        doc: 'PegPriceType. Nullable, No Value = 0'
      - id: peg_move_type
        type: u1_nullable
        doc: 'PegMoveType. Nullable, No Value = 255'
      - id: peg_offset_type
        type: u1
        enum: peg_offset_type
        doc: 'PegOffsetType. Nullable, No Value = 0'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'TimeInForce. Nullable, No Value = 0'
      - id: max_floor
        type: s8_nullable
        doc: 'MaxFloor. Nullable, No Value = -9223372036854775808'
      - id: cash_order_qty
        type: s8_nullable
        doc: 'CashOrderQty. Nullable, No Value = -9223372036854775808'
      - id: target_strategy
        type: s4_nullable
        doc: 'TargetStrategy. Nullable, No Value = -2147483648'
      - id: strategy_id
        type: s8_nullable
        doc: 'StrategyID. Nullable, No Value = -9223372036854775808'
      - id: self_trade_prevention_mode
        type: u1
        enum: self_trade_prevention_mode
        doc: 'SelfTradePreventionMode. Nullable, No Value = 0'
      - id: quote_notional_limit
        type: s8_nullable
        doc: 'QuoteNotionalLimit. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.message_header.block_length - 94
        doc: 'Bytes the stated block holds beyond the 94 this version reads'
      - id: cancel_cl_ord_id
        type: cancel_cl_ord_id
        doc: 'CancelClOrdID data struct'
      - id: orig_cl_ord_id
        type: orig_cl_ord_id
        doc: 'OrigClOrdID data struct'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  cancel_cl_ord_id:
    seq:
      - id: len_cancel_cl_ord_id_data
        type: u1
      - id: cancel_cl_ord_id_data
        type: str
        size: len_cancel_cl_ord_id_data
        encoding: ASCII
        if: len_cancel_cl_ord_id_data > 0
  logon_message:
    seq:
      - id: encrypt_method
        type: u1_nullable
        doc: 'EncryptMethod. Nullable, No Value = 255'
      - id: heart_bt_int
        type: u4
        doc: 'HeartBtInt'
      - id: reset_seq_num_flag
        type: u1_nullable
        doc: 'ResetSeqNumFlag. Nullable, No Value = 255'
      - id: message_handling
        type: u1_nullable
        doc: 'MessageHandling. Nullable, No Value = 255'
      - id: response_mode
        type: u1_nullable
        doc: 'ResponseMode. Nullable, No Value = 255'
      - id: execution_report_type
        type: u1_nullable
        doc: 'ExecutionReportType. Nullable, No Value = 255'
      - id: drop_copy_flag
        type: u1_nullable
        doc: 'DropCopyFlag. Nullable, No Value = 255'
      - id: recv_window
        type: u4_nullable
        doc: 'RecvWindow. Nullable, No Value = 4294967295'
      - id: block_extension
        size: _parent.message_header.block_length - 14
        doc: 'Bytes the stated block holds beyond the 14 this version reads'
      - id: sender_comp_id
        type: sender_comp_id
        doc: 'SenderCompId data struct'
      - id: target_comp_id
        type: target_comp_id
        doc: 'TargetCompId data struct'
      - id: raw_data
        type: raw_data
        doc: 'RawData data struct'
      - id: username
        type: username
        doc: 'Username data struct'
  sender_comp_id:
    seq:
      - id: len_sender_comp_id_data
        type: u1
      - id: sender_comp_id_data
        type: str
        size: len_sender_comp_id_data
        encoding: ASCII
        if: len_sender_comp_id_data > 0
  target_comp_id:
    seq:
      - id: len_target_comp_id_data
        type: u1
      - id: target_comp_id_data
        type: str
        size: len_target_comp_id_data
        encoding: ASCII
        if: len_target_comp_id_data > 0
  raw_data:
    seq:
      - id: len_raw_data_data
        type: u2
      - id: raw_data_data
        type: str
        size: len_raw_data_data
        encoding: ASCII
        if: len_raw_data_data > 0
  username:
    seq:
      - id: len_username_data
        type: u2
      - id: username_data
        type: str
        size: len_username_data
        encoding: ASCII
        if: len_username_data > 0
  logon_ack_message:
    seq:
      - id: encrypt_method
        type: u1_nullable
        doc: 'EncryptMethod. Nullable, No Value = 255'
      - id: heart_bt_int
        type: u4
        doc: 'HeartBtInt'
      - id: sbe_schema_id_version_deprecated
        type: u1
        enum: sbe_schema_id_version_deprecated
        doc: 'SbeSchemaIdVersionDeprecated'
      - id: block_extension
        size: _parent.message_header.block_length - 6
        doc: 'Bytes the stated block holds beyond the 6 this version reads'
      - id: uuid
        type: uuid
        doc: 'UUID data struct'
  uuid:
    seq:
      - id: len_uuid_data
        type: u1
      - id: uuid_data
        type: str
        size: len_uuid_data
        encoding: ASCII
        if: len_uuid_data > 0
  new_order_single_message:
    seq:
      - id: price_exponent
        type: s1
        doc: 'PriceExponent'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: order_qty_optional
        type: s8_nullable
        doc: 'OrderQty. Nullable, No Value = -9223372036854775808'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'OrdType'
      - id: exec_inst
        type: u1
        enum: exec_inst
        doc: 'ExecInst. Nullable, No Value = 0'
      - id: price
        type: s8_nullable
        doc: 'Price. Nullable, No Value = -9223372036854775808'
      - id: trigger_type
        type: u1
        enum: trigger_type
        doc: 'TriggerType. Nullable, No Value = 0'
      - id: trigger_action
        type: u1
        enum: trigger_action
        doc: 'TriggerAction. Nullable, No Value = 0'
      - id: trigger_price
        type: s8_nullable
        doc: 'TriggerPrice. Nullable, No Value = -9223372036854775808'
      - id: trigger_price_type
        type: u1
        enum: trigger_price_type
        doc: 'TriggerPriceType. Nullable, No Value = 0'
      - id: trigger_price_direction
        type: u1
        enum: trigger_price_direction
        doc: 'TriggerPriceDirection. Nullable, No Value = 0'
      - id: trigger_trailing_delta_bips
        type: u8_nullable
        doc: 'TriggerTrailingDeltaBips. Nullable, No Value = 18446744073709551615'
      - id: peg_offset_value
        type: u1_nullable
        doc: 'PegOffsetValue. Nullable, No Value = 255'
      - id: peg_price_type
        type: u1
        enum: peg_price_type
        doc: 'PegPriceType. Nullable, No Value = 0'
      - id: peg_move_type
        type: u1_nullable
        doc: 'PegMoveType. Nullable, No Value = 255'
      - id: peg_offset_type
        type: u1
        enum: peg_offset_type
        doc: 'PegOffsetType. Nullable, No Value = 0'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'TimeInForce. Nullable, No Value = 0'
      - id: max_floor
        type: s8_nullable
        doc: 'MaxFloor. Nullable, No Value = -9223372036854775808'
      - id: cash_order_qty
        type: s8_nullable
        doc: 'CashOrderQty. Nullable, No Value = -9223372036854775808'
      - id: target_strategy
        type: s4_nullable
        doc: 'TargetStrategy. Nullable, No Value = -2147483648'
      - id: strategy_id
        type: s8_nullable
        doc: 'StrategyID. Nullable, No Value = -9223372036854775808'
      - id: self_trade_prevention_mode
        type: u1
        enum: self_trade_prevention_mode
        doc: 'SelfTradePreventionMode. Nullable, No Value = 0'
      - id: sor
        type: u1_nullable
        doc: 'SOR. Nullable, No Value = 255'
      - id: quote_notional_limit
        type: s8_nullable
        doc: 'QuoteNotionalLimit. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.message_header.block_length - 84
        doc: 'Bytes the stated block holds beyond the 84 this version reads'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  new_order_list_message:
    seq:
      - id: contingency_type
        type: u1
        enum: contingency_type
        doc: 'ContingencyType'
      - id: opo
        type: u1_nullable
        doc: 'OPO. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.message_header.block_length - 2
        doc: 'Bytes the stated block holds beyond the 2 this version reads'
      - id: new_order_list_message_orders_groups
        type: new_order_list_message_orders_groups
        doc: 'Orders Block'
      - id: cl_list_id
        type: cl_list_id
        doc: 'ClListID data struct'
  new_order_list_message_orders_groups:
    seq:
      - id: group_size_8_encoding
        type: group_size_8_encoding
        doc: 'groupSize8Encoding'
      - id: new_order_list_message_orders_group
        type: new_order_list_message_orders_group
        repeat: expr
        repeat-expr: group_size_8_encoding.num_in_group_uint_8
        doc: 'Orders'
  group_size_8_encoding:
    seq:
      - id: block_length_uint_16
        type: u2
        doc: 'blockLength'
      - id: num_in_group_uint_8
        type: u1
        doc: 'numInGroup'
  new_order_list_message_orders_group:
    seq:
      - id: price_exponent
        type: s1
        doc: 'PriceExponent'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: order_qty_optional
        type: s8_nullable
        doc: 'OrderQty. Nullable, No Value = -9223372036854775808'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'OrdType'
      - id: exec_inst
        type: u1
        enum: exec_inst
        doc: 'ExecInst. Nullable, No Value = 0'
      - id: price
        type: s8_nullable
        doc: 'Price. Nullable, No Value = -9223372036854775808'
      - id: trigger_type
        type: u1
        enum: trigger_type
        doc: 'TriggerType. Nullable, No Value = 0'
      - id: trigger_action
        type: u1
        enum: trigger_action
        doc: 'TriggerAction. Nullable, No Value = 0'
      - id: trigger_price
        type: s8_nullable
        doc: 'TriggerPrice. Nullable, No Value = -9223372036854775808'
      - id: trigger_price_type
        type: u1
        enum: trigger_price_type
        doc: 'TriggerPriceType. Nullable, No Value = 0'
      - id: trigger_price_direction
        type: u1
        enum: trigger_price_direction
        doc: 'TriggerPriceDirection. Nullable, No Value = 0'
      - id: trigger_trailing_delta_bips
        type: u8_nullable
        doc: 'TriggerTrailingDeltaBips. Nullable, No Value = 18446744073709551615'
      - id: peg_offset_value
        type: u1_nullable
        doc: 'PegOffsetValue. Nullable, No Value = 255'
      - id: peg_price_type
        type: u1
        enum: peg_price_type
        doc: 'PegPriceType. Nullable, No Value = 0'
      - id: peg_move_type
        type: u1_nullable
        doc: 'PegMoveType. Nullable, No Value = 255'
      - id: peg_offset_type
        type: u1
        enum: peg_offset_type
        doc: 'PegOffsetType. Nullable, No Value = 0'
      - id: side
        type: u1
        enum: side
        doc: 'Side'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'TimeInForce. Nullable, No Value = 0'
      - id: max_floor
        type: s8_nullable
        doc: 'MaxFloor. Nullable, No Value = -9223372036854775808'
      - id: cash_order_qty
        type: s8_nullable
        doc: 'CashOrderQty. Nullable, No Value = -9223372036854775808'
      - id: target_strategy
        type: s4_nullable
        doc: 'TargetStrategy. Nullable, No Value = -2147483648'
      - id: strategy_id
        type: s8_nullable
        doc: 'StrategyID. Nullable, No Value = -9223372036854775808'
      - id: self_trade_prevention_mode
        type: u1
        enum: self_trade_prevention_mode
        doc: 'SelfTradePreventionMode. Nullable, No Value = 0'
      - id: quote_notional_limit
        type: s8_nullable
        doc: 'QuoteNotionalLimit. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.group_size_8_encoding.block_length_uint_16 - 83
        doc: 'Bytes the stated block holds beyond the 83 this version reads'
      - id: new_order_list_message_list_triggering_instructions_groups
        type: new_order_list_message_list_triggering_instructions_groups
        doc: 'ListTriggeringInstructions Block'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  new_order_list_message_list_triggering_instructions_groups:
    seq:
      - id: small_group_size_8_encoding
        type: small_group_size_8_encoding
        doc: 'smallGroupSize8Encoding'
      - id: new_order_list_message_list_triggering_instructions_group
        type: new_order_list_message_list_triggering_instructions_group
        repeat: expr
        repeat-expr: small_group_size_8_encoding.num_in_group_uint_8
        doc: 'ListTriggeringInstructions'
  small_group_size_8_encoding:
    seq:
      - id: block_length_uint_8
        type: u1
        doc: 'blockLength'
      - id: num_in_group_uint_8
        type: u1
        doc: 'numInGroup'
  new_order_list_message_list_triggering_instructions_group:
    seq:
      - id: list_trigger_type
        type: u1
        enum: list_trigger_type
        doc: 'ListTriggerType'
      - id: list_trigger_trigger_index
        type: u1
        doc: 'ListTriggerTriggerIndex'
      - id: list_trigger_action
        type: u1
        enum: list_trigger_action
        doc: 'ListTriggerAction'
      - id: block_extension
        size: _parent.small_group_size_8_encoding.block_length_uint_8 - 3
        doc: 'Bytes the stated block holds beyond the 3 this version reads'
  cl_list_id:
    seq:
      - id: len_cl_list_id_data
        type: u1
      - id: cl_list_id_data
        type: str
        size: len_cl_list_id_data
        encoding: ASCII
        if: len_cl_list_id_data > 0
  order_cancel_request_message:
    seq:
      - id: order_id
        type: s8_nullable
        doc: 'OrderID. Nullable, No Value = -9223372036854775808'
      - id: list_id
        type: s8_nullable
        doc: 'ListID. Nullable, No Value = -9223372036854775808'
      - id: cancel_restrictions
        type: u1_nullable
        doc: 'CancelRestrictions. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.message_header.block_length - 17
        doc: 'Bytes the stated block holds beyond the 17 this version reads'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: orig_cl_ord_id
        type: orig_cl_ord_id
        doc: 'OrigClOrdID data struct'
      - id: orig_cl_list_id
        type: orig_cl_list_id
        doc: 'OrigClListID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  list_status_message:
    seq:
      - id: list_id
        type: s8_nullable
        doc: 'ListID. Nullable, No Value = -9223372036854775808'
      - id: contingency_type_optional
        type: u1_nullable
        doc: 'ContingencyType. Nullable, No Value = 255'
      - id: list_status_type
        type: u1
        enum: list_status_type
        doc: 'ListStatusType'
      - id: list_order_status
        type: u1
        enum: list_order_status
        doc: 'ListOrderStatus'
      - id: list_reject_reason
        type: u1_nullable
        doc: 'ListRejectReason. Nullable, No Value = 255'
      - id: transact_time_optional
        type: microsecond_timestamp_nullable
        doc: 'TransactTime. Microseconds since Unix epoch. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.message_header.block_length - 20
        doc: 'Bytes the stated block holds beyond the 20 this version reads'
      - id: list_status_message_orders_groups
        type: list_status_message_orders_groups
        doc: 'Orders Block'
      - id: cl_list_id
        type: cl_list_id
        doc: 'ClListID data struct'
      - id: orig_cl_list_id
        type: orig_cl_list_id
        doc: 'OrigClListID data struct'
  list_status_message_orders_groups:
    seq:
      - id: small_group_size_8_encoding
        type: small_group_size_8_encoding
        doc: 'smallGroupSize8Encoding'
      - id: list_status_message_orders_group
        type: list_status_message_orders_group
        repeat: expr
        repeat-expr: small_group_size_8_encoding.num_in_group_uint_8
        doc: 'Orders'
  list_status_message_orders_group:
    seq:
      - id: order_id
        type: s8_nullable
        doc: 'OrderID. Nullable, No Value = -9223372036854775808'
      - id: ord_rej_reason
        type: u1_nullable
        doc: 'OrdRejReason. Nullable, No Value = 255'
      - id: error_code_optional
        type: s4_nullable
        doc: 'ErrorCode. Nullable, No Value = -2147483648'
      - id: block_extension
        size: _parent.small_group_size_8_encoding.block_length_uint_8 - 13
        doc: 'Bytes the stated block holds beyond the 13 this version reads'
      - id: list_status_message_list_triggering_instructions_groups
        type: list_status_message_list_triggering_instructions_groups
        doc: 'ListTriggeringInstructions Block'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
      - id: error_text
        type: error_text
        doc: 'ErrorText data struct'
  list_status_message_list_triggering_instructions_groups:
    seq:
      - id: small_group_size_8_encoding
        type: small_group_size_8_encoding
        doc: 'smallGroupSize8Encoding'
      - id: list_status_message_list_triggering_instructions_group
        type: list_status_message_list_triggering_instructions_group
        repeat: expr
        repeat-expr: small_group_size_8_encoding.num_in_group_uint_8
        doc: 'ListTriggeringInstructions'
  list_status_message_list_triggering_instructions_group:
    seq:
      - id: list_trigger_type
        type: u1
        enum: list_trigger_type
        doc: 'ListTriggerType'
      - id: list_trigger_trigger_index
        type: u1
        doc: 'ListTriggerTriggerIndex'
      - id: list_trigger_action
        type: u1
        enum: list_trigger_action
        doc: 'ListTriggerAction'
      - id: block_extension
        size: _parent.small_group_size_8_encoding.block_length_uint_8 - 3
        doc: 'Bytes the stated block holds beyond the 3 this version reads'
  order_mass_cancel_request_message:
    seq:
      - id: mass_cancel_request_type
        type: u1
        enum: mass_cancel_request_type
        doc: 'MassCancelRequestType'
      - id: block_extension
        size: _parent.message_header.block_length - 1
        doc: 'Bytes the stated block holds beyond the 1 this version reads'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
  order_mass_cancel_report_message:
    seq:
      - id: mass_cancel_request_type
        type: u1
        enum: mass_cancel_request_type
        doc: 'MassCancelRequestType'
      - id: mass_cancel_response
        type: u1
        enum: mass_cancel_response
        doc: 'MassCancelResponse'
      - id: mass_cancel_reject_reason
        type: u1_nullable
        doc: 'MassCancelRejectReason. Nullable, No Value = 255'
      - id: total_affected_orders
        type: s8_nullable
        doc: 'TotalAffectedOrders. Nullable, No Value = -9223372036854775808'
      - id: error_code_optional
        type: s4_nullable
        doc: 'ErrorCode. Nullable, No Value = -2147483648'
      - id: block_extension
        size: _parent.message_header.block_length - 15
        doc: 'Bytes the stated block holds beyond the 15 this version reads'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: error_text
        type: error_text
        doc: 'ErrorText data struct'
  order_amend_keep_priority_request_message:
    seq:
      - id: order_id
        type: s8_nullable
        doc: 'OrderID. Nullable, No Value = -9223372036854775808'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: order_qty
        type: s8
        doc: 'OrderQty'
      - id: block_extension
        size: _parent.message_header.block_length - 17
        doc: 'Bytes the stated block holds beyond the 17 this version reads'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: orig_cl_ord_id
        type: orig_cl_ord_id
        doc: 'OrigClOrdID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  order_amend_reject_message:
    seq:
      - id: order_id
        type: s8_nullable
        doc: 'OrderID. Nullable, No Value = -9223372036854775808'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: order_qty
        type: s8
        doc: 'OrderQty'
      - id: error_code
        type: s4
        doc: 'ErrorCode'
      - id: block_extension
        size: _parent.message_header.block_length - 21
        doc: 'Bytes the stated block holds beyond the 21 this version reads'
      - id: cl_ord_id
        type: cl_ord_id
        doc: 'ClOrdID data struct'
      - id: orig_cl_ord_id
        type: orig_cl_ord_id
        doc: 'OrigClOrdID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
      - id: error_text
        type: error_text
        doc: 'ErrorText data struct'
  limit_query_message:
    seq:
      - id: req_id
        type: req_id
        doc: 'ReqID data struct'
  req_id:
    seq:
      - id: len_req_id_data
        type: u1
      - id: req_id_data
        type: str
        size: len_req_id_data
        encoding: ASCII
        if: len_req_id_data > 0
  limit_response_message:
    seq:
      - id: limit_response_message_limit_indicators_groups
        type: limit_response_message_limit_indicators_groups
        doc: 'LimitIndicators Block'
      - id: req_id
        type: req_id
        doc: 'ReqID data struct'
  limit_response_message_limit_indicators_groups:
    seq:
      - id: small_group_size_8_encoding
        type: small_group_size_8_encoding
        doc: 'smallGroupSize8Encoding'
      - id: limit_response_message_limit_indicators_group
        type: limit_response_message_limit_indicators_group
        repeat: expr
        repeat-expr: small_group_size_8_encoding.num_in_group_uint_8
        doc: 'LimitIndicators'
  limit_response_message_limit_indicators_group:
    seq:
      - id: limit_type
        type: u1
        enum: limit_type
        doc: 'LimitType'
      - id: limit_count
        type: u8
        doc: 'LimitCount'
      - id: limit_max
        type: u8
        doc: 'LimitMax'
      - id: limit_reset_interval
        type: u4_nullable
        doc: 'LimitResetInterval. Nullable, No Value = 4294967295'
      - id: limit_reset_interval_resolution
        type: u1
        enum: limit_reset_interval_resolution
        doc: 'LimitResetIntervalResolution. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.small_group_size_8_encoding.block_length_uint_8 - 22
        doc: 'Bytes the stated block holds beyond the 22 this version reads'
  instrument_list_request_message:
    seq:
      - id: instrument_list_request_type
        type: u1
        enum: instrument_list_request_type
        doc: 'InstrumentListRequestType'
      - id: block_extension
        size: _parent.message_header.block_length - 1
        doc: 'Bytes the stated block holds beyond the 1 this version reads'
      - id: instrument_req_id
        type: instrument_req_id
        doc: 'InstrumentReqID data struct'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  instrument_req_id:
    seq:
      - id: len_instrument_req_id_data
        type: u1
      - id: instrument_req_id_data
        type: str
        size: len_instrument_req_id_data
        encoding: ASCII
        if: len_instrument_req_id_data > 0
  instrument_list_message:
    seq:
      - id: instrument_list_message_related_sym_groups
        type: instrument_list_message_related_sym_groups
        doc: 'RelatedSym Block'
      - id: instrument_req_id
        type: instrument_req_id
        doc: 'InstrumentReqID data struct'
  instrument_list_message_related_sym_groups:
    seq:
      - id: group_size_16_encoding
        type: group_size_16_encoding
        doc: 'groupSize16Encoding'
      - id: instrument_list_message_related_sym_group
        type: instrument_list_message_related_sym_group
        repeat: expr
        repeat-expr: group_size_16_encoding.num_in_group_uint_16
        doc: 'RelatedSym'
  group_size_16_encoding:
    seq:
      - id: block_length_uint_16
        type: u2
        doc: 'blockLength'
      - id: num_in_group_uint_16
        type: u2
        doc: 'numInGroup'
  instrument_list_message_related_sym_group:
    seq:
      - id: price_exponent
        type: s1
        doc: 'PriceExponent'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: min_trade_vol
        type: s8_nullable
        doc: 'MinTradeVol. Nullable, No Value = -9223372036854775808'
      - id: max_trade_vol
        type: s8_nullable
        doc: 'MaxTradeVol. Nullable, No Value = -9223372036854775808'
      - id: min_qty_increment
        type: s8_nullable
        doc: 'MinQtyIncrement. Nullable, No Value = -9223372036854775808'
      - id: market_min_trade_vol
        type: s8_nullable
        doc: 'MarketMinTradeVol. Nullable, No Value = -9223372036854775808'
      - id: market_max_trade_vol
        type: s8_nullable
        doc: 'MarketMaxTradeVol. Nullable, No Value = -9223372036854775808'
      - id: market_min_qty_increment
        type: s8_nullable
        doc: 'MarketMinQtyIncrement. Nullable, No Value = -9223372036854775808'
      - id: start_price_range
        type: s8_nullable
        doc: 'StartPriceRange. Nullable, No Value = -9223372036854775808'
      - id: end_price_range
        type: s8_nullable
        doc: 'EndPriceRange. Nullable, No Value = -9223372036854775808'
      - id: min_price_increment
        type: s8_nullable
        doc: 'MinPriceIncrement. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.group_size_16_encoding.block_length_uint_16 - 74
        doc: 'Bytes the stated block holds beyond the 74 this version reads'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
      - id: currency
        type: currency
        doc: 'Currency data struct'
  currency:
    seq:
      - id: len_currency_data
        type: u1
      - id: currency_data
        type: str
        size: len_currency_data
        encoding: ASCII
        if: len_currency_data > 0
  market_data_request_message:
    seq:
      - id: subscription_request_type
        type: u1
        enum: subscription_request_type
        doc: 'SubscriptionRequestType'
      - id: market_depth
        type: u2_nullable
        doc: 'MarketDepth. Nullable, No Value = 65535'
      - id: aggregated_book
        type: u1_nullable
        doc: 'AggregatedBook. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.message_header.block_length - 4
        doc: 'Bytes the stated block holds beyond the 4 this version reads'
      - id: market_data_request_message_related_sym_groups
        type: market_data_request_message_related_sym_groups
        doc: 'RelatedSym Block'
      - id: market_data_request_message_m_d_entry_types_groups
        type: market_data_request_message_m_d_entry_types_groups
        doc: 'MDEntryTypes Block'
      - id: md_req_id
        type: md_req_id
        doc: 'MDReqID data struct'
  market_data_request_message_related_sym_groups:
    seq:
      - id: group_size_16_encoding
        type: group_size_16_encoding
        doc: 'groupSize16Encoding'
      - id: market_data_request_message_related_sym_group
        type: market_data_request_message_related_sym_group
        repeat: expr
        repeat-expr: group_size_16_encoding.num_in_group_uint_16
        doc: 'RelatedSym'
  market_data_request_message_related_sym_group:
    seq:
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  market_data_request_message_m_d_entry_types_groups:
    seq:
      - id: small_group_size_8_encoding
        type: small_group_size_8_encoding
        doc: 'smallGroupSize8Encoding'
      - id: market_data_request_message_m_d_entry_types_group
        type: market_data_request_message_m_d_entry_types_group
        repeat: expr
        repeat-expr: small_group_size_8_encoding.num_in_group_uint_8
        doc: 'MDEntryTypes'
  market_data_request_message_m_d_entry_types_group:
    seq:
      - id: md_entry_type
        type: u1
        enum: md_entry_type
        doc: 'MDEntryType'
      - id: block_extension
        size: _parent.small_group_size_8_encoding.block_length_uint_8 - 1
        doc: 'Bytes the stated block holds beyond the 1 this version reads'
  md_req_id:
    seq:
      - id: len_md_req_id_data
        type: u1
      - id: md_req_id_data
        type: str
        size: len_md_req_id_data
        encoding: ASCII
        if: len_md_req_id_data > 0
  market_data_request_reject_message:
    seq:
      - id: md_req_rej_reason
        type: u1
        enum: md_req_rej_reason
        doc: 'MDReqRejReason. Nullable, No Value = 0'
      - id: error_code_optional
        type: s4_nullable
        doc: 'ErrorCode. Nullable, No Value = -2147483648'
      - id: block_extension
        size: _parent.message_header.block_length - 5
        doc: 'Bytes the stated block holds beyond the 5 this version reads'
      - id: md_req_id
        type: md_req_id
        doc: 'MDReqID data struct'
      - id: text
        type: text
        doc: 'Text data struct'
  market_data_snapshot_message:
    seq:
      - id: last_book_update_id_optional
        type: s8_nullable
        doc: 'LastBookUpdateID. Nullable, No Value = -9223372036854775808'
      - id: price_exponent
        type: s1
        doc: 'PriceExponent'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: block_extension
        size: _parent.message_header.block_length - 10
        doc: 'Bytes the stated block holds beyond the 10 this version reads'
      - id: market_data_snapshot_message_m_d_entries_bids_groups
        type: market_data_snapshot_message_m_d_entries_bids_groups
        doc: 'MDEntriesBids Block'
      - id: market_data_snapshot_message_m_d_entries_asks_groups
        type: market_data_snapshot_message_m_d_entries_asks_groups
        doc: 'MDEntriesAsks Block'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  market_data_snapshot_message_m_d_entries_bids_groups:
    seq:
      - id: small_group_size_16_encoding
        type: small_group_size_16_encoding
        doc: 'smallGroupSize16Encoding'
      - id: market_data_snapshot_message_m_d_entries_bids_group
        type: market_data_snapshot_message_m_d_entries_bids_group
        repeat: expr
        repeat-expr: small_group_size_16_encoding.num_in_group_uint_16
        doc: 'MDEntriesBids'
  market_data_snapshot_message_m_d_entries_bids_group:
    seq:
      - id: md_entry_px
        type: s8
        doc: 'MDEntryPx'
      - id: md_entry_size
        type: s8
        doc: 'MDEntrySize'
      - id: block_extension
        size: _parent.small_group_size_16_encoding.block_length_uint_8 - 16
        doc: 'Bytes the stated block holds beyond the 16 this version reads'
  market_data_snapshot_message_m_d_entries_asks_groups:
    seq:
      - id: small_group_size_16_encoding
        type: small_group_size_16_encoding
        doc: 'smallGroupSize16Encoding'
      - id: market_data_snapshot_message_m_d_entries_asks_group
        type: market_data_snapshot_message_m_d_entries_asks_group
        repeat: expr
        repeat-expr: small_group_size_16_encoding.num_in_group_uint_16
        doc: 'MDEntriesAsks'
  market_data_snapshot_message_m_d_entries_asks_group:
    seq:
      - id: md_entry_px
        type: s8
        doc: 'MDEntryPx'
      - id: md_entry_size
        type: s8
        doc: 'MDEntrySize'
      - id: block_extension
        size: _parent.small_group_size_16_encoding.block_length_uint_8 - 16
        doc: 'Bytes the stated block holds beyond the 16 this version reads'
  market_data_incremental_trade_message:
    seq:
      - id: transact_time
        type: microsecond_timestamp
        doc: 'TransactTime. Microseconds since Unix epoch'
      - id: price_exponent
        type: s1
        doc: 'PriceExponent'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: block_extension
        size: _parent.message_header.block_length - 10
        doc: 'Bytes the stated block holds beyond the 10 this version reads'
      - id: market_data_incremental_trade_message_m_d_entries_groups
        type: market_data_incremental_trade_message_m_d_entries_groups
        doc: 'MDEntries Block'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  market_data_incremental_trade_message_m_d_entries_groups:
    seq:
      - id: group_size_32_encoding
        type: group_size_32_encoding
        doc: 'groupSize32Encoding'
      - id: market_data_incremental_trade_message_m_d_entries_group
        type: market_data_incremental_trade_message_m_d_entries_group
        repeat: expr
        repeat-expr: group_size_32_encoding.num_in_group_uint_32
        doc: 'MDEntries'
  group_size_32_encoding:
    seq:
      - id: block_length_uint_16
        type: u2
        doc: 'blockLength'
      - id: num_in_group_uint_32
        type: u4
        doc: 'numInGroup'
  market_data_incremental_trade_message_m_d_entries_group:
    seq:
      - id: trade_id
        type: s8
        doc: 'TradeID'
      - id: md_entry_px
        type: s8
        doc: 'MDEntryPx'
      - id: md_entry_size
        type: s8
        doc: 'MDEntrySize'
      - id: aggressor_side
        type: u1
        enum: aggressor_side
        doc: 'AggressorSide. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_32_encoding.block_length_uint_16 - 25
        doc: 'Bytes the stated block holds beyond the 25 this version reads'
  market_data_incremental_book_ticker_message:
    seq:
      - id: last_book_update_id
        type: s8
        doc: 'LastBookUpdateID'
      - id: price_exponent
        type: s1
        doc: 'PriceExponent'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: block_extension
        size: _parent.message_header.block_length - 10
        doc: 'Bytes the stated block holds beyond the 10 this version reads'
      - id: market_data_incremental_book_ticker_message_m_d_entries_bids_groups
        type: market_data_incremental_book_ticker_message_m_d_entries_bids_groups
        doc: 'MDEntriesBids Block'
      - id: market_data_incremental_book_ticker_message_m_d_entries_asks_groups
        type: market_data_incremental_book_ticker_message_m_d_entries_asks_groups
        doc: 'MDEntriesAsks Block'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  market_data_incremental_book_ticker_message_m_d_entries_bids_groups:
    seq:
      - id: small_group_size_8_encoding
        type: small_group_size_8_encoding
        doc: 'smallGroupSize8Encoding'
      - id: market_data_incremental_book_ticker_message_m_d_entries_bids_group
        type: market_data_incremental_book_ticker_message_m_d_entries_bids_group
        repeat: expr
        repeat-expr: small_group_size_8_encoding.num_in_group_uint_8
        doc: 'MDEntriesBids'
  market_data_incremental_book_ticker_message_m_d_entries_bids_group:
    seq:
      - id: md_entry_px
        type: s8
        doc: 'MDEntryPx'
      - id: md_entry_size_optional
        type: s8_nullable
        doc: 'MDEntrySize. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.small_group_size_8_encoding.block_length_uint_8 - 16
        doc: 'Bytes the stated block holds beyond the 16 this version reads'
  market_data_incremental_book_ticker_message_m_d_entries_asks_groups:
    seq:
      - id: small_group_size_8_encoding
        type: small_group_size_8_encoding
        doc: 'smallGroupSize8Encoding'
      - id: market_data_incremental_book_ticker_message_m_d_entries_asks_group
        type: market_data_incremental_book_ticker_message_m_d_entries_asks_group
        repeat: expr
        repeat-expr: small_group_size_8_encoding.num_in_group_uint_8
        doc: 'MDEntriesAsks'
  market_data_incremental_book_ticker_message_m_d_entries_asks_group:
    seq:
      - id: md_entry_px
        type: s8
        doc: 'MDEntryPx'
      - id: md_entry_size_optional
        type: s8_nullable
        doc: 'MDEntrySize. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.small_group_size_8_encoding.block_length_uint_8 - 16
        doc: 'Bytes the stated block holds beyond the 16 this version reads'
  market_data_incremental_depth_message:
    seq:
      - id: first_book_update_id
        type: s8
        doc: 'FirstBookUpdateID'
      - id: last_book_update_id
        type: s8
        doc: 'LastBookUpdateID'
      - id: price_exponent
        type: s1
        doc: 'PriceExponent'
      - id: qty_exponent
        type: s1
        doc: 'QtyExponent'
      - id: block_extension
        size: _parent.message_header.block_length - 18
        doc: 'Bytes the stated block holds beyond the 18 this version reads'
      - id: market_data_incremental_depth_message_m_d_entries_bids_groups
        type: market_data_incremental_depth_message_m_d_entries_bids_groups
        doc: 'MDEntriesBids Block'
      - id: market_data_incremental_depth_message_m_d_entries_asks_groups
        type: market_data_incremental_depth_message_m_d_entries_asks_groups
        doc: 'MDEntriesAsks Block'
      - id: symbol
        type: symbol
        doc: 'Symbol data struct'
  market_data_incremental_depth_message_m_d_entries_bids_groups:
    seq:
      - id: small_group_size_16_encoding
        type: small_group_size_16_encoding
        doc: 'smallGroupSize16Encoding'
      - id: market_data_incremental_depth_message_m_d_entries_bids_group
        type: market_data_incremental_depth_message_m_d_entries_bids_group
        repeat: expr
        repeat-expr: small_group_size_16_encoding.num_in_group_uint_16
        doc: 'MDEntriesBids'
  market_data_incremental_depth_message_m_d_entries_bids_group:
    seq:
      - id: md_entry_px
        type: s8
        doc: 'MDEntryPx'
      - id: md_entry_size_optional
        type: s8_nullable
        doc: 'MDEntrySize. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.small_group_size_16_encoding.block_length_uint_8 - 16
        doc: 'Bytes the stated block holds beyond the 16 this version reads'
  market_data_incremental_depth_message_m_d_entries_asks_groups:
    seq:
      - id: small_group_size_16_encoding
        type: small_group_size_16_encoding
        doc: 'smallGroupSize16Encoding'
      - id: market_data_incremental_depth_message_m_d_entries_asks_group
        type: market_data_incremental_depth_message_m_d_entries_asks_group
        repeat: expr
        repeat-expr: small_group_size_16_encoding.num_in_group_uint_16
        doc: 'MDEntriesAsks'
  market_data_incremental_depth_message_m_d_entries_asks_group:
    seq:
      - id: md_entry_px
        type: s8
        doc: 'MDEntryPx'
      - id: md_entry_size_optional
        type: s8_nullable
        doc: 'MDEntrySize. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.small_group_size_16_encoding.block_length_uint_8 - 16
        doc: 'Bytes the stated block holds beyond the 16 this version reads'
  news_message:
    seq:
      - id: headline
        type: headline
        doc: 'Headline data struct'
  headline:
    seq:
      - id: len_headline_data
        type: u2
      - id: headline_data
        type: str
        size: len_headline_data
        encoding: ASCII
        if: len_headline_data > 0
  microsecond_timestamp:
    seq:
      - id: time
        type: s8
    instances:
      hour:
        value: time / 3600000000 % 24
      minute:
        value: time / 60000000 % 60
      second:
        value: time / 1000000 % 60
      millisecond:
        value: time / 1000 % 1000
      microsecond:
        value: time % 1000
  u4_nullable:
    seq:
      - id: value
        type: u4
    instances:
      is_null:
        value: value == 4294967295
  u1_nullable:
    seq:
      - id: value
        type: u1
    instances:
      is_null:
        value: value == 255
  s4_nullable:
    seq:
      - id: value
        type: s4
    instances:
      is_null:
        value: value == -2147483648
  s8_nullable:
    seq:
      - id: value
        type: s8
    instances:
      is_null:
        value: value == -9223372036854775808
  microsecond_timestamp_nullable:
    seq:
      - id: value
        type: microsecond_timestamp
    instances:
      is_null:
        value: value.time == -9223372036854775808
  u8_nullable:
    seq:
      - id: value
        type: u8
    instances:
      is_null:
        value: value == 18446744073709551615
  u2_nullable:
    seq:
      - id: value
        type: u2
    instances:
      is_null:
        value: value == 65535

enums:
  encoding_type:
    60240:
      id: 'sbe_little_endian'
      doc: 'Sbe 1.0 little endian (0xEB50)'
  template_id:
    20001:
      id: 'heartbeat_message'
      doc: 'HeartbeatMessage'
    20002:
      id: 'test_request_message'
      doc: 'TestRequestMessage'
    20003:
      id: 'reject_message'
      doc: 'RejectMessage'
    20004:
      id: 'logout_message'
      doc: 'LogoutMessage'
    198:
      id: 'execution_report_ack_message'
      doc: 'ExecutionReportAckMessage'
    98:
      id: 'execution_report_message'
      doc: 'ExecutionReportMessage'
    96:
      id: 'order_cancel_reject_message'
      doc: 'OrderCancelRejectMessage'
    97:
      id: 'order_cancel_request_and_new_order_single_message'
      doc: 'OrderCancelRequestAndNewOrderSingleMessage'
    20008:
      id: 'logon_message'
      doc: 'LogonMessage'
    20009:
      id: 'logon_ack_message'
      doc: 'LogonAckMessage'
    99:
      id: 'new_order_single_message'
      doc: 'NewOrderSingleMessage'
    100:
      id: 'new_order_list_message'
      doc: 'NewOrderListMessage'
    101:
      id: 'order_cancel_request_message'
      doc: 'OrderCancelRequestMessage'
    102:
      id: 'list_status_message'
      doc: 'ListStatusMessage'
    103:
      id: 'order_mass_cancel_request_message'
      doc: 'OrderMassCancelRequestMessage'
    104:
      id: 'order_mass_cancel_report_message'
      doc: 'OrderMassCancelReportMessage'
    105:
      id: 'order_amend_keep_priority_request_message'
      doc: 'OrderAmendKeepPriorityRequestMessage'
    106:
      id: 'order_amend_reject_message'
      doc: 'OrderAmendRejectMessage'
    120:
      id: 'limit_query_message'
      doc: 'LimitQueryMessage'
    121:
      id: 'limit_response_message'
      doc: 'LimitResponseMessage'
    200:
      id: 'instrument_list_request_message'
      doc: 'InstrumentListRequestMessage'
    201:
      id: 'instrument_list_message'
      doc: 'InstrumentListMessage'
    202:
      id: 'market_data_request_message'
      doc: 'MarketDataRequestMessage'
    203:
      id: 'market_data_request_reject_message'
      doc: 'MarketDataRequestRejectMessage'
    204:
      id: 'market_data_snapshot_message'
      doc: 'MarketDataSnapshotMessage'
    205:
      id: 'market_data_incremental_trade_message'
      doc: 'MarketDataIncrementalTradeMessage'
    206:
      id: 'market_data_incremental_book_ticker_message'
      doc: 'MarketDataIncrementalBookTickerMessage'
    207:
      id: 'market_data_incremental_depth_message'
      doc: 'MarketDataIncrementalDepthMessage'
    20100:
      id: 'news_message'
      doc: 'NewsMessage'
  session_reject_reason:
    0:
      id: 'invalid_tag_number'
      doc: 'InvalidTagNumber'
    1:
      id: 'required_tag_missing'
      doc: 'RequiredTagMissing'
    2:
      id: 'tag_not_defined_for_this_message_type'
      doc: 'TagNotDefinedForThisMessageType'
    3:
      id: 'undefined_tag'
      doc: 'UndefinedTag'
    5:
      id: 'value_is_incorrect'
      doc: 'ValueIsIncorrect'
    6:
      id: 'incorrect_data_format_for_value'
      doc: 'IncorrectDataFormatForValue'
    8:
      id: 'signature_problem'
      doc: 'SignatureProblem'
    10:
      id: 'sending_time_accuracy_problem'
      doc: 'SendingTimeAccuracyProblem'
    13:
      id: 'tag_appears_more_than_once'
      doc: 'TagAppearsMoreThanOnce'
    14:
      id: 'tag_specified_out_of_required_order'
      doc: 'TagSpecifiedOutOfRequiredOrder'
    15:
      id: 'repeating_group_fields_out_of_order'
      doc: 'RepeatingGroupFieldsOutOfOrder'
    16:
      id: 'incorrect_num_in_group_count_for_repeating_group'
      doc: 'IncorrectNumInGroupCountForRepeatingGroup'
    99:
      id: 'other'
      doc: 'Other'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  exec_type:
    0x30:
      id: 'new_field'
      doc: 'New'
    0x34:
      id: 'canceled'
      doc: 'Canceled'
    0x35:
      id: 'replaced'
      doc: 'Replaced'
    0x38:
      id: 'rejected'
      doc: 'Rejected'
    0x46:
      id: 'trade'
      doc: 'Trade'
    0x43:
      id: 'expired'
      doc: 'Expired'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  ord_status:
    0x30:
      id: 'new_field'
      doc: 'New'
    0x31:
      id: 'partially_filled'
      doc: 'PartiallyFilled'
    0x32:
      id: 'filled'
      doc: 'Filled'
    0x34:
      id: 'canceled'
      doc: 'Canceled'
    0x36:
      id: 'pending_cancel'
      doc: 'PendingCancel'
    0x38:
      id: 'rejected'
      doc: 'Rejected'
    0x41:
      id: 'pending_new'
      doc: 'PendingNew'
    0x43:
      id: 'expired'
      doc: 'Expired'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  ord_rej_reason:
    99:
      id: 'other'
      doc: 'Other'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  ord_type:
    0x31:
      id: 'market'
      doc: 'Market'
    0x32:
      id: 'limit'
      doc: 'Limit'
    0x33:
      id: 'stop'
      doc: 'Stop'
    0x34:
      id: 'stop_limit'
      doc: 'StopLimit'
    0x50:
      id: 'pegged'
      doc: 'Pegged'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  side:
    0x31:
      id: 'buy'
      doc: 'Buy'
    0x32:
      id: 'sell'
      doc: 'Sell'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  exec_inst:
    0x36:
      id: 'participate_dont_initiate'
      doc: 'ParticipateDontInitiate'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  trigger_type:
    0x34:
      id: 'price_movement'
      doc: 'PriceMovement'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  trigger_action:
    0x31:
      id: 'activate'
      doc: 'Activate'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  trigger_price_type:
    0x32:
      id: 'last_trade'
      doc: 'LastTrade'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  trigger_price_direction:
    0x55:
      id: 'up'
      doc: 'Up'
    0x44:
      id: 'down'
      doc: 'Down'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  peg_price_type:
    0x34:
      id: 'market_peg'
      doc: 'MarketPeg'
    0x35:
      id: 'primary_peg'
      doc: 'PrimaryPeg'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  peg_move_type:
    1:
      id: 'fixed_field'
      doc: 'Fixed'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  peg_offset_type:
    0x33:
      id: 'price_tier'
      doc: 'PriceTier'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  time_in_force:
    0x31:
      id: 'good_till_cancel'
      doc: 'GoodTillCancel'
    0x33:
      id: 'immediate_or_cancel'
      doc: 'ImmediateOrCancel'
    0x34:
      id: 'fill_or_kill'
      doc: 'FillOrKill'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  order_capacity:
    0x41:
      id: 'agency'
      doc: 'Agency'
    0x50:
      id: 'principal'
      doc: 'Principal'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  self_trade_prevention_mode:
    0x31:
      id: 'none'
      doc: 'None'
    0x32:
      id: 'expire_taker'
      doc: 'ExpireTaker'
    0x33:
      id: 'expire_maker'
      doc: 'ExpireMaker'
    0x34:
      id: 'expire_both'
      doc: 'ExpireBoth'
    0x35:
      id: 'decrement'
      doc: 'Decrement'
    0x36:
      id: 'transfer'
      doc: 'Transfer'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  aggressor_indicator:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  match_type:
    0x31:
      id: 'one_party_trade_report'
      doc: 'OnePartyTradeReport'
    0x34:
      id: 'auto_match'
      doc: 'AutoMatch'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  working_floor:
    1:
      id: 'exchange'
      doc: 'Exchange'
    2:
      id: 'broker'
      doc: 'Broker'
    3:
      id: 'sor'
      doc: 'Sor'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  working_indicator:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  sor:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  expiry_reason:
    1:
      id: 'rejected'
      doc: 'Rejected'
    2:
      id: 'exchange_canceled'
      doc: 'ExchangeCanceled'
    3:
      id: 'oco_trigger'
      doc: 'OcoTrigger'
    4:
      id: 'oto_phase_one_expired'
      doc: 'OtoPhaseOneExpired'
    5:
      id: 'unfilled_ioc_quantity_expired'
      doc: 'UnfilledIocQuantityExpired'
    6:
      id: 'unfilled_fok_order_expired'
      doc: 'UnfilledFokOrderExpired'
    7:
      id: 'insufficient_liquidity'
      doc: 'InsufficientLiquidity'
    8:
      id: 'execution_rule_price_range_exceeded'
      doc: 'ExecutionRulePriceRangeExceeded'
    9:
      id: 'exhausted'
      doc: 'Exhausted'
    10:
      id: 'insufficient_quote_notional_limit'
      doc: 'InsufficientQuoteNotionalLimit'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  effective_self_trade_prevention_mode:
    0x31:
      id: 'none'
      doc: 'None'
    0x32:
      id: 'expire_taker'
      doc: 'ExpireTaker'
    0x33:
      id: 'expire_maker'
      doc: 'ExpireMaker'
    0x34:
      id: 'expire_both'
      doc: 'ExpireBoth'
    0x35:
      id: 'decrement'
      doc: 'Decrement'
    0x36:
      id: 'transfer'
      doc: 'Transfer'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  misc_fee_type:
    4:
      id: 'exchange_fees'
      doc: 'ExchangeFees'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  cancel_restrictions:
    1:
      id: 'only_new'
      doc: 'OnlyNew'
    2:
      id: 'only_partially_filled'
      doc: 'OnlyPartiallyFilled'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  cxl_rej_response_to:
    0x31:
      id: 'order_cancel_request'
      doc: 'OrderCancelRequest'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  order_cancel_request_and_new_order_single_mode:
    1:
      id: 'stop_on_failure'
      doc: 'StopOnFailure'
    2:
      id: 'allow_failure'
      doc: 'AllowFailure'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  order_rate_limit_exceeded_mode:
    1:
      id: 'do_nothing'
      doc: 'DoNothing'
    2:
      id: 'cancel_only'
      doc: 'CancelOnly'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  reset_seq_num_flag:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  message_handling:
    1:
      id: 'unordered'
      doc: 'Unordered'
    2:
      id: 'sequential'
      doc: 'Sequential'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  response_mode:
    1:
      id: 'everything'
      doc: 'Everything'
    2:
      id: 'only_acks'
      doc: 'OnlyAcks'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  execution_report_type:
    1:
      id: 'full'
      doc: 'Full'
    2:
      id: 'mini'
      doc: 'Mini'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  drop_copy_flag:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  sbe_schema_id_version_deprecated:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  contingency_type:
    1:
      id: 'one_cancels_the_other'
      doc: 'OneCancelsTheOther'
    2:
      id: 'one_triggers_the_other'
      doc: 'OneTriggersTheOther'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  opo:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  list_trigger_type:
    0x31:
      id: 'activated'
      doc: 'Activated'
    0x32:
      id: 'partially_filled'
      doc: 'PartiallyFilled'
    0x33:
      id: 'filled'
      doc: 'Filled'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  list_trigger_action:
    0x31:
      id: 'release'
      doc: 'Release'
    0x32:
      id: 'cancel'
      doc: 'Cancel'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  contingency_type_optional:
    1:
      id: 'one_cancels_the_other'
      doc: 'OneCancelsTheOther'
    2:
      id: 'one_triggers_the_other'
      doc: 'OneTriggersTheOther'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  list_status_type:
    2:
      id: 'response'
      doc: 'Response'
    4:
      id: 'exec_started'
      doc: 'ExecStarted'
    5:
      id: 'all_done'
      doc: 'AllDone'
    100:
      id: 'updated'
      doc: 'Updated'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  list_order_status:
    3:
      id: 'executing'
      doc: 'Executing'
    6:
      id: 'all_done'
      doc: 'AllDone'
    7:
      id: 'reject'
      doc: 'Reject'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  list_reject_reason:
    99:
      id: 'other'
      doc: 'Other'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  mass_cancel_request_type:
    0x31:
      id: 'cancel_symbol_orders'
      doc: 'CancelSymbolOrders'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  mass_cancel_response:
    0x30:
      id: 'cancel_request_rejected'
      doc: 'CancelRequestRejected'
    0x31:
      id: 'cancel_symbol_orders'
      doc: 'CancelSymbolOrders'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  mass_cancel_reject_reason:
    99:
      id: 'other'
      doc: 'Other'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  limit_type:
    0x31:
      id: 'order_limit'
      doc: 'OrderLimit'
    0x32:
      id: 'message_limit'
      doc: 'MessageLimit'
    0x33:
      id: 'subscription_limit'
      doc: 'SubscriptionLimit'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  limit_reset_interval_resolution:
    0x73:
      id: 'second'
      doc: 'Second'
    0x6d:
      id: 'minute'
      doc: 'Minute'
    0x68:
      id: 'hour'
      doc: 'Hour'
    0x64:
      id: 'day'
      doc: 'Day'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  instrument_list_request_type:
    0:
      id: 'single_instrument'
      doc: 'SingleInstrument'
    4:
      id: 'all_instruments'
      doc: 'AllInstruments'
    254:
      id: 'non_representable'
      doc: 'NonRepresentable'
  subscription_request_type:
    0x31:
      id: 'subscribe'
      doc: 'Subscribe'
    0x32:
      id: 'unsubscribe'
      doc: 'Unsubscribe'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  aggregated_book:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  md_entry_type:
    0x30:
      id: 'bid'
      doc: 'Bid'
    0x31:
      id: 'offer'
      doc: 'Offer'
    0x32:
      id: 'trade'
      doc: 'Trade'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  md_req_rej_reason:
    0x31:
      id: 'duplicate_md_req_id'
      doc: 'DuplicateMdReqID'
    0x32:
      id: 'too_many_subscriptions'
      doc: 'TooManySubscriptions'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'
  aggressor_side:
    0x31:
      id: 'buy'
      doc: 'Buy'
    0x32:
      id: 'sell'
      doc: 'Sell'
    0x7e:
      id: 'non_representable'
      doc: 'NonRepresentable'

