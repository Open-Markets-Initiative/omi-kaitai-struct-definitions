# ---------------------------------------------------------------------
# Kaitai struct definition for: Bse BseIndia Eti Fbe v1.6.14
#
# Protocol:
#   Organization: BSE Limited
#   Protocol: Enhanced Trading Interface
#   Encoding: Flat Binary Encoding
#   Version: 1.6.14
#   Date: 3/30/2026
#   Specification: BSE_ETI_Manual_V1.6.14.pdf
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
  id: bse_bseindia_eti_fbe_v1_6_14_server
  title: Bse BseIndia Eti Fbe v1.6.14
  license: MIT-0
  endian: le

doc: 'BSE Limited BSE India Enhanced Trading Interface Fbe v1.6.14'
doc-ref: https://www.bseindia.com/nta

seq:
  - id: server_message
    type: server_message_struct
    repeat: eos
    doc: 'Bse Eti Message sent by Bse to the participant'

types:
  server_message_struct:
    seq:
      - id: message_header
        type: message_header
        doc: 'Bse Eti message header'
      - id: server_payload
        size: message_header.body_len - 6
        type:
          switch-on: message_header.template_id
          cases:
            'template_id::broadcast_error_notification': broadcast_error_notification
            'template_id::debt_inquiry_response': debt_inquiry_response
            'template_id::delete_all_order_broadcast': delete_all_order_broadcast
            'template_id::delete_all_order_nr_response': delete_all_order_nr_response
            'template_id::delete_all_order_quote_event_broadcast': delete_all_order_quote_event_broadcast
            'template_id::delete_all_order_response': delete_all_order_response
            'template_id::delete_all_quote_broadcast': delete_all_quote_broadcast
            'template_id::delete_all_quote_response': delete_all_quote_response
            'template_id::delete_order_broadcast': delete_order_broadcast
            'template_id::delete_order_nr_response': delete_order_nr_response
            'template_id::delete_order_response': delete_order_response
            'template_id::forced_logout_notification': forced_logout_notification
            'template_id::gateway_response': gateway_response
            'template_id::gw_order_acknowledgement': gw_order_acknowledgement
            'template_id::heartbeat_notification': heartbeat_notification
            'template_id::inquire_session_list_response': inquire_session_list_response
            'template_id::logon_response': logon_response
            'template_id::logout_response': logout_response
            'template_id::mass_quote_response': mass_quote_response
            'template_id::modify_order_nr_response': modify_order_nr_response
            'template_id::modify_order_response': modify_order_response
            'template_id::multi_leg_exec_report_broadcast': multi_leg_exec_report_broadcast
            'template_id::multi_leg_exec_response': multi_leg_exec_response
            'template_id::multi_leg_order_reject': multi_leg_order_reject
            'template_id::new_order_nr_response': new_order_nr_response
            'template_id::new_order_response': new_order_response
            'template_id::news_broadcast': news_broadcast
            'template_id::order_exec_notification': order_exec_notification
            'template_id::order_exec_report_broadcast': order_exec_report_broadcast
            'template_id::order_exec_response': order_exec_response
            'template_id::quote_exec_report_broadcast': quote_exec_report_broadcast
            'template_id::quote_execution_report': quote_execution_report
            'template_id::reject': reject
            'template_id::retransmit_me_message_response': retransmit_me_message_response
            'template_id::retransmit_response': retransmit_response
            'template_id::risk_collateral_alert_admin_broadcast': risk_collateral_alert_admin_broadcast
            'template_id::risk_collateral_alert_broadcast': risk_collateral_alert_broadcast
            'template_id::risk_notification_broadcast': risk_notification_broadcast
            'template_id::service_availability_broadcast': service_availability_broadcast
            'template_id::session_password_change_response': session_password_change_response
            'template_id::session_registration_response': session_registration_response
            'template_id::subscribe_response': subscribe_response
            'template_id::tm_trading_session_status_broadcast': tm_trading_session_status_broadcast
            'template_id::throttle_update_notification': throttle_update_notification
            'template_id::trade_broadcast': trade_broadcast
            'template_id::trade_enhancement_broadcast': trade_enhancement_broadcast
            'template_id::trading_session_status_broadcast': trading_session_status_broadcast
            'template_id::unsubscribe_response': unsubscribe_response
            'template_id::user_login_response': user_login_response
            'template_id::user_logout_response': user_logout_response
            'template_id::user_password_change_response': user_password_change_response
  message_header:
    seq:
      - id: body_len
        type: u4
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: template_id
        type: u2
        enum: template_id
        doc: 'Nullable, No Value = 0xFFFF'
  broadcast_error_notification:
    seq:
      - id: filler4
        size: 2
      - id: notif_header_comp
        type: notif_header_comp
      - id: appl_id_status
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: ref_appl_sub_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: len_var_text
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: ref_appl_id
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: session_status
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad4
        size: 4
      - id: var_text
        type: str_2000_nullable
      - id: alignment_padding
        size: (8 - (_io.pos + 6) % 8) % 8
        if: (_io.pos + 6) % 8 != 0
        doc: 'Alignment'
  notif_header_comp:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
  debt_inquiry_response:
    seq:
      - id: filler4
        size: 2
      - id: nr_response_header_me_comp
        type: nr_response_header_me_comp
      - id: underlying_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: yield_field
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: accrued_interest_amt
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: gross_trade_amt
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: underlying_dirty_price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: order_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: settl_type
        type: yyyymmdd_date_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
  nr_response_header_me_comp:
    seq:
      - id: request_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: request_out
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trd_reg_ts_time_in
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trd_reg_ts_time_out
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: response_in
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: msg_seq_num
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: last_fragment
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad3
        size: 3
  delete_all_order_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_me_comp
        type: rbc_header_me_comp
      - id: mass_action_report_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: target_party_id_session_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: target_party_id_executing_trader
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: party_id_entering_trader
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: algo_id
        type: str_16_nullable
      - id: filler1
        size: 8
      - id: filler2
        size: 4
      - id: filler3
        size: 4
      - id: num_not_affected_orders_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: party_id_entering_firm
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: mass_action_reason
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: exec_inst
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad3
        size: 3
      - id: not_affected_orders_grp_comp
        type: not_affected_orders_grp_comp
        repeat: expr
        repeat-expr: num_not_affected_orders_grp_comp
  rbc_header_me_comp:
    seq:
      - id: trd_reg_ts_time_out
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: appl_sub_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: partition_id
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: appl_msg_id
        size: 16
        doc: 'Nullable, No Value = 0x00000000000000000000000000000000'
      - id: appl_id
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: appl_resend_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: last_fragment
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad7
        size: 7
  not_affected_orders_grp_comp:
    seq:
      - id: not_affected_order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: not_aff_orig_cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
  delete_all_order_nr_response:
    seq:
      - id: filler4
        size: 2
      - id: nr_response_header_me_comp
        type: nr_response_header_me_comp
      - id: mass_action_report_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
  delete_all_order_quote_event_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_me_comp
        type: rbc_header_me_comp
      - id: mass_action_report_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: mass_action_reason
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: exec_inst
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad2
        size: 2
  delete_all_order_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_me_comp
        type: response_header_me_comp
      - id: mass_action_report_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: num_not_affected_orders_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: pad6
        size: 6
      - id: not_affected_orders_grp_comp
        type: not_affected_orders_grp_comp
        repeat: expr
        repeat-expr: num_not_affected_orders_grp_comp
  response_header_me_comp:
    seq:
      - id: request_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: request_out
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trd_reg_ts_time_in
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trd_reg_ts_time_out
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: response_in
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: msg_seq_num
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: partition_id
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: appl_id
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: appl_msg_id
        size: 16
        doc: 'Nullable, No Value = 0x00000000000000000000000000000000'
      - id: last_fragment
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
  delete_all_quote_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_me_comp
        type: rbc_header_me_comp
      - id: mass_action_report_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: target_party_id_session_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: party_id_entering_trader
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: target_party_id_executing_trader
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: algo_id
        type: str_16_nullable
      - id: filler1
        size: 8
      - id: filler2
        size: 4
      - id: filler3
        size: 4
      - id: num_not_affected_securities_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: mass_action_reason
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: party_id_entering_firm
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: target_party_id_desk_id
        type: str_3_nullable
      - id: pad1
        size: 1
      - id: not_affected_securities_grp_comp
        type: not_affected_securities_grp_comp
        repeat: expr
        repeat-expr: num_not_affected_securities_grp_comp
  not_affected_securities_grp_comp:
    seq:
      - id: not_affected_security_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
  delete_all_quote_response:
    seq:
      - id: filler4
        size: 2
      - id: nr_response_header_me_comp
        type: nr_response_header_me_comp
      - id: mass_action_report_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: num_not_affected_securities_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: pad6
        size: 6
      - id: not_affected_securities_grp_comp
        type: not_affected_securities_grp_comp
        repeat: expr
        repeat-expr: num_not_affected_securities_grp_comp
  delete_order_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_me_comp
        type: rbc_header_me_comp
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: orig_cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: message_tag
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cxl_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: party_id_entering_trader
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: party_id_entering_firm
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: side
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad5
        size: 5
  delete_order_nr_response:
    seq:
      - id: filler4
        size: 2
      - id: nr_response_header_me_comp
        type: nr_response_header_me_comp
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: orig_cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cxl_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad3
        size: 3
  delete_order_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_me_comp
        type: response_header_me_comp
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: orig_cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cxl_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad3
        size: 3
  forced_logout_notification:
    seq:
      - id: filler4
        size: 2
      - id: notif_header_comp
        type: notif_header_comp
      - id: len_var_text
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: pad6
        size: 6
      - id: var_text
        type: str_2000_nullable
      - id: alignment_padding
        size: (8 - (_io.pos + 6) % 8) % 8
        if: (_io.pos + 6) % 8 != 0
        doc: 'Alignment'
  gateway_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
      - id: gateway_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: gateway_sub_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: secondary_gateway_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: secondary_gateway_sub_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: session_mode
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: trad_ses_mode
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: security_key
        type: str_32_nullable
      - id: initialization_vector
        type: str_16_nullable
      - id: pad6
        size: 6
  response_header_comp:
    seq:
      - id: request_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: msg_seq_num
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: pad4
        size: 4
  gw_order_acknowledgement:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
      - id: primary_order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: message_tag
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: pad4
        size: 4
  heartbeat_notification:
    seq:
      - id: filler4
        size: 2
      - id: notif_header_comp
        type: notif_header_comp
  inquire_session_list_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
      - id: num_sessions_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: pad6
        size: 6
      - id: sessions_grp_comp
        type: sessions_grp_comp
        repeat: expr
        repeat-expr: num_sessions_grp_comp
  sessions_grp_comp:
    seq:
      - id: party_id_session_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: session_mode
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: session_sub_mode
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad2
        size: 2
  logon_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
      - id: throttle_time_interval
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: last_login_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: last_login_ip
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: throttle_no_msgs
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: throttle_disconnect_limit
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: heart_bt_int
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: session_instance_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: trad_ses_mode
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: no_of_partition
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: days_left_for_passwd_expiry
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: grace_logins_left
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: default_cstm_appl_ver_id
        type: str_30_nullable
      - id: pad2
        size: 2
  logout_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
  mass_quote_response:
    seq:
      - id: filler4
        size: 2
      - id: nr_response_header_me_comp
        type: nr_response_header_me_comp
      - id: quote_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: quote_response_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: num_quote_entry_ack_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: pad3
        size: 3
      - id: quote_entry_ack_grp_comp
        type: quote_entry_ack_grp_comp
        repeat: expr
        repeat-expr: num_quote_entry_ack_grp_comp
  quote_entry_ack_grp_comp:
    seq:
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: bid_cxl_size
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: offer_cxl_size
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: quote_entry_reject_reason
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: quote_entry_status
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad3
        size: 3
  modify_order_nr_response:
    seq:
      - id: filler4
        size: 2
      - id: nr_response_header_me_comp
        type: nr_response_header_me_comp
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: orig_cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: price_mk_to_limit_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: yield_field
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: underlying_dirty_price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: activity_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: filler1
        size: 8
      - id: filler2
        size: 4
      - id: leaves_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cxl_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: filler4v2
        size: 2
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: rollover_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
  modify_order_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_me_comp
        type: response_header_me_comp
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: orig_cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: price_mk_to_limit_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: yield_field
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: underlying_dirty_price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: trd_reg_ts_time_priority
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: activity_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: filler1
        size: 8
      - id: filler2
        size: 4
      - id: leaves_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cxl_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: filler4v2
        size: 2
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: rollover_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
  multi_leg_exec_report_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_me_comp
        type: rbc_header_me_comp
      - id: sender_location_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: num_instrmnt_leg_exec_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: account_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: num_multi_leg_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: num_multi_leg_fill_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: algo_id
        type: str_16_nullable
      - id: client_code
        type: str_12_nullable
      - id: cp_code
        type: str_12_nullable
      - id: pad3
        size: 3
      - id: multi_leg_grp_comp
        type: multi_leg_grp_comp
        repeat: expr
        repeat-expr: num_multi_leg_grp_comp
      - id: multi_leg_fill_grp_comp
        type: multi_leg_fill_grp_comp
        repeat: expr
        repeat-expr: num_multi_leg_fill_grp_comp
      - id: instrmnt_leg_exec_grp_comp
        type: instrmnt_leg_exec_grp_comp
        repeat: expr
        repeat-expr: num_instrmnt_leg_exec_grp_comp
  multi_leg_grp_comp:
    seq:
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: max_price_percentage
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: message_tag
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: order_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cxl_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: side
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: ord_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad2
        size: 2
  multi_leg_fill_grp_comp:
    seq:
      - id: fill_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: fill_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: fill_match_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: fill_exec_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: pad4
        size: 4
  instrmnt_leg_exec_grp_comp:
    seq:
      - id: leg_security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: leg_last_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: leg_last_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: leg_exec_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: leg_side
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: no_fills_index
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad6
        size: 6
  multi_leg_exec_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_me_comp
        type: response_header_me_comp
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: num_instrmnt_leg_exec_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: num_multi_leg_exec_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: num_multi_leg_fill_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: algo_id
        type: str_16_nullable
      - id: pad4
        size: 4
      - id: multi_leg_exec_grp_comp
        type: multi_leg_exec_grp_comp
        repeat: expr
        repeat-expr: num_multi_leg_exec_grp_comp
      - id: multi_leg_fill_grp_comp
        type: multi_leg_fill_grp_comp
        repeat: expr
        repeat-expr: num_multi_leg_fill_grp_comp
      - id: instrmnt_leg_exec_grp_comp
        type: instrmnt_leg_exec_grp_comp
        repeat: expr
        repeat-expr: num_instrmnt_leg_exec_grp_comp
  multi_leg_exec_grp_comp:
    seq:
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cxl_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: pad4
        size: 4
  multi_leg_order_reject:
    seq:
      - id: filler4
        size: 2
      - id: nr_response_header_me_comp
        type: nr_response_header_me_comp
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: session_reject_reason
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: len_var_text
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: pad2
        size: 2
      - id: var_text
        type: str_2000_nullable
      - id: alignment_padding
        size: (8 - (_io.pos + 6) % 8) % 8
        if: (_io.pos + 6) % 8 != 0
        doc: 'Alignment'
  new_order_nr_response:
    seq:
      - id: filler4
        size: 2
      - id: nr_response_header_me_comp
        type: nr_response_header_me_comp
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: price_mk_to_limit_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: yield_field
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: underlying_dirty_price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: activity_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: filler1
        size: 8
      - id: filler2
        size: 4
      - id: filler4v2
        size: 2
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: rollover_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad4
        size: 4
  new_order_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_me_comp
        type: response_header_me_comp
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: price_mk_to_limit_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: yield_field
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: underlying_dirty_price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trd_reg_ts_entry_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trd_reg_ts_time_priority
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: activity_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: filler1
        size: 8
      - id: filler2
        size: 4
      - id: filler4v2
        size: 2
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: rollover_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad4
        size: 4
  news_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_comp
        type: rbc_header_comp
      - id: orig_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: len_var_text
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: headline
        type: str_256_nullable
      - id: pad6
        size: 6
      - id: var_text
        type: str_2000_nullable
      - id: alignment_padding
        size: (8 - (_io.pos + 6) % 8) % 8
        if: (_io.pos + 6) % 8 != 0
        doc: 'Alignment'
  rbc_header_comp:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: appl_seq_num
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: appl_sub_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: partition_id
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: appl_resend_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: appl_id
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: last_fragment
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad7
        size: 7
  order_exec_notification:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_me_comp
        type: rbc_header_me_comp
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: sender_location_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: orig_cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: activity_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: filler1
        size: 8
      - id: filler2
        size: 4
      - id: message_tag
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: leaves_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cxl_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: num_instrmnt_leg_exec_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: filler4v2
        size: 2
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: account_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: triggered
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: num_fills_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: side
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: rollover_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: account
        type: str_2_nullable
      - id: algo_id
        type: str_16_nullable
      - id: client_code
        type: str_12_nullable
      - id: cp_code
        type: str_12_nullable
      - id: free_text_3
        type: str_12_nullable
      - id: pad4
        size: 4
      - id: fills_grp_comp
        type: fills_grp_comp
        repeat: expr
        repeat-expr: num_fills_grp_comp
      - id: instrmnt_leg_exec_grp_comp
        type: instrmnt_leg_exec_grp_comp
        repeat: expr
        repeat-expr: num_instrmnt_leg_exec_grp_comp
  fills_grp_comp:
    seq:
      - id: fill_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: fill_yield
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: fill_dirty_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: fill_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: fill_match_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: fill_exec_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: fill_liquidity_ind
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad3
        size: 3
  order_exec_report_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_me_comp
        type: rbc_header_me_comp
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: orig_cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: max_price_percentage
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: sender_location_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trd_reg_ts_entry_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trd_reg_ts_time_priority
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: stop_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: underlying_dirty_price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: yield_field
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: activity_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: filler1
        size: 8
      - id: filler2
        size: 4
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: message_tag
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: leaves_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: max_show
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cxl_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: order_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: expire_date
        type: yyyymmdd_date_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: party_id_executing_unit
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: party_id_session_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: party_id_executing_trader
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: party_id_entering_trader
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: filler4v2
        size: 2
      - id: num_instrmnt_leg_exec_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: account_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: party_id_entering_firm
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: side
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: ord_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: trading_capacity
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: time_in_force
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: exec_inst
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: trading_session_sub_id
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: appl_seq_indicator
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: stpc_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: rollover_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: account
        type: str_2_nullable
      - id: position_effect
        type: str
        size: 1
        encoding: ASCII
      - id: party_id_take_up_trading_firm
        type: str_5_nullable
      - id: party_id_order_origination_firm
        type: str_7_nullable
      - id: party_id_beneficiary
        type: str_9_nullable
      - id: party_id_location_id
        type: str_2_nullable
      - id: cust_order_handling_inst
        type: str
        size: 1
        encoding: ASCII
      - id: regulatory_text
        type: str_20_nullable
      - id: algo_id
        type: str_16_nullable
      - id: client_code
        type: str_12_nullable
      - id: cp_code
        type: str_12_nullable
      - id: free_text_3
        type: str_12_nullable
      - id: num_fills_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: num_leg_ord_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: triggered
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad2
        size: 2
      - id: leg_ord_grp_comp
        type: leg_ord_grp_comp
        repeat: expr
        repeat-expr: num_leg_ord_grp_comp
      - id: fills_grp_comp
        type: fills_grp_comp
        repeat: expr
        repeat-expr: num_fills_grp_comp
      - id: instrmnt_leg_exec_grp_comp
        type: instrmnt_leg_exec_grp_comp
        repeat: expr
        repeat-expr: num_instrmnt_leg_exec_grp_comp
  leg_ord_grp_comp:
    seq:
      - id: leg_account
        type: str_2_nullable
      - id: leg_position_effect
        type: str
        size: 1
        encoding: ASCII
      - id: pad5
        size: 5
  order_exec_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_me_comp
        type: response_header_me_comp
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: orig_cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trd_reg_ts_entry_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trd_reg_ts_time_priority
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: activity_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: filler2
        size: 4
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: leaves_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: cxl_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: filler4v2
        size: 2
      - id: num_instrmnt_leg_exec_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: exec_restatement_reason
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: ord_status
        type: u1
        enum: ord_status
      - id: exec_type
        type: u1
        enum: exec_type
      - id: triggered
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: rollover_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: num_fills_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: algo_id
        type: str_16_nullable
      - id: fills_grp_comp
        type: fills_grp_comp
        repeat: expr
        repeat-expr: num_fills_grp_comp
      - id: instrmnt_leg_exec_grp_comp
        type: instrmnt_leg_exec_grp_comp
        repeat: expr
        repeat-expr: num_instrmnt_leg_exec_grp_comp
  quote_exec_report_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_me_comp
        type: rbc_header_me_comp
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: num_quote_event_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: stpc_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad6
        size: 6
      - id: quote_event_grp_comp
        type: quote_event_grp_comp
        repeat: expr
        repeat-expr: num_quote_event_grp_comp
  quote_event_grp_comp:
    seq:
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: sender_location_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: quote_event_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: quote_msg_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: quote_event_match_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: message_tag
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: quote_event_exec_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: quote_event_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: quote_event_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: quote_event_side
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: quote_event_liquidity_ind
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: quote_event_reason
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: account_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: algo_id
        type: str_16_nullable
      - id: client_code
        type: str_12_nullable
      - id: cp_code
        type: str_12_nullable
      - id: pad3
        size: 3
  quote_execution_report:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_me_comp
        type: rbc_header_me_comp
      - id: exec_id
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: num_quote_leg_exec_grp_comp
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: num_quote_event_grp_comp
        type: u1
        doc: 'Nullable, No Value = 0xFF'
      - id: stpc_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: quote_event_grp_comp
        type: quote_event_grp_comp
        repeat: expr
        repeat-expr: num_quote_event_grp_comp
      - id: quote_leg_exec_grp_comp
        type: quote_leg_exec_grp_comp
        repeat: expr
        repeat-expr: num_quote_leg_exec_grp_comp
  quote_leg_exec_grp_comp:
    seq:
      - id: leg_security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: leg_last_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: leg_last_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: leg_exec_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: leg_side
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: no_quote_events_index
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad6
        size: 6
  reject:
    seq:
      - id: filler4
        size: 2
      - id: nr_response_header_me_comp
        type: nr_response_header_me_comp
      - id: session_reject_reason
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: len_var_text
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: session_status
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad1
        size: 1
      - id: var_text
        type: str_2000_nullable
      - id: alignment_padding
        size: (8 - (_io.pos + 6) % 8) % 8
        if: (_io.pos + 6) % 8 != 0
        doc: 'Alignment'
  retransmit_me_message_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
      - id: appl_total_message_count
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: appl_end_msg_id
        size: 16
        doc: 'Nullable, No Value = 0x00000000000000000000000000000000'
      - id: ref_appl_last_msg_id
        size: 16
        doc: 'Nullable, No Value = 0x00000000000000000000000000000000'
      - id: pad6
        size: 6
  retransmit_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
      - id: appl_end_seq_num
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: ref_appl_last_seq_num
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: appl_total_message_count
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: pad6
        size: 6
  risk_collateral_alert_admin_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_comp
        type: rbc_header_comp
      - id: total_collateral
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: utilized_collateral
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: unutilized_collateral
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: orig_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: percentage_utilized
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: market_id
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: len_var_text
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: rrm_state
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: member_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: increment_decrement_status
        type: s1_nullable
        doc: 'Nullable, No Value = 0x80'
      - id: segment_indicator
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: duration
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: client_code
        type: str_12_nullable
      - id: business_unit_symbol
        type: str_8_nullable
      - id: pad3
        size: 3
      - id: var_text
        type: str_2000_nullable
      - id: alignment_padding
        size: (8 - (_io.pos + 6) % 8) % 8
        if: (_io.pos + 6) % 8 != 0
        doc: 'Alignment'
  risk_collateral_alert_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_comp
        type: rbc_header_comp
      - id: orig_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: percentage_utilized
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: market_id
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: len_var_text
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: rrm_state
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: member_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: increment_decrement_status
        type: s1_nullable
        doc: 'Nullable, No Value = 0x80'
      - id: segment_indicator
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: duration
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: client_code
        type: str_12_nullable
      - id: business_unit_symbol
        type: str_8_nullable
      - id: pad3
        size: 3
      - id: var_text
        type: str_2000_nullable
      - id: alignment_padding
        size: (8 - (_io.pos + 6) % 8) % 8
        if: (_io.pos + 6) % 8 != 0
        doc: 'Alignment'
  risk_notification_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_comp
        type: rbc_header_comp
      - id: transact_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trade_date
        type: yyyymmdd_date_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: party_detail_id_executing_unit
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: requesting_party_id_executing_system
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: market_id
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: risk_mode_status
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: segment_indicator
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: list_update_action
        type: u1
        enum: list_update_action
      - id: risk_limit_action
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: scope_identifier
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: client_code
        type: str_12_nullable
      - id: requesting_party_entering_firm
        type: str_9_nullable
      - id: requesting_party_clearing_firm
        type: str_9_nullable
      - id: business_unit_symbol
        type: str_8_nullable
      - id: pad3
        size: 3
  service_availability_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: nrbc_header_comp
        type: nrbc_header_comp
      - id: matching_engine_trade_date
        type: yyyymmdd_date_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: trade_manager_trade_date
        type: yyyymmdd_date_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: appl_seq_trade_date
        type: yyyymmdd_date_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: partition_id
        type: u2_nullable
        doc: 'Nullable, No Value = 0xFFFF'
      - id: matching_engine_status
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: trade_manager_status
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: appl_seq_status
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad7
        size: 7
  nrbc_header_comp:
    seq:
      - id: sending_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: appl_sub_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: appl_id
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: last_fragment
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad2
        size: 2
  session_password_change_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
  session_registration_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
      - id: status
        type: u1
        enum: status
      - id: pad1
        size: 1
      - id: len_var_text
        type: u2
        doc: 'Nullable, No Value = 0xFFFF'
      - id: pad4
        size: 4
      - id: var_text
        type: str_2000_nullable
      - id: alignment_padding
        size: (8 - (_io.pos + 6) % 8) % 8
        if: (_io.pos + 6) % 8 != 0
        doc: 'Alignment'
  subscribe_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
      - id: appl_sub_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: pad4
        size: 4
  tm_trading_session_status_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_comp
        type: rbc_header_comp
      - id: trad_ses_event
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad7
        size: 7
  throttle_update_notification:
    seq:
      - id: filler4
        size: 2
      - id: notif_header_comp
        type: notif_header_comp
      - id: throttle_time_interval
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: throttle_no_msgs
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: throttle_disconnect_limit
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
  trade_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_comp
        type: rbc_header_comp
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: related_security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: last_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: side_last_px
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: clearing_trade_price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: yield_field
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: underlying_dirty_price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: transact_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: sender_location_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: cl_ord_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: activity_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: filler1
        size: 8
      - id: filler2
        size: 4
      - id: message_tag
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: trade_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: orig_trade_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: root_party_id_executing_unit
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: root_party_id_session_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: root_party_id_executing_trader
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: root_party_id_clearing_unit
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: cum_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: leaves_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: related_symbol
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: last_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: side_last_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: clearing_trade_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: side_trade_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: match_date
        type: yyyymmdd_date_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: trd_match_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: strategy_link_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: tot_num_trade_reports
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: filler4v2
        size: 2
      - id: multi_leg_reporting_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: trade_report_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: transfer_reason
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: rollover_flag
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: root_party_id_beneficiary
        type: str_9_nullable
      - id: root_party_id_take_up_trading_firm
        type: str_5_nullable
      - id: root_party_id_order_origination_firm
        type: str_7_nullable
      - id: account_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: match_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: match_sub_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: side
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: aggressor_indicator
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: trading_capacity
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: account
        type: str_2_nullable
      - id: position_effect
        type: str
        size: 1
        encoding: ASCII
      - id: cust_order_handling_inst
        type: str
        size: 1
        encoding: ASCII
      - id: algo_id
        type: str_16_nullable
      - id: client_code
        type: str_12_nullable
      - id: cp_code
        type: str_12_nullable
      - id: free_text_3
        type: str_12_nullable
      - id: order_category
        type: u1
        enum: order_category
      - id: ord_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: related_product_complex
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: order_side
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: root_party_clearing_organization
        type: str_4_nullable
      - id: root_party_executing_firm
        type: str_5_nullable
      - id: root_party_executing_trader
        type: str_6_nullable
      - id: root_party_clearing_firm
        type: str_5_nullable
      - id: pad7
        size: 7
  trade_enhancement_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_comp
        type: rbc_header_comp
      - id: security_id
        type: s8_nullable
        doc: 'Nullable, No Value = 0x8000000000000000'
      - id: clearing_trade_price
        type: decimal_s8_8_nullable
        doc: 'Implied decimal with scale 1e-8. Nullable, No Value = 0x8000000000000000'
      - id: transact_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: order_id
        type: u8_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: trade_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: root_party_id_session_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: side_trade_id
        type: u4_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: match_date
        type: yyyymmdd_date_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: clearing_trade_qty
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: account_type
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: side
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: auto_accept_indicator
        type: u1
        enum: auto_accept_indicator
      - id: cp_code
        type: str_12_nullable
      - id: client_code
        type: str_12_nullable
      - id: pad5
        size: 5
  trading_session_status_broadcast:
    seq:
      - id: filler4
        size: 2
      - id: rbc_header_me_comp
        type: rbc_header_me_comp
      - id: market_segment_id
        type: s4_nullable
        doc: 'Nullable, No Value = 0x80000000'
      - id: trade_date
        type: yyyymmdd_date_nullable
        doc: 'Nullable, No Value = 0xFFFFFFFF'
      - id: trad_ses_event
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: ref_appl_last_msg_id
        size: 16
        doc: 'Nullable, No Value = 0x00000000000000000000000000000000'
      - id: pad7
        size: 7
  unsubscribe_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
  user_login_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
      - id: last_login_time
        type: nanosecond_timestamp_nullable
        doc: 'Nanoseconds since Unix epoch. Nullable, No Value = 0xFFFFFFFFFFFFFFFF'
      - id: days_left_for_passwd_expiry
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: grace_logins_left
        type: u1_nullable
        doc: 'Nullable, No Value = 0xFF'
      - id: pad6
        size: 6
  user_logout_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
  user_password_change_response:
    seq:
      - id: filler4
        size: 2
      - id: response_header_comp
        type: response_header_comp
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
  nanosecond_timestamp_nullable:
    seq:
      - id: value
        type: nanosecond_timestamp
    instances:
      is_null:
        value: value.time == -1
  u4_nullable:
    seq:
      - id: value
        type: u4
    instances:
      is_null:
        value: value == 4294967295
  u1_nullable:
    seq:
      - id: value
        type: u1
    instances:
      is_null:
        value: value == 255
  str_2000_nullable:
    seq:
      - id: value
        size: 2000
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
  s4_nullable:
    seq:
      - id: value
        type: s4
    instances:
      is_null:
        value: value == -2147483648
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
  yyyymmdd_date_nullable:
    seq:
      - id: value
        type: yyyymmdd_date
    instances:
      is_null:
        value: value.packed == -1
  u2_nullable:
    seq:
      - id: value
        type: u2
    instances:
      is_null:
        value: value == 65535
  str_16_nullable:
    seq:
      - id: value
        size: 16
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  u8_nullable:
    seq:
      - id: value
        type: u8
    instances:
      is_null:
        value: value == 18446744073709551615
  str_3_nullable:
    seq:
      - id: value
        size: 3
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_32_nullable:
    seq:
      - id: value
        size: 32
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_30_nullable:
    seq:
      - id: value
        size: 30
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_12_nullable:
    seq:
      - id: value
        size: 12
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_256_nullable:
    seq:
      - id: value
        size: 256
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_2_nullable:
    seq:
      - id: value
        size: 2
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_5_nullable:
    seq:
      - id: value
        size: 5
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
  str_9_nullable:
    seq:
      - id: value
        size: 9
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
  s1_nullable:
    seq:
      - id: value
        type: s1
    instances:
      is_null:
        value: value == -128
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
  str_6_nullable:
    seq:
      - id: value
        size: 6
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0

enums:
  template_id:
    10032:
      id: 'broadcast_error_notification'
      doc: 'Broadcast Error Notification TemplateId'
    10390:
      id: 'debt_inquiry_request'
      doc: 'Debt Inquiry Request TemplateId'
    10391:
      id: 'debt_inquiry_response'
      doc: 'Debt Inquiry Response TemplateId'
    10122:
      id: 'delete_all_order_broadcast'
      doc: 'Delete All Order Broadcast TemplateId'
    10124:
      id: 'delete_all_order_nr_response'
      doc: 'Delete All Order Nr Response TemplateId'
    10308:
      id: 'delete_all_order_quote_event_broadcast'
      doc: 'Delete All Order Quote Event Broadcast TemplateId'
    10120:
      id: 'delete_all_order_request'
      doc: 'Delete All Order Request TemplateId'
    10121:
      id: 'delete_all_order_response'
      doc: 'Delete All Order Response TemplateId'
    10410:
      id: 'delete_all_quote_broadcast'
      doc: 'Delete All Quote Broadcast TemplateId'
    10408:
      id: 'delete_all_quote_request'
      doc: 'Delete All Quote Request TemplateId'
    10409:
      id: 'delete_all_quote_response'
      doc: 'Delete All Quote Response TemplateId'
    10112:
      id: 'delete_order_broadcast'
      doc: 'Delete Order Broadcast TemplateId'
    10123:
      id: 'delete_order_complex_request'
      doc: 'Delete Order Complex Request TemplateId'
    10111:
      id: 'delete_order_nr_response'
      doc: 'Delete Order Nr Response TemplateId'
    10110:
      id: 'delete_order_response'
      doc: 'Delete Order Response TemplateId'
    10109:
      id: 'delete_order_single_request'
      doc: 'Delete Order Single Request TemplateId'
    10012:
      id: 'forced_logout_notification'
      doc: 'Forced Logout Notification TemplateId'
    10020:
      id: 'gateway_request'
      doc: 'Gateway Request TemplateId'
    10022:
      id: 'gateway_response'
      doc: 'Gateway Response TemplateId'
    10990:
      id: 'gw_order_acknowledgement'
      doc: 'Gw Order Acknowledgement TemplateId'
    10011:
      id: 'heartbeat'
      doc: 'Heartbeat TemplateId'
    10023:
      id: 'heartbeat_notification'
      doc: 'Heartbeat Notification TemplateId'
    10035:
      id: 'inquire_session_list_request'
      doc: 'Inquire Session List Request TemplateId'
    10036:
      id: 'inquire_session_list_response'
      doc: 'Inquire Session List Response TemplateId'
    10000:
      id: 'logon_request'
      doc: 'Logon Request TemplateId'
    10001:
      id: 'logon_response'
      doc: 'Logon Response TemplateId'
    10002:
      id: 'logout_request'
      doc: 'Logout Request TemplateId'
    10003:
      id: 'logout_response'
      doc: 'Logout Response TemplateId'
    10405:
      id: 'mass_quote_request'
      doc: 'Mass Quote Request TemplateId'
    10406:
      id: 'mass_quote_response'
      doc: 'Mass Quote Response TemplateId'
    10114:
      id: 'modify_order_complex_request'
      doc: 'Modify Order Complex Request TemplateId'
    10108:
      id: 'modify_order_nr_response'
      doc: 'Modify Order Nr Response TemplateId'
    10107:
      id: 'modify_order_response'
      doc: 'Modify Order Response TemplateId'
    10106:
      id: 'modify_order_single_request'
      doc: 'Modify Order Single Request TemplateId'
    10126:
      id: 'modify_order_single_short_request'
      doc: 'Modify Order Single Short Request TemplateId'
    10994:
      id: 'multi_leg_exec_report_broadcast'
      doc: 'Multi Leg Exec Report Broadcast TemplateId'
    10993:
      id: 'multi_leg_exec_response'
      doc: 'Multi Leg Exec Response TemplateId'
    10992:
      id: 'multi_leg_order_reject'
      doc: 'Multi Leg Order Reject TemplateId'
    10991:
      id: 'multi_leg_order_request'
      doc: 'Multi Leg Order Request TemplateId'
    10113:
      id: 'new_order_complex_request'
      doc: 'New Order Complex Request TemplateId'
    10102:
      id: 'new_order_nr_response'
      doc: 'New Order Nr Response TemplateId'
    10101:
      id: 'new_order_response'
      doc: 'New Order Response TemplateId'
    10100:
      id: 'new_order_single_request'
      doc: 'New Order Single Request TemplateId'
    10125:
      id: 'new_order_single_short_request'
      doc: 'New Order Single Short Request TemplateId'
    10031:
      id: 'news_broadcast'
      doc: 'News Broadcast TemplateId'
    10104:
      id: 'order_exec_notification'
      doc: 'Order Exec Notification TemplateId'
    10117:
      id: 'order_exec_report_broadcast'
      doc: 'Order Exec Report Broadcast TemplateId'
    10103:
      id: 'order_exec_response'
      doc: 'Order Exec Response TemplateId'
    10412:
      id: 'quote_exec_report_broadcast'
      doc: 'Quote Exec Report Broadcast TemplateId'
    10407:
      id: 'quote_execution_report'
      doc: 'Quote Execution Report TemplateId'
    10010:
      id: 'reject'
      doc: 'Reject TemplateId'
    10026:
      id: 'retransmit_me_message_request'
      doc: 'Retransmit Me Message Request TemplateId'
    10027:
      id: 'retransmit_me_message_response'
      doc: 'Retransmit Me Message Response TemplateId'
    10008:
      id: 'retransmit_request'
      doc: 'Retransmit Request TemplateId'
    10009:
      id: 'retransmit_response'
      doc: 'Retransmit Response TemplateId'
    10048:
      id: 'risk_collateral_alert_admin_broadcast'
      doc: 'Risk Collateral Alert Admin Broadcast TemplateId'
    10049:
      id: 'risk_collateral_alert_broadcast'
      doc: 'Risk Collateral Alert Broadcast TemplateId'
    10033:
      id: 'risk_notification_broadcast'
      doc: 'Risk Notification Broadcast TemplateId'
    10030:
      id: 'service_availability_broadcast'
      doc: 'Service Availability Broadcast TemplateId'
    10997:
      id: 'session_password_change_request'
      doc: 'Session Password Change Request TemplateId'
    10995:
      id: 'session_password_change_response'
      doc: 'Session Password Change Response TemplateId'
    10053:
      id: 'session_registration_request'
      doc: 'Session Registration Request TemplateId'
    10054:
      id: 'session_registration_response'
      doc: 'Session Registration Response TemplateId'
    10025:
      id: 'subscribe_request'
      doc: 'Subscribe Request TemplateId'
    10005:
      id: 'subscribe_response'
      doc: 'Subscribe Response TemplateId'
    10501:
      id: 'tm_trading_session_status_broadcast'
      doc: 'Tm Trading Session Status Broadcast TemplateId'
    10028:
      id: 'throttle_update_notification'
      doc: 'Throttle Update Notification TemplateId'
    10500:
      id: 'trade_broadcast'
      doc: 'Trade Broadcast TemplateId'
    10989:
      id: 'trade_enhancement_broadcast'
      doc: 'Trade Enhancement Broadcast TemplateId'
    10307:
      id: 'trading_session_status_broadcast'
      doc: 'Trading Session Status Broadcast TemplateId'
    10006:
      id: 'unsubscribe_request'
      doc: 'Unsubscribe Request TemplateId'
    10007:
      id: 'unsubscribe_response'
      doc: 'Unsubscribe Response TemplateId'
    10018:
      id: 'user_login_request'
      doc: 'User Login Request TemplateId'
    10019:
      id: 'user_login_response'
      doc: 'User Login Response TemplateId'
    10029:
      id: 'user_logout_request'
      doc: 'User Logout Request TemplateId'
    10024:
      id: 'user_logout_response'
      doc: 'User Logout Response TemplateId'
    10996:
      id: 'user_password_change_request'
      doc: 'User Password Change Request TemplateId'
    10043:
      id: 'user_password_change_response'
      doc: 'User Password Change Response TemplateId'
  appl_usage_orders:
    0x41:
      id: 'automated'
      doc: 'Automated'
    0x4d:
      id: 'manual'
      doc: 'Manual'
    0x42:
      id: 'auto_select'
      doc: 'Both (Automated and Manual)'
    0x4e:
      id: 'none'
      doc: 'None'
  appl_usage_quotes:
    0x41:
      id: 'automated'
      doc: 'Automated'
    0x4d:
      id: 'manual'
      doc: 'Manual'
    0x42:
      id: 'auto_select'
      doc: 'Both (Automated and Manual)'
    0x4e:
      id: 'none'
      doc: 'None'
  order_routing_indicator:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  account_type:
    20:
      id: 'own'
      doc: 'Own'
    30:
      id: 'client'
      doc: 'Client'
  price_validity_check_type:
    0:
      id: 'none'
      doc: 'None'
  quote_size_type:
    1:
      id: 'total_size'
      doc: 'Total Size (Quote Modification)'
    2:
      id: 'open_size'
      doc: 'Open Size(Quote Entry)'
  stpc_flag:
    0:
      id: 'passive'
      doc: 'Passive'
    1:
      id: 'active'
      doc: 'Active'
  appl_seq_indicator:
    0:
      id: 'no_recovery_required'
      doc: 'Lean Order'
    1:
      id: 'recovery_required'
      doc: 'Standard (non lean) Order'
  product_complex:
    1:
      id: 'simple_instrument'
      doc: 'Simple Instrument'
    2:
      id: 'standard_option_strategy'
      doc: 'Standard Option Strategy'
    5:
      id: 'futures_spread'
      doc: 'Futures Spread'
  side:
    1:
      id: 'buy'
      doc: 'Buy'
    2:
      id: 'sell'
      doc: 'Sell'
    3:
      id: 'recall'
      doc: 'Recall'
    4:
      id: 'early_return'
      doc: 'Early return'
  ord_type:
    2:
      id: 'limit'
      doc: 'Limit'
    3:
      id: 'stop'
      doc: 'Stop Market'
    4:
      id: 'stop_limit'
      doc: 'Stop Limit'
    5:
      id: 'market_to_limit'
      doc: 'Market'
    6:
      id: 'block_deal'
      doc: 'Block Deal'
    7:
      id: 'quote'
      doc: 'Quote'
  exec_inst:
    1:
      id: 'h'
      doc: 'Persistent Order (FIX value ''H'')'
    2:
      id: 'q'
      doc: 'Non-persistent Order (FIX value ''Q'')'
    3:
      id: 'hq'
      doc: 'Persistent and non-persistent Orders (FIX value ''H Q'')'
    5:
      id: 'h_6'
      doc: 'Persistent and Book or Cancel Order (FIX value ''H 6'')'
    6:
      id: 'q_6'
      doc: 'Non-persistent and Book or Cancel Order (FIX value ''Q 6'')'
  time_in_force:
    0:
      id: 'day'
      doc: 'Day (GFD)'
    3:
      id: 'ioc'
      doc: 'Immediate or Cancel (IOC)'
    7:
      id: 'gtcl'
      doc: 'Session (GFS)'
  all_or_none_flag:
    0x59:
      id: 'use_all_or_none'
      doc: 'Full Execution Only'
    0x4e:
      id: 'use_all_or_none_not'
      doc: 'Full or Partial Execution'
  ref_appl_id:
    0:
      id: 'trade_enhancement'
      doc: 'Trade Enhancement Data'
    1:
      id: 'trade'
      doc: 'Trade'
    2:
      id: 'news'
      doc: 'News'
    3:
      id: 'service_availability'
      doc: 'Service Availability'
    4:
      id: 'session_data'
      doc: 'Session Data'
    5:
      id: 'listener_data'
      doc: 'Listener Data'
    6:
      id: 'risk_control'
      doc: 'Risk Control'
    8:
      id: 'risk_admin'
      doc: 'Risk Admin'
  appl_id_status:
    105:
      id: 'outbound_conversion_error'
      doc: 'Outbound Conversion Error'
  session_status:
    0:
      id: 'active'
      doc: 'Session active'
    4:
      id: 'logout'
      doc: 'Session logout complete'
  last_fragment:
    0:
      id: 'not_last_message'
      doc: 'Not Last Message'
    1:
      id: 'last_message'
      doc: 'Last Message'
  appl_id:
    0:
      id: 'trade_enhancement'
      doc: 'Trade Enhancement Data'
    1:
      id: 'trade'
      doc: 'Trade'
    2:
      id: 'news'
      doc: 'News'
    3:
      id: 'service_availability'
      doc: 'Service Availability'
    4:
      id: 'session_data'
      doc: 'Session Data'
    5:
      id: 'listener_data'
      doc: 'Listener Data'
    6:
      id: 'risk_control'
      doc: 'Risk Control'
    8:
      id: 'risk_admin'
      doc: 'Risk Admin'
  appl_resend_flag:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  party_id_entering_firm:
    1:
      id: 'participant'
      doc: 'Participant'
    2:
      id: 'market_supervision'
      doc: 'Market Supervision'
  mass_action_reason:
    0:
      id: 'no_special_reason'
      doc: 'No Special Reason'
    1:
      id: 'stop_trading'
      doc: 'Stop Trading'
    2:
      id: 'emergency'
      doc: 'Emergency'
    3:
      id: 'market_maker_protection'
      doc: 'Market Maker Parameters'
    4:
      id: 'stop_button_activated'
      doc: 'Stop Button Activated'
    5:
      id: 'bussiness_unit_suspended'
      doc: 'Business Unit Suspended'
    6:
      id: 'session_loss'
      doc: 'Session Loss'
    7:
      id: 'collateral_rrm'
      doc: 'RRM: Collateral'
    8:
      id: 'price_band_shrink'
      doc: 'Price Band Shrink'
    9:
      id: 'orders_worse_than_close_price'
      doc: 'Orders Worse Than Close Price'
    105:
      id: 'product_state_halt'
      doc: 'Product State Halt'
    106:
      id: 'product_state_holiday'
      doc: 'Product State Holiday'
    107:
      id: 'instrument_suspended'
      doc: 'Instrument Suspended'
    109:
      id: 'complex_instrument_deletion'
      doc: 'Complex Instrument Deletion'
    110:
      id: 'volatility_interruption'
      doc: 'Volatility Interruption'
    111:
      id: 'product_temporarily_not_tradable'
      doc: 'Product Temporarily Not Tradable'
    114:
      id: 'product_state_closing'
      doc: 'Product State Closing'
    115:
      id: 'product_state_eod'
      doc: 'Product State EOD'
    116:
      id: 'cooling_off'
      doc: 'RRM : Regulatory'
    117:
      id: 'mwpl_rrm'
      doc: 'RRM : MWPL'
  exec_restatement_reason:
    001:
      id: 'order_book_restatement'
      doc: 'Order Book Restatement'
    101:
      id: 'order_added'
      doc: 'Order Added'
    102:
      id: 'order_modified'
      doc: 'Order Replaced'
    103:
      id: 'order_cancelled'
      doc: 'Order Cancelled'
    105:
      id: 'ioc_order_cancelled'
      doc: 'IOC Order Cancelled'
    108:
      id: 'book_order_executed'
      doc: 'Book Order Executed'
    135:
      id: 'market_order_triggered'
      doc: 'Market Order Triggered'
    164:
      id: 'oco_order_triggered'
      doc: 'One-cancels-the-other Order has been triggered'
    172:
      id: 'stop_order_triggered'
      doc: 'Stop Order Triggered'
    197:
      id: 'order_cancellation_pending'
      doc: 'Order Cancellation Pending'
    199:
      id: 'pending_cancellation_executed'
      doc: 'Pending Cancellation Executed'
    212:
      id: 'boc_order_cancelled'
      doc: 'BOC Order Cancelled'
    213:
      id: 'pending_normal_orders_queried'
      doc: 'Pending Normal orders downloaded'
    214:
      id: 'pending_stoploss_orders_queried'
      doc: 'Pending Stoploss orders downloaded'
    215:
      id: 'rrm_order_added'
      doc: 'RRM Order Added'
    216:
      id: 'rrm_order_accepted'
      doc: 'RRM Order Accepted'
    219:
      id: 'rrm_order_deleted'
      doc: 'RRM Order Deleted'
    220:
      id: 'rrm_market_order_triggered'
      doc: 'RRM Market Order Triggered'
    221:
      id: 'prov_order_added'
      doc: 'Provisional Order Added'
    222:
      id: 'prov_order_accepted'
      doc: 'Provisional Order Accepted'
    223:
      id: 'prov_order_updation_rejected'
      doc: 'Provisional Order Updation Rejected'
    224:
      id: 'prov_order_updated_successfully'
      doc: 'Provisional Order Updated Successfully'
    225:
      id: 'prov_order_deleted'
      doc: 'Provisional Order Deleted'
    226:
      id: 'prov_market_order_triggered'
      doc: 'Provisional Market Order Triggered'
    231:
      id: 'callauc_order_deleted'
      doc: 'CALLAUC Order Deleted'
    232:
      id: 'gtcl_order_deleted'
      doc: 'Order Cancelled: Session Expiry'
    233:
      id: 'eod_order_deleted'
      doc: 'Order Cancelled: Day Expiry'
    234:
      id: 'halt_order_deleted'
      doc: 'Order Cancelled: Halt'
    235:
      id: 'block_deal_order_timed_out'
      doc: 'Block Deal Order Timed Out'
    236:
      id: 'out_of_price_band_order'
      doc: 'Out Of Price Band Order'
    237:
      id: 'order_worse_than_close_price'
      doc: 'Order Worse Than Close Price'
    238:
      id: 'auction_market_order_triggered'
      doc: 'Market order triggered in call auction/pcas sessions'
    239:
      id: 'pending_blockdeal_orders_queried'
      doc: 'Pending Block Deal orders downloaded'
    240:
      id: 'bu_suspended'
      doc: 'Orders cancelled due to BU is suspended'
    241:
      id: 'cooling_off_rrm_order_deleted'
      doc: 'Orders cancelled due to Cooling off RRM'
    242:
      id: 'mwpl_rrm_order_deleted'
      doc: 'Orders cancelled due to MWPL RRM'
    243:
      id: 'call_auction_uncross_order_deleted'
      doc: 'Order Cancelled : SPOS Price undetermined'
    244:
      id: 'collateral_rrm'
      doc: 'Order cancelled due to Collateral RRM'
    245:
      id: 'pending_market_orders_queried'
      doc: 'Pending Market2Limit orders downloaded'
    246:
      id: 'self_trade_order_deleted'
      doc: 'Self Trade Order Deleted'
    247:
      id: 'reverse_trade_order_deleted'
      doc: 'Reverse Trade Order Deleted'
    248:
      id: 'pending_oco_orders_queried'
      doc: 'Pending OCO orders downloaded'
    250:
      id: 'client_rrm_for_product'
      doc: 'Client RRM For Product'
    251:
      id: 'client_suspended'
      doc: 'Orders cancelled due to Client Suspension'
    252:
      id: 'client_rrm_for_contract'
      doc: 'Client RRM For Contract'
    253:
      id: 'member_rrm_for_contract'
      doc: 'Member RRM For Contract'
    265:
      id: 'market_order_out_of_range'
      doc: 'Market Order Out Of Range'
    267:
      id: 'limit_price_out_of_range'
      doc: 'Limit Price Out Of Range'
    270:
      id: 'matching_criteria_not_fulfilled'
      doc: 'Matching Criteria Not Fulfilled'
    269:
      id: 'price_level_quantity_exceeded'
      doc: 'Price Level Quantity Exceeded'
    271:
      id: 'client_debarred'
      doc: 'Intraday Debarred'
  ord_status:
    0x30:
      id: 'new_field'
      doc: 'New'
    0x31:
      id: 'partially_filled'
      doc: 'Partially Filled'
    0x32:
      id: 'filled'
      doc: 'Filled'
    0x34:
      id: 'canceled'
      doc: 'Cancelled'
    0x36:
      id: 'pending_cancel'
      doc: 'Pending Cancel'
    0x39:
      id: 'suspended'
      doc: 'Suspended'
  exec_type:
    0x30:
      id: 'new_field'
      doc: 'New'
    0x34:
      id: 'canceled'
      doc: 'Cancelled'
    0x35:
      id: 'replaced'
      doc: 'Replaced'
    0x36:
      id: 'pending_cancel'
      doc: 'Pending Cancel'
    0x39:
      id: 'suspended'
      doc: 'Suspended'
    0x44:
      id: 'restated'
      doc: 'Restated'
    0x4c:
      id: 'triggered'
      doc: 'Triggered'
    0x46:
      id: 'trade'
      doc: 'Trade'
    0x4d:
      id: 'rrm_accept'
      doc: 'RRM Order Accept'
    0x4e:
      id: 'rrm_reject'
      doc: 'RRM Order Reject'
    0x58:
      id: 'prov_accept'
      doc: 'Provisional Accept'
    0x59:
      id: 'prov_reject'
      doc: 'Provisional Order Reject'
  session_mode:
    1:
      id: 'hf'
      doc: 'HF'
    2:
      id: 'lf'
      doc: 'LF'
  trad_ses_mode:
    1:
      id: 'testing'
      doc: 'Development'
    2:
      id: 'simulated'
      doc: 'Simulation'
    3:
      id: 'production'
      doc: 'Production'
    4:
      id: 'acceptance'
      doc: 'Acceptance'
    5:
      id: 'disaster_recovery'
      doc: 'Disaster Recovery'
  session_sub_mode:
    0:
      id: 'regular_trading_session'
      doc: 'Regular Trading Session'
    1:
      id: 'fix_trading_session'
      doc: 'FIX Trading Session'
    2:
      id: 'regular_back_office_session'
      doc: 'Regular Back Office Session'
  quote_entry_reject_reason:
    1:
      id: 'unknown_security'
      doc: 'Unknown security'
    6:
      id: 'duplicate_quote'
      doc: 'Duplicate quote'
    8:
      id: 'invalid_price'
      doc: 'Invalid price'
    16:
      id: 'no_reference_price_available'
      doc: 'Reference price not available'
    100:
      id: 'no_single_sided_quotes'
      doc: 'Single sided quotes not allowed'
    103:
      id: 'invalid_quoting_model'
      doc: 'Invalid usage of quoting model'
    106:
      id: 'invalid_size'
      doc: 'Invalid size'
    107:
      id: 'invalid_underlying_price'
      doc: 'Invalid underlying leg price'
    108:
      id: 'bid_price_not_reasonable'
      doc: 'Bid price not reasonable'
    109:
      id: 'ask_price_not_reasonable'
      doc: 'Ask price not reasonable'
    110:
      id: 'bid_price_exceeds_range'
      doc: 'Bid price exceeds extended price range'
    111:
      id: 'ask_price_exceeds_range'
      doc: 'Ask price exceeds extended price range'
    115:
      id: 'instrument_state_freeze'
      doc: 'Instrument state freeze'
    116:
      id: 'deletion_already_pending'
      doc: 'Deletion already pending'
    117:
      id: 'pre_trade_risk_session_limit_exceeded'
      doc: 'Fuse Box violation on session level'
    118:
      id: 'pre_trade_risk_bu_limit_exceeded'
      doc: 'Fuse Box violation on BU level'
    131:
      id: 'cant_proc_in_curr_instr_state'
      doc: 'Instrument state does not allow processing'
    132:
      id: 'location_id_not_set'
      doc: 'Location id is not set'
    133:
      id: 'client_code_not_set'
      doc: 'Client code is not set'
    134:
      id: 'client_cannot_be_modified'
      doc: 'Client code cannot be modified'
    135:
      id: 'client_type_not_set'
      doc: 'Client type not set'
    136:
      id: 'invalid_client_code_for_client_type_own'
      doc: 'Invalid value in client code for client type own'
    137:
      id: 'own_client_type_not_allowed'
      doc: 'Own client type orders are not allowed for 4L/6L instrument id'
    138:
      id: 'message_tag_not_set'
      doc: 'Message tag not set'
    139:
      id: 'price_beyond_circuit_limit'
      doc: 'Price beyond circuit limit'
    140:
      id: 'quantity_not_a_multiple_of_lot_size'
      doc: 'Quantity not a multiple of lot size'
    141:
      id: 'quotes_not_allowed_in_rrm'
      doc: 'Quotes not allowed in RRM'
    142:
      id: 'amount_exceeds_tvl'
      doc: 'Amount exceeds TVL'
    143:
      id: 'quotes_not_allowed_in_auction'
      doc: 'Quotes not allowed in auction'
    144:
      id: 'client_code_debarred'
      doc: 'Client code debarred'
    145:
      id: 'price_not_multiple_of_tick_size'
      doc: 'Price not a multiple of tick size'
    146:
      id: 'quotes_not_allowed_in_post_closing'
      doc: 'Quotes not allowed in post closing'
    147:
      id: 'participant_code_cannot_be_modified'
      doc: 'Participant code cannot be modified'
    148:
      id: 'client_type_cannot_be_modified'
      doc: 'Client type cannot be modified'
    149:
      id: 'quoting_not_allowed'
      doc: 'Quoting not allowed'
    150:
      id: 'invalid_participant_code'
      doc: 'Invalid participant code'
    151:
      id: 'price_band_not_set'
      doc: 'Price band not set'
    152:
      id: 'tick_size_not_set'
      doc: 'Tick size not set'
    153:
      id: 'client_type_not_allowed'
      doc: 'Client type not allowed'
    154:
      id: 'invalid_value'
      doc: 'Value less than 5000'
    155:
      id: 'client_code_not_allowed_to_trade_in_trading_restriction_window_pit'
      doc: 'Client Code not allowed to trade in Trading Restriction Window- PIT'
    156:
      id: 'deactivated_vide_sebi_cir_dtd_29_07_22'
      doc: 'Deactivated vide SEBI cir dtd 29-07-22'
    157:
      id: 'bid_price_not_in_lpp_range'
      doc: 'Bid price not in LPP range'
    158:
      id: 'ask_price_not_in_lpp_range'
      doc: 'Ask price not in LPP range'
    159:
      id: 'price_level_quantity_exceeded'
      doc: 'Price Level Quantity Exceeded'
  quote_entry_status:
    0:
      id: 'accepted'
      doc: 'Accepted with warning'
    5:
      id: 'rejected'
      doc: 'Rejected'
    6:
      id: 'removed_and_rejected'
      doc: 'Removed from Market'
    10:
      id: 'pending'
      doc: 'Pending'
  leg_side:
    1:
      id: 'buy'
      doc: 'Buy'
    2:
      id: 'sell'
      doc: 'Sell'
  session_reject_reason:
    1:
      id: 'required_tag_missing'
      doc: 'Required Tag Missing'
    5:
      id: 'value_is_incorrect'
      doc: 'Value Is Incorrect'
    7:
      id: 'decryption_problem'
      doc: 'Decryption Problem'
    11:
      id: 'invalid_msg_id'
      doc: 'Invalid Msg ID'
    16:
      id: 'incorrect_num_in_group_count'
      doc: 'Incorrect Num In Group Count'
    99:
      id: 'other'
      doc: 'Other'
    100:
      id: 'throttle_limit_exceeded'
      doc: 'Throttle Limit Exceeded'
    101:
      id: 'exposure_limit_exceeded'
      doc: 'Exposure Limit Exceeded'
    102:
      id: 'service_temporarily_not_available'
      doc: 'Service Temporarily Not Available'
    103:
      id: 'service_not_available'
      doc: 'Service Not Available'
    104:
      id: 'result_of_transaction_unknown'
      doc: 'Result Of Transaction Unknown'
    105:
      id: 'outbound_conversion_error'
      doc: 'Outbound Conversion Error'
    152:
      id: 'heartbeat_violation'
      doc: 'Heartbeat Violation'
    200:
      id: 'internal_technical_error'
      doc: 'Internal Technical Error'
    210:
      id: 'validation_error'
      doc: 'Validation Error'
    211:
      id: 'user_already_logged_in'
      doc: 'User Already Logged In'
    10000:
      id: 'order_not_found'
      doc: 'Order Not Found'
    10001:
      id: 'price_not_reasonable'
      doc: 'Price Not Reasonable'
    10002:
      id: 'client_order_id_not_unique'
      doc: 'Client Order ID Not Unique'
    10004:
      id: 'bu_book_order_limit_exceeded'
      doc: 'BU Book Order Limit Exceeded'
    10005:
      id: 'session_book_order_limit_exceeded'
      doc: 'Session Book Order Limit Exceeded'
    10006:
      id: 'activity_timestamp_not_matched'
      doc: 'Activity Timestamp Not Matched.'
    10008:
      id: 'price_not_in_lpp_range'
      doc: 'Price is out of LPP range.'
  triggered:
    0:
      id: 'not_triggered'
      doc: 'Not Triggered'
    1:
      id: 'triggered_stop'
      doc: 'Triggered Stop Order'
    2:
      id: 'triggered_oco'
      doc: 'Triggered OCO'
  fill_liquidity_ind:
    1:
      id: 'added_liquidity'
      doc: 'Added Liquidity'
    2:
      id: 'removed_liquidity'
      doc: 'Removed Liquidity'
    5:
      id: 'triggered_stop_order'
      doc: 'Triggered Stop Order'
    6:
      id: 'triggered_oco_order'
      doc: 'Triggered OCO Order'
    7:
      id: 'triggered_market_order'
      doc: 'Triggered Market Order'
  quote_event_type:
    3: 'removed_quote_side'
    4: 'partially_filled'
    5:
      id: 'filled'
      doc: 'Filled'
  quote_event_side:
    1:
      id: 'buy'
      doc: 'Buy'
    2:
      id: 'sell'
      doc: 'Sell'
  quote_event_liquidity_ind:
    1:
      id: 'added_liquidity'
      doc: 'Added Liquidity'
    2:
      id: 'removed_liquidity'
      doc: 'Removed Liquidity'
  quote_event_reason:
    14: 'pending_cancellation_executed'
    15: 'invalid_price'
    16: 'self_trade_quote_deleted'
    17: 'reverse_trade_quote_deleted'
    18: 'client_rrm_quote_deleted'
    20: 'price_level_quantity_exceeded'
    21: 'client_debarred'
  market_id:
    1:
      id: 'xeur'
      doc: 'BSE'
    2:
      id: 'xeee'
      doc: 'XEEE'
  rrm_state:
    0:
      id: 'no_rrm'
      doc: 'No RRM'
    1:
      id: 'in_rrm'
      doc: 'In RRM'
    2:
      id: 'out_of_rrm'
      doc: 'Out Of RRM'
  member_type:
    1: 'trading_member'
    2: 'clearing_member'
    3: 'proprietary'
  increment_decrement_status:
    1: 'increment'
    0: 'no_change'
  segment_indicator:
    1:
      id: 'cash'
      doc: 'CASH'
    2:
      id: 'equity'
      doc: 'Equity'
    3:
      id: 'repo'
      doc: 'REPO'
    4:
      id: 'slb'
      doc: 'SLB'
    5:
      id: 'sauc'
      doc: 'SAUC'
    6:
      id: 'debt'
      doc: 'DEBT'
    7:
      id: 'currency_derivatives'
      doc: 'Currency Derivatives (Full Segment)'
    8:
      id: 'currency_asset_class'
      doc: 'Currency Asset Class(CDX)'
    9:
      id: 'interest_rate_asset_class'
      doc: 'Interest Rate Asset Class(IRD)'
    10:
      id: 'inx'
      doc: 'INX'
    11:
      id: 'equity_derivatives'
      doc: 'Equity Derivatives'
    12:
      id: 'derivatives'
      doc: 'Derivatives'
    13:
      id: 'eurex'
      doc: 'EUREX'
    14:
      id: 'eex'
      doc: 'EEX'
    15:
      id: 'commodity_derivatives'
      doc: 'Commodity Derivatives'
    16:
      id: 'electronic_gold_receipts'
      doc: 'Electronic Gold Receipts (EGR)'
  duration:
    1:
      id: 'near'
      doc: 'NEAR'
    2:
      id: 'mid'
      doc: 'MID'
    3:
      id: 'far'
      doc: 'FAR'
  requesting_party_id_executing_system:
    1:
      id: 'eurex_clearing'
      doc: 'BSE Risk'
  risk_mode_status:
    1:
      id: 'in_field'
      doc: 'IN'
    2:
      id: 'out_field'
      doc: 'OUT'
  list_update_action:
    0x41:
      id: 'add'
      doc: 'Add'
    0x44:
      id: 'delete_field'
      doc: 'Delete'
  risk_limit_action:
    4:
      id: 'warning'
      doc: 'Warning'
    0:
      id: 'queue_inbound'
      doc: 'Queue Inbound'
    2:
      id: 'reject'
      doc: 'Reject'
  scope_identifier:
    1:
      id: 'member_suspension'
      doc: 'MEMBER SUSPENSION'
    2:
      id: 'position_limit_suspension'
      doc: 'POSITION LIMIT SUSPENSION'
    3:
      id: 'collateral_suspension'
      doc: 'COLLATERAL_SUSPENSION'
    4:
      id: 'cooling_off_suspension'
      doc: 'COOLINGOFF_SUSPENSION'
    5:
      id: 'position_limit_rrm'
      doc: 'POSITION LIMIT RRM'
    6:
      id: 'market'
      doc: 'MARKET'
    7:
      id: 'cooling_off_rrm'
      doc: 'COOLINGOFF RRM'
    8:
      id: 'collateral_rrm'
      doc: 'COLLATERAL RRM'
    9:
      id: 'position_limit_rrm_near'
      doc: 'POSITION LIMIT RRM(NEAR MONTH CONTRACT)'
  matching_engine_status:
    0:
      id: 'unavailable'
      doc: 'Unavailable'
    1:
      id: 'available'
      doc: 'Available'
  trade_manager_status:
    0:
      id: 'unavailable'
      doc: 'Unavailable'
    1:
      id: 'available'
      doc: 'Available'
  appl_seq_status:
    0:
      id: 'unavailable'
      doc: 'Unavailable'
    1:
      id: 'available'
      doc: 'Available'
  status:
    0x4e:
      id: 'reject'
      doc: 'Reject'
    0x59:
      id: 'accept'
      doc: 'Accept'
  trad_ses_event:
    101:
      id: 'start_of_service'
      doc: 'Start Of Service'
    102:
      id: 'market_reset'
      doc: 'Market Reset'
    103:
      id: 'end_of_restatement'
      doc: 'End Of Restatement'
    104:
      id: 'end_of_day_service'
      doc: 'End Of Day Service'
  multi_leg_reporting_type:
    1:
      id: 'single_security'
      doc: 'Single Order'
    2:
      id: 'individual_leg_of_a_multileg_security'
      doc: 'Individual Leg of a Complex Order'
  transfer_reason:
    1:
      id: 'owner'
      doc: 'Owner'
    2:
      id: 'clearer'
      doc: 'Clearer'
  match_type:
    4:
      id: 'auto_match_incoming'
      doc: 'Auto Match Incoming'
    7:
      id: 'call_auction'
      doc: 'Call Auction'
    11:
      id: 'auto_match_resting'
      doc: 'Auto Match Resting'
  match_sub_type:
    1:
      id: 'opening_auction'
      doc: 'Opening Auction'
    3:
      id: 'intraday_auction'
      doc: 'Intraday Auction'
  aggressor_indicator:
    0:
      id: 'passive'
      doc: 'Passive'
    1:
      id: 'agressor'
      doc: 'Aggressive'
  order_category:
    0x31:
      id: 'order'
      doc: 'Order'
    0x32:
      id: 'quote'
      doc: 'Quote'
    0x33:
      id: 'multi_leg_order'
      doc: 'Multi Leg Order'
  related_product_complex:
    2:
      id: 'standard_option_strategy'
      doc: 'Standard Option Strategy'
    5:
      id: 'futures_spread'
      doc: 'Futures Spread'
  order_side:
    1:
      id: 'buy'
      doc: 'Buy'
    2:
      id: 'sell'
      doc: 'Sell'
    3:
      id: 'recall'
      doc: 'Recall'
    4:
      id: 'early_return'
      doc: 'Early return'
  auto_accept_indicator:
    0x59:
      id: 'accepted'
      doc: 'Accepted'
    0x4e:
      id: 'rejected'
      doc: 'Rejected'

