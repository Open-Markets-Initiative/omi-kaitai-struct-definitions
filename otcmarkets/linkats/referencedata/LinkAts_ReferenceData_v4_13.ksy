# ---------------------------------------------------------------------
# Kaitai struct definition for: OtcMarkets LinkAts ReferenceData Link v4.13
#
# Protocol:
#   Organization: OTC Markets Group
#   Protocol: 
#   Encoding: Otc Link
#   Version: 4.13
#   Date: 9/22/2026
#   Specification: OTC Markets Multicast Data Feeds v4.13.pdf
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
  id: otcmarkets_linkats_referencedata_link_v4_13
  title: OtcMarkets LinkAts ReferenceData Link v4.13
  license: MIT-0
  endian: be

doc: 'OTC Markets Group OTC Link ATS Link v4.13'
doc-ref: https://www.otcmarkets.com/market-data/technical-and-user-documentation

seq:
  - id: packet_header
    type: packet_header_struct
  - id: message_block
    repeat: expr
    repeat-expr: packet_header.message_count
    type:
      switch-on: packet_header.packet_flag.heartbeat
      cases:
        _: message

types:
  packet_header_struct:
    seq:
      - id: packet_size
        type: u2
        doc: 'Size of packet in bytes'
      - id: seq_num
        type: u4
        doc: 'Channel specific Sequence number of packet'
      - id: packet_flag
        type: packet_flag
        doc: 'Packet Flags'
      - id: message_count
        type: u1
        doc: 'Number of messages in packet'
      - id: packet_milli
        type: millisecond_timestamp_4
        doc: 'Milliseconds since local time midnight (EST/EDT). Milliseconds since Midnight epoch'
  packet_flag:
    meta:
      bit-endian: le
    seq:
      - id: heartbeat
        type: b1
        doc: 'A Heartbeat is sent if no business level message has been published for more than a second'
      - id: seq_num_reset
        type: b1
        doc: 'indicates that the channel sequence numbers are being reset to 1'
      - id: reserved_4
        type: b4
        doc: 'Reserved 4'
      - id: replay
        type: b1
        doc: 'Packet contains replay messages'
      - id: test
        type: b1
        doc: 'Packet contains test messages'
  message:
    seq:
      - id: message_header
        type: message_header
        doc: 'Otc Udp Message Header'
      - id: payload
        size: message_header.message_size - 3
        type:
          switch-on: message_header.message_type
          cases:
            'message_type::start_of_spin_message': start_of_spin_message
            'message_type::end_of_spin_message': end_of_spin_message
            'message_type::market_open_message': market_open_message
            'message_type::market_close_message': market_close_message
            'message_type::extended_security_message': extended_security_message
  message_header:
    seq:
      - id: message_size
        type: u2
        doc: 'Size of message in bytes'
      - id: message_type
        type: u1
        enum: message_type
        doc: 'Code identifying this message type'
  start_of_spin_message:
    seq:
      - id: channel_seq_num
        type: u4
        doc: 'Monotonically increasing message sequence number at the channel level'
      - id: spin_type
        type: u1
        enum: spin_type
        doc: 'Spin type'
      - id: spin_start_time_milli
        type: millisecond_timestamp_8
        doc: 'Milliseconds since UTC epoch. Milliseconds since Unix epoch'
      - id: spin_last_seq_num
        type: u4
        doc: 'Last sequence number applied to this spin'
  end_of_spin_message:
    seq:
      - id: channel_seq_num
        type: u4
        doc: 'Monotonically increasing message sequence number at the channel level'
      - id: spin_type
        type: u1
        enum: spin_type
        doc: 'Spin type'
      - id: spin_msg_ct
        type: u4
        doc: 'Total number of messages in the spin'
      - id: spin_end_time_milli
        type: millisecond_timestamp_8
        doc: 'Milliseconds since UTC epoch. Milliseconds since Unix epoch'
      - id: spin_last_seq_num
        type: u4
        doc: 'Last sequence number applied to this spin'
  market_open_message:
    seq:
      - id: channel_seq_num
        type: u4
        doc: 'Monotonically increasing message sequence number at the channel level'
      - id: market_open
        type: millisecond_timestamp_8
        doc: 'Market open time in milliseconds since UTC epoch. Milliseconds since Unix epoch'
      - id: market_close
        type: millisecond_timestamp_8
        doc: 'Anticipated market close time in milliseconds since UTC epoch. Milliseconds since Unix epoch'
  market_close_message:
    seq:
      - id: channel_seq_num
        type: u4
        doc: 'Monotonically increasing message sequence number at the channel level'
      - id: market_close_time_milli
        type: millisecond_timestamp_8
        doc: 'Market close time in milliseconds since UTC epoch midnight. Milliseconds since Unix epoch'
      - id: market_msg_ct
        type: u4
        doc: 'Total day message count'
  extended_security_message:
    seq:
      - id: channel_seq_num
        type: u4
        doc: 'Monotonically increasing message sequence number at the channel level'
      - id: symbol
        type: str
        size: 10
        encoding: UTF-8
        doc: 'Ticker symbol'
      - id: last_update_milli
        type: millisecond_timestamp_8
        doc: 'Milliseconds since UTC epoch. Milliseconds since Unix epoch'
      - id: security_action
        type: u1
        enum: security_action
        doc: 'Security action indicator'
      - id: otc_issuer_id
        type: u4
        doc: 'Unique OTC issuer identifier'
      - id: security_desc
        type: str
        size: 25
        encoding: UTF-8
        doc: 'Security description'
      - id: short_name
        type: str
        size: 25
        encoding: UTF-8
        doc: 'Short name of the security'
      - id: asset_class
        type: u1
        enum: asset_class
        doc: 'Asset class of the security'
      - id: security_type
        type: str
        size: 5
        encoding: UTF-8
        doc: 'Indicates the type of security'
      - id: primary_market
        type: str
        size: 3
        encoding: UTF-8
        doc: 'Primary market or exchange where the security trades'
      - id: security_id
        type: u4
        doc: 'Unique security ID issued by OTC Markets'
      - id: extended_security_flags
        type: extended_security_flags
        doc: 'notes security level attributes'
      - id: tier
        type: u1
        enum: tier
        doc: 'Market tier assigned by OTC Markets Group'
      - id: reporting_status
        type: u1
        enum: reporting_status
        doc: 'Reporting status of the issuer'
      - id: disclosure_status
        type: u1
        enum: disclosure_status
        doc: 'Current disclosure status of the issuer'
      - id: security_status
        type: u1
        enum: security_status
        doc: 'Current security status'
      - id: par_value
        type: decimal_u8_6_nullable
        doc: 'Par value with 6 decimal places assumed. Zero indicates not available. Implied decimal with scale 1e-6. Nullable, No Value = 0'
      - id: coupon
        type: decimal_u8_6_nullable
        doc: 'Coupon rate with 6 decimal places assumed. Fixed income only. Implied decimal with scale 1e-6. Nullable, No Value = 0'
      - id: maturity_date_milli
        type: millisecond_timestamp_8_nullable
        doc: 'Maturity date in milliseconds since UTC epoch. Fixed income only. Milliseconds since Unix epoch. Nullable, No Value = 0'
      - id: callable_date_milli
        type: millisecond_timestamp_8_nullable
        doc: 'Callable date in milliseconds since UTC epoch. Fixed income only. Milliseconds since Unix epoch. Nullable, No Value = 0'
      - id: adr_ratio
        type: decimal_u8_6_nullable
        doc: 'ADR ratio with 6 decimal places assumed. Equity ADR/GDR only. Implied decimal with scale 1e-6. Nullable, No Value = 0'
      - id: adr_level
        type: str
        size: 15
        encoding: UTF-8
        doc: 'ADR level. Equity ADR/GDR only'
      - id: security_detail
        type: security_detail
        doc: 'SecurityDetail'
      - id: issuer
        type: issuer
        doc: 'Issuer'
      - id: cusip
        type: str
        size: 9
        encoding: UTF-8
        doc: 'CUSIP identifier'
  extended_security_flags:
    seq:
      - id: reserved_2
        type: b2
        doc: 'Reserved'
      - id: tokenized_security_orf_reportable
        type: b1
        doc: 'Indicates tokenized security is ORF reportable'
      - id: tokenized_security
        type: b1
        doc: 'Indicates security is enabled for tokenization'
      - id: trades_in_fractions
        type: b1
        doc: 'Indicates security is enabled to quote and trade fractional shares'
      - id: callable
        type: b1
        doc: 'Indicates if the security is callable'
      - id: trading_flat
        type: b1
        doc: 'Indicates if the security is trading flat (no coupon)'
      - id: investment_grade
        type: b1
        doc: 'Indicates if the security is investment grade'
      - id: saturation_eligible
        type: b1
        doc: 'Indicates if a security is eligible to have their quotes saturated'
      - id: otc_link_messaging_disabled
        type: b1
        doc: 'OTC Link messaging disabled'
      - id: otc_link_ecn_eligible
        type: b1
        doc: 'OTC Link ECN eligible'
      - id: multiplier_flag
        type: b1
        doc: 'Indicates if multiplier applies to security quote'
      - id: unsolicited_only
        type: b1
        doc: 'Unsolicited quotes only'
      - id: qualified_institutional_buyers_only
        type: b1
        doc: 'Qualified Institutional Buyers only'
      - id: caveat_emptor_warning
        type: b1
        doc: 'Caveat Emptor warning applied'
      - id: proprietary_quote_eligible
        type: b1
        doc: 'Security is eligible for proprietary quoting under SEC Rule 15c-211'
  security_detail:
    seq:
      - id: len_security_detail_name
        type: u1
        doc: 'Size of the SecurityDetail field. If zero, SecurityDetail is not present'
      - id: security_detail_name
        type: str
        size: len_security_detail_name
        encoding: UTF-8
        if: len_security_detail_name > 0
        doc: 'Security detail name'
  issuer:
    seq:
      - id: len_issuer_name
        type: u1
        doc: 'Size of the IssuerName field. If zero, IssuerName is not present'
      - id: issuer_name
        type: str
        size: len_issuer_name
        encoding: UTF-8
        if: len_issuer_name > 0
        doc: 'Issuer name'
  millisecond_timestamp_4:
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
  millisecond_timestamp_8:
    seq:
      - id: time
        type: s8
    instances:
      hour:
        value: time / 3600000 % 24
      minute:
        value: time / 60000 % 60
      second:
        value: time / 1000 % 60
      millisecond:
        value: time % 1000
  decimal_u8_6:
    seq:
      - id: mantissa
        type: u8
    instances:
      real:
        value: mantissa / 1000000.0
  decimal_u8_6_nullable:
    seq:
      - id: value
        type: decimal_u8_6
    instances:
      is_null:
        value: value.mantissa == 0
  millisecond_timestamp_8_nullable:
    seq:
      - id: value
        type: millisecond_timestamp_8
    instances:
      is_null:
        value: value.time == 0

enums:
  message_type:
    11:
      id: 'start_of_spin_message'
      doc: 'This message appears on all channels and indicates the beginning of a spin message cycle.'
    12:
      id: 'end_of_spin_message'
      doc: 'This message appears on all channels and indicates the end of a spin message cycle.'
    13:
      id: 'market_open_message'
      doc: 'This message is sent out at 6 AM on all channels. The message can also be sent mid-day if a technical outage caused a temporary closure of the market.'
    14:
      id: 'market_close_message'
      doc: 'This message is sent out at 5 PM on all channels. The message can also be sent mid-day if a technical outage causes a temporary closure of the market.'
    15:
      id: 'extended_security_message'
      doc: 'Extended security attribute information for OTC Markets securities. Sent on the Reference Data channel with CUSIP.'
  spin_type:
    1:
      id: 'reference'
      doc: 'Reference spin'
    2:
      id: 'market_data'
      doc: 'Market data spin'
    3:
      id: 'opening'
      doc: 'Opening spin'
  security_action:
    1:
      id: 'update'
      doc: 'Update existing security'
    2:
      id: 'add'
      doc: 'Add new security'
    3:
      id: 'delete_field'
      doc: 'Delete security'
    4:
      id: 'spin'
      doc: 'Spin refresh'
  asset_class:
    1:
      id: 'equity'
      doc: 'Equity'
    2:
      id: 'fixed_income'
      doc: 'Fixed Income'
  tier:
    0:
      id: 'no_tier'
      doc: 'No Tier'
    1:
      id: 'otcqxus_premier'
      doc: 'OTCQX U.S. Premier'
    2:
      id: 'otcqxus'
      doc: 'OTCQX US'
    5:
      id: 'otcqx_international_premier'
      doc: 'OTCQX International Premier'
    6:
      id: 'otcqx_international'
      doc: 'OTCQX International'
    10:
      id: 'otcqb'
      doc: 'OTCQB'
    11:
      id: 'otcbb_only'
      doc: 'OTCBB Only'
    20:
      id: 'pink_current'
      doc: 'Pink Current'
    21:
      id: 'pink_limited'
      doc: 'Pink Limited'
    22:
      id: 'pink_no_information'
      doc: 'Pink No Information'
    30:
      id: 'grey_market'
      doc: 'Grey Market'
    40:
      id: 'expert_market'
      doc: 'Expert Market'
    50:
      id: 'otc_bonds'
      doc: 'OTC Bonds'
  reporting_status:
    0x41:
      id: 'alternative_reporting'
      doc: 'Alternative Reporting Standard'
    0x42:
      id: 'bank_thrift'
      doc: 'Bank Thrift'
    0x43:
      id: 'sec_reporting_reg_cf'
      doc: 'SEC Reporting – Reg CF'
    0x46:
      id: 'sec_reporting'
      doc: 'SEC Reporting'
    0x47:
      id: 'international_reporting'
      doc: 'International Reporting'
    0x49:
      id: 'insurance_company'
      doc: 'Insurance Company'
    0x4e:
      id: 'no_reporting'
      doc: 'No Reporting'
    0x4f:
      id: 'other_reporting'
      doc: 'Other Reporting Standard'
    0x52:
      id: 'finra_reporting'
      doc: 'FINRA Reporting'
    0x56:
      id: 'sec_investment_company'
      doc: 'SEC Reporting Investment Company'
    0x57:
      id: 'sec_reporting_reg_a'
      doc: 'SEC Reporting Reg A'
  disclosure_status:
    0:
      id: 'no_disclosure'
      doc: 'No Disclosure Status'
    2:
      id: 'current_information'
      doc: 'Current Information'
    3:
      id: 'limited_information'
      doc: 'Limited Information'
    4:
      id: 'no_information'
      doc: 'No Information'
  security_status:
    0x41:
      id: 'active'
      doc: 'Security is active'
    0x51:
      id: 'quote_only'
      doc: 'Quote only'
    0x53:
      id: 'suspended'
      doc: 'Security suspended'
    0x48:
      id: 'halted'
      doc: 'Security halted'
    0x49:
      id: 'internal_halt'
      doc: 'Internal halt'
    0x52:
      id: 'revoked'
      doc: 'Security revoked'
    0x44:
      id: 'deleted'
      doc: 'Security deleted'

