# ---------------------------------------------------------------------
# Kaitai struct definition for: Athex Oasis ControlChannel Iocp v5.1
#
# Protocol:
#   Organization: Athens Exchange Group
#   Protocol: Iocp Control Channel
#   Encoding: Internet Oriented Communication Portal
#   Version: 5.1
#   Date: 7/1/2018
#   Specification: OASIS IDS Interface Technical Specification-IOCP v5.1.pdf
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
  id: athex_oasis_controlchannel_iocp_v5_1_server
  title: Athex Oasis ControlChannel Iocp v5.1
  license: MIT-0
  endian: le

doc: 'Athens Exchange Group OASIS Iocp Control Channel Iocp v5.1'
doc-ref: https://www.enexgroup.gr/web/guest/application-programming-interface

seq:
  - id: server_message_header
    type: server_message_header_struct
    doc: 'Two characters opening every control message sent by the server, naming the message'
  - id: server_payload
    type:
      switch-on: server_message_header.server_message_type
      cases:
        '"SL"': server_login_message
        '"SC"': server_close_connection_message
        '"SS"': server_channel_status_message
        '"ST"': server_transmission_message
        '"SR"': server_retransmission_message
        '"AC"': server_authentication_challenge_message
        '"GE"': server_general_error_message
        '"GN"': server_general_notification_message

types:
  server_message_header_struct:
    seq:
      - id: server_message_type
        type: str
        size: 2
        encoding: ASCII
        doc: 'Header 1 and Header 2 of a message sent by the server, which together name it'
  server_login_message:
    seq:
      - id: result
        type: s2
        enum: result
        doc: 'The result of the server''s reply: 0 for success, otherwise an error code of Appendix II'
      - id: snum
        type: s4
        doc: 'Packet''s Serial number, for future use'
  server_close_connection_message:
    seq:
      - id: result
        type: s2
        enum: result
        doc: 'The result of the server''s reply: 0 for success, otherwise an error code of Appendix II'
      - id: snum
        type: s4
        doc: 'Packet''s Serial number, for future use'
      - id: channel
        type: u1
        enum: channel
        doc: 'The channel to close or to check'
  server_channel_status_message:
    seq:
      - id: result
        type: s2
        enum: result
        doc: 'The result of the server''s reply: 0 for success, otherwise an error code of Appendix II'
      - id: snum
        type: s4
        doc: 'Packet''s Serial number, for future use'
      - id: channel
        type: u1
        enum: channel
        doc: 'The channel to close or to check'
  server_transmission_message:
    seq:
      - id: result
        type: s2
        enum: result
        doc: 'The result of the server''s reply: 0 for success, otherwise an error code of Appendix II'
      - id: snum
        type: s4
        doc: 'Packet''s Serial number, for future use'
      - id: state
        type: u1
        enum: state
        doc: 'Transmission or retransmission state'
      - id: lstpacksent
        type: s4
        doc: 'Transmission''s initial point: below -1 the next message after the last one the client received, -1 the last message in the client''s list, 0 or more the given serial number'
  server_retransmission_message:
    seq:
      - id: result
        type: s2
        enum: result
        doc: 'The result of the server''s reply: 0 for success, otherwise an error code of Appendix II'
      - id: snum
        type: s4
        doc: 'Packet''s Serial number, for future use'
      - id: state
        type: u1
        enum: state
        doc: 'Transmission or retransmission state'
      - id: rid
        type: s4
        doc: 'Retransmission ID'
      - id: rrangeb
        type: s4
        doc: 'The beginning of the retransmission range: 0 or less starts from the beginning'
      - id: rrangee
        type: s4
        doc: 'The ending of the retransmission range: 0 or less retransmits to the end of the client''s list'
  server_authentication_challenge_message:
    seq:
      - id: snum
        type: s4
        doc: 'Packet''s Serial number, for future use'
      - id: randnum
        type: s4
        doc: 'The signed random number to challenge with'
  server_general_error_message:
    seq:
      - id: snum
        type: s4
        doc: 'Packet''s Serial number, for future use'
      - id: errortype
        type: u1
        enum: errortype
        doc: 'The error type'
      - id: errorid
        type: s2
        enum: errorid
        doc: 'The error ID'
  server_general_notification_message:
    seq:
      - id: snum
        type: s4
        doc: 'Packet''s Serial number, for future use'
      - id: notiftype
        type: u1
        enum: notiftype
        doc: 'The notification type'
      - id: notifid
        type: s2
        enum: notifid
        doc: 'The notification ID'
      - id: retrid
        type: s4
        doc: 'The retransmission ID if notifID is 6, otherwise -1'

enums:
  channel:
    0x43:
      id: 'control'
      doc: 'Control'
    0x44:
      id: 'data'
      doc: 'Data'
  state:
    0x42:
      id: 'begin'
      doc: 'Begin'
    0x53:
      id: 'stop'
      doc: 'Stop'
  dtype:
    0x41:
      id: 'all_real_time_data_feed'
      doc: 'All real time data feed (security and derivatives data feed)'
    0x4f:
      id: 'other_feeds'
      doc: 'Other feeds'
  itype:
    0x41:
      id: 'all_real_time_data_feed'
      doc: 'All real time data feed (security and derivatives data feed)'
    0x4f:
      id: 'other_feeds'
      doc: 'Other feeds'
  rcateg:
    0x47:
      id: 'all_instrument_summaries'
      doc: 'All instrument summaries'
    0x41:
      id: 'all_data_feed'
      doc: 'All real time data feed (time-sensitive) or all relaxed data feed (relaxed)'
  result:
    0:
      id: 'success'
      doc: 'The control message was handled by the Iocp successfully'
    101:
      id: 'invalid_user_name'
      doc: 'The client sent an invalid user name during authentication'
    102:
      id: 'invalid_user_password'
      doc: 'The client sent an invalid user password during authentication'
    103:
      id: 'invalid_random_number'
      doc: 'The client sent an invalid random number during authentication'
    104:
      id: 'already_logged_in'
      doc: 'The client in this session is already logged in (authenticated)'
    201:
      id: 'invalid_channel_type'
      doc: 'The client tried to close an invalid channel type'
    301:
      id: 'transmission_never_started'
      doc: 'The client tried to stop a transmission which is already stopped'
    302:
      id: 'transmission_never_stopped'
      doc: 'The client tried to start a transmission which is already started'
    303:
      id: 'invalid_last_packet_sent'
      doc: 'The client sent an invalid Last Packet serial number'
    304:
      id: 'invalid_transmission_data_feed_type'
      doc: 'The client issued a transmission start/stop message for an invalid data feed type'
    305:
      id: 'data_feed_type_not_allowed'
      doc: 'The given client/Account type is not allowed to receive data for this data feed type'
    401:
      id: 'invalid_retransmission_range'
      doc: 'The client sent an invalid retransmission range'
    402:
      id: 'invalid_retransmission_id'
      doc: 'The client sent an invalid retransmission ID'
    403:
      id: 'invalid_retransmission_category'
      doc: 'The client sent an invalid retransmission category'
    404:
      id: 'invalid_retransmission_instrument_type'
      doc: 'The client sent an invalid retransmission instrument type'
    405:
      id: 'retransmission_not_allowed'
      doc: 'The given client/Account type is not allowed to receive data feeds for this instrument and/or category'
    407:
      id: 'no_more_retransmissions'
      doc: 'No more retransmissions allowed for the given client'
    501:
      id: 'data_channel_down'
      doc: 'The client data channel connection is registered as Down'
    502:
      id: 'control_channel_authenticated'
      doc: 'The client control channel connection has been authenticated'
    503:
      id: 'invalid_channel_type_to_check'
      doc: 'The client queried for the status of an invalid channel type'
  errortype:
    0x53:
      id: 'systemic'
      doc: 'Systemic'
    0x54:
      id: 'transaction'
      doc: 'Transaction'
  errorid:
    1:
      id: 'data_channel_lost'
      doc: 'The data channel is lost'
    2:
      id: 'server_closed_data_channel'
      doc: 'Server has closed the data channel'
    3:
      id: 'server_logged_off_client'
      doc: 'Server logged off the client'
    4:
      id: 'retransmission_contains_no_data'
      doc: 'Retransmission contains no data'
    5:
      id: 'data_channel_exists'
      doc: 'The data channel exists'
  notiftype:
    0x53:
      id: 'systemic'
      doc: 'Systemic'
    0x54:
      id: 'transaction'
      doc: 'Transaction'
  notifid:
    6:
      id: 'retransmission_ended'
      doc: 'The retransmission with ID equal to retrID came to an end'

