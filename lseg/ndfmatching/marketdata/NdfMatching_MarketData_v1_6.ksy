# ---------------------------------------------------------------------
# Kaitai struct definition for: Lseg NdfMatching MarketData Sbe v1.6
#
# Protocol:
#   Organization: London Stock Exchange
#   Protocol: Market Data
#   Encoding: Simple Binary Encoding
#   Version: 1.6
#   Date: 2/5/2025
#   Specification: LSEG-NDF-Matching-Market-Data-API-Spec-v1.6.pdf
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
  id: lseg_ndfmatching_marketdata_sbe_v1_6
  title: Lseg NdfMatching MarketData Sbe v1.6
  license: MIT-0
  endian: be

doc: 'London Stock Exchange LSEG NDF Matching Market Data Sbe v1.6'
doc-ref: https://developers.lseg.com/en/api-catalog/fx-venues/fx-market-data/documentation

seq:
  - id: message
    type: message_struct
    repeat: eos
    doc: 'One Simple Open Framing Header framed Sbe message'

types:
  message_struct:
    seq:
      - id: sof_header
        type: sof_header
        doc: 'Simple Open Framing Header'
      - id: sbe_header
        type: sbe_header
        doc: 'Simple Binary Encoding Header'
      - id: payload
        size: sof_header.message_length - 18
        type:
          switch-on: sbe_header.template_id
          cases:
            'template_id::negotiate_message': negotiate_message
            'template_id::establish_message': establish_message
            'template_id::session_reject_message': session_reject_message
            'template_id::terminate_message': terminate_message
            'template_id::heartbeat_message': heartbeat_message
            'template_id::topic_message': topic_message
            'template_id::context_message': context_message
            'template_id::finished_sending_message': finished_sending_message
            'template_id::security_definition_request_message': security_definition_request_message
            'template_id::market_data_request_message': market_data_request_message
            'template_id::market_data_request_rejection_message': market_data_request_rejection_message
            'template_id::security_definition_message': security_definition_message
            'template_id::market_data_snapshot_full_refresh_message': market_data_snapshot_full_refresh_message
            'template_id::market_data_incremental_refresh_message': market_data_incremental_refresh_message
            'template_id::security_status_message': security_status_message
            'template_id::end_of_conflation_message': end_of_conflation_message
            'template_id::encrypted_wrap_message': encrypted_wrap_message
  sof_header:
    seq:
      - id: message_length
        type: u4
        doc: 'Total message length'
      - id: encoding_type
        type: u2
        enum: encoding_type
        doc: 'Always Big Endian, represented by unicode char 0x5BE0'
  sbe_header:
    seq:
      - id: block_length
        type: u2
        doc: 'blockLength'
      - id: template_id
        type: u2
        enum: template_id
        doc: 'Identifier of the message type'
      - id: schema_id
        type: u2
        doc: 'Specific to the XML schema file'
      - id: version
        type: u2
        doc: 'References the schema version'
      - id: num_groups
        type: u2
        doc: 'numGroups'
      - id: num_var_data_fields
        type: u2
        doc: 'numVarDataFields'
  negotiate_message:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'MessageType'
      - id: session_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'SessionID'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp. Nanoseconds since Unix epoch'
      - id: flow
        type: u1
        enum: flow
        doc: 'Flow'
      - id: credentials
        type: credentials
        doc: 'NegotiateMessage'
      - id: block_extension
        size: _parent.sbe_header.block_length - 71
        doc: 'Bytes the stated block holds beyond the 71 this version reads'
  credentials:
    seq:
      - id: user_name
        type: str
        size: 11
        encoding: ASCII
        doc: 'UserName'
      - id: password
        type: str_15_nullable
        doc: 'Password. Nullable, No Value = 0'
      - id: new_password
        type: str_15_nullable
        doc: 'NewPassword. Nullable, No Value = 0'
  establish_message:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'MessageType'
      - id: session_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'SessionID'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp. Nanoseconds since Unix epoch'
      - id: keep_alive_interval
        type: u4
        doc: 'KeepAliveInterval'
      - id: block_extension
        size: _parent.sbe_header.block_length - 33
        doc: 'Bytes the stated block holds beyond the 33 this version reads'
  session_reject_message:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'MessageType'
      - id: session_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'SessionID'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp. Nanoseconds since Unix epoch'
      - id: reject_code
        type: u1
        enum: reject_code
        doc: 'RejectCode'
      - id: block_extension
        size: _parent.sbe_header.block_length - 30
        doc: 'Bytes the stated block holds beyond the 30 this version reads'
      - id: reason
        type: reason
        doc: 'Reason data struct'
  reason:
    seq:
      - id: len_reason_data
        type: u2
      - id: reason_data
        type: str
        size: len_reason_data
        encoding: ASCII
        if: len_reason_data > 0
  terminate_message:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'MessageType'
      - id: session_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'SessionID'
      - id: termination_code
        type: u1
        enum: termination_code
        doc: 'TerminationCode'
      - id: block_extension
        size: _parent.sbe_header.block_length - 22
        doc: 'Bytes the stated block holds beyond the 22 this version reads'
      - id: reason
        type: reason
        doc: 'Reason data struct'
  heartbeat_message:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'MessageType'
      - id: block_extension
        size: _parent.sbe_header.block_length - 1
        doc: 'Bytes the stated block holds beyond the 1 this version reads'
  topic_message:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'MessageType'
      - id: session_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'SessionID'
      - id: flow
        type: u1
        enum: flow
        doc: 'Flow'
      - id: classification
        type: classification
        doc: 'TopicMessage'
      - id: block_extension
        size: _parent.sbe_header.block_length - 24
        doc: 'Bytes the stated block holds beyond the 24 this version reads'
  classification:
    seq:
      - id: md_partition_id
        type: u1
        doc: 'MDPartitionID'
      - id: md_instance_id
        type: u1
        doc: 'MDInstanceID'
  context_message:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'MessageType'
      - id: session_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'SessionID'
      - id: next_seq_no
        type: u8
        doc: 'NextSeqNo'
      - id: block_extension
        size: _parent.sbe_header.block_length - 29
        doc: 'Bytes the stated block holds beyond the 29 this version reads'
  finished_sending_message:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'MessageType'
      - id: session_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'SessionID'
      - id: last_seq_no
        type: u8
        doc: 'LastSeqNo'
      - id: block_extension
        size: _parent.sbe_header.block_length - 29
        doc: 'Bytes the stated block holds beyond the 29 this version reads'
  security_definition_request_message:
    seq:
      - id: security_req_id
        type: str
        size: 8
        encoding: ASCII
        doc: 'SecurityReqID'
      - id: subscription_request_type_subscription_request_type_enum_sec_def
        type: u1
        enum: subscription_request_type_subscription_request_type_enum_sec_def
        doc: 'SubscriptionRequestType'
      - id: security_request_type
        type: u1
        enum: security_request_type
        doc: 'SecurityRequestType'
      - id: block_extension
        size: _parent.sbe_header.block_length - 10
        doc: 'Bytes the stated block holds beyond the 10 this version reads'
  market_data_request_message:
    seq:
      - id: md_req_id
        type: str
        size: 8
        encoding: ASCII
        doc: 'MDReqID'
      - id: subscription_request_type_subscription_request_type_enum
        type: u1
        enum: subscription_request_type_subscription_request_type_enum
        doc: 'SubscriptionRequestType'
      - id: block_extension
        size: _parent.sbe_header.block_length - 9
        doc: 'Bytes the stated block holds beyond the 9 this version reads'
      - id: market_data_request_message_m_d_entry_type_grp_groups
        type: market_data_request_message_m_d_entry_type_grp_groups
        doc: 'MDEntryTypeGrp Block'
      - id: market_data_request_message_related_sym_grp_groups
        type: market_data_request_message_related_sym_grp_groups
        doc: 'RelatedSymGrp Block'
  market_data_request_message_m_d_entry_type_grp_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'groupSizeEncoding'
      - id: market_data_request_message_m_d_entry_type_grp_group
        type: market_data_request_message_m_d_entry_type_grp_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'MDEntryTypeGrp'
  group_size_encoding:
    seq:
      - id: block_length
        type: u2
        doc: 'blockLength'
      - id: num_in_group
        type: u2
        doc: 'numInGroup'
      - id: num_groups
        type: u2
        doc: 'numGroups'
      - id: num_var_data_fields
        type: u2
        doc: 'numVarDataFields'
  market_data_request_message_m_d_entry_type_grp_group:
    seq:
      - id: md_entry_type_optional
        type: u1
        enum: md_entry_type_optional
        doc: 'MDEntryType. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 1
        doc: 'Bytes the stated block holds beyond the 1 this version reads'
  market_data_request_message_related_sym_grp_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'groupSizeEncoding'
      - id: market_data_request_message_related_sym_grp_group
        type: market_data_request_message_related_sym_grp_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'RelatedSymGrp'
  market_data_request_message_related_sym_grp_group:
    seq:
      - id: security_id_optional
        type: str_10_nullable
        doc: 'SecurityID. Nullable, No Value = 0'
      - id: screened_md_request_type
        type: u1_nullable
        doc: 'ScreenedMDRequestType. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 11
        doc: 'Bytes the stated block holds beyond the 11 this version reads'
  market_data_request_rejection_message:
    seq:
      - id: md_req_id
        type: str
        size: 8
        encoding: ASCII
        doc: 'MDReqID'
      - id: block_extension
        size: _parent.sbe_header.block_length - 8
        doc: 'Bytes the stated block holds beyond the 8 this version reads'
      - id: md_req_rej_reason
        type: md_req_rej_reason
        doc: 'MDReqRejReason data struct'
  md_req_rej_reason:
    seq:
      - id: len_md_req_rej_reason_data
        type: u2
      - id: md_req_rej_reason_data
        type: str
        size: len_md_req_rej_reason_data
        encoding: ASCII
        if: len_md_req_rej_reason_data > 0
  security_definition_message:
    seq:
      - id: appl_id
        type: str
        size: 8
        encoding: ASCII
        doc: 'ApplID'
      - id: appl_seq_no
        type: u8_nullable
        doc: 'ApplSeqNo. Nullable, No Value = 18446744073709551615'
      - id: last_rpt_requested
        type: u1_nullable
        doc: 'LastRptRequested. Nullable, No Value = 255'
      - id: security_status
        type: u1
        enum: security_status
        doc: 'SecurityStatus. Nullable, No Value = 0'
      - id: security_type
        type: str_8_nullable
        doc: 'SecurityType. Nullable, No Value = 0'
      - id: settl_type
        type: str_4_nullable
        doc: 'SettlType. Nullable, No Value = 0'
      - id: settl_date
        type: epoch_date_u2_nullable
        doc: 'SettlDate. Days since Unix epoch. Nullable, No Value = 65535'
      - id: fixing_date
        type: epoch_date_u2_nullable
        doc: 'FixingDate. Days since Unix epoch. Nullable, No Value = 65535'
      - id: currency_1
        type: str_3_nullable
        doc: 'Currency1. Nullable, No Value = 0'
      - id: currency_2
        type: str_3_nullable
        doc: 'Currency2. Nullable, No Value = 0'
      - id: symbol
        type: str_7_nullable
        doc: 'Symbol. Nullable, No Value = 0'
      - id: book_depth_price_threshold
        type: decimal_s8_4_nullable
        doc: 'BookDepthPriceThreshold. Implied decimal with scale 1e-4. Nullable, No Value = -9223372036854775808'
      - id: depth_of_book
        type: u4_nullable
        doc: 'DepthOfBook. Nullable, No Value = 4294967295'
      - id: md_primary_port
        type: u2_nullable
        doc: 'MDPrimaryPort. Nullable, No Value = 65535'
      - id: md_secondary_port
        type: u2_nullable
        doc: 'MDSecondaryPort. Nullable, No Value = 65535'
      - id: min_qty
        type: decimal_s8_2_nullable
        doc: 'MinQty. Implied decimal with scale 1e-2. Nullable, No Value = -9223372036854775808'
      - id: lot_size
        type: decimal_s8_2_nullable
        doc: 'LotSize. Implied decimal with scale 1e-2. Nullable, No Value = -9223372036854775808'
      - id: ex_destination
        type: u1
        enum: ex_destination
        doc: 'ExDestination'
      - id: market_segment_id
        type: u1
        enum: market_segment_id
        doc: 'MarketSegmentID'
      - id: md_sub_book_type_optional
        type: u1_nullable
        doc: 'MDSubBookType. Nullable, No Value = 255'
      - id: security_response_type
        type: u1
        enum: security_response_type
        doc: 'SecurityResponseType. Nullable, No Value = 0'
      - id: security_reject_reason
        type: u1
        enum: security_reject_reason
        doc: 'SecurityRejectReason. Nullable, No Value = 0'
      - id: timed_order_min_duration
        type: u4_nullable
        doc: 'TimedOrderMinDuration. Nullable, No Value = 4294967295'
      - id: timed_order_max_duration
        type: u4_nullable
        doc: 'TimedOrderMaxDuration. Nullable, No Value = 4294967295'
      - id: minimum_quote_life
        type: u4_nullable
        doc: 'MinimumQuoteLife. Nullable, No Value = 4294967295'
      - id: min_iceberg_order_tip_size
        type: decimal_s8_2_nullable
        doc: 'MinIcebergOrderTipSize. Implied decimal with scale 1e-2. Nullable, No Value = -9223372036854775808'
      - id: max_iceberg_order_tip_size
        type: decimal_s8_2_nullable
        doc: 'MaxIcebergOrderTipSize. Implied decimal with scale 1e-2. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.sbe_header.block_length - 112
        doc: 'Bytes the stated block holds beyond the 112 this version reads'
      - id: security_definition_message_rate_precision_grp_groups
        type: security_definition_message_rate_precision_grp_groups
        doc: 'RatePrecisionGrp Block'
      - id: security_definition_message_sec_alt_i_d_grp_groups
        type: security_definition_message_sec_alt_i_d_grp_groups
        doc: 'SecAltIDGrp Block'
      - id: security_definition_message_legs_grp_groups
        type: security_definition_message_legs_grp_groups
        doc: 'LegsGrp Block'
      - id: security_definition_message_iceberg_tip_delay_grp_groups
        type: security_definition_message_iceberg_tip_delay_grp_groups
        doc: 'IcebergTipDelayGrp Block'
  security_definition_message_rate_precision_grp_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'groupSizeEncoding'
      - id: security_definition_message_rate_precision_grp_group
        type: security_definition_message_rate_precision_grp_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'RatePrecisionGrp'
  security_definition_message_rate_precision_grp_group:
    seq:
      - id: minimum_value
        type: decimal_s8_8_nullable
        doc: 'MinimumValue. Implied decimal with scale 1e-8. Nullable, No Value = -9223372036854775808'
      - id: maximum_value
        type: decimal_s8_8_nullable
        doc: 'MaximumValue. Implied decimal with scale 1e-8. Nullable, No Value = -9223372036854775808'
      - id: rate_precision
        type: s8_nullable
        doc: 'RatePrecision. Nullable, No Value = -9223372036854775808'
      - id: right_dps
        type: u1_nullable
        doc: 'RightDps. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 25
        doc: 'Bytes the stated block holds beyond the 25 this version reads'
  security_definition_message_sec_alt_i_d_grp_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'groupSizeEncoding'
      - id: security_definition_message_sec_alt_i_d_grp_group
        type: security_definition_message_sec_alt_i_d_grp_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'SecAltIDGrp'
  security_definition_message_sec_alt_i_d_grp_group:
    seq:
      - id: security_alt_id
        type: str_12_nullable
        doc: 'SecurityAltID. Nullable, No Value = 0'
      - id: security_alt_id_source
        type: u1
        enum: security_alt_id_source
        doc: 'SecurityAltIDSource. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 13
        doc: 'Bytes the stated block holds beyond the 13 this version reads'
  security_definition_message_legs_grp_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'groupSizeEncoding'
      - id: security_definition_message_legs_grp_group
        type: security_definition_message_legs_grp_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'LegsGrp'
  security_definition_message_legs_grp_group:
    seq:
      - id: leg_id
        type: u1_nullable
        doc: 'LegID. Nullable, No Value = 255'
      - id: leg_settl_type
        type: str_4_nullable
        doc: 'LegSettlType. Nullable, No Value = 0'
      - id: leg_settl_date
        type: epoch_date_u2_nullable
        doc: 'LegSettlDate. Days since Unix epoch. Nullable, No Value = 65535'
      - id: leg_security_id
        type: str_12_nullable
        doc: 'LegSecurityID. Nullable, No Value = 0'
      - id: leg_security_id_source
        type: u1
        enum: leg_security_id_source
        doc: 'LegSecurityIDSource. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 20
        doc: 'Bytes the stated block holds beyond the 20 this version reads'
  security_definition_message_iceberg_tip_delay_grp_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'groupSizeEncoding'
      - id: security_definition_message_iceberg_tip_delay_grp_group
        type: security_definition_message_iceberg_tip_delay_grp_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'IcebergTipDelayGrp'
  security_definition_message_iceberg_tip_delay_grp_group:
    seq:
      - id: iceberg_tip_delay_id
        type: str_10_nullable
        doc: 'IcebergTipDelayID. Nullable, No Value = 0'
      - id: min_replenish_delay
        type: s4_nullable
        doc: 'MinReplenishDelay. Nullable, No Value = -2147483648'
      - id: max_replenish_delay
        type: s4_nullable
        doc: 'MaxReplenishDelay. Nullable, No Value = -2147483648'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 18
        doc: 'Bytes the stated block holds beyond the 18 this version reads'
  market_data_snapshot_full_refresh_message:
    seq:
      - id: appl_id
        type: str
        size: 8
        encoding: ASCII
        doc: 'ApplID'
      - id: book_state_id
        type: u8_nullable
        doc: 'BookStateID. Nullable, No Value = 18446744073709551615'
      - id: conflation_id_optional
        type: u8_nullable
        doc: 'ConflationID. Nullable, No Value = 18446744073709551615'
      - id: last_fragment
        type: u1_nullable
        doc: 'LastFragment. Nullable, No Value = 255'
      - id: security_id_optional
        type: str_10_nullable
        doc: 'SecurityID. Nullable, No Value = 0'
      - id: md_sub_book_type_optional
        type: u1_nullable
        doc: 'MDSubBookType. Nullable, No Value = 255'
      - id: security_type
        type: str_8_nullable
        doc: 'SecurityType. Nullable, No Value = 0'
      - id: md_security_trading_status_optional
        type: u1_nullable
        doc: 'MDSecurityTradingStatus. Nullable, No Value = 255'
      - id: md_halt_reason
        type: u1_nullable
        doc: 'MDHaltReason. Nullable, No Value = 255'
      - id: credit_state_id
        type: u8_nullable
        doc: 'CreditStateID. Nullable, No Value = 18446744073709551615'
      - id: message_event_source
        type: u1_nullable
        doc: 'MessageEventSource. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.sbe_header.block_length - 55
        doc: 'Bytes the stated block holds beyond the 55 this version reads'
      - id: market_data_snapshot_full_refresh_message_m_d_entries_groups
        type: market_data_snapshot_full_refresh_message_m_d_entries_groups
        doc: 'MDEntries Block'
  market_data_snapshot_full_refresh_message_m_d_entries_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'groupSizeEncoding'
      - id: market_data_snapshot_full_refresh_message_m_d_entries_group
        type: market_data_snapshot_full_refresh_message_m_d_entries_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'MDEntries'
  market_data_snapshot_full_refresh_message_m_d_entries_group:
    seq:
      - id: md_entry_type
        type: u1
        enum: md_entry_type
        doc: 'MDEntryType'
      - id: md_entry_id
        type: str_20_nullable
        doc: 'MDEntryID. Nullable, No Value = 0'
      - id: md_entry_px
        type: decimal_s8_8_nullable
        doc: 'MDEntryPx. Implied decimal with scale 1e-8. Nullable, No Value = -9223372036854775808'
      - id: md_entry_size
        type: decimal_s8_2_nullable
        doc: 'MDEntrySize. Implied decimal with scale 1e-2. Nullable, No Value = -9223372036854775808'
      - id: md_entry_time
        type: nanosecond_timestamp_nullable
        doc: 'MDEntryTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: number_of_orders
        type: u4_nullable
        doc: 'NumberOfOrders. Nullable, No Value = 4294967295'
      - id: md_entry_position_no
        type: u4_nullable
        doc: 'MDEntryPositionNo. Nullable, No Value = 4294967295'
      - id: md_price_level
        type: u4_nullable
        doc: 'MDPriceLevel. Nullable, No Value = 4294967295'
      - id: aggressor_side
        type: u1
        enum: aggressor_side
        doc: 'AggressorSide. Nullable, No Value = 0'
      - id: screened_md_type
        type: u1_nullable
        doc: 'ScreenedMDType. Nullable, No Value = 255'
      - id: ord_p_fill
        type: u1_nullable
        doc: 'OrdPFill. Nullable, No Value = 255'
      - id: md_entry_calculation_period
        type: s4_nullable
        doc: 'MDEntryCalculationPeriod. Nullable, No Value = -2147483648'
      - id: md_entry_closing_time
        type: nanosecond_timestamp_nullable
        doc: 'MDEntryClosingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: credit_code
        type: str_4_nullable
        doc: 'CreditCode. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 76
        doc: 'Bytes the stated block holds beyond the 76 this version reads'
      - id: market_data_snapshot_full_refresh_message_parties_groups
        type: market_data_snapshot_full_refresh_message_parties_groups
        doc: 'Parties Block'
  market_data_snapshot_full_refresh_message_parties_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'groupSizeEncoding'
      - id: market_data_snapshot_full_refresh_message_parties_group
        type: market_data_snapshot_full_refresh_message_parties_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'Parties'
  market_data_snapshot_full_refresh_message_parties_group:
    seq:
      - id: party_id
        type: str_8_nullable
        doc: 'PartyID. Nullable, No Value = 0'
      - id: party_id_source
        type: u1
        enum: party_id_source
        doc: 'PartyIDSource. Nullable, No Value = 0'
      - id: party_role
        type: u1_nullable
        doc: 'PartyRole. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 10
        doc: 'Bytes the stated block holds beyond the 10 this version reads'
  market_data_incremental_refresh_message:
    seq:
      - id: appl_id
        type: str
        size: 8
        encoding: ASCII
        doc: 'ApplID'
      - id: book_state_id
        type: u8_nullable
        doc: 'BookStateID. Nullable, No Value = 18446744073709551615'
      - id: conflation_id_optional
        type: u8_nullable
        doc: 'ConflationID. Nullable, No Value = 18446744073709551615'
      - id: credit_state_id
        type: u8_nullable
        doc: 'CreditStateID. Nullable, No Value = 18446744073709551615'
      - id: message_event_source
        type: u1_nullable
        doc: 'MessageEventSource. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.sbe_header.block_length - 33
        doc: 'Bytes the stated block holds beyond the 33 this version reads'
      - id: market_data_incremental_refresh_message_m_d_inc_grp_groups
        type: market_data_incremental_refresh_message_m_d_inc_grp_groups
        doc: 'MDIncGrp Block'
  market_data_incremental_refresh_message_m_d_inc_grp_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'groupSizeEncoding'
      - id: market_data_incremental_refresh_message_m_d_inc_grp_group
        type: market_data_incremental_refresh_message_m_d_inc_grp_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'MDIncGrp'
  market_data_incremental_refresh_message_m_d_inc_grp_group:
    seq:
      - id: md_update_action
        type: u1
        enum: md_update_action
        doc: 'MDUpdateAction'
      - id: md_sub_book_type_optional
        type: u1_nullable
        doc: 'MDSubBookType. Nullable, No Value = 255'
      - id: md_entry_type
        type: u1
        enum: md_entry_type
        doc: 'MDEntryType'
      - id: md_entry_id
        type: str_20_nullable
        doc: 'MDEntryID. Nullable, No Value = 0'
      - id: security_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'SecurityID'
      - id: md_entry_px
        type: decimal_s8_8_nullable
        doc: 'MDEntryPx. Implied decimal with scale 1e-8. Nullable, No Value = -9223372036854775808'
      - id: md_entry_size
        type: decimal_s8_2_nullable
        doc: 'MDEntrySize. Implied decimal with scale 1e-2. Nullable, No Value = -9223372036854775808'
      - id: md_entry_time
        type: nanosecond_timestamp_nullable
        doc: 'MDEntryTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: number_of_orders
        type: u4_nullable
        doc: 'NumberOfOrders. Nullable, No Value = 4294967295'
      - id: md_entry_position_no
        type: u4_nullable
        doc: 'MDEntryPositionNo. Nullable, No Value = 4294967295'
      - id: md_price_level
        type: u4_nullable
        doc: 'MDPriceLevel. Nullable, No Value = 4294967295'
      - id: aggressor_side
        type: u1
        enum: aggressor_side
        doc: 'AggressorSide. Nullable, No Value = 0'
      - id: screened_md_type
        type: u1_nullable
        doc: 'ScreenedMDType. Nullable, No Value = 255'
      - id: ord_p_fill
        type: u1_nullable
        doc: 'OrdPFill. Nullable, No Value = 255'
      - id: md_entry_calculation_period
        type: s4_nullable
        doc: 'MDEntryCalculationPeriod. Nullable, No Value = -2147483648'
      - id: md_entry_closing_time
        type: nanosecond_timestamp_nullable
        doc: 'MDEntryClosingTime. Nanoseconds since Unix epoch. Nullable, No Value = 18446744073709551615'
      - id: credit_code
        type: str_4_nullable
        doc: 'CreditCode. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 88
        doc: 'Bytes the stated block holds beyond the 88 this version reads'
      - id: market_data_incremental_refresh_message_parties_groups
        type: market_data_incremental_refresh_message_parties_groups
        doc: 'Parties Block'
  market_data_incremental_refresh_message_parties_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'groupSizeEncoding'
      - id: market_data_incremental_refresh_message_parties_group
        type: market_data_incremental_refresh_message_parties_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'Parties'
  market_data_incremental_refresh_message_parties_group:
    seq:
      - id: party_id
        type: str_8_nullable
        doc: 'PartyID. Nullable, No Value = 0'
      - id: party_id_source
        type: u1
        enum: party_id_source
        doc: 'PartyIDSource. Nullable, No Value = 0'
      - id: party_role
        type: u1_nullable
        doc: 'PartyRole. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 10
        doc: 'Bytes the stated block holds beyond the 10 this version reads'
  security_status_message:
    seq:
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'TransactTime. Nanoseconds since Unix epoch'
      - id: appl_id
        type: str
        size: 8
        encoding: ASCII
        doc: 'ApplID'
      - id: appl_seq_no
        type: u8_nullable
        doc: 'ApplSeqNo. Nullable, No Value = 18446744073709551615'
      - id: security_id
        type: str
        size: 10
        encoding: ASCII
        doc: 'SecurityID'
      - id: md_security_trading_status
        type: u1
        enum: md_security_trading_status
        doc: 'MDSecurityTradingStatus'
      - id: md_sub_book_type
        type: u1
        enum: md_sub_book_type
        doc: 'MDSubBookType'
      - id: md_halt_reason
        type: u1_nullable
        doc: 'MDHaltReason. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.sbe_header.block_length - 37
        doc: 'Bytes the stated block holds beyond the 37 this version reads'
  end_of_conflation_message:
    seq:
      - id: conflation_id
        type: u8
        doc: 'ConflationID'
      - id: block_extension
        size: _parent.sbe_header.block_length - 8
        doc: 'Bytes the stated block holds beyond the 8 this version reads'
      - id: decryption_key
        type: decryption_key
        doc: 'DecryptionKey data struct'
  decryption_key:
    seq:
      - id: len_decryption_key_data
        type: u2
      - id: decryption_key_data
        size: len_decryption_key_data
        if: len_decryption_key_data > 0
  encrypted_wrap_message:
    seq:
      - id: nonce
        size: 16
        doc: 'Nonce'
      - id: encryption_type
        type: u1
        enum: encryption_type
        doc: 'EncryptionType'
      - id: conflation_id
        type: u8
        doc: 'ConflationID'
      - id: block_extension
        size: _parent.sbe_header.block_length - 25
        doc: 'Bytes the stated block holds beyond the 25 this version reads'
      - id: encrypted_payload
        type: encrypted_payload
        doc: 'EncryptedPayload data struct'
  encrypted_payload:
    seq:
      - id: len_encrypted_payload_data
        type: u2
      - id: encrypted_payload_data
        size: len_encrypted_payload_data
        if: len_encrypted_payload_data > 0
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
  str_15_nullable:
    seq:
      - id: value
        size: 15
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_10_nullable:
    seq:
      - id: value
        size: 10
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  u1_nullable:
    seq:
      - id: value
        type: u1
    instances:
      is_null:
        value: value == 255
  u8_nullable:
    seq:
      - id: value
        type: u8
    instances:
      is_null:
        value: value == 18446744073709551615
  str_8_nullable:
    seq:
      - id: value
        size: 8
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_4_nullable:
    seq:
      - id: value
        size: 4
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  epoch_date_u2:
    seq:
      - id: days
        type: u2
    instances:
      unix_seconds:
        value: days * 86400
  epoch_date_u2_nullable:
    seq:
      - id: value
        type: epoch_date_u2
    instances:
      is_null:
        value: value.days == 65535
  str_3_nullable:
    seq:
      - id: value
        size: 3
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_7_nullable:
    seq:
      - id: value
        size: 7
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  decimal_s8_4:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 10000.0
  decimal_s8_4_nullable:
    seq:
      - id: value
        type: decimal_s8_4
    instances:
      is_null:
        value: value.mantissa == -9223372036854775808
  u4_nullable:
    seq:
      - id: value
        type: u4
    instances:
      is_null:
        value: value == 4294967295
  u2_nullable:
    seq:
      - id: value
        type: u2
    instances:
      is_null:
        value: value == 65535
  decimal_s8_2:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 100.0
  decimal_s8_2_nullable:
    seq:
      - id: value
        type: decimal_s8_2
    instances:
      is_null:
        value: value.mantissa == -9223372036854775808
  decimal_s8_8:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 100000000.0
  decimal_s8_8_nullable:
    seq:
      - id: value
        type: decimal_s8_8
    instances:
      is_null:
        value: value.mantissa == -9223372036854775808
  s8_nullable:
    seq:
      - id: value
        type: s8
    instances:
      is_null:
        value: value == -9223372036854775808
  str_12_nullable:
    seq:
      - id: value
        size: 12
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  s4_nullable:
    seq:
      - id: value
        type: s4
    instances:
      is_null:
        value: value == -2147483648
  str_20_nullable:
    seq:
      - id: value
        size: 20
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  nanosecond_timestamp_nullable:
    seq:
      - id: value
        type: nanosecond_timestamp
    instances:
      is_null:
        value: value.time == -1

enums:
  encoding_type:
    23520:
      id: 'sbe_big_endian'
      doc: 'Sbe big endian (0x5BE0)'
  template_id:
    500:
      id: 'negotiate_message'
      doc: 'NegotiateMessage'
    501:
      id: 'establish_message'
      doc: 'EstablishMessage'
    502:
      id: 'session_reject_message'
      doc: 'SessionRejectMessage'
    503:
      id: 'terminate_message'
      doc: 'TerminateMessage'
    504:
      id: 'heartbeat_message'
      doc: 'HeartbeatMessage'
    510:
      id: 'topic_message'
      doc: 'TopicMessage'
    511:
      id: 'context_message'
      doc: 'ContextMessage'
    512:
      id: 'finished_sending_message'
      doc: 'FinishedSendingMessage'
    2:
      id: 'security_definition_request_message'
      doc: 'SecurityDefinitionRequestMessage'
    3:
      id: 'market_data_request_message'
      doc: 'MarketDataRequestMessage'
    6:
      id: 'market_data_request_rejection_message'
      doc: 'MarketDataRequestRejectionMessage'
    7:
      id: 'security_definition_message'
      doc: 'SecurityDefinitionMessage'
    8:
      id: 'market_data_snapshot_full_refresh_message'
      doc: 'MarketDataSnapshotFullRefreshMessage'
    9:
      id: 'market_data_incremental_refresh_message'
      doc: 'MarketDataIncrementalRefreshMessage'
    10:
      id: 'security_status_message'
      doc: 'SecurityStatusMessage'
    11:
      id: 'end_of_conflation_message'
      doc: 'EndOfConflationMessage'
    12:
      id: 'encrypted_wrap_message'
      doc: 'EncryptedWrapMessage'
  message_type:
    0x4e:
      id: 'negotiate'
      doc: 'Negotiate'
    0x4f:
      id: 'negotiation_response'
      doc: 'NegotiationResponse'
    0x50:
      id: 'negotiation_reject'
      doc: 'NegotiationReject'
    0x45:
      id: 'establish'
      doc: 'Establish'
    0x46:
      id: 'establishment_ack'
      doc: 'EstablishmentAck'
    0x47:
      id: 'establishment_reject'
      doc: 'EstablishmentReject'
    0x54:
      id: 'terminate'
      doc: 'Terminate'
    0x48:
      id: 'unsequenced_heartbeat'
      doc: 'UnsequencedHeartbeat'
    0x41:
      id: 'topic'
      doc: 'Topic'
    0x43:
      id: 'context'
      doc: 'Context'
    0x42:
      id: 'finished_sending'
      doc: 'FinishedSending'
  flow:
    0x52:
      id: 'recoverable'
      doc: 'Recoverable'
    0x55:
      id: 'unsequenced'
      doc: 'Unsequenced'
    0x49:
      id: 'idempotent'
      doc: 'Idempotent'
    0x4e:
      id: 'none'
      doc: 'None'
  reject_code:
    0x42:
      id: 'session_blocked'
      doc: 'SessionBlocked'
    0x43:
      id: 'credentials'
      doc: 'Credentials'
    0x44:
      id: 'duplicate_id'
      doc: 'DuplicateId'
    0x45:
      id: 'already_established'
      doc: 'AlreadyEstablished'
    0x46:
      id: 'flow_type_not_supported'
      doc: 'FlowTypeNotSupported'
    0x4b:
      id: 'keepalive_interval'
      doc: 'KeepaliveInterval'
    0x4e:
      id: 'unnegotiated'
      doc: 'Unnegotiated'
    0x55:
      id: 'unspecified'
      doc: 'Unspecified'
  termination_code:
    0x46:
      id: 'finished'
      doc: 'Finished'
    0x55:
      id: 'unspecified_error'
      doc: 'UnspecifiedError'
    0x4f:
      id: 're_request_out_of_bounds'
      doc: 'ReRequestOutOfBounds'
    0x52:
      id: 're_request_in_progress'
      doc: 'ReRequestInProgress'
  subscription_request_type_subscription_request_type_enum_sec_def:
    0x30:
      id: 'snapshot'
      doc: 'Snapshot'
    0x31:
      id: 'update'
      doc: 'Update'
    0x32:
      id: 'unsubscribe'
      doc: 'Unsubscribe'
  security_request_type:
    0x38:
      id: 'allsecurities'
      doc: 'All_securities'
  subscription_request_type_subscription_request_type_enum:
    0x30:
      id: 'snapshot'
      doc: 'Snapshot'
    0x31:
      id: 'subscribe'
      doc: 'Subscribe'
    0x32:
      id: 'unsubscribe'
      doc: 'Unsubscribe'
  md_entry_type_optional:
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
      id: 'opening_price'
      doc: 'OpeningPrice'
    0x35:
      id: 'closing_price'
      doc: 'ClosingPrice'
    0x37:
      id: 'high_price'
      doc: 'HighPrice'
    0x38:
      id: 'low_price'
      doc: 'LowPrice'
    0x39:
      id: 'vwap'
      doc: 'VWAP'
    0x67:
      id: 'last_traded_price'
      doc: 'LastTradedPrice'
    0x4a:
      id: 'null_market'
      doc: 'NullMarket'
  screened_md_request_type:
    0:
      id: 'unscreened'
      doc: 'Unscreened'
    1:
      id: 'screened'
      doc: 'Screened'
    2:
      id: 'both'
      doc: 'Both'
  last_rpt_requested:
    0:
      id: 'false_field'
      doc: 'false'
    1:
      id: 'true_field'
      doc: 'true'
  security_status:
    0x31:
      id: 'active'
      doc: 'Active'
    0x32:
      id: 'inactive'
      doc: 'Inactive'
    0x38:
      id: 'halted'
      doc: 'Halted'
    0x39:
      id: 'suspended'
      doc: 'Suspended'
  ex_destination:
    101:
      id: 'none'
      doc: 'None'
    102:
      id: 'rmo'
      doc: 'RMO'
    103:
      id: 'sef'
      doc: 'SEF'
    104:
      id: 'mtf'
      doc: 'MTF'
    105:
      id: 'local'
      doc: 'Local'
  market_segment_id:
    101:
      id: 'regular'
      doc: 'Regular'
    102:
      id: 'small'
      doc: 'Small'
  md_sub_book_type_optional:
    1: 'matching'
  security_response_type:
    0x31:
      id: 'snapshot'
      doc: 'Snapshot'
    0x32:
      id: 'update'
      doc: 'Update'
    0x33:
      id: 'buffered_update'
      doc: 'BufferedUpdate'
    0x35:
      id: 'rejection'
      doc: 'Rejection'
  security_reject_reason:
    0x31:
      id: 'market_data_subscription_already_requested'
      doc: 'Market_Data_Subscription_Already_Requested'
    0x32:
      id: 'security_definition_subscription_already_active'
      doc: 'Security_Definition_Subscription_Already_Active'
    0x33:
      id: 'inexistent_security_definition_subscription'
      doc: 'Inexistent_Security_Definition_Subscription'
    0x34:
      id: 'incorrect_subscription_request_type'
      doc: 'Incorrect_Subscription_Request_Type'
    0x35:
      id: 'incorrect_security_request_type'
      doc: 'Incorrect_Security_Request_Type'
  security_alt_id_source:
    0x34:
      id: 'isin'
      doc: 'ISIN'
    0x38:
      id: 'instrumentidentifier'
      doc: 'Instrument_identifier'
  leg_id:
    1:
      id: 'near_leg'
      doc: 'NearLeg'
    2:
      id: 'far_leg'
      doc: 'FarLeg'
  leg_security_id_source:
    0x34:
      id: 'isin'
      doc: 'ISIN'
  last_fragment:
    0:
      id: 'false_field'
      doc: 'false'
    1:
      id: 'true_field'
      doc: 'true'
  md_security_trading_status_optional:
    2:
      id: 'halt'
      doc: 'Halt'
    17:
      id: 'regular_trading'
      doc: 'Regular_Trading'
    26:
      id: 'post_close'
      doc: 'Post_Close'
    100:
      id: 'pre_trading'
      doc: 'Pre_Trading'
    111:
      id: 'pause'
      doc: 'Pause'
    199:
      id: 'no_active_session'
      doc: 'No_Active_Session'
  md_halt_reason:
    4:
      id: 'news_pending'
      doc: 'News_Pending'
    100:
      id: 'other'
      doc: 'Other'
    101:
      id: 'circuit_breaker'
      doc: 'Circuit_Breaker'
    102:
      id: 'fast_market'
      doc: 'Fast_Market'
    103:
      id: 'system_problem'
      doc: 'System_Problem'
    104:
      id: 'instrument_status_change'
      doc: 'Instrument_Status_Change'
    105:
      id: 'system_failure'
      doc: 'System_Failure'
    106:
      id: 'invalid_instrument_setup'
      doc: 'Invalid_Instrument_Setup'
    107:
      id: 'clearing_halt'
      doc: 'Clearing_Halt'
  message_event_source:
    0:
      id: 'normal'
      doc: 'Normal'
    1:
      id: 'md_replenishment'
      doc: 'MDReplenishment'
    2:
      id: 'buffered_connection'
      doc: 'BufferedConnection'
    3:
      id: 'periodic_md_update'
      doc: 'PeriodicMDUpdate'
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
      id: 'opening_price'
      doc: 'OpeningPrice'
    0x35:
      id: 'closing_price'
      doc: 'ClosingPrice'
    0x37:
      id: 'high_price'
      doc: 'HighPrice'
    0x38:
      id: 'low_price'
      doc: 'LowPrice'
    0x39:
      id: 'vwap'
      doc: 'VWAP'
    0x67:
      id: 'last_traded_price'
      doc: 'LastTradedPrice'
    0x4a:
      id: 'null_market'
      doc: 'NullMarket'
  aggressor_side:
    0x31:
      id: 'buyer'
      doc: 'Buyer'
    0x32:
      id: 'seller'
      doc: 'Seller'
  screened_md_type:
    0:
      id: 'unscreened'
      doc: 'Unscreened'
    1:
      id: 'screened'
      doc: 'Screened'
    2:
      id: 'both'
      doc: 'Both'
  ord_p_fill:
    0:
      id: 'false_field'
      doc: 'false'
    1:
      id: 'true_field'
      doc: 'true'
  party_id_source:
    0x44:
      id: 'proprietary_customcode'
      doc: 'Proprietary_Customcode'
  party_role:
    1:
      id: 'trading_firm'
      doc: 'TradingFirm'
  md_update_action:
    0x30:
      id: 'new_field'
      doc: 'New'
    0x31:
      id: 'change'
      doc: 'Change'
    0x32:
      id: 'delete_field'
      doc: 'Delete'
  md_security_trading_status:
    2:
      id: 'halt'
      doc: 'Halt'
    17:
      id: 'regular_trading'
      doc: 'Regular_Trading'
    26:
      id: 'post_close'
      doc: 'Post_Close'
    100:
      id: 'pre_trading'
      doc: 'Pre_Trading'
    111:
      id: 'pause'
      doc: 'Pause'
    199:
      id: 'no_active_session'
      doc: 'No_Active_Session'
  md_sub_book_type:
    1: 'matching'
  encryption_type:
    0:
      id: 'none'
      doc: 'None'
    1:
      id: 'aes_128'
      doc: 'AES128'

