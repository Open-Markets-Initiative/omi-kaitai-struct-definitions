# ---------------------------------------------------------------------
# Kaitai struct definition for: Imperative Rerequest Aspen v1.08
#
# Protocol:
#   Organization: Imperative Execution
#   Protocol: Intelligent Cross Udp Rerequest
#   Encoding: Aspen
#   Version: 1.08
#   Date: 12/14/2021
#   Specification: IntelligentCross IQX Market Data Rerequest Specification v1.08.pdf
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
  id: imperative_intelligentcross_rerequest_aspen_v1_08
  title: Imperative Rerequest Aspen v1.08
  license: MIT-0
  endian: le

doc: 'Imperative Execution Intelligent Cross Intelligent Cross Udp Rerequest Aspen v1.08'
doc-ref: https://www.imperativex.com/market-data

seq:
  - id: market_day_identifier
    type: str
    size: 9
    encoding: ASCII
    doc: 'Must match current Market Day Identifier'
  - id: feed_identifier
    type: str
    size: 1
    encoding: ASCII
    doc: 'Must match Feed Identifier of rerequest server'
  - id: sequence
    type: u8
    doc: 'Sequence number for the first requested message'
  - id: count
    type: u2
    doc: 'Number of messages requested'

