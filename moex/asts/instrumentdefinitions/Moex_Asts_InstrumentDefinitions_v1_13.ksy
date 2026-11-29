# ---------------------------------------------------------------------
# Kaitai struct definition for: Moex Asts InstrumentDefinitions Simba v1.13
#
# Protocol:
#   Organization: Moscow Exchange
#   Protocol: SIMBA ASTS Instrument Definitions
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
  id: moex_asts_instrumentdefinitions_simba_v1_13
  title: Moex Asts InstrumentDefinitions Simba v1.13
  license: MIT-0
  endian: le

doc: 'Moscow Exchange ASTS SIMBA ASTS Instrument Definitions Simba v1.13'
doc-ref: http://ftp.moex.com/pub/SIMBA/ASTS/

seq:
  - id: market_data_packet_header
    type: market_data_packet_header_struct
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
  message_struct:
    seq:
      - id: sbe_header
        type: sbe_header
        doc: 'Root block length, message template id, message schema id and schema version'
      - id: payload
        type:
          switch-on: sbe_header.template_id
          cases:
            'template_id::security_definition_message': security_definition_message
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
  security_definition_message:
    seq:
      - id: tot_num_reports
        type: u4
        doc: 'TotNumReports'
      - id: board
        type: str_4_nullable
        doc: 'Board. Nullable, No Value ='
      - id: symbol
        type: str_12_nullable
        doc: 'Symbol. Nullable, No Value ='
      - id: trading_session_id
        type: u1
        enum: trading_session_id
        doc: 'TradingSessionID'
      - id: trading_session_sub_id
        type: u1
        enum: trading_session_sub_id
        doc: 'TradingSessionSubID'
      - id: security_type
        type: str_6_nullable
        doc: 'SecurityType. Nullable, No Value ='
      - id: round_lot
        type: u4
        doc: 'RoundLot'
      - id: lot_divider
        type: u2
        doc: 'LotDivider'
      - id: price_precision
        type: u1
        doc: 'PricePrecision'
      - id: min_price_increment
        type: decimal_s8_9_nullable
        doc: 'MinPriceIncrement. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: currency
        type: str_4_nullable
        doc: 'Currency. Nullable, No Value ='
      - id: face_value
        type: decimal_s8_9_nullable
        doc: 'FaceValue. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: settl_currency
        type: str_4_nullable
        doc: 'SettlCurrency. Nullable, No Value ='
      - id: settl_date_1
        type: settl_date_1
        doc: 'SecurityDefinitionMessage'
      - id: settl_date_2
        type: settl_date_2
        doc: 'SecurityDefinitionMessage'
      - id: settl_type
        type: str_12_nullable
        doc: 'SettlType. Nullable, No Value ='
      - id: base_swap_px
        type: decimal_s8_9_nullable
        doc: 'BaseSwapPx. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: market_segment_id
        type: str
        size: 1
        encoding: ASCII
        doc: 'MarketSegmentID'
      - id: low_limit_px
        type: decimal_s8_9_nullable
        doc: 'LowLimitPx. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: high_limit_px
        type: decimal_s8_9_nullable
        doc: 'HighLimitPx. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: sec_status
        type: str
        size: 1
        encoding: ASCII
        doc: 'SecStatus'
      - id: block_extension
        size: _parent.sbe_header.block_length - 105
        doc: 'Bytes the stated block holds beyond the 105 this version reads'
      - id: encoded_security_desc
        type: encoded_security_desc
        doc: 'EncodedSecurityDesc data struct'
      - id: security_desc
        type: security_desc
        doc: 'SecurityDesc data struct'
      - id: encoded_short_security_desc
        type: encoded_short_security_desc
        doc: 'EncodedShortSecurityDesc data struct'
  settl_date_1:
    seq:
      - id: year
        type: u2_nullable
        doc: 'year. Nullable, No Value = 65535'
      - id: month
        type: u1_nullable
        doc: 'month. Nullable, No Value = 255'
      - id: day
        type: u1_nullable
        doc: 'day. Nullable, No Value = 255'
  settl_date_2:
    seq:
      - id: year
        type: u2_nullable
        doc: 'year. Nullable, No Value = 65535'
      - id: month
        type: u1_nullable
        doc: 'month. Nullable, No Value = 255'
      - id: day
        type: u1_nullable
        doc: 'day. Nullable, No Value = 255'
  encoded_security_desc:
    seq:
      - id: len_encoded_security_desc_data
        type: u2
      - id: encoded_security_desc_data
        type: str
        size: len_encoded_security_desc_data
        encoding: ASCII
        if: len_encoded_security_desc_data > 0
  security_desc:
    seq:
      - id: len_security_desc_data
        type: u2
      - id: security_desc_data
        type: str
        size: len_security_desc_data
        encoding: ASCII
        if: len_security_desc_data > 0
  encoded_short_security_desc:
    seq:
      - id: len_encoded_short_security_desc_data
        type: u2
      - id: encoded_short_security_desc_data
        type: str
        size: len_encoded_short_security_desc_data
        encoding: ASCII
        if: len_encoded_short_security_desc_data > 0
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
  str_6_nullable:
    seq:
      - id: value
        size: 6
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] ==  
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
  u2_nullable:
    seq:
      - id: value
        type: u2
    instances:
      is_null:
        value: value == 65535
  u1_nullable:
    seq:
      - id: value
        type: u1
    instances:
      is_null:
        value: value == 255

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
  trading_session_id:
    0x4e:
      id: 'unavailable'
      doc: 'Unavailable for trading'
    0x4f:
      id: 'opening'
      doc: 'Opening period'
    0x43:
      id: 'closed'
      doc: 'The trading session is closed'
    0x46:
      id: 'closing'
      doc: 'Closing period'
    0x42:
      id: 'break_field'
      doc: 'Trading break'
    0x54:
      id: 'trading'
      doc: 'The trading session'
    0x53:
      id: 'a_opening'
      doc: 'Opening Auction'
    0x4c:
      id: 'a_closing'
      doc: 'Closing Auction'
    0x44:
      id: 'a_large_packages'
      doc: 'Auction in large packages'
    0x49:
      id: 'a_discrete'
      doc: 'Discrete auction'
    0x45:
      id: 'a_closing_price'
      doc: 'Auction: Trading at the Closing price'
    0x41:
      id: 'a_bid_collection'
      doc: 'Auction: Bid Collection'
    0x61:
      id: 'a_trades'
      doc: 'Auction: Making trades'
    0x62:
      id: 'a_bids_blocked'
      doc: 'Auction: Bids are blocked'
    0x70:
      id: 'a_bids_excecute'
      doc: 'Auction: Bids execute'
  trading_session_sub_id:
    0x4e:
      id: 'unavailable'
      doc: 'Unavailable for trading'
    0x4f:
      id: 'opening'
      doc: 'Opening period'
    0x43:
      id: 'closed'
      doc: 'The trading session is closed'
    0x46:
      id: 'closing'
      doc: 'Closing period'
    0x42:
      id: 'break_field'
      doc: 'Trading break'
    0x54:
      id: 'trading'
      doc: 'The trading session'
    0x53:
      id: 'a_opening'
      doc: 'Opening Auction'
    0x4c:
      id: 'a_closing'
      doc: 'Closing Auction'
    0x44:
      id: 'a_large_packages'
      doc: 'Auction in large packages'
    0x49:
      id: 'a_discrete'
      doc: 'Discrete auction'
    0x45:
      id: 'a_closing_price'
      doc: 'Auction: Trading at the Closing price'
    0x41:
      id: 'a_bid_collection'
      doc: 'Auction: Bid Collection'
    0x61:
      id: 'a_trades'
      doc: 'Auction: Making trades'
    0x62:
      id: 'a_bids_blocked'
      doc: 'Auction: Bids are blocked'
    0x70:
      id: 'a_bids_excecute'
      doc: 'Auction: Bids execute'

