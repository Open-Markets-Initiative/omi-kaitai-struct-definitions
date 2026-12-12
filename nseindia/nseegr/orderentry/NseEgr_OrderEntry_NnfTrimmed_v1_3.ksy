# ---------------------------------------------------------------------
# Kaitai struct definition for: NseIndia NseEgr OrderEntry NnfTrimmed v1.3
#
# Protocol:
#   Organization: National Stock Exchange of India Ltd
#   Protocol: Order Entry
#   Encoding: Non-Neat Front End Trimmed
#   Version: 1.3
#   Date: 8/1/2026
#   Specification: TP_EGR_Trimmed_NNF_PROTOCOL_1.3_20260918174550.pdf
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
  id: nseindia_nseegr_orderentry_nnftrimmed_v1_3
  title: NseIndia NseEgr OrderEntry NnfTrimmed v1.3
  license: MIT-0
  endian: be

doc: 'National Stock Exchange of India Ltd NSE Electronic Gold Receipts Order Entry NnfTrimmed v1.3'
doc-ref: https://nsearchives.nseindia.com//web/mediaattachment/2026-09/TP_EGR_Trimmed_NNF_PROTOCOL_1.3_20260918174550.pdf

seq:
  - id: message
    type: message_struct
    repeat: eos
    doc: 'Nnf trimmed message'

types:
  message_struct:
    seq:
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'The transaction code is ORDER_MOD_IN_TR (20040) or ORDER_CANCEL_IN_TR (20070)'
      - id: message_payload
        type:
          switch-on: transaction_code
          cases:
            'transaction_code::order_entry_request_trimmed_message': order_entry_request_trimmed_message
            'transaction_code::order_modify_cancel_request_trimmed_message': order_modify_cancel_request_trimmed_message
            'transaction_code::order_modify_cancel_request_trimmed_message_20070': order_modify_cancel_request_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20042': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20072': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20073': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20074': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20075': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20231': order_modify_cancel_response_trimmed_message
            'transaction_code::trade_confirmation_trimmed_message': trade_confirmation_trimmed_message
  order_entry_request_trimmed_message:
    seq:
      - id: transcode
        type: s2
        doc: 'The transaction code is BOARD_LOT_IN_TR (20000)'
      - id: trader_id
        type: s4
        doc: 'User ID of the user entering the order'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: account_number
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trader account number for an order on behalf of a trader, or the broker code for a broker''s own order'
      - id: book_type
        type: s2
        doc: 'Type of order. BOARD_LOT_IN_TR (20000) must have BookType 1 or 11 or 12'
      - id: buy_sell
        type: s2
        doc: 'Whether the order is a buy or a sell'
      - id: disclosed_vol
        type: s4
        doc: 'Quantity to be disclosed to the market'
      - id: volume
        type: s4
        doc: 'Quantity of the order'
      - id: price
        type: decimal_s4_2
        doc: 'Price of the order, in paise. Implied decimal with scale 1e-2'
      - id: good_till_date
        type: s4
        doc: 'Number of days for a GTD order, or an absolute date in seconds from midnight January 1 1980. Non-zero only when the GTC flag is off'
      - id: st_order_flags_tr
        type: st_order_flags_tr
        doc: 'Attributes of the trimmed order entry request'
      - id: branch_id
        type: s2
        doc: 'Branch Id of the trading member'
      - id: user_id
        type: s4
        doc: 'Id of the user. Accepts only numbers; zero for a close out order'
      - id: broker_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading member Id'
      - id: suspended
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Whether the security is suspended; blank in an order entry request'
      - id: settlor
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Id of the participant responsible for settling the trades through the custodians; defaults to the broker code'
      - id: pro_client
        type: s2
        doc: 'Whether the order is a client''s (1), the broker''s own (2) or a warehousing order (4)'
      - id: nnf_field
        type: floating_point_integer
        doc: 'Fifteen digit unique identifier for the products deployed, as Exchange circular 16519 of December 14, 2010 prescribes'
      - id: transaction_id
        type: s4
        doc: 'Transaction Id of the order'
      - id: pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Permanent Account Number or PAN_EXEMPT, mandatory for every order'
      - id: algo_id
        type: s4
        doc: 'Algo Id the exchange issued for an algorithmic order, zero for any other'
      - id: reserved_2
        size: 2
        doc: 'Reserved for future use, zero when sent to the exchange'
      - id: reserved_32
        size: 32
        doc: 'Reserved'
  sec_info:
    seq:
      - id: symbol
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Symbol of the security'
      - id: series
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Series of the security'
  st_order_flags_tr:
    seq:
      - id: ato
        type: b1
        doc: 'Market order in the preopen, set in the response'
      - id: mkt
        type: b1
        doc: 'Market order, set in the response'
      - id: on_stop
        type: b1
        doc: 'Stop Loss attribute'
      - id: day
        type: b1
        doc: 'Day attribute, the default'
      - id: gtc
        type: b1
        doc: 'Good Till Cancel attribute'
      - id: ioc
        type: b1
        doc: 'Immediate or Cancel attribute'
      - id: aon
        type: b1
        doc: 'All or None attribute'
      - id: mf
        type: b1
        doc: 'Minimum Fill attribute, set when the minimum fill quantity is given'
      - id: matched_ind
        type: b1
        doc: 'Reserved, an output'
      - id: traded
        type: b1
        doc: 'Order is traded partially or fully'
      - id: modified
        type: b1
        doc: 'Order is modified'
      - id: frozen
        type: b1
        doc: 'Order has gone for a freeze'
      - id: preopen
        type: b1
        doc: 'If 1, a Preopen session order; if 0, a Normal Market Open order'
      - id: order_flags_reserved_three
        type: b1
        doc: 'Reserved'
      - id: stpc
        type: b1
        doc: 'If 0, an order resulting in self trade is cancelled as the exchange''s default action; if 1, the active order resulting in self trade is cancelled'
      - id: order_flags_reserved_one
        type: b1
        doc: 'Reserved'
  order_modify_cancel_request_trimmed_message:
    seq:
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'The transaction code is ORDER_MOD_IN_TR (20040) or ORDER_CANCEL_IN_TR (20070)'
      - id: log_time
        type: dos_second_timestamp
        doc: 'Time the message was logged, seconds from midnight January 1 1980. Seconds since Dos epoch'
      - id: user_id
        type: s4
        doc: 'Id of the user. Accepts only numbers; zero for a close out order'
      - id: error_code
        type: s2
        doc: 'Type of error, zero while sending to the host'
      - id: time_stamp_1
        type: s8
        doc: 'Time the message arrives at the trading system host'
      - id: time_stamp_2
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Number of the machine the packet is coming from'
      - id: modified_cancelled_by
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Who modified or cancelled the order: ''T'' Trader, ''B'' Branch Manager, ''M'' Corporate Manager or ''C'' Exchange'
      - id: reason_code
        type: s2
        doc: 'Reason an order request was rejected or an order frozen, zero when sent to the host'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: order_number
        type: floating_point_integer
        doc: 'Order number the trading system assigned'
      - id: account_number
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trader account number for an order on behalf of a trader, or the broker code for a broker''s own order'
      - id: book_type
        type: s2
        doc: 'Type of order. BOARD_LOT_IN_TR (20000) must have BookType 1 or 11 or 12'
      - id: buy_sell
        type: s2
        doc: 'Whether the order is a buy or a sell'
      - id: disclosed_vol
        type: s4
        doc: 'Quantity to be disclosed to the market'
      - id: disclosed_vol_remaining
        type: s4
        doc: 'Disclosed volume remaining from the original disclosed volume after trades, zero when sent to the host'
      - id: total_vol_remaining
        type: s4
        doc: 'Quantity remaining from the original quantity after trades'
      - id: volume
        type: s4
        doc: 'Quantity of the order'
      - id: volume_filled_today
        type: s4
        doc: 'Quantity filled today'
      - id: price
        type: decimal_s4_2
        doc: 'Price of the order, in paise. Implied decimal with scale 1e-2'
      - id: entry_date_time
        type: dos_second_timestamp
        doc: 'Time the order entered the system, seconds from midnight January 1 1980; zero in an order entry request. Seconds since Dos epoch'
      - id: last_modified
        type: dos_second_timestamp
        doc: 'Time the order was last modified, seconds from midnight January 1 1980; zero in an order entry request. Seconds since Dos epoch'
      - id: st_order_flags
        type: st_order_flags
        doc: 'Attributes of the order'
      - id: branch_id
        type: s2
        doc: 'Branch Id of the trading member'
      - id: second_user_id
        type: s4
        doc: 'Id of the user. Accepts only numbers; zero for a close out order'
      - id: broker_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading member Id'
      - id: suspended
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Whether the security is suspended; blank in an order entry request'
      - id: settlor
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Id of the participant responsible for settling the trades through the custodians; defaults to the broker code'
      - id: pro_client
        type: s2
        doc: 'Whether the order is a client''s (1), the broker''s own (2) or a warehousing order (4)'
      - id: settlement_type
        type: s2
        doc: 'Settlement type: ''0'' T+0 or ''1'' T+1. Zero when sent to the host'
      - id: nnf_field
        type: floating_point_integer
        doc: 'Fifteen digit unique identifier for the products deployed, as Exchange circular 16519 of December 14, 2010 prescribes'
      - id: transaction_id
        type: s4
        doc: 'Transaction Id of the order'
      - id: pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Permanent Account Number or PAN_EXEMPT, mandatory for every order'
      - id: algo_id
        type: s4
        doc: 'Algo Id the exchange issued for an algorithmic order, zero for any other'
      - id: reserved_2
        size: 2
        doc: 'Reserved for future use, zero when sent to the exchange'
      - id: last_activity_reference
        type: s8
        doc: 'In a modification or cancellation request, the LastActivityReference received in the response to the last activity on the order (an entry, modification or trade confirmation); currently in nanoseconds'
      - id: reserved_24
        size: 24
        doc: 'Reserved'
  st_order_flags:
    seq:
      - id: ato
        type: b1
        doc: 'Market order in the preopen, set in the response'
      - id: mkt
        type: b1
        doc: 'Market order, set in the response'
      - id: on_stop
        type: b1
        doc: 'Stop Loss attribute'
      - id: day
        type: b1
        doc: 'Day attribute, the default'
      - id: order_flags_reserved_twelve
        type: b1
        doc: 'Reserved'
      - id: ioc
        type: b1
        doc: 'Immediate or Cancel attribute'
      - id: order_flags_reserved_ten
        type: b1
        doc: 'Reserved'
      - id: order_flags_reserved_nine
        type: b1
        doc: 'Reserved'
      - id: order_flags_reserved_eight
        type: b1
        doc: 'Reserved'
      - id: traded
        type: b1
        doc: 'Order is traded partially or fully'
      - id: modified
        type: b1
        doc: 'Order is modified'
      - id: frozen
        type: b1
        doc: 'Order has gone for a freeze'
      - id: preopen
        type: b1
        doc: 'If 1, a Preopen session order; if 0, a Normal Market Open order'
      - id: order_flags_reserved_three
        type: b1
        doc: 'Reserved'
      - id: stpc
        type: b1
        doc: 'If 0, an order resulting in self trade is cancelled as the exchange''s default action; if 1, the active order resulting in self trade is cancelled'
      - id: order_flags_reserved_one
        type: b1
        doc: 'Reserved'
  order_modify_cancel_response_trimmed_message:
    seq:
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'The transaction code is ORDER_MOD_IN_TR (20040) or ORDER_CANCEL_IN_TR (20070)'
      - id: log_time
        type: dos_second_timestamp
        doc: 'Time the message was logged, seconds from midnight January 1 1980. Seconds since Dos epoch'
      - id: user_id
        type: s4
        doc: 'Id of the user. Accepts only numbers; zero for a close out order'
      - id: error_code
        type: s2
        doc: 'Type of error, zero while sending to the host'
      - id: time_stamp_1
        type: s8
        doc: 'Time the message arrives at the trading system host'
      - id: time_stamp_2
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Number of the machine the packet is coming from'
      - id: modified_cancelled_by
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Who modified or cancelled the order: ''T'' Trader, ''B'' Branch Manager, ''M'' Corporate Manager or ''C'' Exchange'
      - id: reason_code
        type: s2
        doc: 'Reason an order request was rejected or an order frozen, zero when sent to the host'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: order_number
        type: floating_point_integer
        doc: 'Order number the trading system assigned'
      - id: account_number
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trader account number for an order on behalf of a trader, or the broker code for a broker''s own order'
      - id: book_type
        type: s2
        doc: 'Type of order. BOARD_LOT_IN_TR (20000) must have BookType 1 or 11 or 12'
      - id: buy_sell
        type: s2
        doc: 'Whether the order is a buy or a sell'
      - id: disclosed_vol
        type: s4
        doc: 'Quantity to be disclosed to the market'
      - id: disclosed_vol_remaining
        type: s4
        doc: 'Disclosed volume remaining from the original disclosed volume after trades, zero when sent to the host'
      - id: total_vol_remaining
        type: s4
        doc: 'Quantity remaining from the original quantity after trades'
      - id: volume
        type: s4
        doc: 'Quantity of the order'
      - id: volume_filled_today
        type: s4
        doc: 'Quantity filled today'
      - id: price
        type: decimal_s4_2
        doc: 'Price of the order, in paise. Implied decimal with scale 1e-2'
      - id: entry_date_time
        type: dos_second_timestamp
        doc: 'Time the order entered the system, seconds from midnight January 1 1980; zero in an order entry request. Seconds since Dos epoch'
      - id: last_modified
        type: dos_second_timestamp
        doc: 'Time the order was last modified, seconds from midnight January 1 1980; zero in an order entry request. Seconds since Dos epoch'
      - id: st_order_flags
        type: st_order_flags
        doc: 'Attributes of the order'
      - id: branch_id
        type: s2
        doc: 'Branch Id of the trading member'
      - id: second_user_id
        type: s4
        doc: 'Id of the user. Accepts only numbers; zero for a close out order'
      - id: broker_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading member Id'
      - id: suspended
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Whether the security is suspended; blank in an order entry request'
      - id: settlor
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Id of the participant responsible for settling the trades through the custodians; defaults to the broker code'
      - id: pro_client
        type: s2
        doc: 'Whether the order is a client''s (1), the broker''s own (2) or a warehousing order (4)'
      - id: settlement_type
        type: s2
        doc: 'Settlement type: ''0'' T+0 or ''1'' T+1. Zero when sent to the host'
      - id: nnf_field
        type: floating_point_integer
        doc: 'Fifteen digit unique identifier for the products deployed, as Exchange circular 16519 of December 14, 2010 prescribes'
      - id: transaction_id
        type: s4
        doc: 'Transaction Id of the order'
      - id: timestamp
        type: dos_nanosecond_timestamp
        doc: 'Time stamped at the matching engine in the trading system, in nanoseconds from 01-Jan-1980 00:00:00. Nanoseconds since Dos epoch'
      - id: pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Permanent Account Number or PAN_EXEMPT, mandatory for every order'
      - id: algo_id
        type: s4
        doc: 'Algo Id the exchange issued for an algorithmic order, zero for any other'
      - id: reserved_2
        size: 2
        doc: 'Reserved for future use, zero when sent to the exchange'
      - id: last_activity_reference
        type: s8
        doc: 'In a modification or cancellation request, the LastActivityReference received in the response to the last activity on the order (an entry, modification or trade confirmation); currently in nanoseconds'
      - id: reserved_52
        size: 52
        doc: 'Reserved'
  trade_confirmation_trimmed_message:
    seq:
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'The transaction code is ORDER_MOD_IN_TR (20040) or ORDER_CANCEL_IN_TR (20070)'
      - id: log_time
        type: dos_second_timestamp
        doc: 'Time the message was logged, seconds from midnight January 1 1980. Seconds since Dos epoch'
      - id: user_id
        type: s4
        doc: 'Id of the user. Accepts only numbers; zero for a close out order'
      - id: timestamp
        type: dos_nanosecond_timestamp
        doc: 'Time stamped at the matching engine in the trading system, in nanoseconds from 01-Jan-1980 00:00:00. Nanoseconds since Dos epoch'
      - id: time_stamp_1_char
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Time the message arrives at the trading system host'
      - id: response_order_number
        type: floating_point_integer
        doc: 'Order number the trading system assigned'
      - id: time_stamp_2
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Number of the machine the packet is coming from'
      - id: broker_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading member Id'
      - id: trader_num
        type: s4
        doc: 'Id of the trader'
      - id: buy_sell
        type: s2
        doc: 'Whether the order is a buy or a sell'
      - id: account_num
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trader account number for an order on behalf of a trader, or the broker code for a broker''s own order'
      - id: original_vol
        type: s4
        doc: 'Quantity of the order when it was entered'
      - id: disclosed_vol
        type: s4
        doc: 'Quantity to be disclosed to the market'
      - id: remaining_vol
        type: s4
        doc: 'Quantity remaining'
      - id: disclosed_vol_remaining
        type: s4
        doc: 'Disclosed volume remaining from the original disclosed volume after trades, zero when sent to the host'
      - id: price
        type: decimal_s4_2
        doc: 'Price of the order, in paise. Implied decimal with scale 1e-2'
      - id: st_order_flags
        type: st_order_flags
        doc: 'Attributes of the order'
      - id: fill_number
        type: s4
        doc: 'Number of the fill'
      - id: fill_qty
        type: s4
        doc: 'Quantity of the fill'
      - id: fill_price
        type: decimal_s4_2
        doc: 'Price of the fill, in paise. Implied decimal with scale 1e-2'
      - id: vol_filled_today
        type: s4
        doc: 'Quantity filled today'
      - id: activity_type
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Type of the activity'
      - id: activity_time
        type: dos_second_timestamp
        doc: 'Time of the activity, seconds from midnight January 1 1980. Seconds since Dos epoch'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: book_type
        type: s2
        doc: 'Type of order. BOARD_LOT_IN_TR (20000) must have BookType 1 or 11 or 12'
      - id: pro_client
        type: s2
        doc: 'Whether the order is a client''s (1), the broker''s own (2) or a warehousing order (4)'
      - id: pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Permanent Account Number or PAN_EXEMPT, mandatory for every order'
      - id: algo_id
        type: s4
        doc: 'Algo Id the exchange issued for an algorithmic order, zero for any other'
      - id: reserved_2
        size: 2
        doc: 'Reserved for future use, zero when sent to the exchange'
      - id: last_activity_reference
        type: s8
        doc: 'In a modification or cancellation request, the LastActivityReference received in the response to the last activity on the order (an entry, modification or trade confirmation); currently in nanoseconds'
      - id: reserved_52
        size: 52
        doc: 'Reserved'
  decimal_s4_2:
    seq:
      - id: mantissa
        type: s4
    instances:
      real:
        value: mantissa / 100.0
  dos_second_timestamp:
    seq:
      - id: time
        type: s4
    instances:
      unix_seconds:
        value: time + 315532800
      hour:
        value: time / 3600 % 24
      minute:
        value: time / 60 % 60
      second:
        value: time % 60
  s4_nullable:
    seq:
      - id: value
        type: s4
    instances:
      is_null:
        value: value == 0
  floating_point_integer:
    seq:
      - id: value
        type: f8
    instances:
      integer:
        value: value.as<s8>
  dos_nanosecond_timestamp:
    seq:
      - id: time
        type: s8
    instances:
      unix_seconds:
        value: time / 1000000000 + 315532800
      hour:
        value: time / 3600000000000 % 24
      minute:
        value: time / 60000000000 % 60
      second:
        value: time / 1000000000 % 60
      millisecond:
        value: time / 1000000 % 1000

enums:
  transaction_code:
    20000:
      id: 'order_entry_request_trimmed_message'
      doc: 'Trimmed order entry request. Chapter 4 directs a Regular Lot order (book type 1) to this structure rather than to the interactive MS_OE_REQUEST, under transaction code 20000. Also the format for close out order entry'
    20040:
      id: 'order_modify_cancel_request_trimmed_message'
      doc: 'Trimmed order modification and cancellation request. The body text names it MS_OM_REQUEST_TR where the appendix table names it ORDER_OM_REQUEST_TR'
    20070:
      id: 'order_modify_cancel_request_trimmed_message_20070'
      doc: 'Trimmed order modification and cancellation request. The body text names it MS_OM_REQUEST_TR where the appendix table names it ORDER_OM_REQUEST_TR'
    20012:
      id: 'order_modify_cancel_response_trimmed_message'
      doc: 'Trimmed response to an order entry, modification or cancellation: a confirmation, a rejection, a price confirmation or an order error'
    20042:
      id: 'order_modify_cancel_response_trimmed_message_20042'
      doc: 'Trimmed response to an order entry, modification or cancellation: a confirmation, a rejection, a price confirmation or an order error'
    20072:
      id: 'order_modify_cancel_response_trimmed_message_20072'
      doc: 'Trimmed response to an order entry, modification or cancellation: a confirmation, a rejection, a price confirmation or an order error'
    20073:
      id: 'order_modify_cancel_response_trimmed_message_20073'
      doc: 'Trimmed response to an order entry, modification or cancellation: a confirmation, a rejection, a price confirmation or an order error'
    20074:
      id: 'order_modify_cancel_response_trimmed_message_20074'
      doc: 'Trimmed response to an order entry, modification or cancellation: a confirmation, a rejection, a price confirmation or an order error'
    20075:
      id: 'order_modify_cancel_response_trimmed_message_20075'
      doc: 'Trimmed response to an order entry, modification or cancellation: a confirmation, a rejection, a price confirmation or an order error'
    20231:
      id: 'order_modify_cancel_response_trimmed_message_20231'
      doc: 'Trimmed response to an order entry, modification or cancellation: a confirmation, a rejection, a price confirmation or an order error'
    20222:
      id: 'trade_confirmation_trimmed_message'
      doc: 'Trimmed trade confirmation, sent when an order of a trimmed book type trades'

