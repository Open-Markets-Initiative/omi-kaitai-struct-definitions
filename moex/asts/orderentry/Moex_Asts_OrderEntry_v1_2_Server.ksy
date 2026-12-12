# ---------------------------------------------------------------------
# Kaitai struct definition for: Moex Asts OrderEntry Twime v1.2
#
# Protocol:
#   Organization: Moscow Exchange
#   Protocol: TWIME ASTS Order Entry
#   Encoding: TWIME
#   Version: 1.2
#   Date: 01/22/2024
#   Specification: asts_twime_eng_v1.2.pdf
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
  id: moex_asts_orderentry_twime_v1_2_server
  title: Moex Asts OrderEntry Twime v1.2
  license: MIT-0
  endian: le

doc: 'Moscow Exchange ASTS TWIME ASTS Order Entry Twime v1.2'
doc-ref: https://ftp.moex.com/pub/TWIME/ASTS/

seq:
  - id: server_message
    type: server_message_struct
    repeat: eos
    doc: 'One Sbe message sent by the gateway: the unit the Tcp stream repeats'

types:
  server_message_struct:
    seq:
      - id: sbe_header
        type: sbe_header
        doc: 'Message body length, message id, message scheme id and message scheme version'
      - id: server_payload
        size: sbe_header.block_length + 8 - 8
        type:
          switch-on: sbe_header.template_id
          cases:
            'template_id::sequence_message': sequence_message
            'template_id::retransmission_message': retransmission_message
            'template_id::terminate_message': terminate_message
            'template_id::session_reject_message': session_reject_message
            'template_id::establishment_ack_message': establishment_ack_message
            'template_id::establishment_reject_message': establishment_reject_message
            'template_id::change_password_ack_message': change_password_ack_message
            'template_id::change_password_reject_message': change_password_reject_message
            'template_id::business_message_reject_message': business_message_reject_message
            'template_id::execution_report_message': execution_report_message
            'template_id::order_mass_cancel_report_message': order_mass_cancel_report_message
  sbe_header:
    seq:
      - id: block_length
        type: u2
        doc: 'Message body length'
      - id: template_id
        type: u2
        enum: template_id
        doc: 'Message ID'
      - id: schema_id
        type: u2
        doc: 'Message scheme ID'
      - id: version
        type: u2
        doc: 'Message scheme version'
  sequence_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: next_seq_no_optional
        type: u8_nullable
        doc: 'NextSeqNo. Nullable, No Value = 18446744073709551615'
      - id: block_extension
        size: _parent.sbe_header.block_length - 16
        doc: 'Bytes the stated block holds beyond the 16 this version reads'
  retransmission_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: request_timestamp
        type: nanosecond_timestamp_nullable
        doc: 'RequestTimestamp. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: next_seq_no
        type: u8
        doc: 'NextSeqNo'
      - id: count
        type: u4
        doc: 'Count'
      - id: block_extension
        size: _parent.sbe_header.block_length - 28
        doc: 'Bytes the stated block holds beyond the 28 this version reads'
  terminate_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: termination_code
        type: u1
        enum: termination_code
        doc: 'TerminationCode'
      - id: block_extension
        size: _parent.sbe_header.block_length - 9
        doc: 'Bytes the stated block holds beyond the 9 this version reads'
  session_reject_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: cl_ord_id
        type: u8
        doc: 'ClOrdID'
      - id: ref_tag_id
        type: u4
        doc: 'RefTagID'
      - id: session_reject_reason
        type: u1
        enum: session_reject_reason
        doc: 'SessionRejectReason'
      - id: block_extension
        size: _parent.sbe_header.block_length - 21
        doc: 'Bytes the stated block holds beyond the 21 this version reads'
  establishment_ack_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: time_stamp
        type: nanosecond_timestamp_nullable
        doc: 'TimeStamp. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: request_time
        type: nanosecond_timestamp_nullable
        doc: 'RequestTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: next_seq_no
        type: u8
        doc: 'NextSeqNo'
      - id: keep_alive_interval
        type: u2
        doc: 'KeepAliveInterval'
      - id: block_extension
        size: _parent.sbe_header.block_length - 34
        doc: 'Bytes the stated block holds beyond the 34 this version reads'
  establishment_reject_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: time_stamp
        type: nanosecond_timestamp_nullable
        doc: 'TimeStamp. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: request_time
        type: nanosecond_timestamp_nullable
        doc: 'RequestTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: establishment_reject_code
        type: u2
        doc: 'EstablishmentRejectCode'
      - id: block_extension
        size: _parent.sbe_header.block_length - 26
        doc: 'Bytes the stated block holds beyond the 26 this version reads'
  change_password_ack_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: time_stamp
        type: nanosecond_timestamp_nullable
        doc: 'TimeStamp. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: request_time
        type: nanosecond_timestamp_nullable
        doc: 'RequestTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: password
        type: str_8_nullable
        doc: 'Password'
      - id: block_extension
        size: _parent.sbe_header.block_length - 32
        doc: 'Bytes the stated block holds beyond the 32 this version reads'
  change_password_reject_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: time_stamp
        type: nanosecond_timestamp_nullable
        doc: 'TimeStamp. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: request_time
        type: nanosecond_timestamp_nullable
        doc: 'RequestTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: rej_reason
        type: u2
        doc: 'RejReason'
      - id: block_extension
        size: _parent.sbe_header.block_length - 26
        doc: 'Bytes the stated block holds beyond the 26 this version reads'
  business_message_reject_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: time_stamp
        type: nanosecond_timestamp_nullable
        doc: 'TimeStamp. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: request_time
        type: nanosecond_timestamp_nullable
        doc: 'RequestTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: cl_ord_id
        type: u8
        doc: 'ClOrdID'
      - id: msg_seq_num
        type: u4
        doc: 'MsgSeqNum'
      - id: ord_rej_reason
        type: u2
        doc: 'OrdRejReason'
      - id: block_extension
        size: _parent.sbe_header.block_length - 38
        doc: 'Bytes the stated block holds beyond the 38 this version reads'
  execution_report_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: time_stamp
        type: nanosecond_timestamp_nullable
        doc: 'TimeStamp. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: request_time
        type: nanosecond_timestamp_nullable
        doc: 'RequestTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: cl_ord_id
        type: u8
        doc: 'ClOrdID'
      - id: effective_time
        type: nanosecond_timestamp_nullable
        doc: 'EffectiveTime. Nanoseconds since Midnight epoch. Nullable, No Value = 18446744073709551615'
      - id: order_id
        type: u8_nullable
        doc: 'OrderID. Nullable, No Value = 18446744073709551615'
      - id: orig_order_id
        type: u8_nullable
        doc: 'OrigOrderID. Nullable, No Value = 18446744073709551615'
      - id: md_entry_id
        type: u8_nullable
        doc: 'MDEntryID. Nullable, No Value = 18446744073709551615'
      - id: orig_cl_ord_id
        type: u8_nullable
        doc: 'OrigClOrdID. Nullable, No Value = 18446744073709551615'
      - id: trd_match_id
        type: u8_nullable
        doc: 'TrdMatchID. Nullable, No Value = 18446744073709551615'
      - id: price
        type: decimal_s8_9_nullable
        doc: 'Price. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: order_qty
        type: u8_nullable
        doc: 'OrderQty. Nullable, No Value = 18446744073709551615'
      - id: max_floor
        type: u8_nullable
        doc: 'MaxFloor. Nullable, No Value = 18446744073709551615'
      - id: cash_order_qty
        type: decimal_s8_2_nullable
        doc: 'CashOrderQty. Implied decimal with scale 1e-2. Nullable, No Value = 9223372036854775807'
      - id: last_px
        type: decimal_s8_9_nullable
        doc: 'LastPx. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: last_qty
        type: u8_nullable
        doc: 'LastQty. Nullable, No Value = 18446744073709551615'
      - id: leaves_qty
        type: u8_nullable
        doc: 'LeavesQty. Nullable, No Value = 18446744073709551615'
      - id: cxl_qty
        type: u8_nullable
        doc: 'CxlQty. Nullable, No Value = 18446744073709551615'
      - id: pre_matched_cum_qty
        type: u8_nullable
        doc: 'PreMatchedCumQty. Nullable, No Value = 18446744073709551615'
      - id: msg_seq_num
        type: u4
        doc: 'MsgSeqNum'
      - id: ord_cancel_reason
        type: u1_nullable
        doc: 'OrdCancelReason. Nullable, No Value = 255'
      - id: exec_type
        type: u1
        enum: exec_type
        doc: 'ExecType'
      - id: ord_status
        type: s1
        enum: ord_status
        doc: 'OrdStatus'
      - id: stipulation_value
        type: s1_nullable
        doc: 'StipulationValue. Nullable, No Value = -128'
      - id: side
        type: s1
        enum: side
        doc: 'Side'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'OrdType'
      - id: max_price_levels
        type: s1
        enum: max_price_levels
        doc: 'MaxPriceLevels'
      - id: time_in_force
        type: s1
        enum: time_in_force
        doc: 'TimeInForce'
      - id: order_restriction
        type: s1_nullable
        doc: 'OrderRestriction. Nullable, No Value = -128'
      - id: trade_thru_time
        type: u1
        enum: trade_thru_time
        doc: 'TradeThruTime. Nullable, No Value = 0'
      - id: liquidity_type
        type: u1
        enum: liquidity_type
        doc: 'LiquidityType. Nullable, No Value = 0'
      - id: last_liquidity_ind
        type: s1_nullable
        doc: 'LastLiquidityInd. Nullable, No Value = -128'
      - id: account
        type: str_12_nullable
        doc: 'Account'
      - id: secondary_cl_ord_id
        type: str_12_nullable
        doc: 'SecondaryClOrdID'
      - id: client_code
        type: str_12_nullable
        doc: 'ClientCode'
      - id: board
        type: str_4_nullable
        doc: 'Board'
      - id: symbol
        type: str_12_nullable
        doc: 'Symbol'
      - id: broker_ref
        type: str_20_nullable
        doc: 'BrokerRef'
      - id: compliance_id
        type: u1
        enum: compliance_id
        doc: 'ComplianceID. Nullable, No Value ='
      - id: block_extension
        size: _parent.sbe_header.block_length - 241
        doc: 'Bytes the stated block holds beyond the 241 this version reads'
  order_mass_cancel_report_message:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: time_stamp
        type: nanosecond_timestamp_nullable
        doc: 'TimeStamp. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: request_time
        type: nanosecond_timestamp_nullable
        doc: 'RequestTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: cl_ord_id
        type: u8
        doc: 'ClOrdID'
      - id: total_affected_orders
        type: u8
        doc: 'TotalAffectedOrders'
      - id: msg_seq_num
        type: u4
        doc: 'MsgSeqNum'
      - id: block_extension
        size: _parent.sbe_header.block_length - 44
        doc: 'Bytes the stated block holds beyond the 44 this version reads'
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
  nanosecond_timestamp_nullable:
    seq:
      - id: value
        type: nanosecond_timestamp
    instances:
      is_null:
        value: value.time == -1
  u8_nullable:
    seq:
      - id: value
        type: u8
    instances:
      is_null:
        value: value == 18446744073709551615
  str_8_nullable:
    seq:
      - id: value
        size: 8
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  decimal_s8_9:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 1000000000.0
  decimal_s8_9_nullable:
    seq:
      - id: value
        type: decimal_s8_9
    instances:
      is_null:
        value: value.mantissa == 9223372036854775807
  decimal_s8_2:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 100.0
  decimal_s8_2_nullable:
    seq:
      - id: value
        type: decimal_s8_2
    instances:
      is_null:
        value: value.mantissa == 9223372036854775807
  u1_nullable:
    seq:
      - id: value
        type: u1
    instances:
      is_null:
        value: value == 255
  s1_nullable:
    seq:
      - id: value
        type: s1
    instances:
      is_null:
        value: value == -128
  str_12_nullable:
    seq:
      - id: value
        size: 12
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_4_nullable:
    seq:
      - id: value
        size: 4
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_20_nullable:
    seq:
      - id: value
        size: 20
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32

enums:
  template_id:
    1:
      id: 'sequence_message'
      doc: 'SequenceMessage'
    2:
      id: 'retransmit_request_message'
      doc: 'RetransmitRequestMessage'
    3:
      id: 'retransmission_message'
      doc: 'RetransmissionMessage'
    4:
      id: 'terminate_message'
      doc: 'TerminateMessage'
    5:
      id: 'session_reject_message'
      doc: 'SessionRejectMessage'
    6:
      id: 'establish_message'
      doc: 'EstablishMessage'
    7:
      id: 'establishment_ack_message'
      doc: 'EstablishmentAckMessage'
    8:
      id: 'establishment_reject_message'
      doc: 'EstablishmentRejectMessage'
    9:
      id: 'change_password_message'
      doc: 'ChangePasswordMessage'
    10:
      id: 'change_password_ack_message'
      doc: 'ChangePasswordAckMessage'
    11:
      id: 'change_password_reject_message'
      doc: 'ChangePasswordRejectMessage'
    12:
      id: 'business_message_reject_message'
      doc: 'BusinessMessageRejectMessage'
    13:
      id: 'new_order_single_message'
      doc: 'NewOrderSingleMessage'
    14:
      id: 'order_cancel_request_message'
      doc: 'OrderCancelRequestMessage'
    15:
      id: 'order_mass_cancel_request_message'
      doc: 'OrderMassCancelRequestMessage'
    16:
      id: 'order_replace_request_message'
      doc: 'OrderReplaceRequestMessage'
    17:
      id: 'execution_report_message'
      doc: 'ExecutionReportMessage'
    18:
      id: 'order_mass_cancel_report_message'
      doc: 'OrderMassCancelReportMessage'
  termination_code:
    0:
      id: 'finished'
      doc: 'Finished'
    1:
      id: 'unspecified_error'
      doc: 'UnspecifiedError'
    2:
      id: 're_request_out_of_bounds'
      doc: 'ReRequestOutOfBounds'
    3:
      id: 're_request_in_progress'
      doc: 'ReRequestInProgress'
    4:
      id: 'too_fast_client'
      doc: 'TooFastClient'
    5:
      id: 'too_slow_client'
      doc: 'TooSlowClient'
    6:
      id: 'missed_heartbeat'
      doc: 'MissedHeartbeat'
    7:
      id: 'invalid_message'
      doc: 'InvalidMessage'
    8:
      id: 'tcp_failure'
      doc: 'TCPFailure'
    9:
      id: 'invalid_sequence_number'
      doc: 'InvalidSequenceNumber'
    10:
      id: 'server_shutdown'
      doc: 'ServerShutdown'
    11:
      id: 'must_change_password'
      doc: 'MustChangePassword'
    12:
      id: 'need_relogin'
      doc: 'NeedRelogin'
  side:
    1:
      id: 'buy'
      doc: 'Buy'
    2:
      id: 'sell'
      doc: 'Sell'
  ord_type:
    0x31:
      id: 'market'
      doc: 'Market'
    0x32:
      id: 'limit'
      doc: 'Limit'
    0x42:
      id: 'closing_period'
      doc: 'Order of the closing period'
  max_price_levels:
    0:
      id: 'split'
      doc: 'Price split allowed'
    1:
      id: 'one'
      doc: 'One price only'
  time_in_force_optional:
    0:
      id: 'day'
      doc: 'Put in the queue'
    4:
      id: 'fo_k'
      doc: 'Fill or kill'
    3:
      id: 'io_c'
      doc: 'Withdraw the balance'
    8:
      id: 'po'
      doc: 'Passive Only'
  order_restriction_optional:
    5:
      id: 'market_maker'
      doc: 'MarketMaker'
  trade_thru_time:
    0x43:
      id: 'closing_auction'
      doc: 'Order to the closing auction'
    0x54:
      id: 'activation_time'
      doc: 'Order with activation time'
  liquidity_type:
    0x45:
      id: 'quote'
      doc: 'Quoter'
    0x49:
      id: 'internal_field'
      doc: 'Internal liquidity'
  compliance_id:
    0x41:
      id: 'auto_following_algorithm'
      doc: 'because of auto-following algorithm'
    0x52:
      id: 'algorithmic_code'
      doc: 'by algorithmic code'
    0x53:
      id: 'stop_loss_take_profit'
      doc: 'Stop Loss/Take Profit'
    0x44:
      id: 'position_closing_margin_call'
      doc: 'Position closing due to not executed Margin Call'
    0x4d:
      id: 'manual_entry'
      doc: 'manual entry'
  side_optional:
    1:
      id: 'buy'
      doc: 'Buy'
    2:
      id: 'sell'
      doc: 'Sell'
  session_reject_reason:
    1:
      id: 'user_name_invalid'
      doc: 'UserNameInvalid'
    5:
      id: 'value_is_incorrect'
      doc: 'ValueIsIncorrect'
    100:
      id: 'system_is_unavailable'
      doc: 'SystemIsUnavailable'
    101:
      id: 'cl_ord_id_is_not_unique'
      doc: 'ClOrdIdIsNotUnique'
    99:
      id: 'other'
      doc: 'Other'
  ord_cancel_reason:
    0:
      id: 'by_trading_rules'
      doc: 'By trading rules'
    1:
      id: 'price_move_limit_breached'
      doc: 'Price move limit breached'
    2:
      id: 'iceberg_order'
      doc: 'Iceberg order'
    3:
      id: 'market_order'
      doc: 'Market order'
    4:
      id: 'market_order_with_price'
      doc: 'Market order with price'
    5:
      id: 'canceled_by_operator'
      doc: 'Canceled by operator'
    6:
      id: 'closing_auction_price_conditions'
      doc: 'Closing auction price conditions'
    7:
      id: 'canceled_due_to_depo_account_suspention'
      doc: 'Canceled due to depo account suspention'
    8:
      id: 'cancellation_of_unconfirmed_negotiated_orders'
      doc: 'Cancellation of unconfirmed negotiated orders'
    9:
      id: 'cancellation_of_unconfirmed_transfers'
      doc: 'Cancellation of unconfirmed transfers'
    10:
      id: 'cancellation_of_orders_from_external_systems'
      doc: 'Cancellation of orders from external systems'
    11:
      id: 'cancellation_of_orders_awaiting_activation_event'
      doc: 'Cancellation of orders awaiting activation event'
    12:
      id: 'cancellation_of_orders_awaiting_activation_time'
      doc: 'Cancellation of orders awaiting activation time'
    13:
      id: 'canceled_during_the_market_suspension_sequence'
      doc: 'Canceled during the market suspension sequence'
    14:
      id: 'canceled_during_the_board_suspension_sequence'
      doc: 'Canceled during the board suspension sequence'
    15:
      id: 'canceled_during_the_board_trading_mode_change'
      doc: 'Canceled during the board trading mode change'
    16:
      id: 'canceled_during_the_security_suspension_sequence'
      doc: 'Canceled during the security suspension sequence'
    17:
      id: 'canceled_during_the_security_trading_mode_change'
      doc: 'Canceled during the security trading mode change'
    18:
      id: 'canceled_during_the_default_management'
      doc: 'Canceled during the default management'
    19:
      id: 'canceled_to_start_early_settlement'
      doc: 'Canceled to start early settlement'
    20:
      id: 'trading_closed_for_bankacc'
      doc: 'Trading closed for bankacc'
    21:
      id: 'canceled_on_single_limit_check'
      doc: 'Canceled on single limit check'
    22:
      id: 'cancel_orders_time_event'
      doc: 'Cancel orders time event'
    23:
      id: 'cross_trade_check'
      doc: 'Cross trade check'
    24:
      id: 'market_maker_trade_check'
      doc: 'Market maker trade check'
    25:
      id: 'not_enough_collateral_on_activation'
      doc: 'Not enough collateral (on activation)'
    26:
      id: 'canceled_during_the_firm_suspension_sequence'
      doc: 'Canceled during the firm suspension sequence'
    27:
      id: 'canceled_during_the_user_suspension_sequence'
      doc: 'Canceled during the user suspension sequence'
    28:
      id: 'canceled_during_the_trading_account_suspension_sequence'
      doc: 'Canceled during the trading account suspension sequence'
    29:
      id: 'canceled_during_the_instrument_group_suspension_sequence'
      doc: 'Canceled during the instrument group suspension sequence'
    30:
      id: 'value_of_the_market_order_is_less_then_one_lot'
      doc: 'Value of the market order is less then one lot'
    31:
      id: 'canceled_during_the_users_trading_suspension_sequence'
      doc: 'Canceled during the user''s trading suspension sequence'
    32:
      id: 'canceled_due_to_the_prohibited_period_order'
      doc: 'Canceled due to the prohibited period order'
    33:
      id: 'canceled_during_the_client_code_suspension_sequence'
      doc: 'Canceled during the client code suspension sequence'
    34:
      id: 'cancellation_of_a_passive_order_during_cross_trade_check'
      doc: 'Cancellation of a passive order during cross trade check'
    35:
      id: 'market_order_depth_limit_breached'
      doc: 'Market order depth limit breached'
    36:
      id: 'cancellation_of_active_quotes_due_to_the_trading_session_end'
      doc: 'Cancellation of active quotes due to the trading session end'
    37:
      id: 'internal_liquidity_order_is_rejected_before_trade_conclusion_with_external_quote'
      doc: 'Internal liquidity order is rejected before trade conclusion with external quote'
    38:
      id: 'quote_is_rejected_before_matching_with_active_order'
      doc: 'Quote is rejected before matching with active order'
    39:
      id: 'canceled_due_to_liquidity_provider_confirmation_timeout'
      doc: 'Canceled due to liquidity provider confirmation timeout'
    40:
      id: 'declined_by_liquidity_provider'
      doc: 'Declined by liquidity provider'
    41:
      id: 'canceled_due_to_collateral_deficiency_for_external_quote_of_liquidity_provider'
      doc: 'Canceled due to collateral deficiency for external quote of liquidity provider'
  exec_type:
    0x30:
      id: 'new_field'
      doc: 'New order'
    0x34:
      id: 'cancel'
      doc: 'Order cancel'
    0x35:
      id: 'replace'
      doc: 'Order replace'
    0x36:
      id: 'p_cancel'
      doc: 'Pending Cancel'
    0x46:
      id: 'trade'
      doc: 'Trade'
    0x4c:
      id: 'pm_trade'
      doc: 'PreMatched Trade'
    0x48:
      id: 'pm_trade_c'
      doc: 'PreMatched Trade Cancel'
  ord_status:
    0:
      id: 'new_field'
      doc: 'New'
    1:
      id: 'p_filled'
      doc: 'Partially filled'
    2:
      id: 'filled'
      doc: 'Filled'
    4:
      id: 'canceled'
      doc: 'Canceled'
    6:
      id: 'p_canceled'
      doc: 'Pending Cancel (i.e. result of Order Cancel Request)'
    9:
      id: 'suspended'
      doc: 'Suspended'
  stipulation_value:
    0:
      id: 'regular'
      doc: 'Regular'
    1:
      id: 'iceberg'
      doc: 'Iceberg'
  time_in_force:
    0:
      id: 'day'
      doc: 'Put in the queue'
    4:
      id: 'fo_k'
      doc: 'Fill or kill'
    3:
      id: 'io_c'
      doc: 'Withdraw the balance'
    8:
      id: 'po'
      doc: 'Passive Only'
  order_restriction:
    5:
      id: 'market_maker'
      doc: 'MarketMaker'
  last_liquidity_ind:
    1:
      id: 'add'
      doc: 'Add liguidity'
    2:
      id: 'removed'
      doc: 'Removed liguidity'

