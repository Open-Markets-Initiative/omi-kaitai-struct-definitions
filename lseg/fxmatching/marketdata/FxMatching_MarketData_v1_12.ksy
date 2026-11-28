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

