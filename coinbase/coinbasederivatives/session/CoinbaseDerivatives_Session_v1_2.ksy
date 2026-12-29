# ---------------------------------------------------------------------
# Kaitai struct definition for: Coinbase CoinbaseDerivatives Session Tcp v1.2
#
# Protocol:
#   Organization: Coinbase
#   Protocol: 
#   Encoding: Tcp
#   Version: 1.2
#   Date: 7/27/2020
#   Specification: cde-sbe-session-api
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
  id: coinbase_coinbasederivatives_session_tcp_v1_2
  title: Coinbase CoinbaseDerivatives Session Tcp v1.2
  license: MIT-0
  endian: le

doc: 'Coinbase Coinbase Derivatives Tcp v1.2'
doc-ref: https://docs.cdp.coinbase.com/derivatives/introduction/downloads

seq:
  - id: sbe_message
    type: sbe_message_struct
    repeat: eos
    doc: 'Coinbase Sbe Message'

types:
  sbe_message_struct:
    seq:
      - id: message_header
        type: message_header
        doc: 'Coinbase Orders Api Sbe message header — FIX session fields plus standard SBE header'
      - id: payload
        size: message_header.message_length - 32
        type:
          switch-on: message_header.template_id
          cases:
            'template_id::session_logon_message': logon_message
            'template_id::session_logon_conf_message': logon_conf_message
            'template_id::session_logout_message': logout_message
            'template_id::session_logged_out_message': logged_out_message
            'template_id::session_heartbeat_message': heartbeat_message
            'template_id::session_test_request_message': test_request_message
            'template_id::session_resend_request_message': resend_request_message
            'template_id::session_gap_fill_message': gap_fill_message
            'template_id::reject_message': reject_message
  message_header:
    seq:
      - id: protocol_id
        type: u1
        doc: 'Coinbase protocol identifier'
      - id: session_flags
        type: session_flags
        doc: 'Uint8 bit set carrying the isResend indicator'
      - id: message_length
        type: u2
        doc: 'Total message length in bytes including this header'
      - id: sequence_number
        type: u4
        doc: 'Outbound sequence number per session'
      - id: last_processed_seq_no
        type: u4
        doc: 'Highest sequence number the sender has processed from the counterparty'
      - id: reserved
        type: u4
        doc: 'Reserved for future use'
      - id: send_time_epoch_nanos
        type: nanosecond_timestamp
        doc: 'sendTimeEpochNanos. Nanoseconds since Unix epoch'
      - id: block_length
        type: u2
        doc: 'Length of the root of the message contained before repeating groups or variable-length fields'
      - id: template_id
        type: u2
        enum: template_id
        doc: 'Template ID used to encode the message'
      - id: schema_id
        type: u2
        doc: 'Identifier of the schema publishing the message'
      - id: version
        type: u2
        doc: 'Schema version'
  session_flags:
    meta:
      bit-endian: le
    seq:
      - id: is_resend
        type: b1
        doc: 'Possibly resent message indicator (Bit 0)'
      - id: reserved_bits
        type: b7
        doc: 'Bits reserved for future use'
  logon_message:
    seq:
      - id: username
        type: str
        size: 16
        encoding: ASCII
        doc: 'Logon username'
      - id: password
        type: str
        size: 32
        encoding: ASCII
        doc: 'Logon password'
      - id: reset_seq_num
        type: s1
        enum: reset_seq_num
        doc: 'resetSeqNum'
      - id: block_extension
        size: _parent.message_header.block_length - 49
        doc: 'Bytes the stated block holds beyond the 49 this version reads'
      - id: padding
        size-eos: true
        doc: 'Tcp sbe alignment padding'
  logon_conf_message:
    seq:
      - id: heartbeat_interval_seconds
        type: s4
        doc: 'heartbeatIntervalSeconds'
      - id: block_extension
        size: _parent.message_header.block_length - 4
        doc: 'Bytes the stated block holds beyond the 4 this version reads'
      - id: padding
        size-eos: true
        doc: 'Tcp sbe alignment padding'
  logout_message:
    seq:
      - id: logout_reason
        type: str
        size: 64
        encoding: ASCII
        doc: 'reason'
      - id: block_extension
        size: _parent.message_header.block_length - 64
        doc: 'Bytes the stated block holds beyond the 64 this version reads'
      - id: padding
        size-eos: true
        doc: 'Tcp sbe alignment padding'
  logged_out_message:
    seq:
      - id: logout_reason
        type: str
        size: 64
        encoding: ASCII
        doc: 'reason'
      - id: block_extension
        size: _parent.message_header.block_length - 64
        doc: 'Bytes the stated block holds beyond the 64 this version reads'
      - id: padding
        size-eos: true
        doc: 'Tcp sbe alignment padding'
  heartbeat_message:
    seq:
      - id: correlation_id
        type: s8
        doc: 'correlationId'
      - id: block_extension
        size: _parent.message_header.block_length - 8
        doc: 'Bytes the stated block holds beyond the 8 this version reads'
      - id: padding
        size-eos: true
        doc: 'Tcp sbe alignment padding'
  test_request_message:
    seq:
      - id: correlation_id
        type: s8
        doc: 'correlationId'
      - id: block_extension
        size: _parent.message_header.block_length - 8
        doc: 'Bytes the stated block holds beyond the 8 this version reads'
      - id: padding
        size-eos: true
        doc: 'Tcp sbe alignment padding'
  resend_request_message:
    seq:
      - id: from_sequence_number
        type: u4
        doc: 'fromSequenceNumber'
      - id: to_sequence_number
        type: u4
        doc: 'toSequenceNumber'
      - id: block_extension
        size: _parent.message_header.block_length - 8
        doc: 'Bytes the stated block holds beyond the 8 this version reads'
      - id: padding
        size-eos: true
        doc: 'Tcp sbe alignment padding'
  gap_fill_message:
    seq:
      - id: new_sequence_number
        type: u4
        doc: 'newSequenceNumber'
      - id: gap_fill_padding
        type: u4
        doc: 'padding'
      - id: block_extension
        size: _parent.message_header.block_length - 8
        doc: 'Bytes the stated block holds beyond the 8 this version reads'
      - id: padding
        size-eos: true
        doc: 'Tcp sbe alignment padding'
  reject_message:
    seq:
      - id: ref_sequence_number
        type: u4
        doc: 'refSequenceNumber'
      - id: reject_reason
        type: s4
        enum: reject_reason
        doc: 'reason'
      - id: details
        type: str
        size: 64
        encoding: ASCII
        doc: 'Logout details'
      - id: block_extension
        size: _parent.message_header.block_length - 72
        doc: 'Bytes the stated block holds beyond the 72 this version reads'
      - id: padding
        size-eos: true
        doc: 'Tcp sbe alignment padding'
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

enums:
  template_id:
    100:
      id: 'session_logon_message'
      doc: 'LogonMessage'
    200:
      id: 'session_logon_conf_message'
      doc: 'LogonConfMessage'
    101:
      id: 'session_logout_message'
      doc: 'LogoutMessage'
    201:
      id: 'session_logged_out_message'
      doc: 'LoggedOutMessage'
    10:
      id: 'session_heartbeat_message'
      doc: 'HeartbeatMessage'
    11:
      id: 'session_test_request_message'
      doc: 'TestRequestMessage'
    102:
      id: 'session_resend_request_message'
      doc: 'ResendRequestMessage'
    202:
      id: 'session_gap_fill_message'
      doc: 'GapFillMessage'
    210:
      id: 'reject_message'
      doc: 'RejectMessage'
  reset_seq_num:
    0:
      id: 'false_field'
      doc: 'FALSE'
    1:
      id: 'true_field'
      doc: 'TRUE'
  reject_reason:
    1:
      id: 'invalid_schema_id'
      doc: 'INVALID_SCHEMA_ID'
    2:
      id: 'invalid_template_id'
      doc: 'INVALID_TEMPLATE_ID'
    3:
      id: 'invalid_block_length'
      doc: 'INVALID_BLOCK_LENGTH'
    4:
      id: 'invalid_field_value'
      doc: 'INVALID_FIELD_VALUE'

