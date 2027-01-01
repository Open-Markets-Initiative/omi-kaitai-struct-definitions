# ---------------------------------------------------------------------
# Kaitai struct definition for: Nasdaq NsmEquities TotalViewPlus Glimpse v1.0
#
# Protocol:
#   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
#   Protocol: TotalView Plus
#   Encoding: Glimpse
#   Version: 1.0
#   Date: 10/15/2026
#   Specification: NQGlimpsePlusSpec_vF.pdf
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
  id: nasdaq_nsmequities_totalviewplus_glimpse_v1_0_server
  title: Nasdaq NsmEquities TotalViewPlus Glimpse v1.0
  license: MIT-0
  endian: be

doc: 'National Association of Securities Dealers Automated Quotations (Nasdaq) Nasdaq Stock Market TotalView Plus Glimpse v1.0'
doc-ref: http://www.nasdaqtrader.com/Trader.aspx?id=dpspecs

seq:
  - id: server_soup_bin_tcp_packet
    type: server_soup_bin_tcp_packet_struct
    repeat: eos
    doc: 'Soup Bin Tcp Packet sent by the server'

types:
  server_soup_bin_tcp_packet_struct:
    seq:
      - id: server_packet_header
        type: server_packet_header
        doc: 'Packet header of a packet sent by the server'
      - id: server_payload
        size: server_packet_header.packet_length + 2 - 3
        type:
          switch-on: server_packet_header.server_packet_type
          cases:
            'server_packet_type::debug_packet': debug_packet
            'server_packet_type::login_accepted_packet': login_accepted_packet
            'server_packet_type::login_rejected_packet': login_rejected_packet
            'server_packet_type::sequenced_data_packet': sequenced_data_packet
  server_packet_header:
    seq:
      - id: packet_length
        type: u2
        doc: 'Length of data message not including this field'
      - id: server_packet_type
        type: u1
        enum: server_packet_type
        doc: 'Code identifying this packet type sent by the server'
  debug_packet:
    seq:
      - id: debug_text
        type: str
        size: _parent.server_packet_header.packet_length - 1
        encoding: ASCII
        doc: 'Free form human readable text'
  login_accepted_packet:
    seq:
      - id: accepted_session
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'The session ID of the session that is now logged into. Left padded with spaces'
      - id: accepted_sequence_number
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces'
  login_rejected_packet:
    seq:
      - id: reject_reason_code
        type: u1
        enum: reject_reason_code
        doc: 'Login Reject Codes'
  sequenced_data_packet:
    seq:
      - id: market_session_indicator
        type: u1
        enum: market_session_indicator
        doc: 'Indicates the session/market the data originates from'
      - id: sequenced_message_type
        type: u1
        enum: sequenced_message_type
        doc: 'Value identifying sequenced message type'
      - id: sequenced_message
        size: _parent.server_packet_header.packet_length - 3
        type:
          switch-on: sequenced_message_type
          cases:
            'sequenced_message_type::system_event_message': system_event_message
            'sequenced_message_type::add_order_message': add_order_message
            'sequenced_message_type::add_order_mpid_attribution_message': add_order_mpid_attribution_message
            'sequenced_message_type::stock_directory_message': stock_directory_message
            'sequenced_message_type::stock_trading_action_message': stock_trading_action_message
            'sequenced_message_type::reg_sho_restriction_message': reg_sho_restriction_message
            'sequenced_message_type::retail_interest_message': retail_interest_message
            'sequenced_message_type::end_of_snapshot_message': end_of_snapshot_message
            'sequenced_message_type::operational_halt_message': operational_halt_message
  system_event_message:
    seq:
      - id: stock_locate
        type: u2
        doc: 'Always 0'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp represented in nanoseconds since Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
      - id: event_code
        type: u1
        enum: event_code
        doc: 'See System Event Codes below'
  add_order_message:
    seq:
      - id: stock_locate
        type: u2
        doc: 'Always 0'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp represented in nanoseconds since Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order at the time of receipt'
      - id: buy_sell_indicator
        type: u1
        enum: buy_sell_indicator
        doc: 'The type of order being added'
      - id: shares
        type: u4
        doc: 'The total number of shares associated with the order being added to the book'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Stock symbol, right padded with spaces'
      - id: price
        type: decimal_u4_4
        doc: 'The display price of the new order. Refer to Data Types for field processing notes. Implied decimal with scale 1e-4'
  add_order_mpid_attribution_message:
    seq:
      - id: stock_locate
        type: u2
        doc: 'Always 0'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp represented in nanoseconds since Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
      - id: order_reference_number
        type: u8
        doc: 'The unique reference number assigned to the new order at the time of receipt'
      - id: buy_sell_indicator
        type: u1
        enum: buy_sell_indicator
        doc: 'The type of order being added'
      - id: shares
        type: u4
        doc: 'The total number of shares associated with the order being added to the book'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Stock symbol, right padded with spaces'
      - id: price
        type: decimal_u4_4
        doc: 'The display price of the new order. Refer to Data Types for field processing notes. Implied decimal with scale 1e-4'
      - id: attribution
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Nasdaq Market participant identifier associated with the entered order'
  stock_directory_message:
    seq:
      - id: stock_locate
        type: u2
        doc: 'Always 0'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp represented in nanoseconds since Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Stock symbol, right padded with spaces'
      - id: market_category
        type: u1
        enum: market_category
        doc: 'Indicates Listing market or listing market tier for the issue'
      - id: financial_status_indicator
        type: u1
        enum: financial_status_indicator
        doc: 'For Nasdaq-listed issues, this field indicates when a firm is not in compliance with Nasdaq continued listing requirements'
      - id: round_lot_size
        type: u4
        doc: 'Denotes the number of shares that represent a round lot for the issue'
      - id: round_lots_only
        type: u1
        enum: round_lots_only
        doc: 'Indicates if Nasdaq system limits order entry for issue'
      - id: issue_classification
        type: u1
        enum: issue_classification
        doc: 'Identifies the security class for the issue as assigned by Nasdaq. See Appendix for allowable values'
      - id: issue_sub_type
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Identifies the security sub-type for the issue as assigned by Nasdaq. See Appendix for allowable values'
      - id: authenticity
        type: u1
        enum: authenticity
        doc: 'Denotes if an issue or quoting participant record is set-up in Nasdaq systems in a live/production, test, or demo state'
      - id: short_sale_threshold_indicator
        type: u1
        enum: short_sale_threshold_indicator
        doc: 'Indicates if a security is subject to mandatory close-out of short sales under SEC Rule 203(b)(3)'
      - id: ipo_flag
        type: u1
        enum: ipo_flag
        doc: 'Indicates if the Nasdaq security is set up for IPO release'
      - id: luld_reference_price_tier
        type: u1
        enum: luld_reference_price_tier
        doc: 'Indicates which Limit Up / Limit Down price band calculation parameter is to be used for the instrument'
      - id: etp_flag
        type: u1
        enum: etp_flag
        doc: 'Indicates whether the security is an exchange traded product (ETP)'
      - id: etp_leverage_factor
        type: u4
        doc: 'Tracks the integral relationship of the ETP to the underlying index'
      - id: inverse_indicator
        type: u1
        enum: inverse_indicator
        doc: 'Indicates the directional relationship between the ETP and Underlying index'
  stock_trading_action_message:
    seq:
      - id: stock_locate
        type: u2
        doc: 'Always 0'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp represented in nanoseconds since Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Stock symbol, right padded with spaces'
      - id: trading_state
        type: u1
        enum: trading_state
        doc: 'Indicates the current trading state for the stock'
      - id: reserved
        size: 1
        doc: 'Reserved'
      - id: reason
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading Action reason'
  reg_sho_restriction_message:
    seq:
      - id: locate_code
        type: u2
        doc: 'Locate code identifying the security'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp represented in nanoseconds since Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Stock symbol, right padded with spaces'
      - id: reg_sho_action
        type: u1
        enum: reg_sho_action
        doc: 'Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination'
  retail_interest_message:
    seq:
      - id: stock_locate
        type: u2
        doc: 'Always 0'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp represented in nanoseconds since Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Stock symbol, right padded with spaces'
      - id: interest_flag
        type: u1
        enum: interest_flag
        doc: 'Retail interest indicator'
  end_of_snapshot_message:
    seq:
      - id: sequence_number
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'TotalView-ITCH sequence number when the GLIMPSE snapshot was taken'
  operational_halt_message:
    seq:
      - id: stock_locate
        type: u2
        doc: 'Always 0'
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Timestamp represented in nanoseconds since Epoch 1/1/1970, 00:00:00 UTC. Nanoseconds since Unix epoch'
      - id: stock
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Stock symbol, right padded with spaces'
      - id: market_code
        type: u1
        enum: market_code
        doc: 'Market center identifier'
      - id: operational_halt_action
        type: u1
        enum: operational_halt_action
        doc: 'Operational halt action'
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
  decimal_u4_4:
    seq:
      - id: mantissa
        type: u4
    instances:
      real:
        value: mantissa / 10000.0

enums:
  client_packet_type:
    0x2b:
      id: 'debug_packet'
      doc: 'SoupbinTcp Debug Packet'
    0x4c:
      id: 'login_request_packet'
      doc: 'SoupbinTcp Login Request Packet'
    0x55:
      id: 'unsequenced_data_packet'
      doc: 'Soupbin Tcp Unsequenced Data Packet'
    0x52:
      id: 'client_heartbeat_packet'
      doc: 'SoupbinTcp Client Heartbeat Packet'
    0x4f:
      id: 'logout_request_packet'
      doc: 'SoupbinTcp Logout Request Packet'
  server_packet_type:
    0x2b:
      id: 'debug_packet'
      doc: 'SoupbinTcp Debug Packet'
    0x41:
      id: 'login_accepted_packet'
      doc: 'SoupbinTcp Login Accepted Packet'
    0x4a:
      id: 'login_rejected_packet'
      doc: 'SoupbinTcp Login Rejected Packet'
    0x53:
      id: 'sequenced_data_packet'
      doc: 'Sequenced Data Packet'
    0x48:
      id: 'server_heartbeat_packet'
      doc: 'SoupbinTcp Server Heartbeat Packet'
    0x5a:
      id: 'end_of_session_packet'
      doc: 'SoupbinTcp Login End of Session Packet'
  reject_reason_code:
    0x41:
      id: 'not_authorized'
      doc: 'The Login Request Packet''s username and password combination was invalid'
    0x53:
      id: 'session_not_available'
      doc: 'The Login Request Packet''s requested session was invalid or not available'
  market_session_indicator:
    0:
      id: 'snapshot'
      doc: 'Value of the End of Snapshot message, which covers every market center and session'
    1:
      id: 'nasdaq_9pm4am_session'
      doc: 'Nasdaq 9PM-4AM Session'
    2:
      id: 'nasdaq_4am9pm_session'
      doc: 'Nasdaq 4AM-9PM Session'
    3:
      id: 'nasdaq_texas'
      doc: 'Nasdaq Texas'
    4:
      id: 'psx'
      doc: 'PSX'
    5:
      id: 'reserved'
      doc: 'Reserved for future use'
  sequenced_message_type:
    0x53:
      id: 'system_event_message'
      doc: 'The system event message type is used to signal a market or data feed handler event.'
    0x41:
      id: 'add_order_message'
      doc: 'Add Order - No MPID Attribution Message.'
    0x46:
      id: 'add_order_mpid_attribution_message'
      doc: 'Add Order - No MPID Attribution Message.'
    0x52:
      id: 'stock_directory_message'
      doc: 'Stock Directory Message'
    0x48:
      id: 'stock_trading_action_message'
      doc: 'Stock Trading Action Message.'
    0x59:
      id: 'reg_sho_restriction_message'
      doc: 'Reg SHO Short Sale Price Test Restricted Indicator'
    0x4e:
      id: 'retail_interest_message'
      doc: 'Retail Interest message'
    0x4d:
      id: 'end_of_market_center_snapshot_message'
      doc: 'Reflects the end of the snapshot messaging related to a specific market center or session. This message does not increment the sequence number.'
    0x47:
      id: 'end_of_snapshot_message'
      doc: 'End of Snapshot message'
    0x68:
      id: 'operational_halt_message'
      doc: 'Operational Halt'
  event_code:
    0x4f:
      id: 'start_of_messages'
      doc: 'Start of Messages'
    0x53:
      id: 'start_of_system_hours'
      doc: 'Start of System hours'
    0x51:
      id: 'start_of_market_hours'
      doc: 'Start of Market hours'
    0x4d:
      id: 'end_of_market_hours'
      doc: 'End of Market hours'
    0x45:
      id: 'end_of_system_hours'
      doc: 'End of System hours'
    0x43:
      id: 'end_of_messages'
      doc: 'End of Messages'
  buy_sell_indicator:
    0x42:
      id: 'buy_order'
      doc: 'Buy Order'
    0x53:
      id: 'sell_order'
      doc: 'Sell Order'
  market_category:
    0x51:
      id: 'nasdaq_global_select_market'
      doc: 'Nasdaq Global Select Market'
    0x47:
      id: 'nasdaq_global_market'
      doc: 'Nasdaq Global Market'
    0x53:
      id: 'nasdaq_capital_market'
      doc: 'Nasdaq Capital Market'
    0x4e:
      id: 'new_york_stock_exchange_nyse'
      doc: 'New York Stock Exchange (NYSE)'
    0x41:
      id: 'nyse_american'
      doc: 'NYSE American'
    0x50:
      id: 'nyse_arca'
      doc: 'NYSE Arca'
    0x4d:
      id: 'nyse_texas'
      doc: 'NYSE Texas'
    0x5a:
      id: 'bats_z_exchange'
      doc: 'BATS Z Exchange'
    0x56:
      id: 'investors_exchange_llc'
      doc: 'Investors'' Exchange, LLC'
    0x20:
      id: 'not_available'
      doc: 'Not available'
    0x46:
      id: 'texas_stock_exchange'
      doc: 'Texas Stock Exchange'
  financial_status_indicator:
    0x44:
      id: 'deficient'
      doc: 'Deficient'
    0x45:
      id: 'delinquent'
      doc: 'Delinquent'
    0x51:
      id: 'bankrupt'
      doc: 'Bankrupt'
    0x53:
      id: 'suspended'
      doc: 'Suspended'
    0x47:
      id: 'deficient_and_bankrupt'
      doc: 'Deficient and Bankrupt'
    0x48:
      id: 'deficient_and_delinquent'
      doc: 'Deficient and Delinquent'
    0x4a:
      id: 'delinquent_and_bankrupt'
      doc: 'Delinquent and Bankrupt'
    0x4b:
      id: 'deficient_delinquent_and_bankrupt'
      doc: 'Deficient, Delinquent and Bankrupt'
    0x43:
      id: 'creations_andor_redemptions_suspended_for_exchange_traded_product'
      doc: 'Creations and/or Redemptions Suspended for Exchange Traded Product'
    0x4e:
      id: 'normal'
      doc: 'Normal'
    0x20:
      id: 'not_available'
      doc: 'Not available'
  round_lots_only:
    0x59:
      id: 'only_round_lots_accepted'
      doc: 'Nasdaq system only accepts round lots'
    0x4e:
      id: 'odd_and_mixed_lots_allowed'
      doc: 'Nasdaq system does not have any order size restrictions for this security. Odd and mixed lot orders are allowed.'
  issue_classification:
    0x41:
      id: 'american_depositary_share'
      doc: 'American Depositary Share'
    0x42:
      id: 'bond'
      doc: 'Bond'
    0x43:
      id: 'common_stock'
      doc: 'Common Stock'
    0x46:
      id: 'depositary_receipt'
      doc: 'Depositary Receipt'
    0x49:
      id: 'sec_144_a'
      doc: '144A'
    0x4c:
      id: 'limited_partnership'
      doc: 'Limited Partnership'
    0x4e:
      id: 'notes'
      doc: 'Notes'
    0x4f:
      id: 'ordinary_share'
      doc: 'Ordinary Share'
    0x50:
      id: 'preferred_stock'
      doc: 'Preferred Stock'
    0x51:
      id: 'other_securities'
      doc: 'Other Securities'
    0x52:
      id: 'right'
      doc: 'Right'
    0x53:
      id: 'shares_of_beneficial_interest'
      doc: 'Shares of Beneficial Interest'
    0x54:
      id: 'convertible_debenture'
      doc: 'Convertible Debenture'
    0x55:
      id: 'unit'
      doc: 'Unit'
    0x56:
      id: 'units_benif_int'
      doc: 'Units/Benif Int'
    0x57:
      id: 'warrant'
      doc: 'Warrant'
  authenticity:
    0x50:
      id: 'live_production'
      doc: 'Live/Production'
    0x54:
      id: 'test'
      doc: 'Test'
  short_sale_threshold_indicator:
    0x59:
      id: 'restricted'
      doc: 'Issue is restricted under SEC Rule 203(b)(3)'
    0x4e:
      id: 'not_restricted'
      doc: 'Issue is not restricted'
    0x20:
      id: 'not_available'
      doc: 'Threshold Indicator not available'
  ipo_flag:
    0x59:
      id: 'new_ipo_security'
      doc: 'NASDAQ listed instrument is set up as a new IPO security'
    0x4e:
      id: 'not_a_new_ipo_security'
      doc: 'NASDAQ listed instrument is not set up as a new IPO security'
    0x5a:
      id: 'non_ipo_new_listed_security'
      doc: 'NASDAQ listed instrument is a non-IPO new listed security'
    0x20:
      id: 'not_available'
      doc: 'Not available'
  luld_reference_price_tier:
    0x31:
      id: 'tier_1_nms_stocks_and_select_et_ps'
      doc: 'Tier 1 NMS Stocks and select ETPs'
    0x32:
      id: 'tier_2_nms_stocks'
      doc: 'Tier 2 NMS Stocks'
    0x20:
      id: 'not_available'
      doc: 'Not available'
  etp_flag:
    0x59:
      id: 'instrument_is_an_etp'
      doc: 'Instrument is an ETP'
    0x4e:
      id: 'instrument_is_not_an_etp'
      doc: 'Instrument is not an ETP'
    0x20:
      id: 'not_available'
      doc: 'Not available'
  inverse_indicator:
    0x59:
      id: 'etp_is_an_inverse_etp'
      doc: 'ETP is an Inverse ETP'
    0x4e:
      id: 'etp_is_not_an_inverse_etp'
      doc: 'ETP is not an Inverse ETP'
  trading_state:
    0x48:
      id: 'halted_across_all_us_equity_markets_sr_os'
      doc: 'Halted across all U.S. equity markets / SROs'
    0x50:
      id: 'paused_across_all_us_equity_markets_sr_os'
      doc: 'Paused across all U.S. equity markets / SROs'
    0x51:
      id: 'quotation_only_period_for_cross_sro_halt_or_pause'
      doc: 'Quotation only period for cross-SRO halt or pause'
    0x54:
      id: 'trading_on_nasdaq'
      doc: 'Trading on Nasdaq'
  reg_sho_action:
    0x30:
      id: 'no_price_test_in_place'
      doc: 'No price test in place'
    0x31:
      id: 'reg_sho_short_sale_price_test_restriction_in_effect'
      doc: 'Reg SHO Short Sale Price Test Restriction in effect'
    0x32:
      id: 'reg_sho_short_sale_price_test_restriction_remains_in_effect'
      doc: 'Reg SHO Short Sale Price Test Restriction remains in effect'
  interest_flag:
    0x42:
      id: 'rpi_orders_available_on_the_buy_side'
      doc: 'RPI orders available on the buy side'
    0x53:
      id: 'rpi_orders_available_on_the_sell_side'
      doc: 'RPI orders available on the sell side'
    0x41:
      id: 'rpi_orders_available_on_both_sides_buy_and_sell'
      doc: 'RPI orders available on both sides (buy and sell)'
    0x4e:
      id: 'no_rpi_orders_available'
      doc: 'No RPI orders available'
  market_code:
    0x51:
      id: 'nasdaq'
      doc: 'Nasdaq'
    0x42:
      id: 'nasdaq_texas'
      doc: 'Nasdaq Texas'
    0x58:
      id: 'psx'
      doc: 'PSX'
  operational_halt_action:
    0x48:
      id: 'operationally_halted_on_the_identified_market'
      doc: 'Operationally Halted on the identified Market'
    0x54:
      id: 'operational_halt_has_been_lifted_and_trading_resumed'
      doc: 'Operational Halt has been lifted and Trading resumed'

