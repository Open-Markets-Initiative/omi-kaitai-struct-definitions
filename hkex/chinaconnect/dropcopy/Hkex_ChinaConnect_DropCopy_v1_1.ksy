# ---------------------------------------------------------------------
# Kaitai struct definition for: Hkex ChinaConnect DropCopy CccgBinary v1.1
#
# Protocol:
#   Organization: Hong Kong Exchanges and Clearing
#   Protocol: Drop Copy
#   Encoding: China Connect Central Gateway Binary
#   Version: 1.1
#   Date: 1/5/2018
#   Specification: HKEX_CCCG_Binary_Drop_Copy_Interface_Specifications_v1_1.pdf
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
  id: hkex_chinaconnect_dropcopy_cccgbinary_v1_1
  title: Hkex ChinaConnect DropCopy CccgBinary v1.1
  license: MIT-0
  endian: le

doc: 'Hong Kong Exchanges and Clearing Hkex China Connect Drop Copy CccgBinary v1.1'

seq:
  - id: message
    type: message_struct
    repeat: eos
    doc: 'One binary message: header, body and trailer'

types:
  message_struct:
    seq:
      - id: message_header
        type: message_header
        doc: 'Header of every message, all of whose fields are mandatory'
      - id: payload
        size: message_header.length - 58
        type:
          switch-on: message_header.message_type
          cases:
            'message_type::lookup_request': lookup_request_message
            'message_type::lookup_response': lookup_response_message
            'message_type::logon': logon_message
            'message_type::logout': logout_message
            'message_type::heartbeat': heartbeat_message
            'message_type::test_request': test_request_message
            'message_type::resend_request': resend_request_message
            'message_type::reject': reject_message
            'message_type::sequence_reset': sequence_reset_message
            'message_type::business_message_reject': business_message_reject_message
            'message_type::execution_report': execution_report_message
      - id: checksum
        type: u4
        doc: 'CRC32C based checksum, polynomial 0x1EDC6F41, over the header and the body'
  message_header:
    seq:
      - id: start_of_message
        type: u1
        doc: 'Indicates the starting point of a message'
      - id: length
        type: u2
        doc: 'Length of the message including all the fields in the message (i.e. length'
      - id: message_type
        type: u1
        enum: message_type
        doc: 'Defines the message type:'
      - id: sequence_number
        type: u4
        doc: 'Message sequence number applicable to the message'
      - id: possdup
        type: u1
        doc: 'Indicates possible retransmission of message with this sequence number:'
      - id: possresend
        type: u1
        doc: 'Indicates that message may contain information that has been sent'
      - id: comp_id
        type: str_12_nullable
        doc: 'Comp ID assigned to the sender of the message'
      - id: body_fields_presence_map
        type: body_fields_presence_map
        doc: 'Bitmap of the fields and repeating blocks present in the body of the message'
  body_fields_presence_map:
    seq:
      - id: body_field_presence_byte_0
        type: body_field_presence_byte_0
        doc: 'Byte 0 of the Body Fields Presence Map, its most significant bit first'
      - id: body_field_presence_byte_1
        type: body_field_presence_byte_1
        doc: 'Byte 1 of the Body Fields Presence Map, its most significant bit first'
      - id: body_field_presence_byte_2
        type: body_field_presence_byte_2
        doc: 'Byte 2 of the Body Fields Presence Map, its most significant bit first'
      - id: body_field_presence_byte_3
        type: body_field_presence_byte_3
        doc: 'Byte 3 of the Body Fields Presence Map, its most significant bit first'
      - id: body_field_presence_byte_4
        type: body_field_presence_byte_4
        doc: 'Byte 4 of the Body Fields Presence Map, its most significant bit first'
      - id: body_field_presence_byte_5
        type: body_field_presence_byte_5
        doc: 'Byte 5 of the Body Fields Presence Map, its most significant bit first'
      - id: unassigned_presence_bits
        size: 26
        doc: 'Bytes of the Body Fields Presence Map past the last position any message assigns'
  body_field_presence_byte_0:
    meta:
      bit-endian: le
    seq:
      - id: body_field_bit_0
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_1
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_2
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_3
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_4
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_5
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_6
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_7
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
  body_field_presence_byte_1:
    meta:
      bit-endian: le
    seq:
      - id: body_field_bit_8
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_9
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_10
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_11
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_12
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_13
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_14
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_15
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
  body_field_presence_byte_2:
    meta:
      bit-endian: le
    seq:
      - id: body_field_bit_16
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_17
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_18
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_19
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_20
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_21
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_22
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_23
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
  body_field_presence_byte_3:
    meta:
      bit-endian: le
    seq:
      - id: body_field_bit_24
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_25
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_26
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_27
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_28
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_29
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_30
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_31
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
  body_field_presence_byte_4:
    meta:
      bit-endian: le
    seq:
      - id: body_field_bit_32
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_33
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_34
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_35
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_36
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_37
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_38
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_39
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
  body_field_presence_byte_5:
    meta:
      bit-endian: le
    seq:
      - id: body_field_bit_40
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_41
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_42
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_43
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_44
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_45
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_46
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
      - id: body_field_bit_47
        type: b1
        doc: 'Presence of the field at this position of the Body Fields Presence Map'
  lookup_request_message:
    seq:
      - id: type_of_service
        type: u1
        enum: type_of_service
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'The type of service required by the client:'
      - id: protocol_type
        type: u1
        enum: protocol_type
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'The type of protocol required by the client in order to connect to the'
  lookup_response_message:
    seq:
      - id: status
        type: u1
        enum: status
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Indicates whether the Lookup Request was accepted or rejected by the'
      - id: lookup_reject_code
        type: u1
        enum: lookup_reject_code
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'Code to identity the lookup request rejection:'
      - id: reason
        type: reason
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_2
        doc: 'Textual description of the transaction that is being communicated'
      - id: primary_ip
        type: str_16_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_3
        doc: 'The IP of the primary service in case of successful lookup, in x.x.x.x'
      - id: primary_port
        type: u2
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_4
        doc: 'The port of the primary service in case of successful lookup'
      - id: secondary_ip
        type: str_16_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_5
        doc: 'The IP of the mirror service in case of successful lookup'
      - id: secondary_port
        type: u2
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_6
        doc: 'The port of the mirror service in case of successful lookup'
  reason:
    seq:
      - id: len_reason_data
        type: u2
        doc: 'Length in bytes of Reason, the null character included'
      - id: reason_data
        type: str
        size: len_reason_data
        encoding: ASCII
        doc: 'Textual description of the transaction that is being communicated'
  logon_message:
    seq:
      - id: password
        type: str_450_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Password assigned to the Comp ID'
      - id: new_password
        type: str_450_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'New password for Comp ID'
      - id: next_expected_message_sequence
        type: u4
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_2
        doc: 'Indicates the next expected message sequence number by the party'
      - id: session_status
        type: u1
        enum: session_status
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_3
        doc: 'Status of the Binary session. Required if the message is generated by the'
      - id: text
        type: text
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_4
        doc: 'Free Text'
      - id: test_message_indicator
        type: u1
        enum: test_message_indicator
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_5
        doc: 'The Test Message Indicator field will be used to indicate whether the'
  text:
    seq:
      - id: len_text_data
        type: u2
        doc: 'Length in bytes of Text, the null character included'
      - id: text_data
        type: str
        size: len_text_data
        encoding: ASCII
        doc: 'Free Text'
  logout_message:
    seq:
      - id: logout_text
        type: logout_text
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Textual reason for the logout'
      - id: session_status
        type: u1
        enum: session_status
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'Status of the Binary session. Required if the message is generated by the'
  logout_text:
    seq:
      - id: len_logout_text_data
        type: u2
        doc: 'Length in bytes of Logout Text, the null character included'
      - id: logout_text_data
        type: str
        size: len_logout_text_data
        encoding: ASCII
        doc: 'Textual reason for the logout'
  heartbeat_message:
    seq:
      - id: reference_test_request_id
        type: u2
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Required if the Heat Beat is in response to a Test Request. The value in'
  test_request_message:
    seq:
      - id: test_request_id
        type: u2
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'A unique ID applicable to the Test Request'
  resend_request_message:
    seq:
      - id: start_sequence_number
        type: u4
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Sequence number of the first message expected to be resent'
      - id: end_sequence_number
        type: u4
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'Sequence number of the last message expected to be resent'
  reject_message:
    seq:
      - id: message_reject_code
        type: u2
        enum: message_reject_code
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Code specifying the reason for the session level rejection:'
      - id: reason
        type: reason
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'Textual description of the transaction that is being communicated'
      - id: reference_message_type
        type: u1
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_2
        doc: 'Type of message rejected'
      - id: reference_field_name
        type: str_50_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_3
        doc: 'Name of the field (as per the data dictionary) which caused the rejection'
      - id: reference_sequence_number
        type: u4
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_4
        doc: 'Sequence number of the message which caused the rejection'
      - id: client_order_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_5
        doc: 'Client specified identifier of the order'
  sequence_reset_message:
    seq:
      - id: gap_fill
        type: u1
        enum: gap_fill
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Indicates whether the sequence number is to be interpreted in a RESET'
      - id: new_sequence_number
        type: u4
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'Indicates the sequence number of the next message to be sent by the'
  business_message_reject_message:
    seq:
      - id: business_reject_code
        type: u2
        enum: business_reject_code
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Code specifying the reason for the rejection of the business message:'
      - id: reason
        type: reason
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'Textual description of the transaction that is being communicated'
      - id: reference_message_type
        type: u1
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_2
        doc: 'Type of message rejected'
      - id: reference_field_name
        type: str_50_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_3
        doc: 'Name of the field (as per the data dictionary) which caused the rejection'
      - id: reference_sequence_number
        type: u4
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_4
        doc: 'Sequence number of the message which caused the rejection'
      - id: business_reject_reference_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_5
        doc: 'The value of the business-level “ID” field in the message being'
  execution_report_message:
    seq:
      - id: client_order_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Client specified identifier of the order'
      - id: submitting_broker_id
        type: str_12_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'The Broker ID of the user that is submitting the new order'
      - id: security_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_2
        doc: 'Instrument identifier value of security ID source type'
      - id: security_id_source
        type: u1
        enum: security_id_source
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_3
        doc: 'Identifies the source of the security ID:'
      - id: security_exchange
        type: str
        size: 5
        encoding: ASCII
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_4
        doc: 'The market which is used to identify the security:'
      - id: broker_location_id
        type: str_11_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_5
        doc: 'The location ID of the Submitting Broker'
      - id: transaction_time
        type: str_25_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_6
        doc: 'The time at which the particular message was generated'
      - id: side
        type: u1
        enum: side
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_7
        doc: 'Side of the order:'
      - id: original_client_order_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_8
        doc: 'Client Order ID of the order being amended or cancelled'
      - id: order_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_9
        doc: 'Order ID of the order'
      - id: order_type
        type: u1
        enum: order_type
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_11
        doc: 'Order type applicable to the order'
      - id: price
        type: decimal_s8_8
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_12
        doc: 'Limit price of the order. Implied decimal with scale 1e-8'
      - id: order_quantity
        type: decimal_s8_8
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_13
        doc: 'Total order quantity of the order. Implied decimal with scale 1e-8'
      - id: tif
        type: u1
        enum: tif
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_14
        doc: 'Time qualifier of the order. Absence of this field is interpreted as Day (0)'
      - id: position_effect
        type: u1
        enum: position_effect
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_15
        doc: 'Indicates whether the resulting position after a trade should be an'
      - id: max_price_levels
        type: u1
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_17
        doc: 'The maximum number of price levels to trade through'
      - id: order_capacity
        type: u1
        enum: order_capacity
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_18
        doc: 'Designates the capacity of the firm placing the order'
      - id: text
        type: text
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_19
        doc: 'Free Text'
      - id: reason
        type: reason
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_20
        doc: 'Textual description of the transaction that is being communicated'
      - id: execution_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_21
        doc: 'Unique Execution ID assigned by the system for each Execution Report'
      - id: order_status
        type: u1
        enum: order_status
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_22
        doc: 'Order status after applying the transaction that is being communicated:'
      - id: exec_type
        type: u1
        enum: exec_type
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_23
        doc: 'Execution Type that indicates the reason for the generation of the'
      - id: cumulative_quantity
        type: decimal_s8_8
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_3.body_field_bit_24
        doc: 'Cumulative execution quantity. Implied decimal with scale 1e-8'
      - id: leaves_quantity
        type: decimal_s8_8
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_3.body_field_bit_25
        doc: 'Open order quantity. Implied decimal with scale 1e-8'
      - id: order_reject_code
        type: u2
        enum: order_reject_code
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_3.body_field_bit_26
        doc: 'Reject code indicating the reason for the order reject:'
      - id: lot_type
        type: u1
        enum: lot_type
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_3.body_field_bit_27
        doc: 'Defines the lot type assigned to the order. The absence of this field'
      - id: exec_restatement_reason
        type: u2
        enum: exec_restatement_reason
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_3.body_field_bit_28
        doc: 'Code to identify the reason for an Execution Report message with Exec'
      - id: match_type
        type: u1
        enum: match_type
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_3.body_field_bit_30
        doc: 'The point in the matching process at which this trade was matched:'
      - id: counterparty_broker_id
        type: str_12_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_3.body_field_bit_31
        doc: 'The Broker ID on the opposite side of the trade'
      - id: execution_quantity
        type: decimal_s8_8
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_4.body_field_bit_32
        doc: 'Execution Size. Implied decimal with scale 1e-8'
      - id: execution_price
        type: decimal_s8_8
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_4.body_field_bit_33
        doc: 'Execution price. Implied decimal with scale 1e-8'
      - id: copy_message_indicator
        type: u1
        enum: copy_message_indicator
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_4.body_field_bit_37
        doc: 'Indicates if the message is a drop copy:'
      - id: trade_match_id
        type: str_25_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_4.body_field_bit_38
        doc: 'Identifier assigned to a trade by the matching system'
      - id: spsa_investor_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_5.body_field_bit_40
        doc: 'Investor ID as assigned by CCASS for a Special Segregated Account (SPSA). Limited to maximum 6'
      - id: trade_date
        type: yyyymmdd_date
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_5.body_field_bit_41
        doc: 'Indicates date of trading day (Format: YYYYMMDD)'
  str_12_nullable:
    seq:
      - id: value
        size: 12
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_16_nullable:
    seq:
      - id: value
        size: 16
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_450_nullable:
    seq:
      - id: value
        size: 450
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_50_nullable:
    seq:
      - id: value
        size: 50
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_21_nullable:
    seq:
      - id: value
        size: 21
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_11_nullable:
    seq:
      - id: value
        size: 11
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_25_nullable:
    seq:
      - id: value
        size: 25
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  decimal_s8_8:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 100000000.0
  yyyymmdd_date:
    seq:
      - id: packed
        type: s4
    instances:
      year:
        value: packed / 10000
      month:
        value: packed / 100 % 100
      day:
        value: packed % 100

enums:
  message_type:
    0:
      id: 'heartbeat'
      doc: 'Heartbeat'
    1:
      id: 'test_request'
      doc: 'Test Request'
    2:
      id: 'resend_request'
      doc: 'Resend Request'
    3:
      id: 'reject'
      doc: 'Reject'
    4:
      id: 'sequence_reset'
      doc: 'Sequence Reset'
    5:
      id: 'logon'
      doc: 'Logon'
    6:
      id: 'logout'
      doc: 'Logout'
    7:
      id: 'lookup_request'
      doc: 'Lookup Request'
    8:
      id: 'lookup_response'
      doc: 'Lookup Response'
    9:
      id: 'business_message_reject'
      doc: 'Business Message Reject'
    10:
      id: 'execution_report'
      doc: 'Execution Report'
  type_of_service:
    2:
      id: 'drop_copy'
      doc: 'Drop Copy'
  protocol_type:
    1:
      id: 'binary'
      doc: 'Binary'
  status:
    0:
      id: 'accepted'
      doc: 'Accepted'
    1:
      id: 'rejected'
      doc: 'Rejected'
  lookup_reject_code:
    0:
      id: 'invalid_client'
      doc: 'Invalid Client'
    1:
      id: 'invalid_service_type'
      doc: 'Invalid service type'
    2:
      id: 'invalid_protocol'
      doc: 'Invalid Protocol'
    3:
      id: 'client_is_blocked'
      doc: 'Client is Blocked'
    4:
      id: 'other'
      doc: 'Other'
  session_status:
    0:
      id: 'session_active'
      doc: 'Session active'
    1:
      id: 'session_password_change'
      doc: 'Session password change'
    2:
      id: 'session_password_due_to_expire'
      doc: 'Session password due to expire'
    3:
      id: 'new_session_password_does_not_comply_with_the_policy'
      doc: 'New session password does not comply with the policy'
    4:
      id: 'session_logout_complete'
      doc: 'Session logout complete'
    5:
      id: 'invalid_username_or_password'
      doc: 'Invalid username or password'
    6:
      id: 'account_locked'
      doc: 'Account locked'
    7:
      id: 'logons_are_not_allowed_at_this_time'
      doc: 'Logons are not allowed at this time'
    8:
      id: 'password_expired'
      doc: 'Password expired'
    100:
      id: 'password_change_is_required'
      doc: 'Password change is required'
    101:
      id: 'other'
      doc: 'Other'
  test_message_indicator:
    0:
      id: 'no_production_mode'
      doc: 'No (Production Mode)'
    1:
      id: 'yes_test_mode'
      doc: 'Yes (Test Mode)'
  message_reject_code:
    1:
      id: 'required_field_missing'
      doc: 'Required field missing'
    2:
      id: 'field_not_defined_for_this_message'
      doc: 'Field not defined for this message'
    3:
      id: 'undefined_field'
      doc: 'Undefined field'
    4:
      id: 'field_specified_without_a_value'
      doc: 'Field specified without a value'
    5:
      id: 'value_is_incorrect_for_this_field'
      doc: 'Value is incorrect for this field'
    6:
      id: 'incorrect_data_format_for_value'
      doc: 'Incorrect data format for value'
    9:
      id: 'comp_id_problem'
      doc: 'Comp ID problem'
    11:
      id: 'invalid_message_type'
      doc: 'Invalid message type'
    13:
      id: 'field_appears_more_than_once'
      doc: 'Field appears more than once'
    99:
      id: 'other'
      doc: 'Other'
  gap_fill:
    0x4e:
      id: 'reset'
      doc: 'Reset'
    0x59:
      id: 'gap_fill'
      doc: 'Gap Fill'
  business_reject_code:
    0:
      id: 'other'
      doc: 'Other'
    3:
      id: 'unspecified_message_type'
      doc: 'Unspecified Message Type'
    4:
      id: 'application_not_available'
      doc: 'Application not available'
  security_id_source:
    8:
      id: 'exchange_symbol'
      doc: 'Exchange Symbol'
  side:
    1:
      id: 'buy'
      doc: 'Buy'
    2:
      id: 'sell'
      doc: 'Sell'
    5:
      id: 'sell_short'
      doc: 'Sell Short'
  order_type:
    2:
      id: 'limit'
      doc: 'Limit'
  tif:
    0:
      id: 'day_default'
      doc: 'Day (Default)'
  position_effect:
    1:
      id: 'close_applicable_only_if'
      doc: 'Close Applicable only if'
  order_capacity:
    1:
      id: 'agency'
      doc: 'Agency'
    2:
      id: 'principal'
      doc: 'Principal'
  order_status:
    0:
      id: 'new_field'
      doc: 'New'
    1:
      id: 'partially_filled'
      doc: 'Partially Filled'
    2:
      id: 'filled'
      doc: 'Filled'
    4:
      id: 'cancelled'
      doc: 'Cancelled'
    8:
      id: 'rejected'
      doc: 'Rejected'
    10:
      id: 'pending_new'
      doc: 'Pending New'
  exec_type:
    0x30:
      id: 'new_field'
      doc: 'New'
    0x34:
      id: 'cancel'
      doc: 'Cancel'
    0x38:
      id: 'reject'
      doc: 'Reject'
    0x41:
      id: 'pending_new'
      doc: 'Pending New'
    0x46:
      id: 'trade'
      doc: 'Trade'
  order_reject_code:
    3:
      id: 'order_exceed_limit'
      doc: 'Order Exceed Limit'
    6:
      id: 'duplicate_order'
      doc: 'Duplicate order'
    13:
      id: 'incorrect_qty'
      doc: 'Incorrect Qty'
    22:
      id: 'short_sell_not_permitted'
      doc: 'Short sell not permitted'
    99:
      id: 'other'
      doc: 'Other'
    101:
      id: 'price_exceeds_current_price_band_override_not_allowed'
      doc: 'Price exceeds current price band (override not allowed)'
  lot_type:
    2:
      id: 'round_lot'
      doc: 'Round Lot'
  exec_restatement_reason:
    8:
      id: 'market_operation_for_unsolicited_admin_system_cancel_an_order_or_trade'
      doc: 'Market Operation (for unsolicited admin / system cancel an order or trade)'
    99:
      id: 'other'
      doc: 'Other'
    105:
      id: 'cancel_due_to_broker_suspension'
      doc: 'Cancel due to Broker suspension'
    106:
      id: 'cancel_due_to_exchange_participant_suspension'
      doc: 'Cancel due to Exchange Participant suspension'
    107:
      id: 'system_cancel'
      doc: 'System Cancel'
    108:
      id: 'cancelled_by_home_market'
      doc: 'Cancelled by home market'
  match_type:
    4:
      id: 'auto_match'
      doc: 'Auto Match'
  copy_message_indicator:
    1:
      id: 'yes_field'
      doc: 'Yes'

