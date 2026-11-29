# ---------------------------------------------------------------------
# Kaitai struct definition for: Lseg FxMatching MarketData Sbe v1.12
#
# Protocol:
#   Organization: London Stock Exchange
#   Protocol: Market Data
#   Encoding: Simple Binary Encoding
#   Version: 1.12
#   Date: 6/30/2026
#   Specification: LSEG SBE Market Data Interface Spec 1.12.pdf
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
  id: lseg_fxmatching_marketdata_sbe_v1_12
  title: Lseg FxMatching MarketData Sbe v1.12
  license: MIT-0
  endian: le

doc: 'London Stock Exchange LSEG FX Matching Market Data Sbe v1.12'
doc-ref: https://developers.lseg.com/en/api-catalog/fx-venues/fx-market-data-spot-forwards-matching/documentation

seq:
  - id: binary_packet_header
    type: binary_packet_header_struct
    doc: 'Standard technical header included in all packets sent'
  - id: message
    type: message_struct
    repeat: eos
    doc: 'Lseg FX Matching Sbe Message'

types:
  binary_packet_header_struct:
    seq:
      - id: msg_seq_num
        type: u8
        doc: 'Packet sequence number, unique per channel for packets carrying a business message and reset weekly'
      - id: sending_time
        type: nanosecond_timestamp
        doc: 'Packet sending time. Nanoseconds since Unix epoch'
      - id: hdr_len
        type: u1
        doc: 'Length of the binary packet header, 20'
      - id: hdr_ver
        type: u1
        doc: 'Version of the binary packet header, 1'
      - id: packet_len
        type: u2
        doc: 'Length of the packet'
  message_struct:
    seq:
      - id: sbe_header
        type: sbe_header
        doc: 'Simple Binary Encoding Header'
      - id: payload
        type:
          switch-on: sbe_header.template_id
          cases:
            20: md_full_refresh
            21: md_incremental_refresh
            111: md_incremental_refresh_trades
            18: security_definition
            30: md_statistic
  sbe_header:
    seq:
      - id: block_length
        type: u2
        doc: 'Length of root of the message'
      - id: template_id
        type: u2
        doc: 'Template ID used to encode the message'
      - id: schema_id
        type: u2
        doc: 'ID of the system publishing the message'
      - id: version
        type: u2
        doc: 'Schema version'
  md_full_refresh:
    seq:
      - id: last_msg_seq_num_processed
        type: u8
        doc: 'incremental refresh reference sequence number'
      - id: security_id
        type: s4
        doc: 'Instrument ID'
      - id: sequence_number
        type: u8
        doc: 'Instrument sequence number'
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'Start of event processing time in number of nanoseconds since Unix epoch. Nanoseconds since Unix epoch'
      - id: security_type
        type: s1
        enum: security_type
        doc: 'Indicates type of security'
      - id: global_seq_num
        type: s4
        doc: 'Global Seq Num'
      - id: block_extension
        size: _parent.sbe_header.block_length - 33
        doc: 'Bytes the stated block holds beyond the 33 this version reads'
      - id: m_d_full_refresh_no_m_d_entries_groups
        type: m_d_full_refresh_no_m_d_entries_groups
        doc: 'NoMDEntries Block'
  m_d_full_refresh_no_m_d_entries_groups:
    seq:
      - id: group_size
        type: group_size
        doc: 'Repeating group dimensions'
      - id: m_d_full_refresh_no_m_d_entries_group
        type: m_d_full_refresh_no_m_d_entries_group
        repeat: expr
        repeat-expr: group_size.num_in_group
        doc: 'Number of entries in Market Data message'
  group_size:
    seq:
      - id: block_length
        type: u2
      - id: num_in_group
        type: u2
  m_d_full_refresh_no_m_d_entries_group:
    seq:
      - id: md_entry_type
        type: u1
        enum: md_entry_type
        doc: 'Market Data entry type'
      - id: md_entry_px
        type: decimal_s8_9_nullable
        doc: 'Market Data entry price. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: md_entry_size
        type: s8
        doc: 'Market Data entry size'
      - id: numberof_orders
        type: u1
        doc: 'Number Of Orders'
      - id: block_extension
        size: _parent.group_size.block_length - 18
        doc: 'Bytes the stated block holds beyond the 18 this version reads'
  md_incremental_refresh:
    seq:
      - id: security_id
        type: s4
        doc: 'Instrument ID'
      - id: sequence_number
        type: u8
        doc: 'Instrument sequence number'
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'Start of event processing time in number of nanoseconds since Unix epoch. Nanoseconds since Unix epoch'
      - id: global_seq_num
        type: s4
        doc: 'Global Seq Num'
      - id: block_extension
        size: _parent.sbe_header.block_length - 24
        doc: 'Bytes the stated block holds beyond the 24 this version reads'
      - id: m_d_incremental_refresh_no_m_d_entries_groups
        type: m_d_incremental_refresh_no_m_d_entries_groups
        doc: 'NoMDEntries Block'
  m_d_incremental_refresh_no_m_d_entries_groups:
    seq:
      - id: group_size
        type: group_size
        doc: 'Repeating group dimensions'
      - id: m_d_incremental_refresh_no_m_d_entries_group
        type: m_d_incremental_refresh_no_m_d_entries_group
        repeat: expr
        repeat-expr: group_size.num_in_group
        doc: 'Number of entries in Market Data message'
  m_d_incremental_refresh_no_m_d_entries_group:
    seq:
      - id: md_update_action
        type: s1
        enum: md_update_action
        doc: 'Market Data update action'
      - id: md_entry_type
        type: u1
        enum: md_entry_type
        doc: 'Market Data entry type'
      - id: md_entry_px
        type: decimal_s8_9_nullable
        doc: 'Market Data entry price. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: md_entry_size
        type: s8
        doc: 'Market Data entry size'
      - id: numberof_orders
        type: u1
        doc: 'Number Of Orders'
      - id: block_extension
        size: _parent.group_size.block_length - 19
        doc: 'Bytes the stated block holds beyond the 19 this version reads'
  md_incremental_refresh_trades:
    seq:
      - id: security_id
        type: s4
        doc: 'Instrument ID'
      - id: trade_date
        type: trade_date
        doc: 'Trade'
      - id: global_seq_num
        type: s4
        doc: 'Global Seq Num'
      - id: block_extension
        size: _parent.sbe_header.block_length - 12
        doc: 'Bytes the stated block holds beyond the 12 this version reads'
      - id: m_d_incremental_refresh_trades_no_m_d_entries_groups
        type: m_d_incremental_refresh_trades_no_m_d_entries_groups
        doc: 'NoMDEntries Block'
  trade_date:
    seq:
      - id: year
        type: u2_nullable
        doc: 'YYYY. Nullable, No Value = 65535'
      - id: month
        type: u1
        doc: 'MM'
      - id: day
        type: u1
        doc: 'DD'
  m_d_incremental_refresh_trades_no_m_d_entries_groups:
    seq:
      - id: group_size
        type: group_size
        doc: 'Repeating group dimensions'
      - id: m_d_incremental_refresh_trades_no_m_d_entries_group
        type: m_d_incremental_refresh_trades_no_m_d_entries_group
        repeat: expr
        repeat-expr: group_size.num_in_group
        doc: 'Number of entries in Market Data message'
  m_d_incremental_refresh_trades_no_m_d_entries_group:
    seq:
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'Start of event processing time in number of nanoseconds since Unix epoch. Nanoseconds since Unix epoch'
      - id: settl_date
        type: settl_date
        doc: 'Instrument list and definition'
      - id: md_entry_px
        type: decimal_s8_9_nullable
        doc: 'Market Data entry price. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: md_entry_size
        type: s8
        doc: 'Market Data entry size'
      - id: aggressor_side
        type: u1
        enum: aggressor_side
        doc: 'Buyside or Sellside'
      - id: block_extension
        size: _parent.group_size.block_length - 29
        doc: 'Bytes the stated block holds beyond the 29 this version reads'
  settl_date:
    seq:
      - id: year
        type: u2_nullable
        doc: 'YYYY. Nullable, No Value = 65535'
      - id: month
        type: u1
        doc: 'MM'
      - id: day
        type: u1
        doc: 'DD'
  security_definition:
    seq:
      - id: security_update_action
        type: u1
        enum: security_update_action
        doc: 'Security update action'
      - id: last_update_time
        type: nanosecond_timestamp
        doc: 'Date and Time of the Last Security Definition Add/Modify or Delete for the instrument. Nanoseconds since Unix epoch'
      - id: symbol
        type: str
        size: 16
        encoding: ASCII
        doc: 'Instrument Name or Symbol'
      - id: security_id
        type: s4
        doc: 'Instrument ID'
      - id: security_id_source
        type: u1
        doc: 'Security ID Source'
      - id: security_type
        type: s1
        enum: security_type
        doc: 'Indicates type of security'
      - id: settl_date
        type: settl_date
        doc: 'Instrument list and definition'
      - id: currency_1
        type: str
        size: 3
        encoding: ASCII
        doc: 'Identifies currency used for price'
      - id: currency_2
        type: str
        size: 3
        encoding: ASCII
        doc: 'Identifies currency used for price'
      - id: rate_precision
        type: u1
        doc: 'Integer value representing the highest decimal precision used to show prevailing prices in the currency pair specified by Symbol'
      - id: left_dps
        type: u1
        doc: 'The maximum number of permitted left decimal places'
      - id: right_dps
        type: u1
        doc: 'The maximum number of permitted right decimal places'
      - id: cls
        type: u1
        doc: 'Indicates if the instrument is eligible for CLS'
      - id: book_depth_price_threshold
        type: decimal_s8_9_nullable
        doc: 'The Book Depth Price Threshold for the instrument is the maximum price offset from TOB for which price updates are sent. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: snapshot_conflation_interval
        type: snapshot_conflation_interval
        doc: 'Instrument list and definition'
      - id: inc_refresh_conflation_interval
        type: inc_refresh_conflation_interval
        doc: 'Instrument list and definition'
      - id: trades_feed_conflation_interval
        type: trades_feed_conflation_interval
        doc: 'Instrument list and definition'
      - id: security_definition_conflation_interval
        type: security_definition_conflation_interval
        doc: 'Instrument list and definition'
      - id: depth_of_book
        type: u1
        doc: 'the number of the price levels to be displayed in the Book for the instrument'
      - id: block_extension
        size: _parent.sbe_header.block_length - 74
        doc: 'Bytes the stated block holds beyond the 74 this version reads'
  snapshot_conflation_interval:
    seq:
      - id: hour
        type: u1
        doc: 'HH'
      - id: minute
        type: u1
        doc: 'MM'
      - id: second
        type: u1
        doc: 'SS'
      - id: millisecond
        type: u2
        doc: 'sss'
  inc_refresh_conflation_interval:
    seq:
      - id: hour
        type: u1
        doc: 'HH'
      - id: minute
        type: u1
        doc: 'MM'
      - id: second
        type: u1
        doc: 'SS'
      - id: millisecond
        type: u2
        doc: 'sss'
  trades_feed_conflation_interval:
    seq:
      - id: hour
        type: u1
        doc: 'HH'
      - id: minute
        type: u1
        doc: 'MM'
      - id: second
        type: u1
        doc: 'SS'
      - id: millisecond
        type: u2
        doc: 'sss'
  security_definition_conflation_interval:
    seq:
      - id: hour
        type: u1
        doc: 'HH'
      - id: minute
        type: u1
        doc: 'MM'
      - id: second
        type: u1
        doc: 'SS'
      - id: millisecond
        type: u2
        doc: 'sss'
  md_statistic:
    seq:
      - id: security_id
        type: s4
        doc: 'Instrument ID'
      - id: last_update_time
        type: nanosecond_timestamp
        doc: 'Date and Time of the Last Security Definition Add/Modify or Delete for the instrument. Nanoseconds since Unix epoch'
      - id: global_seq_num
        type: s4
        doc: 'Global Seq Num'
      - id: settl_date
        type: settl_date
        doc: 'Instrument list and definition'
      - id: md_statistic_start_date
        type: nanosecond_timestamp
        doc: 'Start time of range for which statistical data is collected. Nanoseconds since Unix epoch'
      - id: md_statistic_end_date
        type: nanosecond_timestamp
        doc: 'End time of range for which statistical data is collected. Nanoseconds since Unix epoch'
      - id: block_extension
        size: _parent.sbe_header.block_length - 36
        doc: 'Bytes the stated block holds beyond the 36 this version reads'
      - id: m_d_statistic_no_m_d_entries_groups
        type: m_d_statistic_no_m_d_entries_groups
        doc: 'NoMDEntries Block'
  m_d_statistic_no_m_d_entries_groups:
    seq:
      - id: group_size
        type: group_size
        doc: 'Repeating group dimensions'
      - id: m_d_statistic_no_m_d_entries_group
        type: m_d_statistic_no_m_d_entries_group
        repeat: expr
        repeat-expr: group_size.num_in_group
        doc: 'Number of entries in Market Data message'
  m_d_statistic_no_m_d_entries_group:
    seq:
      - id: md_entry_type
        type: u1
        enum: md_entry_type
        doc: 'Market Data entry type'
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'Start of event processing time in number of nanoseconds since Unix epoch. Nanoseconds since Unix epoch'
      - id: md_entry_px
        type: decimal_s8_9_nullable
        doc: 'Market Data entry price. Implied decimal with scale 1e-9. Nullable, No Value = 9223372036854775807'
      - id: md_entry_size
        type: s8
        doc: 'Market Data entry size'
      - id: no_trades
        type: u4
        doc: 'Number of trades'
      - id: block_extension
        size: _parent.group_size.block_length - 29
        doc: 'Bytes the stated block holds beyond the 29 this version reads'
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

enums:
  security_type:
    0:
      id: 'fxspot'
      doc: 'SPOT'
    1:
      id: 'fxndf'
      doc: 'NDF'
    2:
      id: 'fxfwd'
      doc: 'OPTION'
    3:
      id: 'fxswap'
      doc: 'INVALID'
    4:
      id: 'fxnds'
      doc: 'INVALID'
    127:
      id: 'invalid'
      doc: 'INVALID'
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
    0x34:
      id: 'openingprice'
      doc: 'Opening Price'
    0x36:
      id: 'settlementprice'
      doc: 'Settlement Price'
    0x37:
      id: 'tradingsessionhighprice'
      doc: 'Trading Session High Price'
    0x38:
      id: 'tradingsessionlowprice'
      doc: 'Trading Session Low Price'
    0x39:
      id: 'tradingsessionvwap'
      doc: 'Trading Session VWAP'
    0x42:
      id: 'tradevolume'
      doc: 'Trade Volume'
    0x43:
      id: 'openinterest'
      doc: 'Open Interest'
    0x45:
      id: 'impliedbid'
      doc: 'Implied Bid'
    0x46:
      id: 'impliedoffer'
      doc: 'Implied Offer'
    0x4a:
      id: 'emptybook'
      doc: 'Empty Book'
    0x4e:
      id: 'sessionhighbid'
      doc: 'Session High Bid'
    0x4f:
      id: 'sessionlowoffer'
      doc: 'Session Low Offer'
    0x57:
      id: 'fixingprice'
      doc: 'Fixing Price'
    0x65:
      id: 'electronicvolume'
      doc: 'Electronic Volume'
    0x67:
      id: 'thresholdlimitsandpricebandvariation'
      doc: 'Threshold Limits and Price Band Variation'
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
  aggressor_side:
    0:
      id: 'none'
      doc: 'No Aggressor'
    1:
      id: 'buyside'
      doc: 'Buy Side'
    2:
      id: 'sellside'
      doc: 'Sell Side'
  security_update_action:
    0x41:
      id: 'add'
      doc: 'New'
    0x44:
      id: 'delete_field'
      doc: 'Delete'
    0x4d:
      id: 'modify'
      doc: 'Change'
    0x4e:
      id: 'nochange'
      doc: 'None'

