# ---------------------------------------------------------------------
# Kaitai struct definition for: Moex Asts OrderListIncremental Simba v1.13
#
# Protocol:
#   Organization: Moscow Exchange
#   Protocol: SIMBA ASTS Order List Refresh
#   Encoding: SIMBA
#   Version: 1.13
#   Date: 2/28/2023
#   Specification: sbe_asts_marketdata_user_guide_eng_v_1.13.pdf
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
  id: moex_asts_orderlistincremental_simba_v1_13
  title: Moex Asts OrderListIncremental Simba v1.13
  license: MIT-0
  endian: le

doc: 'Moscow Exchange ASTS SIMBA ASTS Order List Refresh Simba v1.13'
doc-ref: http://ftp.moex.com/pub/SIMBA/ASTS/

seq:
  - id: market_data_packet_header
    type: market_data_packet_header_struct
    doc: 'MarketDataDummyMessage'
  - id: incremental_packet_header
    type: incremental_packet_header_struct
    doc: 'MarketDataDummyMessage'
  - id: message
    type: message_struct
    repeat: eos
    doc: 'Moex Asts Simba Market Data Message'

types:
  market_data_packet_header_struct:
    seq:
      - id: msg_seq_num
        type: u4
        doc: 'MsgSeqNum'
      - id: msg_size
        type: u2
        doc: 'MsgSize'
      - id: msg_flags
        type: msg_flags
        doc: 'MsgFlagsSet bit set'
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'SendingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
  msg_flags:
    meta:
      bit-endian: le
    seq:
      - id: last_fragment
        type: b1
        doc: 'LastFragment'
      - id: start_of_snapshot
        type: b1
        doc: 'StartOfSnapshot'
      - id: end_of_snapshot
        type: b1
        doc: 'EndOfSnapshot'
      - id: incremental_packet
        type: b1
        doc: 'IncrementalPacket'
      - id: reserved_5_to_16
        type: b12
        doc: '12 reserved bits'
  incremental_packet_header_struct:
    seq:
      - id: transact_time
        type: nanosecond_timestamp_nullable
        doc: 'TransactTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: exchange_trading_session_id
        type: u4_nullable
        doc: 'ExchangeTradingSessionID. Nullable, No Value = 4294967295'
  message_struct:
    seq:
      - id: sbe_header
        type: sbe_header
        doc: 'Root block length, message template id, message schema id and schema version'
      - id: payload
        type:
          switch-on: sbe_header.template_id
          cases:
            'template_id::best_prices_message': best_prices_message
            'template_id::order_update_message': order_update_message
            'template_id::order_execution_message': order_execution_message
            'template_id::trade_message': trade_message
  sbe_header:
    seq:
      - id: block_length
        type: u2
        doc: 'blockLength'
      - id: template_id
        type: u2
        enum: template_id
        doc: 'Message template identifier'
      - id: schema_id
        type: u2
        doc: 'Message schema identifier'
      - id: version
        type: u2
        doc: 'Message schema version'
  best_prices_message:
    seq:
      - id: best_prices_message_no_m_d_entries_groups
        type: best_prices_message_no_m_d_entries_groups
        doc: 'NoMDEntries Block'
  best_prices_message_no_m_d_entries_groups:
    seq:
      - id: group_size
        type: group_size
        doc: 'groupSize'
      - id: best_prices_message_no_m_d_entries_group
        type: best_prices_message_no_m_d_entries_group
        repeat: expr
        repeat-expr: group_size.num_in_group
        doc: 'NoMDEntries'
  group_size:
    seq:
      - id: block_length
        type: u2
        doc: 'blockLength'
      - id: num_in_group
        type: u1
        doc: 'numInGroup'
  best_prices_message_no_m_d_entries_group:
    seq:
      - id: mkt_bid_px
        type: decimal_s8_9_nullable
        doc: 'Best bid price. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: mkt_offer_px
        type: decimal_s8_9_nullable
        doc: 'Best offer price. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: mkt_bid_size
        type: s8_nullable
        doc: 'Total qty in best bid. Nullable, No Value = 9223372036854775807'
      - id: mkt_offer_size
        type: s8_nullable
        doc: 'Total qty in best offer. Nullable, No Value = 9223372036854775807'
      - id: board
        type: str_4_nullable
        doc: 'Board. Nullable, No Value ='
      - id: symbol
        type: str_12_nullable
        doc: 'Symbol. Nullable, No Value ='
      - id: block_extension
        size: _parent.group_size.block_length - 48
        doc: 'Bytes the stated block holds beyond the 48 this version reads'
  order_update_message:
    seq:
      - id: md_entry_id
        type: s8_nullable
        doc: 'MDEntryID. Nullable, No Value = 9223372036854775807'
      - id: md_entry_px
        type: decimal_s8_9_nullable
        doc: 'MDEntryPx. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: md_entry_size
        type: s8_nullable
        doc: 'MDEntrySize. Nullable, No Value = 9223372036854775807'
      - id: md_flags
        type: md_flags
        doc: 'MDFlagSet bit set'
      - id: rpt_seq_optional
        type: u4_nullable
        doc: 'RptSeq. Nullable, No Value = 4294967295'
      - id: md_update_action
        type: u1
        enum: md_update_action
        doc: 'MDUpdateAction'
      - id: md_entry_type
        type: u1
        enum: md_entry_type
        doc: 'MDEntryType'
      - id: board
        type: str_4_nullable
        doc: 'Board. Nullable, No Value ='
      - id: symbol
        type: str_12_nullable
        doc: 'Symbol. Nullable, No Value ='
      - id: block_extension
        size: _parent.sbe_header.block_length - 50
        doc: 'Bytes the stated block holds beyond the 50 this version reads'
  md_flags:
    meta:
      bit-endian: le
    seq:
      - id: order
        type: b1
        doc: 'Order'
      - id: quote
        type: b1
        doc: 'Quote'
      - id: market_in_auction
        type: b1
        doc: 'MarketInAuction'
      - id: md_last_fragment
        type: b1
        doc: 'LastFragment'
      - id: negotiated
        type: b1
        doc: 'Negotiated'
      - id: confirmed
        type: b1
        doc: 'Confirmed'
      - id: dark_pool
        type: b1
        doc: 'DarkPool'
      - id: auction_result
        type: b1
        doc: 'AuctionResult'
      - id: reserved_9_to_32
        type: b24
        doc: '24 reserved bits'
  order_execution_message:
    seq:
      - id: md_entry_id
        type: s8_nullable
        doc: 'MDEntryID. Nullable, No Value = 9223372036854775807'
      - id: md_entry_px
        type: decimal_s8_9_nullable
        doc: 'MDEntryPx. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: md_entry_size
        type: s8_nullable
        doc: 'MDEntrySize. Nullable, No Value = 9223372036854775807'
      - id: last_px
        type: decimal_s8_9_nullable
        doc: 'LastPx. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: last_qty
        type: s8_nullable
        doc: 'LastQty. Nullable, No Value = 9223372036854775807'
      - id: trade_id
        type: u8_nullable
        doc: 'TradeID. Nullable, No Value = 18446744073709551615'
      - id: md_flags
        type: md_flags
        doc: 'MDFlagSet bit set'
      - id: rpt_seq_optional
        type: u4_nullable
        doc: 'RptSeq. Nullable, No Value = 4294967295'
      - id: md_update_action
        type: u1
        enum: md_update_action
        doc: 'MDUpdateAction'
      - id: md_entry_type
        type: u1
        enum: md_entry_type
        doc: 'MDEntryType'
      - id: board
        type: str_4_nullable
        doc: 'Board. Nullable, No Value ='
      - id: symbol
        type: str_12_nullable
        doc: 'Symbol. Nullable, No Value ='
      - id: block_extension
        size: _parent.sbe_header.block_length - 74
        doc: 'Bytes the stated block holds beyond the 74 this version reads'
  trade_message:
    seq:
      - id: last_px
        type: decimal_s8_9_nullable
        doc: 'LastPx. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: last_qty
        type: s8_nullable
        doc: 'LastQty. Nullable, No Value = 9223372036854775807'
      - id: trade_id
        type: u8_nullable
        doc: 'TradeID. Nullable, No Value = 18446744073709551615'
      - id: md_flags
        type: md_flags
        doc: 'MDFlagSet bit set'
      - id: rpt_seq_optional
        type: u4_nullable
        doc: 'RptSeq. Nullable, No Value = 4294967295'
      - id: md_update_action
        type: u1
        enum: md_update_action
        doc: 'MDUpdateAction'
      - id: board
        type: str_4_nullable
        doc: 'Board. Nullable, No Value ='
      - id: symbol
        type: str_12_nullable
        doc: 'Symbol. Nullable, No Value ='
      - id: block_extension
        size: _parent.sbe_header.block_length - 49
        doc: 'Bytes the stated block holds beyond the 49 this version reads'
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
  u4_nullable:
    seq:
      - id: value
        type: u4
    instances:
      is_null:
        value: value == 4294967295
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
  s8_nullable:
    seq:
      - id: value
        type: s8
    instances:
      is_null:
        value: value == 9223372036854775807
  str_4_nullable:
    seq:
      - id: value
        size: 4
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] ==  
  str_12_nullable:
    seq:
      - id: value
        size: 12
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] ==  
  u8_nullable:
    seq:
      - id: value
        type: u8
    instances:
      is_null:
        value: value == 18446744073709551615

enums:
  last_fragment:
    0:
      id: 'fragment'
      doc: 'Not the last fragment of a fragmented message'
    1:
      id: 'last_fragment'
      doc: 'Last fragment of a fragmented message, or the message is not fragmented'
  incremental_packet:
    0:
      id: 'snapshot_packet'
      doc: 'Flag of the Snapshot packet'
    1:
      id: 'incremental_packet'
      doc: 'Flag of the Incremental packet'
  template_id:
    1:
      id: 'heartbeat_message'
      doc: 'HeartbeatMessage'
    2:
      id: 'sequence_reset_message'
      doc: 'SequenceResetMessage'
    3:
      id: 'best_prices_message'
      doc: 'BestPricesMessage'
    4:
      id: 'empty_book_message'
      doc: 'EmptyBookMessage'
    5:
      id: 'order_update_message'
      doc: 'OrderUpdateMessage'
    6:
      id: 'order_execution_message'
      doc: 'OrderExecutionMessage'
    7:
      id: 'order_book_snapshot_message'
      doc: 'OrderBookSnapshotMessage'
    8:
      id: 'security_definition_message'
      doc: 'SecurityDefinitionMessage'
    9:
      id: 'security_status_message'
      doc: 'SecurityStatusMessage'
    11:
      id: 'trading_session_status_message'
      doc: 'TradingSessionStatusMessage'
    16:
      id: 'trade_message'
      doc: 'TradeMessage'
    1000:
      id: 'logon_message'
      doc: 'LogonMessage'
    1001:
      id: 'logout_message'
      doc: 'LogoutMessage'
    1002:
      id: 'market_data_request_message'
      doc: 'MarketDataRequestMessage'
    1003:
      id: 'market_data_dummy_message'
      doc: 'MarketDataDummyMessage'
  md_update_action:
    0:
      id: 'new_field'
      doc: 'New'
    1:
      id: 'change'
      doc: 'Change'
    2:
      id: 'delete_field'
      doc: 'Delete'
  md_entry_type:
    0x30:
      id: 'bid'
      doc: 'Bid'
    0x31:
      id: 'offer'
      doc: 'Offer'
    0x4a:
      id: 'empty_book'
      doc: 'Empty Book'

