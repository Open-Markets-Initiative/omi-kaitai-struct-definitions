# ---------------------------------------------------------------------
# Kaitai struct definition for: NseIndia NseCm OrderEntry NnfDirect v6.8
#
# Protocol:
#   Organization: National Stock Exchange of India Ltd
#   Protocol: Order Entry
#   Encoding: Non-Neat Front End Direct Interface
#   Version: 6.8
#   Date: 10/19/2026
#   Specification: TP_CM_Trimmed_NNF_PROTOCOL_6.8_20261019211100.pdf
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
  id: nseindia_nsecm_orderentry_nnfdirect_v6_8_client
  title: NseIndia NseCm OrderEntry NnfDirect v6.8
  license: MIT-0
  endian: be

doc: 'National Stock Exchange of India Ltd NSE Capital Market Order Entry NnfDirect v6.8'
doc-ref: https://www.nseindia.com/static/trade/platform-services-neat-trading-system-protocols

seq:
  - id: client_direct_packet
    type: client_direct_packet_struct
    repeat: eos
    doc: 'One framed interactive message sent by the firm'

types:
  client_direct_packet_struct:
    seq:
      - id: packet_header
        type: packet_header
        doc: 'Packet Length and Sequence number, the first six bytes of the direct interface''s twenty two byte packet header; its last sixteen open each packet body branch'
      - id: client_packet_body
        size: packet_header.packet_length - 6
        type:
          switch-on: peek_transaction_code
          cases:
            'transaction_code::secure_box_registration_request_message': client_registration_packet
            _: client_session_packet
    instances:
      peek_transaction_code:
        pos: _io.pos + 16
        type: s2
        enum: transaction_code
  packet_header:
    seq:
      - id: packet_length
        type: u2
        doc: 'Length of the entire packet including this field, capped at 1024 bytes'
      - id: packet_sequence_number
        type: u4
        doc: 'Echoed back on responses to order related requests, zero on a non encrypting connection'
  client_registration_packet:
    seq:
      - id: registration_checksum
        size: 16
        doc: 'Md5 digest of the registration''s message data, which is never encrypted'
      - id: message_header
        type: message_header
        doc: 'MESSAGE_HEADER'
      - id: client_message_payload
        type:
          switch-on: message_header.transaction_code
          cases:
            'transaction_code::branch_order_value_limit_update_in_message': branch_order_value_limit_update_in_message
            'transaction_code::cancel_on_logout_status_request_message': cancel_on_logout_status_request_message
            'transaction_code::message_download_request_message': message_download_request_message
            'transaction_code::secure_box_registration_request_message': secure_box_registration_request_message
            'transaction_code::auction_inquiry_request_message': auction_inquiry_request_message
            'transaction_code::box_sign_off_message': box_sign_off_message
            'transaction_code::box_sign_on_request_message': box_sign_on_request_message
            'transaction_code::gateway_router_request_message': gateway_router_request_message
            'transaction_code::order_entry_in_message': order_entry_in_message
            'transaction_code::order_entry_in_message_2040': order_entry_in_message
            'transaction_code::order_entry_in_message_2062': order_entry_in_message
            'transaction_code::order_entry_in_message_2070': order_entry_in_message
            'transaction_code::order_limit_update_in_message': order_limit_update_in_message
            'transaction_code::password_reset_in_message': password_reset_in_message
            'transaction_code::sign_on_request_in_message': sign_on_request_in_message
            'transaction_code::sign_on_request_in_message_5723': sign_on_request_in_message
            'transaction_code::trade_inquiry_in_message': trade_inquiry_in_message
            'transaction_code::trade_inquiry_in_message_5445': trade_inquiry_in_message
            'transaction_code::update_local_database_request_message': update_local_database_request_message
            'transaction_code::trade_modification_cancellation_status_request_message': trade_modification_cancellation_status_request_message
            'transaction_code::user_unlock_request_message': user_unlock_request_message
            'transaction_code::user_order_value_limit_update_in_message': user_order_value_limit_update_in_message
  message_header:
    seq:
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'The transaction code is ORDER_MOD_IN_TR (20040), TRIMMED_ORDER_MOD_ACK_IN (20402), ORDER_CANCEL_IN_TR (20070) or TRIMMED_ORDER_CANCEL_ACK_IN (20404)'
      - id: log_time
        type: dos_second_timestamp_nullable
        doc: 'Time the message was logged, seconds from midnight January 1 1980. Seconds since Dos epoch. Nullable, No Value = 0'
      - id: alpha_char
        type: str_2_nullable
        doc: 'First two characters of Symbol when the message carries one. Nullable, No Value ='
      - id: trader_id
        type: s4
        doc: 'This field should contain the user ID'
      - id: error_code
        type: s2_nullable
        doc: 'Type of error, zero while sending to the host. Nullable, No Error = 0'
      - id: header_timestamp
        type: s8
        doc: 'Host end field, carrying nanoseconds since midnight 01-Jan-1980 on the transaction codes listed in the appendix'
      - id: time_stamp_1
        type: u8_nullable
        doc: 'Time the message arrives at the trading system host. Jiffies since Dos epoch. Nullable, No Value = 0. Nullable, Zero Digits = 3472328296227680304'
      - id: time_stamp_2
        type: u8_nullable
        doc: 'Set by the host: the number of the machine the packet comes from on an order entry connection, the stream number on a drop copy one; zero when sent to the host. Nullable, No Value = 0. Nullable, Zero Digits = 3472328296227680304'
      - id: message_length
        type: s2
        doc: 'Length of the entire message'
  branch_order_value_limit_update_in_message:
    seq:
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: reserved_25
        size: 25
        doc: 'Reserved for future use 172 173'
      - id: branch
        type: s2
        doc: 'This field should contain the branch number for which limit to be set This field should contain the branch number of user for which limit to be set 7'
      - id: branch_limit
        type: branch_limit
        doc: 'BRANCH_LIMIT'
  branch_limit:
    seq:
      - id: branch_buy_value_limit
        type: floating_point_integer_7
        doc: 'Buy value limit set for the branch'
      - id: reserved_8
        size: 8
        doc: 'Reserved for future use 172 173'
      - id: branch_sell_value_limit
        type: floating_point_integer_7
        doc: 'Sell value limit set for the branch'
      - id: second_reserved_8
        size: 8
        doc: 'Reserved for future use 172 173'
  cancel_on_logout_status_request_message:
    seq:
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: colo_user_bit
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field should contain user’s COL status to be set'
      - id: reserved_7
        size: 7
        doc: 'Reserved for future use 172 173'
  message_download_request_message:
    seq:
      - id: sequence_number
        type: floating_point_integer
        doc: 'This field should be set to numerical zero while sending the request to host'
  secure_box_registration_request_message:
    seq:
      - id: box_id
        type: s2
        doc: 'Exchange provided Box ID to be used for this connection 165 SECURE_BOX_REGISTRATION_RESPONSE Exchange provided Box ID to be used for this connection 166 Exchange provided Box ID used for this connection Exchange provided Box ID used for this connection 170'
  auction_inquiry_request_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: auction_no
        type: s2
        doc: 'This field should contain the auction number'
      - id: page_indicator
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field is to help the user browse through various pages of information'
      - id: filler
        size: 1
        doc: 'Filler'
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
  box_sign_off_message:
    seq:
      - id: box_id
        type: s2
        doc: 'Exchange provided Box ID to be used for this connection 165 SECURE_BOX_REGISTRATION_RESPONSE Exchange provided Box ID to be used for this connection 166 Exchange provided Box ID used for this connection Exchange provided Box ID used for this connection 170'
  box_sign_on_request_message:
    seq:
      - id: box_id
        type: s2
        doc: 'Exchange provided Box ID to be used for this connection 165 SECURE_BOX_REGISTRATION_RESPONSE Exchange provided Box ID to be used for this connection 166 Exchange provided Box ID used for this connection Exchange provided Box ID used for this connection 170'
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: reserved_5
        size: 5
        doc: 'Reserved for future use 172 173'
      - id: session_key
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Session key received in GR_RESPONSE(2401) MS_BOX_SIGN_ON_REQUEST_OUT'
  gateway_router_request_message:
    seq:
      - id: box_id
        type: s2
        doc: 'Exchange provided Box ID to be used for this connection 165 SECURE_BOX_REGISTRATION_RESPONSE Exchange provided Box ID to be used for this connection 166 Exchange provided Box ID used for this connection Exchange provided Box ID used for this connection 170'
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: filler
        size: 1
        doc: 'Filler'
  order_entry_in_message:
    seq:
      - id: participant_type
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Since only exchange can initiate the auction, this field should not be set to ‘I’ for initiator'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use 172 173'
      - id: competitor_period
        type: s2
        doc: 'This field contains the default competitor period for auction'
      - id: solicitor_period
        type: s2
        doc: 'This field contains the default solicitor period for auction'
      - id: mod_cxl_by
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field denotes which person has modified or cancelled a particular order'
      - id: filler_9
        size: 1
        doc: 'Filler'
      - id: reason_code
        type: s2
        doc: 'This field contains the reason code for a particular order request rejection or order being frozen'
      - id: reserved_4
        size: 4
        doc: 'Reserved for future use 172 173'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: auction_number
        type: s2
        doc: 'Auction number is available when initiation of auction is broadcast (Auction Status Change Broadcast)'
      - id: op_broker_id
        type: str_5_nullable
        doc: 'This field will always be blank'
      - id: suspended
        type: str_1_nullable
        doc: 'This field specifies whether the security is suspended or not'
      - id: order_number
        type: floating_point_integer
        doc: 'This field contains an Order Number assigned to the order'
      - id: account_number
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'If the order is entered on behalf of a trader, the trader account number should be specified in this field'
      - id: book_type
        type: s2
        enum: book_type
        doc: 'This field should contain the type of order'
      - id: buy_sell
        type: s2
        doc: 'This field should specify whether the order is a buy or sell'
      - id: disclosed_vol
        type: s4
        doc: 'This field should specify the quantity that has to be disclosed to the market'
      - id: disclosed_vol_remaining
        type: s4
        doc: 'This field contains the disclosed volume remaining from the original disclosed volume after trade(s)'
      - id: total_vol_remaining
        type: s4
        doc: 'This field specifies the total quantity remaining from the original quantity after trade(s)'
      - id: volume
        type: s4
        doc: 'This field should specify the quantity of the order placed'
      - id: volume_filled_today
        type: s4
        doc: 'This field contains the total quantity traded in a day'
      - id: price
        type: decimal_s4_2
        doc: 'This field should contain the price at which the order is placed. Implied decimal with scale 1e-2'
      - id: trigger_price
        type: decimal_s4_2
        doc: 'This field is applicable only for a Stop Loss order and should be a multiple of the tick size. Implied decimal with scale 1e-2'
      - id: good_till_date
        type: s4
        doc: 'This field should contain the number of days for a GTD order'
      - id: entry_date_time
        type: dos_second_timestamp
        doc: 'This field should be set to zero while sending the order entry request. Seconds since Dos epoch'
      - id: min_fill_aon
        type: s4
        doc: 'Min Fill Aon'
      - id: last_modified
        type: dos_second_timestamp
        doc: 'If the order has been modified, this field contains the time when the order was last modified. Seconds since Dos epoch'
      - id: st_order_flags
        type: st_order_flags
        doc: 'Flags packed into 2 bytes'
      - id: branch_id
        type: s2
        doc: 'This field should contain the Branch ID to which the broker belongs'
      - id: trader_id
        type: s4
        doc: 'This field should contain the user ID'
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: oe_remarks
        type: str
        size: 25
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field may contain any remarks that the dealer can enter about the order in this field'
      - id: settlor
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field contains the ID of the participants who are responsible for settling the trades through the custodians'
      - id: pro_client
        type: s2
        doc: 'This field should contain one of the following values based on the order entering is on behalf of the broker or a trader'
      - id: settlement_type
        type: s2
        doc: 'This field contains the settlement type'
      - id: nnf_field
        type: floating_point_integer
        doc: 'This field should contain a 15 digit a unique identifier for various products deployed as per Exchange circular download ref no'
      - id: exec_time_stamp
        type: floating_point_integer
        doc: 'This field is used to store the time of writing to the order book'
      - id: second_reserved_4
        size: 4
        doc: 'Reserved for future use 172 173'
      - id: pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field shall contain the PAN (Permanent Account Number / PAN_EXEMPT) - This field shall be mandatory for all orders (client / participant / PRO orders)'
      - id: algo_id
        type: s4
        doc: 'For Algo order this field shall contain the Algo ID issued by the exchange'
      - id: reserved_2
        size: 2
        doc: 'This field is reserved for future use'
      - id: last_activity_reference
        type: s8
        doc: 'This field should be set to zero while sending the order entry request'
      - id: reserved_52
        size: 52
        doc: 'Reserved for future use 172 173'
  st_order_flags:
    seq:
      - id: ato
        type: b1
        doc: 'At the open order'
      - id: mkt
        type: b1
        doc: 'Market order'
      - id: on_stop
        type: b1
        doc: 'Stop loss order'
      - id: day
        type: b1
        doc: 'Day order'
      - id: gtc
        type: b1
        doc: 'Good till cancelled order'
      - id: ioc
        type: b1
        doc: 'Immediate or cancel order'
      - id: aon
        type: b1
        doc: 'All or none order'
      - id: mf
        type: b1
        doc: 'Minimum fill order'
      - id: matched_ind
        type: b1
        doc: 'Order has been matched'
      - id: traded
        type: b1
        doc: 'Order has traded at least partly'
      - id: modified
        type: b1
        doc: 'Order has been modified'
      - id: frozen
        type: b1
        doc: 'Order has resulted in a freeze awaiting approval'
      - id: preopen
        type: b1
        doc: 'Order belongs to the pre open session'
      - id: order_flags_reserved_three
        type: b1
        doc: 'Reserved'
      - id: stpc
        type: b1
        doc: 'Self trade prevention check'
      - id: order_flags_reserved_one
        type: b1
        doc: 'Reserved'
  order_limit_update_in_message:
    seq:
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use 172 173'
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: order_qty_limit
        type: floating_point_integer
        doc: 'Order Qty Limit'
      - id: order_val_limit
        type: floating_point_integer_7
        doc: 'This field should contain Order Limit to be Set in lakhs Valid values: 0 to 9999999.99 This is to be multiplied by (100000*100) before sending to the trading system host 178'
      - id: reserved_2
        size: 2
        doc: 'This field is reserved for future use'
  password_reset_in_message:
    seq:
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: reserved_14
        size: 14
        doc: 'Reserved for future use 172 173'
  sign_on_request_in_message:
    seq:
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: reserved_8
        size: 8
        doc: 'Reserved for future use 172 173'
      - id: password
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field should contain the password entered by the user'
      - id: second_reserved_8
        size: 8
        doc: 'Reserved for future use 172 173'
      - id: new_password
        type: str_8_nullable
        doc: 'This field should contain the new password entered by the user'
      - id: trader_name
        type: str_26_nullable
        doc: 'This field when received from the host contains the user’s name'
      - id: last_password_change_date_time
        type: dos_second_timestamp
        doc: 'Last Password Change Date Time. Seconds since Dos epoch'
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use 172 173'
      - id: branch_id
        type: s2
        doc: 'This field should contain the Branch ID to which the broker belongs'
      - id: version_number
        type: s4
        doc: 'This field should contain the version number of the trading system'
      - id: reserved_56
        size: 56
        doc: 'Reserved for future use 172 173'
      - id: user_type
        type: s2
        doc: 'This field indicates the type of user'
      - id: sequence_number
        type: floating_point_integer
        doc: 'This field should be set to numerical zero while sending the request to host'
      - id: workstation_number
        type: str
        size: 14
        encoding: ASCII
        pad-right: 0x20
        doc: 'Workstation Number'
      - id: broker_status
        type: str_1_nullable
        doc: 'This field should be set to blank'
      - id: show_index
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: '‘T’ = to use Trimmed-NNF protocol with Total Traded Quantity and Value Data Type Change Note: Only Trimmed-NNF protocol is supported by Direct Interface 167 HEARTBEAT'
      - id: broker_eligibility_per_market
        type: broker_eligibility_per_market
        doc: 'Flags packed into 2 bytes'
      - id: broker_name
        type: str_26_nullable
        doc: 'This field should be set to blank This field contains the broker’s name (trading member name)'
      - id: reserved_16
        size: 16
        doc: 'Reserved for future use 172 173'
      - id: second_reserved_16
        size: 16
        doc: 'Reserved for future use 172 173'
      - id: third_reserved_16
        size: 16
        doc: 'Reserved for future use 172 173'
  broker_eligibility_per_market:
    seq:
      - id: normal_market
        type: b1
        doc: 'Broker is eligible to trade in the normal market'
      - id: oddlot_market
        type: b1
        doc: 'Broker is eligible to trade in the odd lot market'
      - id: spot_market
        type: b1
        doc: 'Broker is eligible to trade in the spot market'
      - id: auction_market
        type: b1
        doc: 'Broker is eligible to trade in the auction market'
      - id: call_auction_1_market
        type: b1
        doc: 'Broker is eligible to trade in the first call auction market'
      - id: call_auction_2_market
        type: b1
        doc: 'Broker is eligible to trade in the second call auction market'
      - id: broker_eligibility_reserved_lower
        type: b2
        doc: 'Reserved'
      - id: broker_eligibility_reserved_upper
        type: b7
        doc: 'Reserved'
      - id: preopen
        type: b1
        doc: 'Order belongs to the pre open session'
  trade_inquiry_in_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: fill_number
        type: s4
        doc: 'This field should contain the trade number of the trade to be modified'
      - id: fill_qty
        type: s4
        doc: 'This field contains the traded volume'
      - id: fill_price
        type: decimal_s4_2
        doc: 'This field should contain the price at which the trade took place. Implied decimal with scale 1e-2'
      - id: market_type
        type: s2
        enum: market_type
        doc: 'This field should contain the value to denote the type of market, • ‘1’ for Normal Market'
      - id: new_volume
        type: s4
        doc: 'This field value should be same as that of FillQuantity'
      - id: reserved_24
        size: 24
        doc: 'Reserved for future use 172 173'
      - id: buy_broker_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Buy Broker Id'
      - id: sell_broker_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Sell Broker Id'
      - id: trader_id
        type: s4
        doc: 'This field should contain the user ID'
      - id: requested_by
        type: s2
        doc: 'This field indicates which side (Buy/Sell) of the trade is to be modified/cancelled'
      - id: buy_account_number
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field should contain the Account Number of the trade on Buy side'
      - id: sell_account_number
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field should contain the Account Number of the trade on Sell side'
      - id: buy_pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field shall contain the PAN (Permanent Account Number/PAN_EXEMPT)'
      - id: sell_pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field shall contain the PAN (Permanent Account Number/PAN_EXEMPT)'
      - id: reserved_60
        size: 60
        doc: 'Reserved for future use 172 173'
  update_local_database_request_message:
    seq:
      - id: last_update_security_time
        type: dos_second_timestamp
        doc: 'This field should contain the time when the security information was last updated. Seconds since Dos epoch'
      - id: last_update_participant_time
        type: dos_second_timestamp
        doc: 'Last Update Participant Time. Seconds since Dos epoch'
      - id: request_for_open_orders
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field should be set to ‘G’ if GTC and GTD orders are to be downloaded'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use 172 173'
      - id: normal_market_status
        type: s2
        doc: 'This field should contain the latest Normal Market status available at TWS'
      - id: odd_lot_market_status
        type: s2
        doc: 'This field should contain the latest Odd Lot Market status available at TWS'
      - id: spot_market_status
        type: s2
        doc: 'This field should contain the latest Spot Market status available at TWS'
      - id: auction_market_status
        type: s2
        doc: 'This field should contain the latest Auction Market status available at TWS'
      - id: call_auction_1_market_status
        type: s2
        doc: 'Call Auction1 Market Status'
      - id: call_auction_2_market_status
        type: s2
        doc: 'Call Auction2 Market Status'
  trade_modification_cancellation_status_request_message:
    seq:
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: trd_mod_cxl_bit
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field should contain user’s Trade Cancellation Status to be set'
      - id: reserved_7
        size: 7
        doc: 'Reserved for future use 172 173'
  user_unlock_request_message:
    seq:
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: reserved_24
        size: 24
        doc: 'Reserved for future use 172 173'
  user_order_value_limit_update_in_message:
    seq:
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use 172 173'
      - id: branch
        type: s2
        doc: 'This field should contain the branch number for which limit to be set This field should contain the branch number of user for which limit to be set 7'
      - id: reserved_26
        size: 26
        doc: 'Reserved for future use 172 173'
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: user_limits
        type: user_limits
        doc: 'USER_LIMITS'
  user_limits:
    seq:
      - id: reserved_16
        size: 16
        doc: 'Reserved for future use 172 173'
      - id: user_order_buy_value_limit
        type: floating_point_integer_7
        doc: 'Buy value limit set for the user'
      - id: reserved_24
        size: 24
        doc: 'Reserved for future use 172 173'
      - id: user_order_sell_value_limit
        type: floating_point_integer_7
        doc: 'Sell value limit set for the user'
      - id: reserved_8
        size: 8
        doc: 'Reserved for future use 172 173'
  client_session_packet:
    seq:
      - id: checksum
        size: 16
        doc: 'Md5 digest of the plain message data, or the Gcm authentication tag under the new encryption'
      - id: client_message_data
        type:
          switch-on: peek_transaction_code
          cases:
            'transaction_code::order_entry_request_trimmed_message': trimmed_message
            'transaction_code::order_entry_request_trimmed_message_20400': trimmed_message
            'transaction_code::order_modify_cancel_request_trimmed_message': trimmed_message
            'transaction_code::order_modify_cancel_request_trimmed_message_20070': trimmed_message
            'transaction_code::order_modify_cancel_request_trimmed_message_20402': trimmed_message
            'transaction_code::order_modify_cancel_request_trimmed_message_20404': trimmed_message
            _: client_full_message
    instances:
      peek_transaction_code:
        pos: _io.pos
        type: s2
        enum: transaction_code
  client_full_message:
    seq:
      - id: message_header
        type: message_header
        doc: 'MESSAGE_HEADER'
      - id: client_message_payload
        size: message_header.message_length - 40
        type:
          switch-on: message_header.transaction_code
          cases:
            'transaction_code::branch_order_value_limit_update_in_message': branch_order_value_limit_update_in_message
            'transaction_code::cancel_on_logout_status_request_message': cancel_on_logout_status_request_message
            'transaction_code::message_download_request_message': message_download_request_message
            'transaction_code::secure_box_registration_request_message': secure_box_registration_request_message
            'transaction_code::auction_inquiry_request_message': auction_inquiry_request_message
            'transaction_code::box_sign_off_message': box_sign_off_message
            'transaction_code::box_sign_on_request_message': box_sign_on_request_message
            'transaction_code::gateway_router_request_message': gateway_router_request_message
            'transaction_code::order_entry_in_message': order_entry_in_message
            'transaction_code::order_entry_in_message_2040': order_entry_in_message
            'transaction_code::order_entry_in_message_2062': order_entry_in_message
            'transaction_code::order_entry_in_message_2070': order_entry_in_message
            'transaction_code::order_limit_update_in_message': order_limit_update_in_message
            'transaction_code::password_reset_in_message': password_reset_in_message
            'transaction_code::sign_on_request_in_message': sign_on_request_in_message
            'transaction_code::sign_on_request_in_message_5723': sign_on_request_in_message
            'transaction_code::trade_inquiry_in_message': trade_inquiry_in_message
            'transaction_code::trade_inquiry_in_message_5445': trade_inquiry_in_message
            'transaction_code::update_local_database_request_message': update_local_database_request_message
            'transaction_code::trade_modification_cancellation_status_request_message': trade_modification_cancellation_status_request_message
            'transaction_code::user_unlock_request_message': user_unlock_request_message
            'transaction_code::user_order_value_limit_update_in_message': user_order_value_limit_update_in_message
  trimmed_message:
    seq:
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'The transaction code is ORDER_MOD_IN_TR (20040), TRIMMED_ORDER_MOD_ACK_IN (20402), ORDER_CANCEL_IN_TR (20070) or TRIMMED_ORDER_CANCEL_ACK_IN (20404)'
      - id: trimmed_message_payload
        type:
          switch-on: transaction_code
          cases:
            'transaction_code::order_entry_request_trimmed_message': order_entry_request_trimmed_message
            'transaction_code::order_entry_request_trimmed_message_20400': order_entry_request_trimmed_message
            'transaction_code::order_modify_cancel_request_trimmed_message': order_modify_cancel_request_trimmed_message
            'transaction_code::order_modify_cancel_request_trimmed_message_20070': order_modify_cancel_request_trimmed_message
            'transaction_code::order_modify_cancel_request_trimmed_message_20402': order_modify_cancel_request_trimmed_message
            'transaction_code::order_modify_cancel_request_trimmed_message_20404': order_modify_cancel_request_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20042': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20072': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20073': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20074': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20075': order_modify_cancel_response_trimmed_message
            'transaction_code::order_modify_cancel_response_trimmed_message_20231': order_modify_cancel_response_trimmed_message
            'transaction_code::trade_confirmation_trimmed_message': trade_confirmation_trimmed_message
            'transaction_code::quick_acknowledgement_message': quick_acknowledgement_message
            'transaction_code::quick_acknowledgement_message_20403': quick_acknowledgement_message
            'transaction_code::quick_acknowledgement_message_20405': quick_acknowledgement_message
  order_entry_request_trimmed_message:
    seq:
      - id: transcode
        type: s2
        doc: 'The transaction code is BOARD_LOT_IN_TR (20000) or TRIMMED_BOARD_LOT_ACK_IN (20400)'
      - id: trader_id
        type: s4
        doc: 'This field should contain the user ID'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: account_number
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'If the order is entered on behalf of a trader, the trader account number should be specified in this field'
      - id: book_type
        type: s2
        enum: book_type
        doc: 'This field should contain the type of order'
      - id: buy_sell
        type: s2
        doc: 'This field should specify whether the order is a buy or sell'
      - id: disclosed_vol
        type: s4
        doc: 'This field should specify the quantity that has to be disclosed to the market'
      - id: volume
        type: s4
        doc: 'This field should specify the quantity of the order placed'
      - id: price
        type: decimal_s4_2
        doc: 'This field should contain the price at which the order is placed. Implied decimal with scale 1e-2'
      - id: good_till_date
        type: s4
        doc: 'This field should contain the number of days for a GTD order'
      - id: st_order_flags
        type: st_order_flags
        doc: 'Flags packed into 2 bytes'
      - id: branch_id
        type: s2
        doc: 'This field should contain the Branch ID to which the broker belongs'
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: suspended
        type: str_1_nullable
        doc: 'This field specifies whether the security is suspended or not'
      - id: settlor
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field contains the ID of the participants who are responsible for settling the trades through the custodians'
      - id: pro_client
        type: s2
        doc: 'This field should contain one of the following values based on the order entering is on behalf of the broker or a trader'
      - id: nnf_field
        type: floating_point_integer
        doc: 'This field should contain a 15 digit a unique identifier for various products deployed as per Exchange circular download ref no'
      - id: transaction_id
        type: s4
        doc: 'Transaction Id of the order'
      - id: pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field shall contain the PAN (Permanent Account Number / PAN_EXEMPT) - This field shall be mandatory for all orders (client / participant / PRO orders)'
      - id: algo_id
        type: s4
        doc: 'For Algo order this field shall contain the Algo ID issued by the exchange'
      - id: reserved_2
        size: 2
        doc: 'This field is reserved for future use'
      - id: reserved_32
        size: 32
        doc: 'Reserved'
  order_modify_cancel_request_trimmed_message:
    seq:
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'The transaction code is ORDER_MOD_IN_TR (20040), TRIMMED_ORDER_MOD_ACK_IN (20402), ORDER_CANCEL_IN_TR (20070) or TRIMMED_ORDER_CANCEL_ACK_IN (20404)'
      - id: log_time
        type: dos_second_timestamp_nullable
        doc: 'Time the message was logged, seconds from midnight January 1 1980. Seconds since Dos epoch. Nullable, No Value = 0'
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: error_code
        type: s2_nullable
        doc: 'Type of error, zero while sending to the host. Nullable, No Error = 0'
      - id: time_stamp_1
        type: u8_nullable
        doc: 'Time the message arrives at the trading system host. Jiffies since Dos epoch. Nullable, No Value = 0. Nullable, Zero Digits = 3472328296227680304'
      - id: timestamp_2_char
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Reserved for the host'
      - id: modified_cancelled_by
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Whether the order was modified or cancelled by the trader, the branch manager or the corporate manager'
      - id: reason_code
        type: s2
        doc: 'This field contains the reason code for a particular order request rejection or order being frozen'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: order_number
        type: floating_point_integer
        doc: 'This field contains an Order Number assigned to the order'
      - id: account_number
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'If the order is entered on behalf of a trader, the trader account number should be specified in this field'
      - id: book_type
        type: s2
        enum: book_type
        doc: 'This field should contain the type of order'
      - id: buy_sell
        type: s2
        doc: 'This field should specify whether the order is a buy or sell'
      - id: disclosed_vol
        type: s4
        doc: 'This field should specify the quantity that has to be disclosed to the market'
      - id: disclosed_vol_remaining
        type: s4
        doc: 'This field contains the disclosed volume remaining from the original disclosed volume after trade(s)'
      - id: total_vol_remaining
        type: s4
        doc: 'This field specifies the total quantity remaining from the original quantity after trade(s)'
      - id: volume
        type: s4
        doc: 'This field should specify the quantity of the order placed'
      - id: volume_filled_today
        type: s4
        doc: 'This field contains the total quantity traded in a day'
      - id: price
        type: decimal_s4_2
        doc: 'This field should contain the price at which the order is placed. Implied decimal with scale 1e-2'
      - id: entry_date_time
        type: dos_second_timestamp
        doc: 'This field should be set to zero while sending the order entry request. Seconds since Dos epoch'
      - id: last_modified
        type: dos_second_timestamp
        doc: 'If the order has been modified, this field contains the time when the order was last modified. Seconds since Dos epoch'
      - id: st_order_flags
        type: st_order_flags
        doc: 'Flags packed into 2 bytes'
      - id: branch_id
        type: s2
        doc: 'This field should contain the Branch ID to which the broker belongs'
      - id: second_user_id
        type: s4
        doc: 'Id of the user'
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: suspended
        type: str_1_nullable
        doc: 'This field specifies whether the security is suspended or not'
      - id: settlor
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field contains the ID of the participants who are responsible for settling the trades through the custodians'
      - id: pro_client
        type: s2
        doc: 'This field should contain one of the following values based on the order entering is on behalf of the broker or a trader'
      - id: settlement_type
        type: s2
        doc: 'This field contains the settlement type'
      - id: nnf_field
        type: floating_point_integer
        doc: 'This field should contain a 15 digit a unique identifier for various products deployed as per Exchange circular download ref no'
      - id: transaction_id
        type: s4
        doc: 'Transaction Id of the order'
      - id: pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field shall contain the PAN (Permanent Account Number / PAN_EXEMPT) - This field shall be mandatory for all orders (client / participant / PRO orders)'
      - id: algo_id
        type: s4
        doc: 'For Algo order this field shall contain the Algo ID issued by the exchange'
      - id: reserved_2
        size: 2
        doc: 'This field is reserved for future use'
      - id: last_activity_reference
        type: s8
        doc: 'This field should be set to zero while sending the order entry request'
      - id: reserved_24
        size: 24
        doc: 'Reserved for future use 172 173'
  order_modify_cancel_response_trimmed_message:
    seq:
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'The transaction code is ORDER_MOD_IN_TR (20040), TRIMMED_ORDER_MOD_ACK_IN (20402), ORDER_CANCEL_IN_TR (20070) or TRIMMED_ORDER_CANCEL_ACK_IN (20404)'
      - id: log_time
        type: dos_second_timestamp_nullable
        doc: 'Time the message was logged, seconds from midnight January 1 1980. Seconds since Dos epoch. Nullable, No Value = 0'
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: error_code
        type: s2_nullable
        doc: 'Type of error, zero while sending to the host. Nullable, No Error = 0'
      - id: time_stamp_1
        type: u8_nullable
        doc: 'Time the message arrives at the trading system host. Jiffies since Dos epoch. Nullable, No Value = 0. Nullable, Zero Digits = 3472328296227680304'
      - id: timestamp_2_char
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Reserved for the host'
      - id: modified_cancelled_by
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Whether the order was modified or cancelled by the trader, the branch manager or the corporate manager'
      - id: reason_code
        type: s2
        doc: 'This field contains the reason code for a particular order request rejection or order being frozen'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: order_number
        type: floating_point_integer
        doc: 'This field contains an Order Number assigned to the order'
      - id: account_number
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'If the order is entered on behalf of a trader, the trader account number should be specified in this field'
      - id: book_type
        type: s2
        enum: book_type
        doc: 'This field should contain the type of order'
      - id: buy_sell
        type: s2
        doc: 'This field should specify whether the order is a buy or sell'
      - id: disclosed_vol
        type: s4
        doc: 'This field should specify the quantity that has to be disclosed to the market'
      - id: disclosed_vol_remaining
        type: s4
        doc: 'This field contains the disclosed volume remaining from the original disclosed volume after trade(s)'
      - id: total_vol_remaining
        type: s4
        doc: 'This field specifies the total quantity remaining from the original quantity after trade(s)'
      - id: volume
        type: s4
        doc: 'This field should specify the quantity of the order placed'
      - id: volume_filled_today
        type: s4
        doc: 'This field contains the total quantity traded in a day'
      - id: price
        type: decimal_s4_2
        doc: 'This field should contain the price at which the order is placed. Implied decimal with scale 1e-2'
      - id: entry_date_time
        type: dos_second_timestamp
        doc: 'This field should be set to zero while sending the order entry request. Seconds since Dos epoch'
      - id: last_modified
        type: dos_second_timestamp
        doc: 'If the order has been modified, this field contains the time when the order was last modified. Seconds since Dos epoch'
      - id: st_order_flags
        type: st_order_flags
        doc: 'Flags packed into 2 bytes'
      - id: branch_id
        type: s2
        doc: 'This field should contain the Branch ID to which the broker belongs'
      - id: second_user_id
        type: s4
        doc: 'Id of the user'
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: suspended
        type: str_1_nullable
        doc: 'This field specifies whether the security is suspended or not'
      - id: settlor
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field contains the ID of the participants who are responsible for settling the trades through the custodians'
      - id: pro_client
        type: s2
        doc: 'This field should contain one of the following values based on the order entering is on behalf of the broker or a trader'
      - id: settlement_type
        type: s2
        doc: 'This field contains the settlement type'
      - id: nnf_field
        type: floating_point_integer
        doc: 'This field should contain a 15 digit a unique identifier for various products deployed as per Exchange circular download ref no'
      - id: transaction_id
        type: s4
        doc: 'Transaction Id of the order'
      - id: timestamp
        type: dos_nanosecond_timestamp
        doc: 'Time stamped at the matching engine, in nanoseconds from January 1 1980 for the transaction codes the appendix lists. Nanoseconds since Dos epoch'
      - id: pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field shall contain the PAN (Permanent Account Number / PAN_EXEMPT) - This field shall be mandatory for all orders (client / participant / PRO orders)'
      - id: algo_id
        type: s4
        doc: 'For Algo order this field shall contain the Algo ID issued by the exchange'
      - id: reserved_2
        size: 2
        doc: 'This field is reserved for future use'
      - id: last_activity_reference
        type: s8
        doc: 'This field should be set to zero while sending the order entry request'
      - id: reserved_52
        size: 52
        doc: 'Reserved for future use 172 173'
  trade_confirmation_trimmed_message:
    seq:
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'The transaction code is ORDER_MOD_IN_TR (20040), TRIMMED_ORDER_MOD_ACK_IN (20402), ORDER_CANCEL_IN_TR (20070) or TRIMMED_ORDER_CANCEL_ACK_IN (20404)'
      - id: log_time
        type: dos_second_timestamp_nullable
        doc: 'Time the message was logged, seconds from midnight January 1 1980. Seconds since Dos epoch. Nullable, No Value = 0'
      - id: user_id
        type: s4
        doc: 'This field should contain User ID of user/broker'
      - id: timestamp
        type: dos_nanosecond_timestamp
        doc: 'Time stamped at the matching engine, in nanoseconds from January 1 1980 for the transaction codes the appendix lists. Nanoseconds since Dos epoch'
      - id: time_stamp_1_char
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Time the message arrives at the trading system host'
      - id: response_order_number
        type: floating_point_integer
        doc: 'Response Order Number'
      - id: timestamp_2_char
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Reserved for the host'
      - id: broker_id
        type: str_5_nullable
        doc: 'This field should contain the trading member ID'
      - id: trader_num
        type: s4
        doc: 'This field contains the trader’s or user ID'
      - id: buy_sell
        type: s2
        doc: 'This field should specify whether the order is a buy or sell'
      - id: account_num
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field contains the Account Number or Client code'
      - id: original_vol
        type: s4
        doc: 'This field contains the Original traded volume'
      - id: disclosed_vol
        type: s4
        doc: 'This field should specify the quantity that has to be disclosed to the market'
      - id: remaining_vol
        type: s4
        doc: 'This field contains the volume remaining after trade(s)'
      - id: disclosed_vol_remaining
        type: s4
        doc: 'This field contains the disclosed volume remaining from the original disclosed volume after trade(s)'
      - id: price
        type: decimal_s4_2
        doc: 'This field should contain the price at which the order is placed. Implied decimal with scale 1e-2'
      - id: st_order_flags
        type: st_order_flags
        doc: 'Flags packed into 2 bytes'
      - id: fill_number
        type: s4
        doc: 'This field should contain the trade number of the trade to be modified'
      - id: fill_qty
        type: s4
        doc: 'This field contains the traded volume'
      - id: fill_price
        type: decimal_s4_2
        doc: 'This field should contain the price at which the trade took place. Implied decimal with scale 1e-2'
      - id: vol_filled_today
        type: s4
        doc: 'This field contains the quantity traded today'
      - id: activity_type
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field contains the activity type'
      - id: activity_time
        type: dos_second_timestamp
        doc: 'This field contains the time when the activity took place. Seconds since Dos epoch'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: book_type
        type: s2
        enum: book_type
        doc: 'This field should contain the type of order'
      - id: pro_client
        type: s2
        doc: 'This field should contain one of the following values based on the order entering is on behalf of the broker or a trader'
      - id: pan
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'This field shall contain the PAN (Permanent Account Number / PAN_EXEMPT) - This field shall be mandatory for all orders (client / participant / PRO orders)'
      - id: algo_id
        type: s4
        doc: 'For Algo order this field shall contain the Algo ID issued by the exchange'
      - id: reserved_2
        size: 2
        doc: 'This field is reserved for future use'
      - id: last_activity_reference
        type: s8
        doc: 'This field should be set to zero while sending the order entry request'
      - id: reserved_52
        size: 52
        doc: 'Reserved for future use 172 173'
  quick_acknowledgement_message:
    seq:
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'The transaction code is ORDER_MOD_IN_TR (20040), TRIMMED_ORDER_MOD_ACK_IN (20402), ORDER_CANCEL_IN_TR (20070) or TRIMMED_ORDER_CANCEL_ACK_IN (20404)'
      - id: trader_id
        type: s4
        doc: 'This field should contain the user ID'
      - id: timestamp
        type: dos_nanosecond_timestamp
        doc: 'Time stamped at the matching engine, in nanoseconds from January 1 1980 for the transaction codes the appendix lists. Nanoseconds since Dos epoch'
      - id: reference
        type: s4
        doc: 'Echo of the value received in the filler or reference field of the order packet'
      - id: error_code
        type: s2_nullable
        doc: 'Type of error, zero while sending to the host. Nullable, No Error = 0'
      - id: message_length
        type: s2
        doc: 'Length of the entire message'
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
  dos_second_timestamp_nullable:
    seq:
      - id: value
        type: dos_second_timestamp
    instances:
      is_null:
        value: value.time == 0
  str_2_nullable:
    seq:
      - id: value
        size: 2
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: text == "  "
  s2_nullable:
    seq:
      - id: value
        type: s2
    instances:
      is_null:
        value: value == 0
  u8_nullable:
    seq:
      - id: value
        type: u8
    instances:
      is_null:
        value: value == 0 or value == 3472328296227680304
  str_5_nullable:
    seq:
      - id: value
        size: 5
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  floating_point_integer_7:
    seq:
      - id: value
        type: f8
    instances:
      integer:
        value: value.as<s8>
      real:
        value: value / 10000000.0
  floating_point_integer:
    seq:
      - id: value
        type: f8
    instances:
      integer:
        value: value.as<s8>
  str_1_nullable:
    seq:
      - id: value
        size: 1
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  decimal_s4_2:
    seq:
      - id: mantissa
        type: s4
    instances:
      real:
        value: mantissa / 100.0
  s4_nullable:
    seq:
      - id: value
        type: s4
    instances:
      is_null:
        value: value == 0
  str_8_nullable:
    seq:
      - id: value
        size: 8
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_26_nullable:
    seq:
      - id: value
        size: 26
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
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
      doc: 'Trimmed order entry request, and the same structure sent as an immediate acknowledgement request. Chapter 4 directs an order of book type 1, 11 or 12 to this structure rather than to the interactive MS_OE_REQUEST, under transaction code 20000 or 20400'
    20400:
      id: 'order_entry_request_trimmed_message_20400'
      doc: 'Trimmed order entry request, and the same structure sent as an immediate acknowledgement request. Chapter 4 directs an order of book type 1, 11 or 12 to this structure rather than to the interactive MS_OE_REQUEST, under transaction code 20000 or 20400'
    20040:
      id: 'order_modify_cancel_request_trimmed_message'
      doc: 'Trimmed order modification and cancellation request, and the same structure sent as an immediate acknowledgement request. The body text names it MS_OM_REQUEST_TR where the appendix table names it ORDER_OM_REQUEST_TR'
    20070:
      id: 'order_modify_cancel_request_trimmed_message_20070'
      doc: 'Trimmed order modification and cancellation request, and the same structure sent as an immediate acknowledgement request. The body text names it MS_OM_REQUEST_TR where the appendix table names it ORDER_OM_REQUEST_TR'
    20402:
      id: 'order_modify_cancel_request_trimmed_message_20402'
      doc: 'Trimmed order modification and cancellation request, and the same structure sent as an immediate acknowledgement request. The body text names it MS_OM_REQUEST_TR where the appendix table names it ORDER_OM_REQUEST_TR'
    20404:
      id: 'order_modify_cancel_request_trimmed_message_20404'
      doc: 'Trimmed order modification and cancellation request, and the same structure sent as an immediate acknowledgement request. The body text names it MS_OM_REQUEST_TR where the appendix table names it ORDER_OM_REQUEST_TR'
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
    20401:
      id: 'quick_acknowledgement_message'
      doc: 'Immediate acknowledgement of a trimmed order entry, modification or cancellation request, answered on the separate port of the gateway router server'
    20403:
      id: 'quick_acknowledgement_message_20403'
      doc: 'Immediate acknowledgement of a trimmed order entry, modification or cancellation request, answered on the separate port of the gateway router server'
    20405:
      id: 'quick_acknowledgement_message_20405'
      doc: 'Immediate acknowledgement of a trimmed order entry, modification or cancellation request, answered on the separate port of the gateway router server'
    18017:
      id: 'auction_inquiry_response_message'
      doc: 'Sent as AUCTION_INQUIRY_OUT'
    5717:
      id: 'branch_order_value_limit_update_out_message'
      doc: 'Sent as BRANCH_ORDER_LIMIT_UPDATE_OUT'
    5716:
      id: 'branch_order_value_limit_update_in_message'
      doc: 'Sent as BRANCH_ORDER_LIMIT_UPDATE_IN'
    5790:
      id: 'cancel_on_logout_status_request_message'
      doc: 'Sent as COL_USER_STATUS_CHANGE _IN'
    5791:
      id: 'cancel_on_logout_status_response_message'
      doc: 'Sent as COL_USER_STATUS_CHANGE _OUT'
    2302:
      id: 'error_response_message'
      doc: 'Sent as ERROR_RESPONSE_OUT'
    7000:
      id: 'message_download_request_message'
      doc: 'Sent as DOWNLOAD_REQUEST'
    23008:
      id: 'secure_box_registration_request_message'
      doc: 'Sent as SECURE_BOX_REGISTRATION_REQUE'
    18016:
      id: 'auction_inquiry_request_message'
      doc: 'Sent as AUCTION_INQUIRY_IN'
    20322:
      id: 'box_sign_off_message'
      doc: 'Sent as BOX_SIGN_OFF'
    23000:
      id: 'box_sign_on_request_message'
      doc: 'Sent as BOX_SIGN_ON_REQUEST_IN'
    23001:
      id: 'box_sign_on_response_message'
      doc: 'Sent as BOX_SIGN_ON_REQUEST_OUT'
    2400:
      id: 'gateway_router_request_message'
      doc: 'Sent as GR_REQUEST'
    2401:
      id: 'gateway_router_response_message'
      doc: 'Sent as GR_RESPONSE'
    5295:
      id: 'control_message_to_trader_message'
      doc: 'Sent as CTRL_MSG_TO_TRADER'
    2212:
      id: 'trade_confirmation_message'
      doc: 'Sent as ON_STOP_NOTIFICATION, TRADE_CONFIRMATION, TRADE_CANCEL_CONFIRM, TRADE_CANCEL_REJECT, and others'
    2222:
      id: 'trade_confirmation_message_2222'
      doc: 'Sent as ON_STOP_NOTIFICATION, TRADE_CONFIRMATION, TRADE_CANCEL_CONFIRM, TRADE_CANCEL_REJECT, and others'
    2282:
      id: 'trade_confirmation_message_2282'
      doc: 'Sent as ON_STOP_NOTIFICATION, TRADE_CONFIRMATION, TRADE_CANCEL_CONFIRM, TRADE_CANCEL_REJECT, and others'
    2286:
      id: 'trade_confirmation_message_2286'
      doc: 'Sent as ON_STOP_NOTIFICATION, TRADE_CONFIRMATION, TRADE_CANCEL_CONFIRM, TRADE_CANCEL_REJECT, and others'
    2287:
      id: 'trade_confirmation_message_2287'
      doc: 'Sent as ON_STOP_NOTIFICATION, TRADE_CONFIRMATION, TRADE_CANCEL_CONFIRM, TRADE_CANCEL_REJECT, and others'
    2012:
      id: 'order_entry_out_message'
      doc: 'Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others'
    2042:
      id: 'order_entry_out_message_2042'
      doc: 'Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others'
    2061:
      id: 'order_entry_out_message_2061'
      doc: 'Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others'
    2072:
      id: 'order_entry_out_message_2072'
      doc: 'Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others'
    2073:
      id: 'order_entry_out_message_2073'
      doc: 'Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others'
    2074:
      id: 'order_entry_out_message_2074'
      doc: 'Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others'
    2075:
      id: 'order_entry_out_message_2075'
      doc: 'Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others'
    2170:
      id: 'order_entry_out_message_2170'
      doc: 'Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others'
    2231:
      id: 'order_entry_out_message_2231'
      doc: 'Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others'
    9002:
      id: 'order_entry_out_message_9002'
      doc: 'Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others'
    2001:
      id: 'order_entry_short_message'
      doc: 'Sent as BOARD_LOT_OUT, ORDER_CANCEL_OUT'
    2071:
      id: 'order_entry_short_message_2071'
      doc: 'Sent as BOARD_LOT_OUT, ORDER_CANCEL_OUT'
    2000:
      id: 'order_entry_in_message'
      doc: 'Sent as BOARD_LOT_IN, ORDER_MOD_IN, KILL_SWITCH_IN, ORDER_CANCEL_IN'
    2040:
      id: 'order_entry_in_message_2040'
      doc: 'Sent as BOARD_LOT_IN, ORDER_MOD_IN, KILL_SWITCH_IN, ORDER_CANCEL_IN'
    2062:
      id: 'order_entry_in_message_2062'
      doc: 'Sent as BOARD_LOT_IN, ORDER_MOD_IN, KILL_SWITCH_IN, ORDER_CANCEL_IN'
    2070:
      id: 'order_entry_in_message_2070'
      doc: 'Sent as BOARD_LOT_IN, ORDER_MOD_IN, KILL_SWITCH_IN, ORDER_CANCEL_IN'
    5722:
      id: 'order_limit_update_out_message'
      doc: 'Sent as DEALER_LIMIT_UPDATE_OUT'
    5721:
      id: 'order_limit_update_in_message'
      doc: 'Sent as DEALER_LIMIT_UPDATE_IN'
    5739:
      id: 'password_reset_out_message'
      doc: 'Sent as RESET_PASSWORD_OUT'
    5738:
      id: 'password_reset_in_message'
      doc: 'Sent as RESET_PASSWORD_IN'
    18130:
      id: 'security_status_change_message'
      doc: 'Sent as BCAST_SECURITY_STATUS_CHG, BCAST_SECURITY_STATUS_CHG_PREO'
    18707:
      id: 'security_status_change_message_18707'
      doc: 'Sent as BCAST_SECURITY_STATUS_CHG, BCAST_SECURITY_STATUS_CHG_PREO'
    18720:
      id: 'security_master_change_message'
      doc: 'Sent as BCAST_SECURITY_MSTR_CHG'
    5724:
      id: 'sign_on_request_out_message'
      doc: 'Sent as SIGN_OFF_TRADER_OUT'
    2300:
      id: 'sign_on_request_in_message'
      doc: 'Sent as SIGN_ON_REQUEST_IN, SIGN_OFF_TRADER_IN'
    5723:
      id: 'sign_on_request_in_message_5723'
      doc: 'Sent as SIGN_ON_REQUEST_IN, SIGN_OFF_TRADER_IN'
    2301:
      id: 'sign_on_response_message'
      doc: 'Sent as SIGN_ON_REQUEST_OUT'
    1601:
      id: 'system_information_message'
      doc: 'Sent as SYSTEM_INFORMATION_OUT, PARTIAL_SYSTEM_INFORMATION'
    7321:
      id: 'system_information_message_7321'
      doc: 'Sent as SYSTEM_INFORMATION_OUT, PARTIAL_SYSTEM_INFORMATION'
    2223:
      id: 'trade_inquiry_out_message'
      doc: 'Sent as TRADE_ERROR, TRADE_CANCEL_OUT'
    5441:
      id: 'trade_inquiry_out_message_5441'
      doc: 'Sent as TRADE_ERROR, TRADE_CANCEL_OUT'
    5440:
      id: 'trade_inquiry_in_message'
      doc: 'Sent as TRADE_CANCEL_IN, TRADE_MOD_IN'
    5445:
      id: 'trade_inquiry_in_message_5445'
      doc: 'Sent as TRADE_CANCEL_IN, TRADE_MOD_IN'
    7307:
      id: 'update_local_database_header_message'
      doc: 'Sent as UPDATE_LOCALDB_HEADER'
    7308:
      id: 'update_local_database_trailer_message'
      doc: 'Sent as UPDATE_LOCALDB_TRAILER'
    7300:
      id: 'update_local_database_request_message'
      doc: 'Sent as UPDATE_LOCALDB_IN'
    5792:
      id: 'trade_modification_cancellation_status_request_message'
      doc: 'Sent as TRD_MOD_CXL_STATUS_CHANGE _IN'
    5575:
      id: 'user_unlock_approval_rejection_message'
      doc: 'Sent as USER_ADDR_UNLOCK_APPROVE_OUT, USER_ADDR_UNLOCK_REJECT_OUT'
    5579:
      id: 'user_unlock_approval_rejection_message_5579'
      doc: 'Sent as USER_ADDR_UNLOCK_APPROVE_OUT, USER_ADDR_UNLOCK_REJECT_OUT'
    5424:
      id: 'user_unlock_request_message'
      doc: 'Sent as USER_ADDR_UNLOCK_IN'
    5425:
      id: 'user_unlock_requested_response_message'
      doc: 'Sent as USER_ADDR_UNLOCK_OUT'
    5720:
      id: 'user_order_value_limit_update_out_message'
      doc: 'Sent as USER_ORDER_LIMIT_UPDATE_OUT'
    5719:
      id: 'user_order_value_limit_update_in_message'
      doc: 'Sent as USER_ORDER_LIMIT_UPDATE_IN'
    5793:
      id: 'trade_modification_cancellation_status_response_message'
      doc: 'Sent as TRD_MOD_CXL_STATUS_CHANGE _OUT'
    2321:
      id: 'sign_off_confirmation_message'
      doc: 'Carries the message header and no body: SIGN_OFF_REQUEST_OUT'
    7011:
      id: 'header_record_message'
      doc: 'Carries the message header and no body: HEADER_RECORD'
    7021:
      id: 'message_record_message'
      doc: 'Carries the message header and no body: MESSAGE_RECORD'
    7031:
      id: 'trailer_record_message'
      doc: 'Carries the message header and no body: TRAILER_RECORD'
    1600:
      id: 'system_information_request_message'
      doc: 'Carries the message header and no body: SYSTEM_INFORMATION_IN'
    23009:
      id: 'secure_box_registration_response_message'
      doc: 'Carries the message header and no body: SECURE_BOX_REGISTRATION_RESPO'
    7304:
      id: 'update_local_database_data_message'
      doc: 'Carries one local database record wrapped in an inner header'
    2320:
      id: 'sign_off_request_message'
      doc: 'Carries the message header and no body: SIGN_OFF_REQUEST_IN'
    5294:
      id: 'contingency_broadcast_message'
      doc: 'Signals the start or end of an outage on one or all matching engine streams'
    18201:
      id: 'market_statistics_report_message'
      doc: 'Security bhav copy header, market statistics records or trailer'
    1836:
      id: 'market_index_report_message'
      doc: 'Index bhav copy header, index records or trailer'
    23506:
      id: 'heartbeat_message'
      doc: 'Keeps the interactive connection alive, carrying only the message header'
  book_type:
    1:
      id: 'regular_lot_order'
      doc: 'Regular Lot Order, in the Normal Market'
    2:
      id: 'special_terms_order'
      doc: 'Special Terms Order, in the Normal Market'
    3:
      id: 'stop_loss_order'
      doc: 'Stop Loss Order, in the Normal Market'
    5:
      id: 'odd_lot_order'
      doc: 'Odd Lot Order, in the Odd Lot Market'
    6:
      id: 'spot_order'
      doc: 'Spot Order, in the Spot Market'
    7:
      id: 'auction_order'
      doc: 'Auction Order, in the Auction Market'
    11:
      id: 'call_auction_1'
      doc: 'Call Auction1, in the first call auction market'
    12:
      id: 'call_auction_2'
      doc: 'Call Auction2, in the second call auction market'
  market_type:
    1:
      id: 'normal_market'
      doc: 'Normal Market'
    2:
      id: 'odd_lot_market'
      doc: 'Odd Lot Market'
    3:
      id: 'spot_market'
      doc: 'Spot Market'
    4:
      id: 'auction_market'
      doc: 'Auction Market'
    5:
      id: 'call_auction_1_market'
      doc: 'Call auction1 Market'
    6:
      id: 'call_auction_2_market'
      doc: 'Call auction2 Market'
  auction_status:
    1:
      id: 'auction_pending_approval'
      doc: 'The auction was initiated by a trader and is pending approval'
    2:
      id: 'auction_pending'
      doc: 'An auction in the security is already going on, so this one is pending'
    3:
      id: 'open_competitor_period'
      doc: 'The auction has been initiated'
    4:
      id: 'open_solicitor_period'
      doc: 'The auction has entered its solicitor period'
    5:
      id: 'auction_matching'
      doc: 'The solicitor period has ended and auction orders are matching'
    6:
      id: 'auction_finished'
      doc: 'Matching is done and auction trades are generated'
    7:
      id: 'auction_cancelled'
      doc: 'The auction was cancelled by Nse Control'
  status:
    1:
      id: 'preopen'
      doc: 'Preopen'
    2:
      id: 'open'
      doc: 'Open'
    3:
      id: 'suspended'
      doc: 'Suspended'
    4:
      id: 'preopen_extended'
      doc: 'Preopen Extended'
    6:
      id: 'price_discovery'
      doc: 'Price Discovery'
  outage_status:
    0:
      id: 'end_of_outage'
      doc: 'End of outage'
    1:
      id: 'start_of_outage'
      doc: 'Start of outage'
  message_type:
    0x48:
      id: 'header'
      doc: 'Header of report on market statistics'
    0x52:
      id: 'report_data'
      doc: 'Report on market statistics'
    0x44:
      id: 'data'
      doc: 'Data for depository securities begins'
    0x54:
      id: 'trailer'
      doc: 'Trailer record'
  msg_type:
    0x48:
      id: 'header'
      doc: 'Header of report on market statistics'
    0x52:
      id: 'report'
      doc: 'Report for index data'
    0x54:
      id: 'trailer'
      doc: 'Trailer record'

