# ---------------------------------------------------------------------
# Kaitai struct definition for: Iex IexEquities IexTpGapFill Tcp v1.26
#
# Protocol:
#   Organization: Investors Exchange
#   Protocol: IexTp Gap Fill
#   Encoding: Transmission Control Protocol
#   Version: 1.26
#   Date: 6/2/2026
#   Specification: IEX Transport Specification v1.26.pdf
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
  id: iex_iexequities_iextpgapfill_tcp_v1_26_request
  title: Iex IexEquities IexTpGapFill Tcp v1.26
  license: MIT-0
  endian: le

doc: 'Investors Exchange IEX Equities IexTp Gap Fill Tcp v1.26'

seq:
  - id: gap_fill_request_message
    type: gap_fill_request_message_struct
    doc: '"The Gap Fill Request is sent to request the retransmission of a particular message, a group of messages, or a portion of the bytestream"'
  - id: request_range
    type: request_range_struct
    repeat: expr
    repeat-expr: gap_fill_request_message.request_range_count
    doc: 'One of the Request Range Blocks the request''s Request Range Count says follow its header'

types:
  gap_fill_request_message_struct:
    seq:
      - id: version
        type: u1
        doc: 'Version of transport specification'
      - id: request_type
        type: u1
        doc: 'How the Request Range Blocks are specified: 1 Sequenced Messages, 2 Bytestream'
      - id: message_protocol_id
        type: u2
        doc: 'Unique identifier of the higher layer protocol'
      - id: channel_id
        type: u4
        doc: 'Identifies the stream of bytes sequenced messages'
      - id: session_id
        type: u4
        doc: 'Identifies the session'
      - id: request_range_count
        type: u4
        doc: 'Number of ranges requested'
  request_range_struct:
    seq:
      - id: request_range_block
        type: request_range_block
        doc: 'Request Range Block (Sequenced Messages): the run requested, inclusive of both numbers'
  request_range_block:
    seq:
      - id: first_message_sequence_number
        type: s8
        doc: 'Sequence of the first message in the segment'
      - id: last_message_sequence_number
        type: s8
        doc: 'Sequence of the last message requested'

