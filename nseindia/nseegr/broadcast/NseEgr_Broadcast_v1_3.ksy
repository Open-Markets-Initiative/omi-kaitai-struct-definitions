# ---------------------------------------------------------------------
# Kaitai struct definition for: NseIndia NseEgr Broadcast NnfBcast v1.3
#
# Protocol:
#   Organization: National Stock Exchange of India Ltd
#   Protocol: 
#   Encoding: Non-Neat Front End Broadcast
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
  id: nseindia_nseegr_broadcast_nnfbcast_v1_3
  title: NseIndia NseEgr Broadcast NnfBcast v1.3
  license: MIT-0
  endian: be

doc: 'National Stock Exchange of India Ltd NSE Electronic Gold Receipts NnfBcast v1.3'
doc-ref: https://nsearchives.nseindia.com//web/mediaattachment/2026-09/TP_EGR_Trimmed_NNF_PROTOCOL_1.3_20260918174550.pdf

seq:
  - id: bcast_pack_data
    type: bcast_pack_data_struct
    doc: 'BcastPackData sequential packing envelope'

types:
  bcast_pack_data_struct:
    seq:
      - id: net_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Identifies the segment, 2 for Equity Derivative'
      - id: num_packed_packet
        type: s2
        doc: 'Number of packets sequentially packed in this datagram'
      - id: packed_packet
        type: packed_packet
        repeat: expr
        repeat-expr: num_packed_packet
        doc: 'One sequentially packed broadcast packet'
  packed_packet:
    seq:
      - id: compression_length
        type: s2
        doc: 'Length after compression, zero when the data is uncompressed'
      - id: broadcast_data
        type: broadcast_data
        if: not (compression_length > 0)
        doc: 'Broadcast data, inflated first when it arrives compressed'
      - id: broadcast_data_lzo1z
        size-eos: true
        if: compression_length > 0
        doc: 'Broadcast Data, Lzo1z converted when compression_length > 0: the kaitai runtime cannot undo Lzo1z, so these are its bytes as sent'
  broadcast_data:
    seq:
      - id: bcast_market_type
        type: str
        size: 1
        encoding: ASCII
        doc: 'Market the broadcast belongs to, 2 for Futures and Options'
      - id: bcast_reserved
        size: 7
        doc: 'Ignored, the header begins at the ninth byte'
      - id: bcast_header
        type: bcast_header
        doc: 'BCAST_HEADER'
      - id: message_payload
        type:
          switch-on: bcast_header.transaction_code
          cases:
            'transaction_code::broadcast_journal_vct_message': broadcast_journal_vct_message
            'transaction_code::security_master_change_message': security_master_change_message
            'transaction_code::participant_master_change_message': participant_master_change_message
            'transaction_code::security_status_change_message': security_status_change_message
            'transaction_code::security_status_change_preopen_message': security_status_change_preopen_message
            'transaction_code::turnover_exceeded_message': turnover_exceeded_message
            'transaction_code::broker_reactivated_message': broker_reactivated_message
            'transaction_code::auction_inquiry_message': auction_inquiry_message
            'transaction_code::auction_status_change_message': auction_status_change_message
            'transaction_code::preopen_shutdown_message': preopen_shutdown_message
            'transaction_code::normal_market_preopen_ended_message': normal_market_preopen_ended_message
            'transaction_code::market_open_message': market_open_message
            'transaction_code::market_close_message': market_close_message
            'transaction_code::closing_start_message': closing_start_message
            'transaction_code::closing_end_message': closing_end_message
            'transaction_code::symbol_status_change_action_message': symbol_status_change_action_message
            'transaction_code::market_by_order_and_market_by_price_message': market_by_order_and_market_by_price_message
            'transaction_code::only_market_by_price_message': only_market_by_price_message
            'transaction_code::market_watch_round_robin_message': market_watch_round_robin_message
            'transaction_code::security_open_price_message': security_open_price_message
  bcast_header:
    seq:
      - id: reserved_0
        size: 2
        doc: 'Reserved'
      - id: reserved_2
        size: 2
        doc: 'Reserved'
      - id: log_time
        type: dos_second_timestamp
        doc: 'Time the message was generated by the trading system. Seconds since Dos epoch'
      - id: alpha_char
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'First two characters of Symbol when the message carries one'
      - id: transaction_code
        type: s2
        enum: transaction_code
        doc: 'Type of broadcast message'
      - id: error_code
        type: s2
        doc: 'Zero on broadcast messages'
      - id: bc_seq_no
        type: s4
        doc: 'Broadcast sequence number, used to detect a gap in the stream'
      - id: reserved_18
        size: 1
        doc: 'Reserved'
      - id: reserved_19
        size: 3
        doc: 'Reserved'
      - id: time_stamp_2
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Time the message reached the gateway'
      - id: filler_2
        size: 8
        doc: 'Padding, documented as Byte but eight bytes wide'
      - id: message_length
        type: s2
        doc: 'Length of the entire message including the broadcast header'
  broadcast_journal_vct_message:
    seq:
      - id: branch_number
        type: s2
        doc: 'Branch number of the trader or broker'
      - id: broker_number
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading Member Id of the broker'
      - id: action_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Contains the action code to indicate the action taken'
      - id: reserved_4
        size: 4
        doc: 'Reserved'
      - id: broadcast_destination
        type: broadcast_destination
        doc: 'Destination the broadcast is intended for'
      - id: broadcast_message_length
        type: s2
        doc: 'Length of the broadcast message'
      - id: broadcast_message
        type: str
        size: 240
        encoding: ASCII
        pad-right: 0x20
        doc: 'Contents of the broadcast message'
  broadcast_destination:
    seq:
      - id: trader_ws
        type: b1
        doc: 'Destined for the trader workstation'
      - id: reserved_115
        type: b15
        doc: 'Reserved'
  security_master_change_message:
    seq:
      - id: token
        type: s4
        doc: 'Token number of the security being updated'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: instrument_type
        type: s2
        enum: instrument_type
        doc: 'Instrument type of the security'
      - id: permitted_to_trade
        type: s2
        enum: permitted_to_trade
        doc: 'Whether the security is permitted to trade'
      - id: issued_capital
        type: floating_point_integer
        doc: 'This field will be no longer applicable and will contain a predefined default value as 999999999999'
      - id: settlement_type
        type: s2
        enum: settlement_type
        doc: 'Settlement type'
      - id: freeze_percent
        type: s2
        doc: 'This field will no longer be used to calculate Freeze Percent instead it will have only the default value of 10000'
      - id: credit_rating
        type: str
        size: 23
        encoding: ASCII
        pad-right: 0x20
        doc: 'Daily price range of the security'
      - id: reserved_1
        size: 1
        doc: 'Reserved'
      - id: security_eligibility_per_market
        type: security_eligibility_per_market
        repeat: expr
        repeat-expr: 6
        doc: 'SECURITY ELIGIBILITY PER MARKET'
      - id: surv_ind
        type: s2
        doc: 'Indicator for a security in Surveillance Measure'
      - id: issue_start_date
        type: dos_second_timestamp
        doc: 'Date of issue of the security. Seconds since Dos epoch'
      - id: interest_payment_date
        type: dos_second_timestamp
        doc: 'Interest payment date of the issue. Seconds since Dos epoch'
      - id: issue_maturity_date
        type: dos_second_timestamp
        doc: 'Maturity date. Seconds since Dos epoch'
      - id: board_lot_quantity
        type: s4
        doc: 'Regular lot size'
      - id: tick_size
        type: decimal_s4_2
        doc: 'Tick size or minimum spread size. Implied decimal with scale 1e-2'
      - id: name
        type: str
        size: 25
        encoding: ASCII
        pad-right: 0x20
        doc: 'Security name'
      - id: second_reserved_1
        size: 1
        doc: 'Reserved'
      - id: listing_date
        type: dos_second_timestamp
        doc: 'Date of listing. Seconds since Dos epoch'
      - id: expulsion_date
        type: dos_second_timestamp
        doc: 'Date of expulsion. Seconds since Dos epoch'
      - id: re_admission_date
        type: dos_second_timestamp
        doc: 'Date of readmission. Seconds since Dos epoch'
      - id: record_date
        type: dos_second_timestamp
        doc: 'Date of record changed. Seconds since Dos epoch'
      - id: expiry_date
        type: dos_second_timestamp
        doc: 'Last date of trading before any corporate action. Seconds since Dos epoch'
      - id: no_delivery_start_date
        type: dos_second_timestamp
        doc: 'Date from when physical delivery of share certificates is stopped for book closure. Seconds since Dos epoch'
      - id: no_delivery_end_date
        type: dos_second_timestamp
        doc: 'Date from when physical delivery of share certificates starts after book closure. Seconds since Dos epoch'
      - id: eligiblity_indicators
        type: eligiblity_indicators
        doc: 'Order attributes allowed on this security'
      - id: book_closure_start_date
        type: dos_second_timestamp
        doc: 'Date when the record books in the company for shareholder names starts. Seconds since Dos epoch'
      - id: book_closure_end_date
        type: dos_second_timestamp
        doc: 'Date when the record books in the company for shareholder names ends. Seconds since Dos epoch'
      - id: purpose
        type: purpose
        doc: 'Corporate action the security update carries'
      - id: local_update_date_time
        type: dos_second_timestamp
        doc: 'Local database update date and time. Seconds since Dos epoch'
      - id: delete_flag
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Whether the security is deleted'
      - id: remark
        type: str
        size: 25
        encoding: ASCII
        pad-right: 0x20
        doc: 'Remarks'
      - id: face_value
        type: s4
        doc: 'Face value of the security'
      - id: isin_number
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN number of the security'
      - id: reserved_4
        size: 4
        doc: 'Reserved'
      - id: second_reserved_4
        size: 4
        doc: 'Reserved'
      - id: reserved_2
        size: 2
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
  security_eligibility_per_market:
    seq:
      - id: security_eligibility_flags
        type: security_eligibility_flags
        doc: 'Whether the security is eligible in this market'
      - id: reserved_1
        size: 1
        doc: 'Reserved'
      - id: status
        type: s2
        enum: status
        doc: 'Status of the security in this market'
  security_eligibility_flags:
    meta:
      bit-endian: le
    seq:
      - id: reserved_17
        type: b7
        doc: 'Reserved'
      - id: eligibility
        type: b1
        doc: 'Security is allowed to trade in this market'
  eligiblity_indicators:
    seq:
      - id: participate_in_market_index
        type: b1
        doc: 'Security participates in the market index'
      - id: reserved_115
        type: b15
        doc: 'Reserved'
  purpose:
    seq:
      - id: dividend
        type: b1
        doc: 'Dividend'
      - id: rights
        type: b1
        doc: 'Rights'
      - id: bonus
        type: b1
        doc: 'Bonus'
      - id: interest
        type: b1
        doc: 'Interest'
      - id: agm
        type: b1
        doc: 'Annual General Meeting'
      - id: egm
        type: b1
        doc: 'Extraordinary General Meeting'
      - id: reserved_110
        type: b10
        doc: 'Reserved'
  participant_master_change_message:
    seq:
      - id: participant_id
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Participant Id'
      - id: participant_name
        type: str
        size: 25
        encoding: ASCII
        pad-right: 0x20
        doc: 'Name of the participant that is changed'
      - id: participant_status
        type: u1
        enum: participant_status
        doc: 'Status of the participant which is changed'
      - id: participant_update_date_time
        type: dos_second_timestamp
        doc: 'Time when the participant information was changed. Seconds since Dos epoch'
      - id: delete_flag
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Whether the security is deleted'
      - id: reserved_1
        size: 1
        doc: 'Reserved'
  security_status_change_message:
    seq:
      - id: number_of_records
        type: s2
        doc: 'Number of records of the structure TOKEN AND ELIGIBILITY'
      - id: token_and_eligibility
        type: token_and_eligibility
        repeat: expr
        repeat-expr: 25
        doc: 'TOKEN AND ELIGIBILITY'
  token_and_eligibility:
    seq:
      - id: token
        type: s4
        doc: 'Token number of the security being updated'
      - id: security_status_per_market
        type: security_status_per_market
        repeat: expr
        repeat-expr: 6
        doc: 'SECURITY STATUS PER MARKET'
  security_status_per_market:
    seq:
      - id: status
        type: s2
        enum: status
        doc: 'Status of the security in this market'
  security_status_change_preopen_message:
    seq:
      - id: number_of_records
        type: s2
        doc: 'Number of records of the structure TOKEN AND ELIGIBILITY'
      - id: token_and_eligibility
        type: token_and_eligibility
        repeat: expr
        repeat-expr: 25
        doc: 'TOKEN AND ELIGIBILITY'
  turnover_exceeded_message:
    seq:
      - id: broker_code
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Broker code who is about to exceed or has already exceeded the turnover limit'
      - id: counter_broker_code
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Not in use'
      - id: warning_type
        type: s2
        enum: warning_type
        doc: 'One if the turnover limit is about to be exceeded, two if it is exceeded and the broker is deactivated'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: trade_number
        type: s4
        doc: 'Trade number in which the broker has last traded'
      - id: trade_price
        type: decimal_s4_2
        doc: 'Price of the trade. Implied decimal with scale 1e-2'
      - id: trade_volume
        type: s4
        doc: 'Trade quantity of the trade'
      - id: final_field
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Whether it is the final auction trade'
  broker_reactivated_message:
    seq:
      - id: broker_code
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Broker code who is about to exceed or has already exceeded the turnover limit'
      - id: counter_broker_code
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Not in use'
      - id: warning_type
        type: s2
        enum: warning_type
        doc: 'One if the turnover limit is about to be exceeded, two if it is exceeded and the broker is deactivated'
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: trade_number
        type: s4
        doc: 'Trade number in which the broker has last traded'
      - id: trade_price
        type: decimal_s4_2
        doc: 'Price of the trade. Implied decimal with scale 1e-2'
      - id: trade_volume
        type: s4
        doc: 'Trade quantity of the trade'
      - id: final_field
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Whether it is the final auction trade'
  auction_inquiry_message:
    seq:
      - id: st_auction_inq_info
        type: st_auction_inq_info
        doc: 'ST_AUCTION_INQ_INFO'
  st_auction_inq_info:
    seq:
      - id: token
        type: s4
        doc: 'Token number of the security being updated'
      - id: auction_number
        type: s2
        doc: 'Auction number'
      - id: auction_status
        type: s2
        doc: 'Status of the auction'
      - id: initiator_type
        type: s2
        doc: 'Whether the auction is initiated by trader or control'
      - id: total_buy_qty
        type: s4
        doc: 'Total buy quantity for the auction'
      - id: best_buy_price
        type: decimal_s4_2
        doc: 'Best buy price, the highest price for a buy auction. Implied decimal with scale 1e-2'
      - id: total_sell_qty
        type: s4
        doc: 'Total sell quantity for the auction'
      - id: best_sell_price
        type: decimal_s4_2
        doc: 'Best sell price, the lowest price for a sell auction. Implied decimal with scale 1e-2'
      - id: auction_price
        type: decimal_s4_2
        doc: 'Price at which the auction trade has taken place. Implied decimal with scale 1e-2'
      - id: auction_qty
        type: s4
        doc: 'Quantity of securities that have been auctioned'
      - id: settlement_period
        type: s2
        doc: 'Period by which settlement between the parties should take place'
  auction_status_change_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: auction_number
        type: s2
        doc: 'Auction number'
      - id: auction_status_char
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Status of the auction'
      - id: action_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Contains the action code to indicate the action taken'
      - id: broadcast_destination
        type: broadcast_destination
        doc: 'Destination the broadcast is intended for'
      - id: broadcast_message_length
        type: s2
        doc: 'Length of the broadcast message'
      - id: broadcast_message
        type: str
        size: 240
        encoding: ASCII
        pad-right: 0x20
        doc: 'Contents of the broadcast message'
  preopen_shutdown_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: market_type
        type: s2
        enum: market_type
        doc: 'Type of market'
      - id: broadcast_destination
        type: broadcast_destination
        doc: 'Destination the broadcast is intended for'
      - id: broadcast_message_length
        type: s2
        doc: 'Length of the broadcast message'
      - id: broadcast_message
        type: str
        size: 240
        encoding: ASCII
        pad-right: 0x20
        doc: 'Contents of the broadcast message'
  normal_market_preopen_ended_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: market_type
        type: s2
        enum: market_type
        doc: 'Type of market'
      - id: broadcast_destination
        type: broadcast_destination
        doc: 'Destination the broadcast is intended for'
      - id: broadcast_message_length
        type: s2
        doc: 'Length of the broadcast message'
      - id: broadcast_message
        type: str
        size: 240
        encoding: ASCII
        pad-right: 0x20
        doc: 'Contents of the broadcast message'
  market_open_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: market_type
        type: s2
        enum: market_type
        doc: 'Type of market'
      - id: broadcast_destination
        type: broadcast_destination
        doc: 'Destination the broadcast is intended for'
      - id: broadcast_message_length
        type: s2
        doc: 'Length of the broadcast message'
      - id: broadcast_message
        type: str
        size: 240
        encoding: ASCII
        pad-right: 0x20
        doc: 'Contents of the broadcast message'
  market_close_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: market_type
        type: s2
        enum: market_type
        doc: 'Type of market'
      - id: broadcast_destination
        type: broadcast_destination
        doc: 'Destination the broadcast is intended for'
      - id: broadcast_message_length
        type: s2
        doc: 'Length of the broadcast message'
      - id: broadcast_message
        type: str
        size: 240
        encoding: ASCII
        pad-right: 0x20
        doc: 'Contents of the broadcast message'
  closing_start_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: market_type
        type: s2
        enum: market_type
        doc: 'Type of market'
      - id: broadcast_destination
        type: broadcast_destination
        doc: 'Destination the broadcast is intended for'
      - id: broadcast_message_length
        type: s2
        doc: 'Length of the broadcast message'
      - id: broadcast_message
        type: str
        size: 240
        encoding: ASCII
        pad-right: 0x20
        doc: 'Contents of the broadcast message'
  closing_end_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: market_type
        type: s2
        enum: market_type
        doc: 'Type of market'
      - id: broadcast_destination
        type: broadcast_destination
        doc: 'Destination the broadcast is intended for'
      - id: broadcast_message_length
        type: s2
        doc: 'Length of the broadcast message'
      - id: broadcast_message
        type: str
        size: 240
        encoding: ASCII
        pad-right: 0x20
        doc: 'Contents of the broadcast message'
  symbol_status_change_action_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: market_type
        type: s2
        enum: market_type
        doc: 'Type of market'
      - id: reserved_2
        size: 2
        doc: 'Reserved'
      - id: action_code_short
        type: s2
        enum: action_code_short
        doc: 'Action code indicating the status the security moved to'
  market_by_order_and_market_by_price_message:
    seq:
      - id: interactive_mbo_data
        type: interactive_mbo_data
        doc: 'INTERACTIVE MBO DATA'
      - id: mbp_information
        type: mbp_information
        repeat: expr
        repeat-expr: 10
        doc: 'MBP INFORMATION'
      - id: bb_total_buy_flag
        type: s2
        doc: 'Currently set to zero'
      - id: bb_total_sell_flag
        type: s2
        doc: 'Currently set to zero'
      - id: total_buy_quantity
        type: s8
        doc: 'Total quantity of buy orders in the security'
      - id: total_sell_quantity
        type: s8
        doc: 'Total quantity of sell orders in the security'
      - id: mbo_mbp_indicator
        type: mbo_mbp_indicator
        doc: 'Flags indicating buy, sell and whether the latest trade is less or greater than the previous one'
      - id: closing_price
        type: decimal_s4_2
        doc: 'Closing price of the security. Implied decimal with scale 1e-2'
      - id: open_price
        type: decimal_s4_2
        doc: 'Open price of the security. Implied decimal with scale 1e-2'
      - id: high_price
        type: decimal_s4_2
        doc: 'Highest trade price. Implied decimal with scale 1e-2'
      - id: low_price
        type: decimal_s4_2
        doc: 'Lowest trade price. Implied decimal with scale 1e-2'
      - id: reserved_4
        size: 4
        doc: 'Reserved'
  interactive_mbo_data:
    seq:
      - id: token
        type: s4
        doc: 'Token number of the security being updated'
      - id: book_type
        type: s2
        doc: 'Book type of the security'
      - id: trading_status
        type: s2
        enum: trading_status
        doc: 'Trading status of the security'
      - id: volume_traded_today
        type: s8
        doc: 'Total quantity of the security traded on the current day'
      - id: last_traded_price
        type: decimal_s4_2
        doc: 'Price at which the latest trade in the security has taken place. Implied decimal with scale 1e-2'
      - id: net_change_indicator
        type: u1
        enum: net_change_indicator
        doc: 'Direction of the change of the order price from the last traded price'
      - id: filler
        size: 1
        doc: 'Filler'
      - id: net_price_change_from_closing_price
        type: decimal_s4_2
        doc: 'Net change between the order price and the last traded price. Implied decimal with scale 1e-2'
      - id: last_trade_quantity
        type: s4
        doc: 'Quantity at which the last trade took place in the security'
      - id: last_trade_time
        type: dos_second_timestamp
        doc: 'Time when the last trade took place in the security. Seconds since Dos epoch'
      - id: average_trade_price
        type: decimal_s4_2
        doc: 'Average price of all the trades in the security. Implied decimal with scale 1e-2'
      - id: auction_number
        type: s2
        doc: 'Auction number'
      - id: auction_status
        type: s2
        doc: 'Status of the auction'
      - id: initiator_type
        type: s2
        doc: 'Whether the auction is initiated by trader or control'
      - id: initiator_price
        type: decimal_s4_2
        doc: 'Price of the security of the initiator auction order, otherwise zero. Implied decimal with scale 1e-2'
      - id: initiator_quantity
        type: s4
        doc: 'Quantity of the security of the initiator auction order, otherwise zero'
      - id: auction_price
        type: decimal_s4_2
        doc: 'Price at which the auction trade has taken place. Implied decimal with scale 1e-2'
      - id: auction_quantity
        type: s4
        doc: 'Quantity at which the auction in the security takes place, otherwise zero'
      - id: mbo_information
        type: mbo_information
        repeat: expr
        repeat-expr: 10
        doc: 'MBO INFORMATION'
  mbo_information:
    seq:
      - id: trader_id
        type: s4
        doc: 'Trader Id'
      - id: qty
        type: s4
        doc: 'Quantity at the order'
      - id: price
        type: decimal_s4_2
        doc: 'Price of the order. Implied decimal with scale 1e-2'
      - id: st_mbo_mbp_terms
        type: st_mbo_mbp_terms
        doc: 'Order terms carried with a market by order record'
      - id: min_fill_qty
        type: s4
        doc: 'Minimum fill quantity'
  st_mbo_mbp_terms:
    seq:
      - id: mf
        type: b1
        doc: 'Minimum Fill order'
      - id: aon
        type: b1
        doc: 'All Or None order'
      - id: reserved_114
        type: b14
        doc: 'Reserved'
  mbp_information:
    seq:
      - id: quantity
        type: s8
        doc: 'Quantity at the price point'
      - id: price
        type: decimal_s4_2
        doc: 'Price of the order. Implied decimal with scale 1e-2'
      - id: number_of_orders
        type: s2
        doc: 'Number of orders at the price point'
      - id: bb_buy_sell_flag
        type: s2
        doc: 'Buy sell flag of the price point. Tables 37.7 and 38.4 list it without a description or values'
  mbo_mbp_indicator:
    seq:
      - id: last_trade_more
        type: b1
        doc: 'Latest trade is greater than the immediately previous last traded price'
      - id: last_trade_less
        type: b1
        doc: 'Latest trade is less than the immediately previous last traded price'
      - id: buy
        type: b1
        doc: 'Buy side'
      - id: sell
        type: b1
        doc: 'Sell side'
      - id: reserved_112
        type: b12
        doc: 'Reserved'
  only_market_by_price_message:
    seq:
      - id: no_of_records
        type: s2
        doc: 'Number of securities sent'
      - id: interactive_only_mbp_data
        type: interactive_only_mbp_data
        repeat: expr
        repeat-expr: 2
        doc: 'INTERACTIVE ONLY MBP DATA'
  interactive_only_mbp_data:
    seq:
      - id: token
        type: s4
        doc: 'Token number of the security being updated'
      - id: book_type
        type: s2
        doc: 'Book type of the security'
      - id: trading_status
        type: s2
        enum: trading_status
        doc: 'Trading status of the security'
      - id: volume_traded_today
        type: s8
        doc: 'Total quantity of the security traded on the current day'
      - id: last_traded_price
        type: decimal_s4_2
        doc: 'Price at which the latest trade in the security has taken place. Implied decimal with scale 1e-2'
      - id: net_change_indicator
        type: u1
        enum: net_change_indicator
        doc: 'Direction of the change of the order price from the last traded price'
      - id: filler
        size: 1
        doc: 'Filler'
      - id: net_price_change_from_closing_price
        type: decimal_s4_2
        doc: 'Net change between the order price and the last traded price. Implied decimal with scale 1e-2'
      - id: last_trade_quantity
        type: s4
        doc: 'Quantity at which the last trade took place in the security'
      - id: last_trade_time
        type: dos_second_timestamp
        doc: 'Time when the last trade took place in the security. Seconds since Dos epoch'
      - id: average_trade_price
        type: decimal_s4_2
        doc: 'Average price of all the trades in the security. Implied decimal with scale 1e-2'
      - id: auction_number
        type: s2
        doc: 'Auction number'
      - id: auction_status
        type: s2
        doc: 'Status of the auction'
      - id: initiator_type
        type: s2
        doc: 'Whether the auction is initiated by trader or control'
      - id: initiator_price
        type: decimal_s4_2
        doc: 'Price of the security of the initiator auction order, otherwise zero. Implied decimal with scale 1e-2'
      - id: initiator_quantity
        type: s4
        doc: 'Quantity of the security of the initiator auction order, otherwise zero'
      - id: auction_price
        type: decimal_s4_2
        doc: 'Price at which the auction trade has taken place. Implied decimal with scale 1e-2'
      - id: auction_quantity
        type: s4
        doc: 'Quantity at which the auction in the security takes place, otherwise zero'
      - id: mbp_information
        type: mbp_information
        repeat: expr
        repeat-expr: 10
        doc: 'MBP INFORMATION'
      - id: bb_total_buy_flag
        type: s2
        doc: 'Currently set to zero'
      - id: bb_total_sell_flag
        type: s2
        doc: 'Currently set to zero'
      - id: total_buy_quantity
        type: s8
        doc: 'Total quantity of buy orders in the security'
      - id: total_sell_quantity
        type: s8
        doc: 'Total quantity of sell orders in the security'
      - id: mbp_indicator
        type: mbp_indicator
        doc: 'Flags indicating buy, sell and whether the latest trade is less or greater than the previous one'
      - id: closing_price
        type: decimal_s4_2
        doc: 'Closing price of the security. Implied decimal with scale 1e-2'
      - id: open_price
        type: decimal_s4_2
        doc: 'Open price of the security. Implied decimal with scale 1e-2'
      - id: high_price
        type: decimal_s4_2
        doc: 'Highest trade price. Implied decimal with scale 1e-2'
      - id: low_price
        type: decimal_s4_2
        doc: 'Lowest trade price. Implied decimal with scale 1e-2'
      - id: indicative_close_price
        type: decimal_s4_2
        doc: 'Indicative close price. Implied decimal with scale 1e-2'
  mbp_indicator:
    seq:
      - id: last_trade_more
        type: b1
        doc: 'Latest trade is greater than the immediately previous last traded price'
      - id: last_trade_less
        type: b1
        doc: 'Latest trade is less than the immediately previous last traded price'
      - id: buy
        type: b1
        doc: 'Buy side'
      - id: sell
        type: b1
        doc: 'Sell side'
      - id: reserved_112
        type: b12
        doc: 'Reserved'
  market_watch_round_robin_message:
    seq:
      - id: number_of_records
        type: s2
        doc: 'Number of records of the structure TOKEN AND ELIGIBILITY'
      - id: marketwatchbroadcast
        type: marketwatchbroadcast
        repeat: expr
        repeat-expr: 4
        doc: 'MARKETWATCHBROADCAST'
  marketwatchbroadcast:
    seq:
      - id: token
        type: s4
        doc: 'Token number of the security being updated'
      - id: market_wise_information
        type: market_wise_information
        repeat: expr
        repeat-expr: 3
        doc: 'MARKET WISE INFORMATION'
  market_wise_information:
    seq:
      - id: mbo_mbp_indicator
        type: mbo_mbp_indicator
        doc: 'Flags indicating buy, sell and whether the latest trade is less or greater than the previous one'
      - id: buy_volume
        type: s8
        doc: 'Quantity of the best buy order'
      - id: buy_price
        type: decimal_s4_2
        doc: 'Price of the best buy order. Implied decimal with scale 1e-2'
      - id: sell_volume
        type: s8
        doc: 'Quantity of the best sell order'
      - id: sell_price
        type: decimal_s4_2
        doc: 'Price of the best sell order. Implied decimal with scale 1e-2'
      - id: last_trade_price
        type: decimal_s4_2
        doc: 'Latest trade price of the security. Implied decimal with scale 1e-2'
      - id: last_trade_time
        type: dos_second_timestamp
        doc: 'Time when the last trade took place in the security. Seconds since Dos epoch'
  security_open_price_message:
    seq:
      - id: sec_info
        type: sec_info
        doc: 'SEC_INFO'
      - id: token_short
        type: s2
        doc: 'Unique number given to a particular symbol series combination'
      - id: opening_price
        type: decimal_s4_2
        doc: 'Open price of the security. Implied decimal with scale 1e-2'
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
  floating_point_integer:
    seq:
      - id: value
        type: f8
    instances:
      integer:
        value: value.as<s8>
  decimal_s4_2:
    seq:
      - id: mantissa
        type: s4
    instances:
      real:
        value: mantissa / 100.0

enums:
  transaction_code:
    6501:
      id: 'broadcast_journal_vct_message'
      doc: 'Carries a general message broadcast to the trading terminals'
    18720:
      id: 'security_master_change_message'
      doc: 'Sent whenever a parameter of any security is changed'
    7306:
      id: 'participant_master_change_message'
      doc: 'Sent whenever there is any participant change'
    18130:
      id: 'security_status_change_message'
      doc: 'Sent whenever the status of any security changes'
    18707:
      id: 'security_status_change_preopen_message'
      doc: 'Sent whenever the status of any security changes during the preopen session'
    9010:
      id: 'turnover_exceeded_message'
      doc: 'Sent when a broker turnover is about to exceed or has already exceeded the limit, deactivating the broker'
    9011:
      id: 'broker_reactivated_message'
      doc: 'Sent when a broker is reactivated after being deactivated'
    18700:
      id: 'auction_inquiry_message'
      doc: 'Sent whenever there is any auction related activity, including a change in the auction market by order'
    6581:
      id: 'auction_status_change_message'
      doc: 'Sent when the status of an auction changes'
    6531:
      id: 'preopen_shutdown_message'
      doc: 'Sent when the market is preopened.'
    6571:
      id: 'normal_market_preopen_ended_message'
      doc: 'Sent when the preopen period ends.'
    6511:
      id: 'market_open_message'
      doc: 'Sent when the market is opened.'
    6521:
      id: 'market_close_message'
      doc: 'Sent when the market is closed.'
    6583:
      id: 'closing_start_message'
      doc: 'Sent when the closing session is opened.'
    6584:
      id: 'closing_end_message'
      doc: 'Sent when the closing session is closed.'
    7764:
      id: 'symbol_status_change_action_message'
      doc: 'Carries a security level trading or market status change'
    7200:
      id: 'market_by_order_and_market_by_price_message'
      doc: 'Carries the best buy orders and the best sell orders of a security'
    7208:
      id: 'only_market_by_price_message'
      doc: 'Carries the best buy and sell prices of a security without the order level detail'
    7201:
      id: 'market_watch_round_robin_message'
      doc: 'Carries the best buy and sell order, their quantities and the last trade price'
    6013:
      id: 'security_open_price_message'
      doc: 'Carries the open price of a security when the market opens. The document states this transaction code is not sent by the exchange'
    6541:
      id: 'circuit_check_message'
      doc: 'Pulse sent when there has been no data on the broadcast circuit for a stipulated period, carrying no body beyond the header'
  instrument_type:
    0:
      id: 'egr'
      doc: 'Egr'
    1:
      id: 'preference_shares'
      doc: 'Preference Shares'
    2:
      id: 'debentures'
      doc: 'Debentures'
    3:
      id: 'warrants'
      doc: 'Warrants'
    4:
      id: 'miscellaneous'
      doc: 'Miscellaneous'
  permitted_to_trade:
    0:
      id: 'listed_but_not_permitted_to_trade'
      doc: 'Listed But Not Permitted To Trade'
    1:
      id: 'permitted_to_trade'
      doc: 'Permitted To Trade'
    2:
      id: 'bse_listed'
      doc: 'Bse Listed'
  settlement_type:
    0:
      id: 't_plus_zero_settlement'
      doc: 'T Plus Zero Settlement'
    1:
      id: 't_plus_one_settlement'
      doc: 'T Plus One Settlement'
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
  participant_status:
    0x53:
      id: 'suspended'
      doc: 'Suspended'
    0x41:
      id: 'active'
      doc: 'Active'
  warning_type:
    1:
      id: 'turnover_limit_about_to_be_exceeded'
      doc: 'Turnover Limit About To Be Exceeded'
    2:
      id: 'turnover_limit_exceeded_and_the_broker_deactivated'
      doc: 'Turnover Limit Exceeded And The Broker Deactivated'
  market_type:
    1:
      id: 'normal'
      doc: 'Normal'
    4:
      id: 'auction'
      doc: 'Auction'
  action_code_short:
    6531:
      id: 'security_preopened'
      doc: 'Security Preopened'
    6571:
      id: 'security_preopen_period_ended'
      doc: 'Security Preopen Period Ended'
    6511:
      id: 'security_opened'
      doc: 'Security Opened'
    6521:
      id: 'security_closed'
      doc: 'Security Closed'
  trading_status:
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
  net_change_indicator:
    0x2b:
      id: 'increase'
      doc: 'Increase'
    0x2d:
      id: 'decrease'
      doc: 'Decrease'

