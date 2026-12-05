# ---------------------------------------------------------------------
# Kaitai struct definition for: Hkex ChinaConnect OrderEntry CccgBinary v1.4
#
# Protocol:
#   Organization: Hong Kong Exchanges and Clearing
#   Protocol: Order Entry
#   Encoding: China Connect Central Gateway Binary
#   Version: 1.4
#   Date: 6/2/2023
#   Specification: HKEX_CCCG_Binary_Trading_Interface_Specifications_v1_4.pdf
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
  id: hkex_chinaconnect_orderentry_cccgbinary_v1_4
  title: Hkex ChinaConnect OrderEntry CccgBinary v1.4
  license: MIT-0
  endian: le

doc: 'Hong Kong Exchanges and Clearing Hkex China Connect Order Entry CccgBinary v1.4'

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
            'message_type::new_order': new_order_single_message
            'message_type::cancel_request': cancel_order_message
            'message_type::execution_report': execution_report_message
            'message_type::business_message_reject': business_message_reject_message
            'message_type::party_entitlements_request': party_entitlement_request_message
            'message_type::party_entitlements_report': party_entitlement_report_message
            'message_type::throttle_entitlement_request': throttle_entitlement_request_message
            'message_type::throttle_entitlement_response': throttle_entitlement_response_message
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
        doc: 'Length of the message including all the fields in the message (i.e'
      - id: message_type
        type: u1
        enum: message_type
        doc: 'Defines the message type:'
      - id: sequence_number
        type: u4
        doc: 'Message sequence number applicable to the message'
      - id: possdup
        type: u1
        doc: 'Indicates possible retransmission of message with this sequence'
      - id: possresend
        type: u1
        doc: 'Indicates that message may contain information that has been'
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
        doc: 'The type of protocol required by the client in order to connect to'
  lookup_response_message:
    seq:
      - id: status
        type: u1
        enum: status
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Indicates whether the Lookup Request was accepted or rejected'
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
        doc: 'Indicates the next expected message sequence number by the'
      - id: session_status
        type: u1
        enum: session_status
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_3
        doc: 'Status of the Binary session. Required if the message is generated'
      - id: text
        type: text
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_4
        doc: 'Free Text'
      - id: test_message_indicator
        type: u1
        enum: test_message_indicator
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_5
        doc: 'The Test Message Indicator field will be used to indicate whether'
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
        doc: 'Status of the Binary session. Required if the message is generated'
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
        doc: 'Required if the Heat Beat is in response to a Test Request. The'
  test_request_message:
    seq:
      - id: test_request_id
        type: u2
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'A unique ID applicable to the Test Request'
  resend_request_message:
    seq:
      - id: start_sequence
        type: u4
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Sequence number of the first message expected to be resent'
      - id: end_sequence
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
        doc: 'Name of the field (as per the data dictionary) which caused the'
      - id: reference_sequence_number
        type: u4
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_4
        doc: 'Sequence number of the message which caused the rejection'
      - id: client_order_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_5
        doc: 'Client specified identifier of the order. Limited to maximum 8 digits'
  sequence_reset_message:
    seq:
      - id: gap_fill
        type: u1
        enum: gap_fill
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Indicates whether the sequence number is to be interpreted in a'
      - id: new_sequence_number
        type: u4
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'Indicates the sequence number of the next message to be sent by'
  new_order_single_message:
    seq:
      - id: client_order_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Client specified identifier of the order. Limited to maximum 8 digits'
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
        doc: 'The location ID of the Submitting Broker Limited to maximum 8 digits'
      - id: transaction_time
        type: str_25_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_6
        doc: 'The time at which the particular message was generated'
      - id: side
        type: u1
        enum: side
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_7
        doc: 'Side of the order:'
      - id: order_type
        type: u1
        enum: order_type
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_8
        doc: 'Order type applicable to the order'
      - id: price
        type: decimal_s8_8
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_9
        doc: 'Limit price of the order. Implied decimal with scale 1e-8'
      - id: order_quantity
        type: decimal_s8_8
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_10
        doc: 'Total order quantity of the order Limited to maximum. Implied decimal with scale 1e-8'
      - id: time_in_force_tif
        type: u1
        enum: time_in_force_tif
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_11
        doc: 'Time qualifier of the order. Absence of this field is interpreted as'
      - id: position_effect
        type: u1
        enum: position_effect
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_12
        doc: 'Indicates whether the resulting position after a trade should be an'
      - id: max_price_levels
        type: u1
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_14
        doc: 'The maximum number of price levels to trade through'
      - id: order_capacity
        type: u1
        enum: order_capacity
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_15
        doc: 'Designates the capacity of the firm placing the order'
      - id: text
        type: text
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_16
        doc: 'Free Text'
      - id: disclosure_instructions
        type: u2
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_18
        doc: 'Disclosure Instructions to convey'
      - id: spsa_investor_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_20
        doc: 'Investor ID as assigned by CCASS for a Special Segregated Account Limited to maximum 6 digits'
      - id: bcan
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_21
        doc: 'Identifier of the client assigned by CCEP/TTEP for Northbound'
  cancel_order_message:
    seq:
      - id: client_order_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Client specified identifier of the order. Limited to maximum 8 digits'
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
        doc: 'The location ID of the Submitting Broker Limited to maximum 8 digits'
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
        doc: 'Client Order ID of the order being amended or cancelled Limited to maximum 8 digits'
      - id: order_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_9
        doc: 'Order ID of the order'
      - id: text
        type: text
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_10
        doc: 'Free Text'
  execution_report_message:
    seq:
      - id: client_order_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Client specified identifier of the order. Limited to maximum 8 digits'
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
        doc: 'The location ID of the Submitting Broker Limited to maximum 8 digits'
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
        doc: 'Client Order ID of the order being amended or cancelled Limited to maximum 8 digits'
      - id: order_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_9
        doc: 'Order ID of the order'
      - id: owning_broker_id
        type: str_12_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_10
        doc: 'Order owner’s Broker ID as defined within the CCCG'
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
        doc: 'Total order quantity of the order Limited to maximum. Implied decimal with scale 1e-8'
      - id: tif
        type: u1
        enum: tif
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_1.body_field_bit_14
        doc: 'Time qualifier of the order. Absence of this field is interpreted as'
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
        doc: 'Unique Execution ID assigned by the system for each Execution'
      - id: order_status
        type: u1
        enum: order_status
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_2.body_field_bit_22
        doc: 'Order status after applying the transaction that is being'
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
        doc: 'Code to identify the reason for an Execution Report message with'
      - id: cancel_reject_code
        type: u2
        enum: cancel_reject_code
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_3.body_field_bit_29
        doc: 'The reject code indicating the reason for the cancel/amend rejects'
      - id: match_type
        type: u1
        enum: match_type
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_3.body_field_bit_30
        doc: 'The point in the matching process at which this trade was'
      - id: counterparty_broker_id
        type: str_12_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_3.body_field_bit_31
        doc: 'The Broker ID of the user sitting on the opposite side of the trade'
      - id: execution_quantity
        type: decimal_s8_8
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_4.body_field_bit_32
        doc: 'Execution Size. Implied decimal with scale 1e-8'
      - id: execution_price
        type: decimal_s8_8
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_4.body_field_bit_33
        doc: 'Execution price. Implied decimal with scale 1e-8'
      - id: trade_match_id
        type: str_25_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_4.body_field_bit_38
        doc: 'Identifier assigned to a trade by a matching system'
      - id: spsa_investor_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_5.body_field_bit_40
        doc: 'Investor ID as assigned by CCASS for a Special Segregated Account Limited to maximum 6 digits'
      - id: trade_date
        type: yyyymmdd_date
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_5.body_field_bit_41
        doc: 'Indicates the date of trading day (Format: YYYYMMDD)'
  business_message_reject_message:
    seq:
      - id: business_reject_code
        type: u2
        enum: business_reject_code
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Code specifying the reason for the rejection of the business'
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
        doc: 'Name of the field (as per the data dictionary) which caused the'
      - id: reference_sequence_number
        type: u4
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_4
        doc: 'Sequence number of the message which caused the rejection'
      - id: business_reject_reference_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_5
        doc: 'The value of the business-level “ID” field in the message being'
  party_entitlement_request_message:
    seq:
      - id: entitlement_request_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'A unique identifier assigned to the Party Entitlement Request'
  party_entitlement_report_message:
    seq:
      - id: entitlement_report_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'A unique ID assigned to the Party Entitlement Report by the'
      - id: entitlement_request_id
        type: str_21_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'A unique identifier assigned to the Party Entitlement Request'
      - id: request_result
        type: u2
        enum: request_result
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_2
        doc: 'Conditionally required if the Party Entitlement Report is in'
      - id: total_no_party_list
        type: u2
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_3
        doc: 'The total number of Broker IDs to be returned across all fragments'
      - id: last_fragment
        type: u1
        enum: last_fragment
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_4
        doc: 'Indicates whether this message is that last in a sequence of'
      - id: broker_id
        type: str_12_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_5
        doc: 'The Broker ID of the User As allocated by HKEX'
      - id: no_entitlements_block
        type: no_entitlements_block
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_6
        doc: 'No Entitlements and its entries: the count leads, so the entries can read it at a fixed distance'
  no_entitlements_block:
    seq:
      - id: num_entitlements_group
        type: u2
        doc: 'The number of entitlements attached to a Broker ID specified in'
      - id: entitlements_group
        type: entitlements_group
        repeat: expr
        repeat-expr: num_entitlements_group
        doc: 'One entry of the No Entitlements repeating block'
  entitlements_group:
    seq:
      - id: no_entitlements_body_fields_presence_map
        type: no_entitlements_body_fields_presence_map
        doc: 'Bitmap of the fields and nested repeating blocks present in this entry'
      - id: entitlement_type
        type: u1
        enum: entitlement_type
        if: no_entitlements_body_fields_presence_map.entitlement_presence_byte_0.entitlement_bit_0
        doc: 'Absence of this field indicates the meaning of the entitlement is'
      - id: entitlement_indicator
        type: u1
        enum: entitlement_indicator
        if: no_entitlements_body_fields_presence_map.entitlement_presence_byte_0.entitlement_bit_1
        doc: 'Determines if the party is entitled for the specified Entitlement'
      - id: no_market_segments_block
        type: no_market_segments_block
        if: no_entitlements_body_fields_presence_map.entitlement_presence_byte_0.entitlement_bit_2
        doc: 'No Market Segments and its entries: the count leads, so the entries can read it at a fixed distance'
      - id: entitlement_id
        type: str_21_nullable
        if: no_entitlements_body_fields_presence_map.entitlement_presence_byte_0.entitlement_bit_3
        doc: 'Unique identifier for a specific Entitlement Group instance'
  no_entitlements_body_fields_presence_map:
    seq:
      - id: entitlement_presence_byte_0
        type: entitlement_presence_byte_0
        doc: 'Byte 0 of the No Entitlements Body Fields Presence Map, its most significant bit first'
      - id: entitlement_presence_byte_1
        type: entitlement_presence_byte_1
        doc: 'Byte 1 of the No Entitlements Body Fields Presence Map, its most significant bit first'
  entitlement_presence_byte_0:
    meta:
      bit-endian: le
    seq:
      - id: entitlement_bit_0
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_1
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_2
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_3
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_4
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_5
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_6
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_7
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
  entitlement_presence_byte_1:
    meta:
      bit-endian: le
    seq:
      - id: entitlement_bit_8
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_9
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_10
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_11
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_12
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_13
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_14
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
      - id: entitlement_bit_15
        type: b1
        doc: 'Presence of the field at this position of the No Entitlements Body Fields Presence Map'
  no_market_segments_block:
    seq:
      - id: num_market_segments_group
        type: u2
        doc: 'Number of market segments in entitlement scope'
      - id: market_segments_group
        type: market_segments_group
        repeat: expr
        repeat-expr: num_market_segments_group
        doc: 'One entry of the No Market Segments repeating block'
  market_segments_group:
    seq:
      - id: no_market_segment_scope_group_presence_map
        type: no_market_segment_scope_group_presence_map
        doc: 'Bitmap of the fields and nested repeating blocks present in this entry'
      - id: market_segment_id
        type: str
        size: 20
        encoding: ASCII
        if: no_market_segment_scope_group_presence_map.market_segment_presence_byte_0.market_segment_bit_0
        doc: 'Identifies a market / market segment in the entitlement scope:'
  no_market_segment_scope_group_presence_map:
    seq:
      - id: market_segment_presence_byte_0
        type: market_segment_presence_byte_0
        doc: 'Byte 0 of the No Market Segment Scope Group Presence Map, its most significant bit first'
      - id: market_segment_presence_byte_1
        type: market_segment_presence_byte_1
        doc: 'Byte 1 of the No Market Segment Scope Group Presence Map, its most significant bit first'
  market_segment_presence_byte_0:
    meta:
      bit-endian: le
    seq:
      - id: market_segment_bit_0
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_1
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_2
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_3
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_4
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_5
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_6
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_7
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
  market_segment_presence_byte_1:
    meta:
      bit-endian: le
    seq:
      - id: market_segment_bit_8
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_9
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_10
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_11
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_12
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_13
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_14
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
      - id: market_segment_bit_15
        type: b1
        doc: 'Presence of the field at this position of the No Market Segment Scope Group Presence Map'
  throttle_entitlement_request_message:
    seq:
      - id: user_request_id
        type: str_20_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Unique identifier assigned for the User Request message'
      - id: user_request_type
        type: u1
        enum: user_request_type
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'Indicates the action required:'
      - id: user_name
        type: str_50_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_2
        doc: 'Any free format text for user identification'
  throttle_entitlement_response_message:
    seq:
      - id: user_request_id
        type: str_20_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_0
        doc: 'Unique identifier assigned for the User Request message'
      - id: user_name
        type: str_50_nullable
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_1
        doc: 'Any free format text for user identification'
      - id: no_throttles_block
        type: no_throttles_block
        if: _parent.message_header.body_fields_presence_map.body_field_presence_byte_0.body_field_bit_2
        doc: 'No Throttles and its entries: the count leads, so the entries can read it at a fixed distance'
  no_throttles_block:
    seq:
      - id: num_throttles_group
        type: u2
        doc: 'The number of Throttles to follow in the User Response message'
      - id: throttles_group
        type: throttles_group
        repeat: expr
        repeat-expr: num_throttles_group
        doc: 'One entry of the No Throttles repeating block'
  throttles_group:
    seq:
      - id: no_throttles_body_fields_presence_map
        type: no_throttles_body_fields_presence_map
        doc: 'Bitmap of the fields and nested repeating blocks present in this entry'
      - id: throttle_action
        type: u1
        enum: throttle_action
        if: no_throttles_body_fields_presence_map.throttle_presence_byte_0.throttle_bit_0
        doc: 'Indicates the action to be taken should the throttle limit be'
      - id: throttle_type
        type: u1
        enum: throttle_type
        if: no_throttles_body_fields_presence_map.throttle_presence_byte_0.throttle_bit_1
        doc: 'The type of throttle:'
      - id: throttle_no_messages
        type: u4
        if: no_throttles_body_fields_presence_map.throttle_presence_byte_0.throttle_bit_2
        doc: 'The maximum number of messages allowed by the throttle'
      - id: throttle_time_interval
        type: u2
        if: no_throttles_body_fields_presence_map.throttle_presence_byte_0.throttle_bit_3
        doc: 'Indicates the interval of time in which the Throttle No Messages'
      - id: throttle_time_unit
        type: u1
        enum: throttle_time_unit
        if: no_throttles_body_fields_presence_map.throttle_presence_byte_0.throttle_bit_4
        doc: 'Indicates the unit in which Throttle Time Interval is expressed:'
  no_throttles_body_fields_presence_map:
    seq:
      - id: throttle_presence_byte_0
        type: throttle_presence_byte_0
        doc: 'Byte 0 of the No Throttles Body Fields Presence Map, its most significant bit first'
      - id: throttle_presence_byte_1
        type: throttle_presence_byte_1
        doc: 'Byte 1 of the No Throttles Body Fields Presence Map, its most significant bit first'
  throttle_presence_byte_0:
    meta:
      bit-endian: le
    seq:
      - id: throttle_bit_0
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_1
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_2
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_3
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_4
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_5
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_6
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_7
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
  throttle_presence_byte_1:
    meta:
      bit-endian: le
    seq:
      - id: throttle_bit_8
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_9
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_10
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_11
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_12
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_13
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_14
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
      - id: throttle_bit_15
        type: b1
        doc: 'Presence of the field at this position of the No Throttles Body Fields Presence Map'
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
  str_20_nullable:
    seq:
      - id: value
        size: 20
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0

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
    11:
      id: 'new_order'
      doc: 'New Order'
    13:
      id: 'cancel_request'
      doc: 'Cancel Request'
    25:
      id: 'throttle_entitlement_request'
      doc: 'Throttle Entitlement Request'
    26:
      id: 'throttle_entitlement_response'
      doc: 'Throttle Entitlement Response'
    27:
      id: 'party_entitlements_request'
      doc: 'Party Entitlements Request'
    28:
      id: 'party_entitlements_report'
      doc: 'Party Entitlements Report'
  type_of_service:
    1:
      id: 'order_input'
      doc: 'Order Input'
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
      id: 'value_is_incorrect_out_of_range_for_this_field'
      doc: 'Value is incorrect (out of range) for this field'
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
  time_in_force_tif:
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
  tif:
    0:
      id: 'day_default'
      doc: 'Day (Default)'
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
    6:
      id: 'pending_cancel'
      doc: 'Pending Cancel'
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
    0x36:
      id: 'pending_cancel'
      doc: 'Pending Cancel'
    0x38:
      id: 'reject'
      doc: 'Reject'
    0x41:
      id: 'pending_new'
      doc: 'Pending New'
    0x46:
      id: 'trade'
      doc: 'Trade'
    0x58:
      id: 'cancel_reject'
      doc: 'Cancel Reject'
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
      id: 'market_operation'
      doc: 'Market Operation'
    99:
      id: 'other_default'
      doc: 'Other (default)'
    105:
      id: 'cancel_due_to_broker_suspended'
      doc: 'Cancel due to Broker suspended'
    106:
      id: 'cancel_due_to_exchange_participant_suspended'
      doc: 'Cancel due to Exchange Participant suspended'
    107:
      id: 'system_cancel'
      doc: 'System Cancel'
    108:
      id: 'cancelled_by_home_market'
      doc: 'Cancelled by home market'
  cancel_reject_code:
    0:
      id: 'too_late_to_cancel'
      doc: 'Too late to cancel'
    1:
      id: 'unknown_order'
      doc: 'Unknown Order'
    3:
      id: 'order_already_in_pending_cancel_status'
      doc: 'Order already in Pending Cancel status'
    6:
      id: 'duplicate_client_order_id_received'
      doc: 'Duplicate Client Order ID received'
    99:
      id: 'other_default'
      doc: 'Other (Default)'
  match_type:
    4:
      id: 'auto_match'
      doc: 'Auto Match'
  business_reject_code:
    0:
      id: 'other'
      doc: 'Other'
    1:
      id: 'unknown_id'
      doc: 'Unknown ID'
    2:
      id: 'unknown_security'
      doc: 'Unknown Security'
    3:
      id: 'unspecified_message_type'
      doc: 'Unspecified Message Type'
    4:
      id: 'application_not_available'
      doc: 'Application not available'
    5:
      id: 'conditionally_required_field_missing'
      doc: 'Conditionally required field missing'
    8:
      id: 'throttle_limit_exceeded'
      doc: 'Throttle Limit exceeded'
  request_result:
    0:
      id: 'valid_request'
      doc: 'Valid Request'
    1:
      id: 'invalid_or_unsupported_request'
      doc: 'Invalid or unsupported request'
    2:
      id: 'no_data_found_that_match_selection_criteria'
      doc: 'No data found that match selection criteria'
    3:
      id: 'not_authorized_to_retrieve_data'
      doc: 'Not authorized to retrieve data'
    4:
      id: 'data_temporarily_unavailable'
      doc: 'Data temporarily unavailable'
    5:
      id: 'request_for_data_not_supported'
      doc: 'Request for data not supported'
    99:
      id: 'other'
      doc: 'Other'
  last_fragment:
    0:
      id: 'no_field'
      doc: 'No'
    1:
      id: 'yes_field'
      doc: 'Yes'
  entitlement_type:
    0:
      id: 'trade'
      doc: 'Trade'
  entitlement_indicator:
    0:
      id: 'no_field'
      doc: 'No'
    1:
      id: 'yes_field'
      doc: 'Yes'
  user_request_type:
    5:
      id: 'request_throttle_limit'
      doc: 'Request Throttle Limit'
  throttle_action:
    2:
      id: 'rejected'
      doc: 'Rejected'
  throttle_type:
    0:
      id: 'inbound_rate_absolute_throttle_rate'
      doc: 'Inbound Rate (Absolute Throttle Rate)'
  throttle_time_unit:
    0:
      id: 'seconds_default_if_nor_specified'
      doc: 'Seconds(default if nor specified)'

