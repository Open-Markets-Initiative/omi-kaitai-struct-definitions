# ---------------------------------------------------------------------
# Kaitai struct definition for: Cboe CxeEquities BinaryOrderEntry Boe3 v1.4
#
# Protocol:
#   Organization: Chicago Board Options Exchange
#   Protocol: 
#   Encoding: Binary Order Entry 3
#   Version: 1.4
#   Date: 11/23/2026
#   Specification: Cboe_Europe_BOE3_Specification.pdf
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
  id: cboe_cxeequities_binaryorderentry_boe3_v1_4_firm
  title: Cboe CxeEquities BinaryOrderEntry Boe3 v1.4
  license: MIT-0
  endian: le

doc: 'Chicago Board Options Exchange Cboe CXE Boe3 v1.4'
doc-ref: https://www.cboe.com/europe/equities/support/technical/

seq:
  - id: firm_message_header
    type: firm_message_header_struct
    doc: 'Message header of a packet sent by the firm'
  - id: firm_message
    type:
      switch-on: firm_message_header.firm_message_type
      cases:
        'firm_message_type::login_request_message': login_request_message
        'firm_message_type::new_order_eu_equities_v_1': new_order_eu_equities_v_1
        'firm_message_type::cancel_order_eu_equities_v_1': cancel_order_eu_equities_v_1
        'firm_message_type::modify_order_eu_equities_v_1': modify_order_eu_equities_v_1
        'firm_message_type::purge_orders_eu_equities_v_1': purge_orders_eu_equities_v_1
        'firm_message_type::purge_reset_eu_equities_v_1': purge_reset_eu_equities_v_1

types:
  firm_message_header_struct:
    seq:
      - id: start_of_message
        type: u2
        doc: 'B0 E3 (58288)'
      - id: message_length
        type: u2
        doc: 'Number of bytes for the message, including this field but not including the two bytes of the StartOfMessage field'
      - id: firm_message_type
        type: u2
        enum: firm_message_type
        doc: 'type of message'
      - id: matching_unit
        type: u1
        doc: 'The matching unit which created this message. Matching units in BOE correspond to matching units on Multicast PITCH'
      - id: reserved_field
        size: 1
        doc: 'Reserved header field'
      - id: sequence_number
        type: u4
        doc: 'Last Received Sequence number for the unit'
  login_request_message:
    seq:
      - id: session_id
        type: str_4_nullable
        doc: 'Session Id as supplied by CFE'
      - id: session_sub_id
        type: str_4_nullable
        doc: 'Session Sub Id as supplied by CFE'
      - id: password
        type: str_10_nullable
        doc: 'The password associated with the SessionId and SessionSubId'
      - id: replay_instruction
        type: u1
        enum: replay_instruction
        doc: 'Controls replay behavior for unknown units'
      - id: num_unit_sequence
        type: u1
        doc: 'The number (possibly 0) of unit/sequence pairs to follow, one per unit from which the TPH has received messages over this port. The value must be 0 or 1 since all BOEv3 ports are associated to a single unit'
      - id: unit_sequence
        type: unit_sequence
        repeat: expr
        repeat-expr: num_unit_sequence
        doc: 'Unit Sequence'
  unit_sequence:
    seq:
      - id: unit_number
        type: u1
        doc: 'A unit number'
      - id: sequence_number
        type: u4
        doc: 'Last Received Sequence number for the unit'
  new_order_eu_equities_v_1:
    seq:
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: clearing_account
        type: str_4_nullable
        doc: 'Supplemental identifier, recorded and made available in execution reports'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: symbol
        type: str_8_nullable
        doc: 'Uniform symbology identifier for the instrument'
      - id: price
        type: decimal_s8_4
        doc: 'Limit price, or an optional cap price for pegged orders. Implied decimal with scale 1e-4'
      - id: order_qty
        type: u4
        doc: 'Order quantity'
      - id: min_qty
        type: u4
        doc: 'Minimum fill quantity'
      - id: max_floor
        type: u4
        doc: 'Portion of OrderQty to display; 0 displays the entire quantity'
      - id: peg_difference
        type: decimal_s8_4
        doc: 'Signed value added to the result of the peg calculation. Implied decimal with scale 1e-4'
      - id: expire_time
        type: nanosecond_timestamp
        doc: 'Date and time (in UTC) that the order expires; required for GTD orders. Nanoseconds since Unix epoch'
      - id: routing_inst_2
        type: u2
        enum: routing_inst_2
        doc: 'Sweep chain specifying the routing strategy; each nibble is a venue in sweep priority order, the lowest being the final resting book'
      - id: book_inst
        type: book_inst
        doc: 'Per-book behaviour options'
      - id: side
        type: u1
        enum: side
        doc: 'Side of the order'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'Order type'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'How long the order is in force'
      - id: exec_inst
        type: u1
        enum: exec_inst
        doc: 'Execution instruction. Nullable, No Special Handling = 0'
      - id: ext_exec_inst
        type: u1
        enum: ext_exec_inst
        doc: 'Extended execution instruction'
      - id: display_indicator
        type: u1
        enum: display_indicator
        doc: 'Whether the order is visible'
      - id: capacity
        type: u1
        enum: capacity
        doc: 'Capacity of the order; sent on New Order only'
      - id: liquidity_provision
        type: u1
        enum: liquidity_provision
        doc: 'Whether the order is related to liquidity provision activity, as defined by MiFID II'
      - id: account
        type: str_16_nullable
        doc: 'Account; may be made available in the clearing file'
      - id: client_id
        type: u4
        doc: 'Short code representing the client behind the order'
      - id: investor_id
        type: u4
        doc: 'Short code representing the investment decision maker of the order'
      - id: executor_id
        type: u4
        doc: 'Short code representing the execution decision maker of the order'
      - id: risk_group_id
        type: u2
        doc: 'Custom risk group identifier'
      - id: client_qualified_role
        type: u1
        enum: client_qualified_role
        doc: 'Required whenever a ClientID is specified'
      - id: investor_qualified_role
        type: u1
        enum: investor_qualified_role
        doc: 'Required whenever an InvestorID is specified'
      - id: executor_qualified_role
        type: u1
        enum: executor_qualified_role
        doc: 'Required whenever an ExecutorID is specified'
      - id: order_origination
        type: u1
        enum: order_origination
        doc: 'Whether DEA activity, as deemed by MiFID II, is involved in this order'
      - id: algorithmic_indicator
        type: u1
        enum: algorithmic_indicator
        doc: 'Whether an algorithm was involved in the investment decision or execution of this order'
      - id: prevent_match
        type: prevent_match
  book_inst:
    meta:
      bit-endian: le
    seq:
      - id: post_only
        type: b1
        doc: 'Bit 0: reject rather than remove visible liquidity'
      - id: reserved_bits_1_to_3
        type: b3
        doc: 'Bits 1-3: Lit book options, unused'
      - id: reserved_bits_4_to_7
        type: b4
        doc: 'Bits 4-7: Reserved'
      - id: dark_on_expiry
        type: b1
        doc: 'Bit 8: a Good For Auction order left unexecuted after a Periodic Auction is re-entered as a Dark midpoint peg IOC'
      - id: all_or_none
        type: b1
        doc: 'Bit 9: the remaining quantity executes in full in an auction or not at all'
      - id: lock_auction
        type: b1
        doc: 'Bit 10: the order cannot be cancelled while a Periodic Auction is active and it is priced at or through the indicative price'
      - id: broker_preferencing
        type: b1
        doc: 'Bit 11: Broker Preferencing'
      - id: reserved_bits_12_to_15
        type: b4
        doc: 'Bits 12-15: Reserved'
  prevent_match:
    seq:
      - id: mtp_modifier
        type: u1
        enum: mtp_modifier
        doc: '1st character: MTP Modifier'
      - id: unique_id_level
        type: u1
        enum: unique_id_level
        doc: '2nd character: Unique ID Level'
      - id: trading_group_id
        type: str_1_nullable
        doc: '3rd character: Trading Group ID (optional), Member specified alphanumeric value'
  cancel_order_eu_equities_v_1:
    seq:
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: orig_cl_ord_id
        type: str_20_nullable
        doc: 'ClOrdID of the original order'
  modify_order_eu_equities_v_1:
    seq:
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: cl_ord_id
        type: str_20_nullable
        doc: 'Day-unique ID chosen by the client'
      - id: orig_cl_ord_id
        type: str_20_nullable
        doc: 'ClOrdID of the original order'
      - id: symbol
        type: str_8_nullable
        doc: 'Uniform symbology identifier for the instrument'
      - id: price
        type: decimal_s8_4
        doc: 'Limit price, or an optional cap price for pegged orders. Implied decimal with scale 1e-4'
      - id: expire_time
        type: nanosecond_timestamp
        doc: 'Date and time (in UTC) that the order expires; required for GTD orders. Nanoseconds since Unix epoch'
      - id: order_qty
        type: u4
        doc: 'Order quantity'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'Order type'
      - id: cancel_orig_on_reject
        type: u1
        enum: cancel_orig_on_reject
        doc: 'Handling of the original order on failure to modify'
  purge_orders_eu_equities_v_1:
    seq:
      - id: mass_cancel_id
        type: str_20_nullable
        doc: 'Unique identifier for this purge request'
      - id: mass_cancel_inst
        type: mass_cancel_inst
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: symbol
        type: str_8_nullable
        doc: 'Uniform symbology identifier for the instrument'
      - id: target_matching_unit
        type: u1
        doc: 'Matching unit the message is sent to; if zero, it is sent to all matching units'
      - id: num_risk_group_id
        type: u1
        doc: 'Number of RiskGroupID entries to follow (0-10)'
      - id: risk_group_id
        type: u2
        repeat: expr
        repeat-expr: num_risk_group_id
        doc: 'Custom risk group identifier'
  mass_cancel_inst:
    seq:
      - id: clearing_firm_filter
        type: u1
        enum: clearing_firm_filter
        doc: '1st character: ClearingFirm filter'
      - id: acknowledgement_style
        type: u1
        enum: acknowledgement_style
        doc: '2nd character: Acknowledgement Style'
      - id: lockout_instruction
        type: u1
        enum: lockout_instruction
        doc: '3rd character: Lockout Instruction'
      - id: instruction_details
        type: str_13_nullable
        doc: 'Characters after the 3rd; a fourth character is rejected'
  purge_reset_eu_equities_v_1:
    seq:
      - id: purge_reset_id
        type: str_16_nullable
        doc: 'Identifier for a Purge Reset request, returned on the Purge Reset Acknowledgement'
      - id: purge_reset
        type: purge_reset
      - id: clearing_firm
        type: str_4_nullable
        doc: 'Firm that will clear the trade; if empty (all binary zero), a default is used'
      - id: symbol
        type: str_8_nullable
        doc: 'Uniform symbology identifier for the instrument'
      - id: target_matching_unit
        type: u1
        doc: 'Matching unit the message is sent to; if zero, it is sent to all matching units'
      - id: risk_group_id
        type: u2
        doc: 'Custom risk group identifier'
  purge_reset:
    seq:
      - id: lockout_reset
        type: u1
        enum: lockout_reset
        repeat: expr
        repeat-expr: 8
        doc: 'One lockout to release; codes may be combined, in any order'
  str_4_nullable:
    seq:
      - id: value
        size: 4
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
  str_20_nullable:
    seq:
      - id: value
        size: 20
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_8_nullable:
    seq:
      - id: value
        size: 8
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
  str_16_nullable:
    seq:
      - id: value
        size: 16
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_1_nullable:
    seq:
      - id: value
        size: 1
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_13_nullable:
    seq:
      - id: value
        size: 13
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0

enums:
  firm_message_type:
    1:
      id: 'login_request_message'
      doc: 'A Login Request message must be sent as the first message upon connection'
    2:
      id: 'logout_request_message'
      doc: 'A Login Request message must be sent as the first message upon connection'
    3:
      id: 'client_heartbeat_message'
      doc: 'Client Heartbeat'
    7001:
      id: 'new_order_eu_equities_v_1'
      doc: 'Submits a new order; every field is fixed and must be present'
    7003:
      id: 'cancel_order_eu_equities_v_1'
      doc: 'Requests cancellation of a resting order'
    7002:
      id: 'modify_order_eu_equities_v_1'
      doc: 'Requests modification of the price, quantity, type or expiry of a resting order'
    7004:
      id: 'purge_orders_eu_equities_v_1'
      doc: 'Requests cancellation of a group of orders across all of the firm''s sessions; accepted only on purge ports'
    7005:
      id: 'purge_reset_eu_equities_v_1'
      doc: 'Releases a self-imposed lockout set by a Purge Orders message'
  replay_instruction:
    0x46:
      id: 'fail_if_unit_not_specified'
      doc: 'Fail If Unit Not Specified'
    0x52:
      id: 'replay_any_unspecified_unit_from_zero'
      doc: 'Replay Any Unspecified Unit From Zero'
    0x53:
      id: 'skip_replay_of_unspecified_units'
      doc: 'Skip Replay Of Unspecified Units'
  routing_inst_2:
    0:
      id: 'port_default'
      doc: 'A port-configured default is used (defaulting to Lit only)'
    0x0001:
      id: 'lit_only'
      doc: 'Lit only (default)'
    0x0002:
      id: 'dark_only'
      doc: 'Dark only'
    0x0003:
      id: 'periodic_auction_book_only'
      doc: 'Periodic Auction Book only'
    0x0004:
      id: 'closing_cross_only'
      doc: 'Closing Cross only'
    0x0021:
      id: 'dark_then_lit'
      doc: 'Dark then Lit'
    0x0023:
      id: 'dark_then_pab'
      doc: 'Dark then PAB'
    0x0031:
      id: 'pab_or_lit'
      doc: 'PAB or Lit'
    0x0231:
      id: 'dark_then_pab_or_lit'
      doc: 'Dark then PAB or Lit'
    0x0052:
      id: 'dark_sweep'
      doc: 'Dark Sweep (sequential interbook)'
    0x0051:
      id: 'lit_sweep'
      doc: 'Lit Sweep (sequential interbook)'
  side:
    0x31:
      id: 'buy'
      doc: 'Buy'
    0x32:
      id: 'sell'
      doc: 'Sell'
    0x35:
      id: 'sell_short'
      doc: 'Sell Short'
    0x36:
      id: 'sell_short_exempt'
      doc: 'Sell Short Exempt'
    0x48:
      id: 'sell_undisclosed'
      doc: 'Sell Undisclosed'
  ord_type:
    0x31:
      id: 'market'
      doc: 'Market'
    0x32:
      id: 'limit'
      doc: 'Limit'
    0x50:
      id: 'pegged'
      doc: 'Pegged'
  time_in_force:
    0x30:
      id: 'day'
      doc: 'Day'
    0x31:
      id: 'gtc'
      doc: 'GTC'
    0x32:
      id: 'at_the_open'
      doc: 'At The Open'
    0x33:
      id: 'ioc'
      doc: 'Portion not filled immediately is cancelled'
    0x36:
      id: 'gtd'
      doc: 'Expires at specified ExpireTime for a specific day'
    0x37:
      id: 'at_the_close'
      doc: 'At The Close'
    0x38:
      id: 'good_for_auction'
      doc: 'Only valid for Periodic Auction or Closing Cross routing'
  exec_inst:
    0x50:
      id: 'market_peg'
      doc: 'Peg buy to PBBO offer, peg sell to PBBO bid. Periodic Auction orders: far-touch peg, with offset specified in PegDifference'
    0x52:
      id: 'primary_peg'
      doc: 'Peg buy to PBBO bid, peg sell to PBBO offer. Periodic Auction orders: near-touch peg, with offset specified in PegDifference'
    0x4d:
      id: 'midpoint'
      doc: 'Peg to PBBO midpoint. Periodic Auction orders: peg to Cboe EBBO midpoint'
    0x4c:
      id: 'alternate_midpoint'
      doc: 'Less aggressive of midpoint and 1 tick inside PBBO'
    0x47:
      id: 'guarded_midpoint'
      doc: 'Periodic Auction orders: peg to Cboe EBBO midpoint but suspend order if primary market quote becomes one-sided or disappears'
  ext_exec_inst:
    0x4e:
      id: 'none'
      doc: 'None'
    0x52:
      id: 'retail_order'
      doc: 'Retail Order'
    0x4c:
      id: 'retail_liquidity_provision'
      doc: 'Retail Liquidity Provision'
  display_indicator:
    0x56:
      id: 'visible'
      doc: 'Visible'
    0x49:
      id: 'invisible'
      doc: 'Invisible'
  capacity:
    0x41:
      id: 'agency'
      doc: 'Agency (maps to ''AOTC'')'
    0x50:
      id: 'principal'
      doc: 'Principal (maps to ''DEAL'')'
    0x52:
      id: 'riskless_principal'
      doc: 'Riskless Principal (maps to ''MTCH'')'
  liquidity_provision:
    0x4e:
      id: 'not_liquidity_provision'
      doc: 'Not Liquidity Provision (default)'
    0x59:
      id: 'liquidity_provision'
      doc: 'Liquidity Provision'
  client_qualified_role:
    0:
      id: 'none'
      doc: 'Only applicable if using a reserved value for ClientID'
    23:
      id: 'firm_or_legal_entity'
      doc: 'Firm or Legal Entity (LEI)'
    24:
      id: 'natural_person'
      doc: 'Natural Person'
  investor_qualified_role:
    22:
      id: 'algorithm'
      doc: 'Algorithm'
    24:
      id: 'natural_person'
      doc: 'Natural Person'
  executor_qualified_role:
    0:
      id: 'none'
      doc: 'Only applicable if using a reserved value for ExecutorID'
    22:
      id: 'algorithm'
      doc: 'Algorithm'
    24:
      id: 'natural_person'
      doc: 'Natural Person'
  order_origination:
    0x30:
      id: 'non_dea'
      doc: 'Non-DEA (default)'
    0x35:
      id: 'dea'
      doc: 'Indicates DEA activity (as deemed by MiFID II) is involved in this order'
  algorithmic_indicator:
    0x4e:
      id: 'no_algorithm'
      doc: 'No algorithm was involved'
    0x59:
      id: 'algorithm'
      doc: 'Algorithm was involved'
  mtp_modifier:
    0x4e:
      id: 'cancel_newest'
      doc: 'Cancel Newest'
    0x4f:
      id: 'cancel_oldest'
      doc: 'Cancel Oldest'
    0x42:
      id: 'cancel_both'
      doc: 'Cancel Both'
    0x44:
      id: 'decrement_larger_cancel_smaller'
      doc: 'Decrement Larger/Cancel Smaller'
    0x64:
      id: 'decrement_larger_cancel_smaller_leaves_qty_only'
      doc: 'Same as D above, but only decrement LeavesQty. Do not restate OrderQty.'
  unique_id_level:
    0x4e:
      id: 'do_not_prevent_match'
      doc: 'Do Not Prevent Match'
    0x46:
      id: 'participant'
      doc: 'Prevent Match at Participant Level'
    0x4d:
      id: 'trading_firm'
      doc: 'Prevent Match at Trading Firm Level'
    0x50:
      id: 'port_owner'
      doc: 'Prevent Match at Port Owner Level'
  cancel_orig_on_reject:
    0x4e:
      id: 'leave_original_order'
      doc: 'Leave original order alone'
    0x59:
      id: 'cancel_original_order'
      doc: 'Cancel original order if modification fails'
  clearing_firm_filter:
    0x41:
      id: 'no_filtering'
      doc: 'No filtering by clearing firm relationship is performed'
    0x46:
      id: 'specified_clearing_firm'
      doc: 'All orders that were under the clearing relationship specified in ClearingFirm'
  acknowledgement_style:
    0x4d:
      id: 'order_cancelled_messages'
      doc: 'Order Cancelled messages are sent for each cancelled order (default)'
    0x53:
      id: 'single_purge_acknowledgement'
      doc: 'A single Purge Acknowledgement message is sent once all cancels have been processed'
    0x42:
      id: 'order_cancelled_and_purge_acknowledgement'
      doc: 'Both individual Order Cancelled and Purge Acknowledgement messages will be sent'
  lockout_instruction:
    0x4e:
      id: 'no_lockout'
      doc: 'No lockout (default)'
    0x4c:
      id: 'lockout'
      doc: 'Lockout until corresponding Purge Reset message received'
  lockout_reset:
    0x46:
      id: 'clearing_firm'
      doc: 'ClearingFirm lockout'
    0x53:
      id: 'symbol'
      doc: 'Symbol lockout'
    0x43:
      id: 'risk_group_id'
      doc: 'RiskGroupID lockout'
  exchange_message_type:
    501:
      id: 'login_response_message'
      doc: 'A Login Response message is sent in response to a Login Request message'
    502:
      id: 'replay_complete_message'
      doc: 'Replay Complete'
    503:
      id: 'logout_response_message'
      doc: 'A Logout Response is usually sent in response to a Logout Request'
    504:
      id: 'server_heartbeat_message'
      doc: 'Server Heartbeat'
    7501:
      id: 'order_acknowledgement_eu_equities_v_1'
      doc: 'Confirms that a new order has been accepted, or that a GTC or GTD order was carried from a previous day'
    7502:
      id: 'order_rejected_eu_equities_v_1'
      doc: 'Sent when a new order is rejected'
    7506:
      id: 'order_cancelled_eu_equities_v_1'
      doc: 'Confirms that an order has been cancelled, solicited or unsolicited'
    7507:
      id: 'cancel_rejected_eu_equities_v_1'
      doc: 'Sent when a cancel request is rejected'
    7503:
      id: 'order_modified_eu_equities_v_1'
      doc: 'Confirms that an order has been modified'
    7504:
      id: 'modify_rejected_eu_equities_v_1'
      doc: 'Sent when a modify request is rejected'
    7505:
      id: 'order_execution_eu_equities_v_1'
      doc: 'Sent when an order is partially or fully executed'
    7509:
      id: 'purge_acknowledgement_eu_equities_v_1'
      doc: 'Confirms that a purge request has been processed'
    7510:
      id: 'purge_rejected_eu_equities_v_1'
      doc: 'Sent when a purge request is rejected'
    7511:
      id: 'order_restated_eu_equities_v_1'
      doc: 'An order was modified without an explicit Modify Order request'
    7508:
      id: 'trade_cancel_correct_eu_equities_v_1'
      doc: 'Sent when a previously reported execution is cancelled (busted); trade corrections are not supported in Europe'
    7512:
      id: 'done_for_day_eu_equities_v_1'
      doc: 'Sent at the end of the trading day for each GTC or GTD order that persists to a later trading day'
    7513:
      id: 'purge_reset_acknowledgement_eu_equities_v_1'
      doc: 'Sent in response to every Purge Reset message'
  login_response_status:
    0x41:
      id: 'accepted'
      doc: 'Accepted'
    0x42:
      id: 'session_in_use'
      doc: 'Session In Use'
    0x44:
      id: 'disabled'
      doc: 'Disabled'
    0x49:
      id: 'invalid_unit'
      doc: 'Invalid Unit'
    0x4d:
      id: 'invalid_message'
      doc: 'Invalid Message'
    0x4e:
      id: 'not_authorized'
      doc: 'Not Authorized'
    0x51:
      id: 'sequence_ahead'
      doc: 'Sequence Ahead'
    0x53:
      id: 'invalid_session'
      doc: 'Invalid Session'
  logout_reason:
    0x55:
      id: 'user_requested'
      doc: 'User Requested'
    0x41:
      id: 'administrative'
      doc: 'Administrative'
    0x21:
      id: 'protocol_violation'
      doc: 'Protocol Violation'
  base_liquidity_indicator:
    0x41:
      id: 'added_liquidity'
      doc: 'Added Liquidity'
    0x52:
      id: 'removed_liquidity'
      doc: 'Removed Liquidity'
    0x58:
      id: 'routed_to_another_market'
      doc: 'Routed to Another Market'
    0x43:
      id: 'auction_trade'
      doc: 'Auction Trade'
  sub_liquidity_indicator:
    0x52:
      id: 'carried'
      doc: 'Order Acknowledgement: GTC/GTD order reinstated from a previous day'
    0x53:
      id: 'liquidity_a_lps_bbo'
      doc: 'Added or removed: Liquidity A-LPS BBO'
    0x4a:
      id: 'joined_best_price'
      doc: 'Added: joined the Cboe best price'
    0x4b:
      id: 'hidden_reserve'
      doc: 'Added: add liquidity from Hidden Reserve (Iceberg) order'
    0x49:
      id: 'hidden_price_improved'
      doc: 'Added: hidden order executed at an improved price'
    0x56:
      id: 'visible_price_improved_or_volatility_auction'
      doc: 'Added: visible order executed at an improved price. Auction trade: Volatility Auction'
    0x44:
      id: 'dark_pool_execution'
      doc: 'Added or removed: Cboe Dark Pool Execution'
    0x54:
      id: 'dark_pool_ioc'
      doc: 'Removed: removed liquidity from the Cboe Dark Pool by IOC order'
    0x50:
      id: 'periodic_auction'
      doc: 'Auction trade: Periodic Auction (including Broker Preferencing)'
    0x43:
      id: 'closing_cross'
      doc: 'Auction trade: Cboe Closing Cross (including Broker Preferencing)'
    0x4f:
      id: 'opening_auction'
      doc: 'Auction trade: Opening Auction'
    0x65:
      id: 'closing_auction'
      doc: 'Auction trade: Closing Auction'
    0x68:
      id: 'halt_auction'
      doc: 'Auction trade: Halt Auction'
  order_reject_reason:
    0x20:
      id: 'success'
      doc: 'Order accepted or operation completed successfully'
    0x41:
      id: 'administrative_rejection'
      doc: 'Administrative rejection. Covers validation failures, configuration issues, and trading hours violations'
    0x44:
      id: 'duplicate_identifier'
      doc: 'Duplicate identifier (e.g. duplicate ClOrdID)'
    0x48:
      id: 'halted'
      doc: 'Symbol is halted'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x4b:
      id: 'order_rate_threshold_exceeded'
      doc: 'Order rate threshold exceeded'
    0x4c:
      id: 'would_lock_or_cross'
      doc: 'Order would lock or cross the market, or price exceeds the collar or crossing range'
    0x4d:
      id: 'order_price_and_size_exceeded'
      doc: 'Order price and size exceeds the maximum permitted value'
    0x4e:
      id: 'no_liquidity_available'
      doc: 'No liquidity available for execution (e.g. IOC order with unfilled remainder)'
    0x4f:
      id: 'unknown_order'
      doc: 'Supplied order identifier does not match a known order'
    0x54:
      id: 'would_trade_through'
      doc: 'Order would cause a trade-through violation'
    0x55:
      id: 'user_requested'
      doc: 'User-requested cancellation'
    0x56:
      id: 'would_wash'
      doc: 'Execution would cause a wash trade'
    0x57:
      id: 'add_liquidity_only_would_remove'
      doc: 'Add-liquidity-only order would have removed liquidity'
    0x58:
      id: 'order_expired'
      doc: 'Order has expired'
    0x59:
      id: 'symbol_not_supported'
      doc: 'Symbol not supported'
    0x5a:
      id: 'unforeseen_reason'
      doc: 'Technical failure or other unforeseen reason'
    0x66:
      id: 'risk_management_firm_level'
      doc: 'Risk management trigger at firm level (clearing firm lockout)'
    0x6b:
      id: 'locked_in_periodic_auction'
      doc: 'Cannot cancel locked marketable order during an active periodic auction'
    0x6c:
      id: 'large_in_scale_check_failed'
      doc: 'Order fails the Large In Scale (LIS) size check'
    0x6d:
      id: 'risk_limit_exceeded'
      doc: 'Maximum notional value, pre-trade notional exposure, or an iceberg order below the minimum notional value'
    0x6f:
      id: 'max_open_orders_exceeded'
      doc: 'Maximum number of open orders exceeded'
    0x70:
      id: 'static_collar_breach_or_volatility_interrupt'
      doc: 'Static collar breach or volatility interrupt'
    0x73:
      id: 'risk_management_symbol_level'
      doc: 'Risk management trigger at symbol level (symbol lockout), or duplicative order protection'
    0x76:
      id: 'double_volume_cap'
      doc: 'Order rejected due to the double volume cap mechanism'
    0x79:
      id: 'received_during_replay'
      doc: 'Order received during replay'
    0x7a:
      id: 'session_end'
      doc: 'Trading session has ended'
    0x2b:
      id: 'risk_management_efid_group_level'
      doc: 'Risk management trigger at EFID group level'
  cancel_reason:
    0x20:
      id: 'success'
      doc: 'Order accepted or operation completed successfully'
    0x41:
      id: 'administrative_rejection'
      doc: 'Administrative rejection. Covers validation failures, configuration issues, and trading hours violations'
    0x44:
      id: 'duplicate_identifier'
      doc: 'Duplicate identifier (e.g. duplicate ClOrdID)'
    0x48:
      id: 'halted'
      doc: 'Symbol is halted'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x4b:
      id: 'order_rate_threshold_exceeded'
      doc: 'Order rate threshold exceeded'
    0x4c:
      id: 'would_lock_or_cross'
      doc: 'Order would lock or cross the market, or price exceeds the collar or crossing range'
    0x4d:
      id: 'order_price_and_size_exceeded'
      doc: 'Order price and size exceeds the maximum permitted value'
    0x4e:
      id: 'no_liquidity_available'
      doc: 'No liquidity available for execution (e.g. IOC order with unfilled remainder)'
    0x4f:
      id: 'unknown_order'
      doc: 'Supplied order identifier does not match a known order'
    0x54:
      id: 'would_trade_through'
      doc: 'Order would cause a trade-through violation'
    0x55:
      id: 'user_requested'
      doc: 'User-requested cancellation'
    0x56:
      id: 'would_wash'
      doc: 'Execution would cause a wash trade'
    0x57:
      id: 'add_liquidity_only_would_remove'
      doc: 'Add-liquidity-only order would have removed liquidity'
    0x58:
      id: 'order_expired'
      doc: 'Order has expired'
    0x59:
      id: 'symbol_not_supported'
      doc: 'Symbol not supported'
    0x5a:
      id: 'unforeseen_reason'
      doc: 'Technical failure or other unforeseen reason'
    0x66:
      id: 'risk_management_firm_level'
      doc: 'Risk management trigger at firm level (clearing firm lockout)'
    0x6b:
      id: 'locked_in_periodic_auction'
      doc: 'Cannot cancel locked marketable order during an active periodic auction'
    0x6c:
      id: 'large_in_scale_check_failed'
      doc: 'Order fails the Large In Scale (LIS) size check'
    0x6d:
      id: 'risk_limit_exceeded'
      doc: 'Maximum notional value, pre-trade notional exposure, or an iceberg order below the minimum notional value'
    0x6f:
      id: 'max_open_orders_exceeded'
      doc: 'Maximum number of open orders exceeded'
    0x70:
      id: 'static_collar_breach_or_volatility_interrupt'
      doc: 'Static collar breach or volatility interrupt'
    0x73:
      id: 'risk_management_symbol_level'
      doc: 'Risk management trigger at symbol level (symbol lockout), or duplicative order protection'
    0x76:
      id: 'double_volume_cap'
      doc: 'Order rejected due to the double volume cap mechanism'
    0x79:
      id: 'received_during_replay'
      doc: 'Order received during replay'
    0x7a:
      id: 'session_end'
      doc: 'Trading session has ended'
    0x2b:
      id: 'risk_management_efid_group_level'
      doc: 'Risk management trigger at EFID group level'
  cancel_reject_reason:
    0x20:
      id: 'success'
      doc: 'Order accepted or operation completed successfully'
    0x41:
      id: 'administrative_rejection'
      doc: 'Administrative rejection. Covers validation failures, configuration issues, and trading hours violations'
    0x44:
      id: 'duplicate_identifier'
      doc: 'Duplicate identifier (e.g. duplicate ClOrdID)'
    0x48:
      id: 'halted'
      doc: 'Symbol is halted'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x4b:
      id: 'order_rate_threshold_exceeded'
      doc: 'Order rate threshold exceeded'
    0x4c:
      id: 'would_lock_or_cross'
      doc: 'Order would lock or cross the market, or price exceeds the collar or crossing range'
    0x4d:
      id: 'order_price_and_size_exceeded'
      doc: 'Order price and size exceeds the maximum permitted value'
    0x4e:
      id: 'no_liquidity_available'
      doc: 'No liquidity available for execution (e.g. IOC order with unfilled remainder)'
    0x4f:
      id: 'unknown_order'
      doc: 'Supplied order identifier does not match a known order'
    0x54:
      id: 'would_trade_through'
      doc: 'Order would cause a trade-through violation'
    0x55:
      id: 'user_requested'
      doc: 'User-requested cancellation'
    0x56:
      id: 'would_wash'
      doc: 'Execution would cause a wash trade'
    0x57:
      id: 'add_liquidity_only_would_remove'
      doc: 'Add-liquidity-only order would have removed liquidity'
    0x58:
      id: 'order_expired'
      doc: 'Order has expired'
    0x59:
      id: 'symbol_not_supported'
      doc: 'Symbol not supported'
    0x5a:
      id: 'unforeseen_reason'
      doc: 'Technical failure or other unforeseen reason'
    0x66:
      id: 'risk_management_firm_level'
      doc: 'Risk management trigger at firm level (clearing firm lockout)'
    0x6b:
      id: 'locked_in_periodic_auction'
      doc: 'Cannot cancel locked marketable order during an active periodic auction'
    0x6c:
      id: 'large_in_scale_check_failed'
      doc: 'Order fails the Large In Scale (LIS) size check'
    0x6d:
      id: 'risk_limit_exceeded'
      doc: 'Maximum notional value, pre-trade notional exposure, or an iceberg order below the minimum notional value'
    0x6f:
      id: 'max_open_orders_exceeded'
      doc: 'Maximum number of open orders exceeded'
    0x70:
      id: 'static_collar_breach_or_volatility_interrupt'
      doc: 'Static collar breach or volatility interrupt'
    0x73:
      id: 'risk_management_symbol_level'
      doc: 'Risk management trigger at symbol level (symbol lockout), or duplicative order protection'
    0x76:
      id: 'double_volume_cap'
      doc: 'Order rejected due to the double volume cap mechanism'
    0x79:
      id: 'received_during_replay'
      doc: 'Order received during replay'
    0x7a:
      id: 'session_end'
      doc: 'Trading session has ended'
    0x2b:
      id: 'risk_management_efid_group_level'
      doc: 'Risk management trigger at EFID group level'
  modify_reject_reason:
    0x20:
      id: 'success'
      doc: 'Order accepted or operation completed successfully'
    0x41:
      id: 'administrative_rejection'
      doc: 'Administrative rejection. Covers validation failures, configuration issues, and trading hours violations'
    0x44:
      id: 'duplicate_identifier'
      doc: 'Duplicate identifier (e.g. duplicate ClOrdID)'
    0x48:
      id: 'halted'
      doc: 'Symbol is halted'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x4b:
      id: 'order_rate_threshold_exceeded'
      doc: 'Order rate threshold exceeded'
    0x4c:
      id: 'would_lock_or_cross'
      doc: 'Order would lock or cross the market, or price exceeds the collar or crossing range'
    0x4d:
      id: 'order_price_and_size_exceeded'
      doc: 'Order price and size exceeds the maximum permitted value'
    0x4e:
      id: 'no_liquidity_available'
      doc: 'No liquidity available for execution (e.g. IOC order with unfilled remainder)'
    0x4f:
      id: 'unknown_order'
      doc: 'Supplied order identifier does not match a known order'
    0x54:
      id: 'would_trade_through'
      doc: 'Order would cause a trade-through violation'
    0x55:
      id: 'user_requested'
      doc: 'User-requested cancellation'
    0x56:
      id: 'would_wash'
      doc: 'Execution would cause a wash trade'
    0x57:
      id: 'add_liquidity_only_would_remove'
      doc: 'Add-liquidity-only order would have removed liquidity'
    0x58:
      id: 'order_expired'
      doc: 'Order has expired'
    0x59:
      id: 'symbol_not_supported'
      doc: 'Symbol not supported'
    0x5a:
      id: 'unforeseen_reason'
      doc: 'Technical failure or other unforeseen reason'
    0x66:
      id: 'risk_management_firm_level'
      doc: 'Risk management trigger at firm level (clearing firm lockout)'
    0x6b:
      id: 'locked_in_periodic_auction'
      doc: 'Cannot cancel locked marketable order during an active periodic auction'
    0x6c:
      id: 'large_in_scale_check_failed'
      doc: 'Order fails the Large In Scale (LIS) size check'
    0x6d:
      id: 'risk_limit_exceeded'
      doc: 'Maximum notional value, pre-trade notional exposure, or an iceberg order below the minimum notional value'
    0x6f:
      id: 'max_open_orders_exceeded'
      doc: 'Maximum number of open orders exceeded'
    0x70:
      id: 'static_collar_breach_or_volatility_interrupt'
      doc: 'Static collar breach or volatility interrupt'
    0x73:
      id: 'risk_management_symbol_level'
      doc: 'Risk management trigger at symbol level (symbol lockout), or duplicative order protection'
    0x76:
      id: 'double_volume_cap'
      doc: 'Order rejected due to the double volume cap mechanism'
    0x79:
      id: 'received_during_replay'
      doc: 'Order received during replay'
    0x7a:
      id: 'session_end'
      doc: 'Trading session has ended'
    0x2b:
      id: 'risk_management_efid_group_level'
      doc: 'Risk management trigger at EFID group level'
  ccp:
    0x45:
      id: 'cboe_clear'
      doc: 'Cboe Clear'
    0x4c:
      id: 'lch_ltd'
      doc: 'LCH Ltd (London)'
    0x58:
      id: 'six_x_clear'
      doc: 'SIX x-clear'
    0x4e:
      id: 'none'
      doc: 'Clearing suppressed for self-match'
  waiver_type:
    0x2d:
      id: 'no_waiver'
      doc: 'No waiver'
    0x33:
      id: 'reference_price'
      doc: 'Reference Price (Dark Book) (RFPT)'
    0x39:
      id: 'large_in_scale'
      doc: 'Large In Scale'
    0x41:
      id: 'order_management_facility'
      doc: 'Order Management Facility (Iceberg)'
  purge_reject_reason:
    0x20:
      id: 'success'
      doc: 'Order accepted or operation completed successfully'
    0x41:
      id: 'administrative_rejection'
      doc: 'Administrative rejection. Covers validation failures, configuration issues, and trading hours violations'
    0x44:
      id: 'duplicate_identifier'
      doc: 'Duplicate identifier (e.g. duplicate ClOrdID)'
    0x48:
      id: 'halted'
      doc: 'Symbol is halted'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x4b:
      id: 'order_rate_threshold_exceeded'
      doc: 'Order rate threshold exceeded'
    0x4c:
      id: 'would_lock_or_cross'
      doc: 'Order would lock or cross the market, or price exceeds the collar or crossing range'
    0x4d:
      id: 'order_price_and_size_exceeded'
      doc: 'Order price and size exceeds the maximum permitted value'
    0x4e:
      id: 'no_liquidity_available'
      doc: 'No liquidity available for execution (e.g. IOC order with unfilled remainder)'
    0x4f:
      id: 'unknown_order'
      doc: 'Supplied order identifier does not match a known order'
    0x54:
      id: 'would_trade_through'
      doc: 'Order would cause a trade-through violation'
    0x55:
      id: 'user_requested'
      doc: 'User-requested cancellation'
    0x56:
      id: 'would_wash'
      doc: 'Execution would cause a wash trade'
    0x57:
      id: 'add_liquidity_only_would_remove'
      doc: 'Add-liquidity-only order would have removed liquidity'
    0x58:
      id: 'order_expired'
      doc: 'Order has expired'
    0x59:
      id: 'symbol_not_supported'
      doc: 'Symbol not supported'
    0x5a:
      id: 'unforeseen_reason'
      doc: 'Technical failure or other unforeseen reason'
    0x66:
      id: 'risk_management_firm_level'
      doc: 'Risk management trigger at firm level (clearing firm lockout)'
    0x6b:
      id: 'locked_in_periodic_auction'
      doc: 'Cannot cancel locked marketable order during an active periodic auction'
    0x6c:
      id: 'large_in_scale_check_failed'
      doc: 'Order fails the Large In Scale (LIS) size check'
    0x6d:
      id: 'risk_limit_exceeded'
      doc: 'Maximum notional value, pre-trade notional exposure, or an iceberg order below the minimum notional value'
    0x6f:
      id: 'max_open_orders_exceeded'
      doc: 'Maximum number of open orders exceeded'
    0x70:
      id: 'static_collar_breach_or_volatility_interrupt'
      doc: 'Static collar breach or volatility interrupt'
    0x73:
      id: 'risk_management_symbol_level'
      doc: 'Risk management trigger at symbol level (symbol lockout), or duplicative order protection'
    0x76:
      id: 'double_volume_cap'
      doc: 'Order rejected due to the double volume cap mechanism'
    0x79:
      id: 'received_during_replay'
      doc: 'Order received during replay'
    0x7a:
      id: 'session_end'
      doc: 'Trading session has ended'
    0x2b:
      id: 'risk_management_efid_group_level'
      doc: 'Risk management trigger at EFID group level'
  order_restatement_reason:
    0x4c:
      id: 'reload'
      doc: 'A reserve/iceberg order has replenished its displayed quantity'
    0x51:
      id: 'liquidity'
      doc: 'The order''s liquidity status has changed'
    0x57:
      id: 'wash'
      doc: 'The order''s remainder was reduced to prevent a wash trade'
  purge_reset_result:
    0x59:
      id: 'sent'
      doc: 'Sent to the matching units; it does not mean a lockout was in place'
    0x20:
      id: 'not_sent'
      doc: 'No release was requested (no F or S, or C without a RiskGroupID), an identical request within one second, or the order handler is not ready'
    0x45:
      id: 'empty_reset'
      doc: 'PurgeReset is empty'
    0x63:
      id: 'invalid_clearing_firm'
      doc: 'Invalid ClearingFirm'
    0x55:
      id: 'missing_or_unknown_symbol'
      doc: 'Missing or unknown Symbol'
    0x4d:
      id: 'invalid_matching_unit'
      doc: 'Invalid TargetMatchingUnit, or TargetMatchingUnit sent with S'
    0x46:
      id: 'clearing_firm_reset_rate_exceeded'
      doc: 'ClearingFirm reset rate exceeded'
    0x53:
      id: 'symbol_reset_rate_exceeded'
      doc: 'Symbol reset rate exceeded'
    0x43:
      id: 'risk_group_id_reset_rate_exceeded'
      doc: 'RiskGroupID reset rate exceeded'
    0x49:
      id: 'data_centre_inactive'
      doc: 'Data centre inactive'
    0x79:
      id: 'rejected_during_replay'
      doc: 'Rejected during replay'

