# ---------------------------------------------------------------------
# Kaitai struct definition for: Nyse NationalEquities DepthFeedRetransmission Pillar v1.1
#
# Protocol:
#   Organization: New York Stock Exchange
#   Protocol: Depth Feed Retransmission
#   Encoding: Pillar
#   Version: 1.1
#   Date: 7/25/2024
#   Specification: NYSE_Pillar_Depth_Client_Specification.pdf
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
  id: nyse_nationalequities_depthfeedretransmission_pillar_v1_1
  title: Nyse NationalEquities DepthFeedRetransmission Pillar v1.1
  license: MIT-0
  endian: le

doc: 'New York Stock Exchange Nyse National Equities Depth Feed Retransmission Pillar v1.1'
doc-ref:
  - https://www.nyse.com/publicdocs/nyse/data/NYSE_Pillar_Depth_Client_Specification.pdf
  - https://www.nyse.com/market-data/technical-documents

seq:
  - id: packet_header
    type: packet_header_struct
    doc: 'Pillar common client udp packet header'
  - id: messages
    repeat: expr
    repeat-expr: packet_header.number_msgs
    type:
      switch-on: packet_header.delivery_flag
      cases:
        _: message

types:
  packet_header_struct:
    seq:
      - id: pkt_size
        type: u2
        doc: 'The size of the packet in bytes, including this 16 byte packet header'
      - id: delivery_flag
        type: u1
        enum: delivery_flag
        doc: 'A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message'
      - id: number_msgs
        type: u1
        doc: 'The number of messages in this packet'
      - id: seq_num
        type: u4
        doc: 'The message sequence number of the first message in this packet'
      - id: send_time
        type: send_time
        doc: 'The time when this packet was published to the multicast channel. Nanoseconds since Unix epoch'
  send_time:
    seq:
      - id: seconds
        type: second_timestamp
        doc: 'Seconds since Jan 1, 1970 00:00:00 UTC. Seconds since Unix epoch'
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'The nanosecond offset from the Send Time. Nanoseconds since Second epoch'
  message:
    seq:
      - id: message_header
        type: message_header
        doc: 'Pillar message header'
      - id: payload
        size: message_header.message_size - 4
        type:
          switch-on: message_header.message_type
          cases:
            'message_type::sequence_number_reset_message': sequence_number_reset_message
            'message_type::symbol_index_mapping_message': symbol_index_mapping_message
            'message_type::symbol_clear_message': symbol_clear_message
            'message_type::security_status_message': security_status_message
            'message_type::message_unavailable_message': message_unavailable_message
            'message_type::delta_message': delta_message
            'message_type::imbalance_message': imbalance_message
  message_header:
    seq:
      - id: message_size
        type: u2
        doc: 'The size of this message in bytes'
      - id: message_type
        type: u2
        enum: message_type
        doc: 'The type of this message'
  sequence_number_reset_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'The time when this msg was generated in the order book, in secs since 1/1/1970 00:00:00 UTC. Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'The nanosecond offset from the Source Time. Nanoseconds since Second epoch'
      - id: product_id
        type: u1
        doc: 'The unique ID for this NYSE feed listed in the feed''s client specification'
      - id: channel_id
        type: u1
        doc: 'The ID of the multicast channel over which the packet was sent'
  symbol_index_mapping_message:
    seq:
      - id: symbol_index
        type: u4
        doc: 'The ID of the symbol in the Symbol Index msg'
      - id: symbol
        type: str
        size: 11
        encoding: ASCII
        doc: 'Null-terminated ASCII symbol in NYSE Symbology'
      - id: reserved_1
        size: 1
        doc: 'This field is reserved for future use'
      - id: market_id
        type: u2
        enum: market_id
        doc: 'The ID of the Originating Market'
      - id: system_id
        type: u1
        doc: 'ID of the Originating matching engine server'
      - id: exchange_code
        type: u1
        enum: exchange_code
        doc: 'For listed equity markets, the market where this symbol is listed'
      - id: price_scale_code
        type: u1
        doc: 'Specifies placement of the decimal point in price fields for this security'
      - id: security_type
        type: u1
        enum: security_type
        doc: 'Type of Security used by Pillar-powered markets'
      - id: lot_size
        type: u2
        doc: 'Round lot size in shares'
      - id: prev_close_price
        type: s4
        doc: 'The previous day''s closing price for this security'
      - id: prev_close_volume
        type: u4
        doc: 'The previous day''s closing volume for the security'
      - id: price_resolution
        type: u1
        enum: price_resolution
        doc: 'Minimum price increment: 0 - All Penny, 1 - Penny/Nickel, 5 - Nickel/Dime'
      - id: round_lot
        type: u1
        enum: round_lot
        doc: 'Round Lots Accepted: Y - Yes, N - No'
      - id: mpv
        type: u2
        doc: 'The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but for some Tick Pilot stocks, can be 500, or $0.05'
      - id: unit_of_trade
        type: u2
        doc: 'This field specifies the security Unit of Trade in shares. Valid values are 1, 10, 50 and 100'
      - id: reserved_2
        size: 2
        doc: 'Reserved for future use. Disregard any content'
  symbol_clear_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'The time when this msg was generated in the order book, in secs since 1/1/1970 00:00:00 UTC. Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'The nanosecond offset from the Source Time. Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'The ID of the symbol in the Symbol Index msg'
      - id: next_source_seq_num
        type: u4
        doc: 'The sequence number in the next message for this symbol'
      - id: market_id
        type: u2
        enum: market_id
        doc: 'The ID of the Originating Market'
  security_status_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'The time when this msg was generated in the order book, in secs since 1/1/1970 00:00:00 UTC. Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'The nanosecond offset from the Source Time. Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'The ID of the symbol in the Symbol Index msg'
      - id: symbol_seq_num
        type: u4
        doc: 'The sequence number of this message in the set of all messages for this symbol'
      - id: security_status
        type: u1
        enum: security_status
        doc: 'The new status that this security is transitioning to'
      - id: halt_condition
        type: u1
        enum: halt_condition
        doc: 'The halt or other condition associated with the security status change'
      - id: market_id
        type: u2
        enum: market_id
        doc: 'The ID of the Originating Market'
      - id: reserved_2
        size: 2
        doc: 'Reserved for future use. Disregard any content'
      - id: price_1
        type: s4
        doc: 'Default value is 0. If securityStatus = A and this security is listed on this exchange, then this field is the SSR Triggering Trade Price. If securityStatus = G or I, then this field is the Indication Low Price'
      - id: price_2
        type: s4
        doc: 'Default value is 0. If securityStatus = G or I, then this field is the Indication High Price'
      - id: ssr_triggering_exchange_id
        type: u1
        enum: ssr_triggering_exchange_id
        doc: 'This field is only populated when securityStatus = A and this security is listed on this exchange. Otherwise it is defaulted to 0x20'
      - id: ssr_triggering_volume
        type: u4
        doc: 'Default value is 0. This field is only populated when securityStatus = A and this security is listed on this exchange'
      - id: time
        type: hhmmssmmm_time_nullable
        doc: 'Default value is 0. Format: HHMMSSmmm (mmm = milliseconds). If securityStatus = A and this security is listed on this exchange, then this field is the SSR Trigger Time. Nullable, Not Applicable = 0'
      - id: ssr_state
        type: u1
        enum: ssr_state
        doc: 'The current SSR state, which this msg updates if the Security Status field contains an SSR Code'
      - id: market_state
        type: u1
        enum: market_state
        doc: 'The current Market State, which this msg updates if the Security Status field contains a Market State Code'
      - id: session_state
        type: str_1_nullable
        doc: 'Unused. Defaulted to 0x00'
  message_unavailable_message:
    seq:
      - id: begin_seq_num
        type: u4
        doc: 'The beginning sequence number of the unavailable range of messages'
      - id: end_seq_num
        type: u4
        doc: 'The ending sequence number of the unavailable range of messages'
      - id: product_id
        type: u1
        doc: 'The unique ID for this NYSE feed listed in the feed''s client specification'
      - id: channel_id
        type: u1
        doc: 'The ID of the multicast channel over which the packet was sent'
  delta_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'The time when this msg was generated in the order book, in secs since 1/1/1970 00:00:00 UTC. Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'The nanosecond offset from the Source Time. Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'The ID of the symbol in the Symbol Index msg'
      - id: symbol_seq_num
        type: u4
        doc: 'The sequence number of this message in the set of all messages for this symbol'
      - id: num_price_point
        type: u1
        doc: 'Indicates the number of times the following group fields will be repeated in the message: Price, Side, Participants'
      - id: price_point
        type: price_point
        repeat: expr
        repeat-expr: num_price_point
        if: num_price_point > 0
        doc: 'Price point group repeating UpdateCount times'
  price_point:
    seq:
      - id: price
        type: s4
        doc: 'The order price. Use with the Price Scale from the symbol-mapping index'
      - id: side
        type: u1
        enum: side
        doc: 'The side of the book (Buy/Sell)'
      - id: num_participant
        type: u1
        doc: 'Indicates the number of times the following fields will be repeated for a given price/side grouping: Market ID, Number of Orders, Volume'
      - id: participant
        type: participant
        repeat: expr
        repeat-expr: num_participant
        if: num_participant > 0
        doc: 'Exchange-specific information at a price point, repeating Participants times'
  participant:
    seq:
      - id: market_id
        type: u2
        enum: market_id
        doc: 'The ID of the Originating Market'
      - id: number_of_orders
        type: u2
        doc: 'Number of orders at a price point for the specified exchange'
      - id: volume
        type: u4
        doc: 'Total interest quantity in shares at a price point for the specified exchange'
  imbalance_message:
    seq:
      - id: source_time
        type: second_timestamp
        doc: 'The time when this msg was generated in the order book, in secs since 1/1/1970 00:00:00 UTC. Seconds since Unix epoch'
      - id: source_time_ns
        type: nanosecond_offset
        doc: 'The nanosecond offset from the Source Time. Nanoseconds since Second epoch'
      - id: symbol_index
        type: u4
        doc: 'The ID of the symbol in the Symbol Index msg'
      - id: symbol_seq_num
        type: u4
        doc: 'The sequence number of this message in the set of all messages for this symbol'
      - id: reference_price
        type: s4
        doc: 'The Reference Price is the notional likely price of the auction trade'
      - id: paired_qty
        type: u4
        doc: 'For non-NYSE markets, the number of shares paired off at the Indicative Match Price; for NYSE, at the Reference Price'
      - id: total_imbalance_qty
        type: u4
        doc: 'For non-NYSE markets, the total imbalance quantity at the Indicative Match Price; for NYSE, at the Reference Price'
      - id: market_imbalance_qty
        type: u4
        doc: 'The total market order imbalance quantity at the Indicative Match Price'
      - id: auction_time
        type: u2
        doc: 'Projected Auction Time (hhmm)'
      - id: auction_type
        type: u1
        enum: auction_type
        doc: 'Auction type indicator'
      - id: imbalance_side
        type: u1
        enum: imbalance_side
        doc: 'The side of the TotalImbalanceQty'
      - id: continuous_book_clearing_price
        type: s4
        doc: 'For non-NYSE markets, the price at which all interest on the book can trade, including auction and imbalance offset interest, and disregarding auction collars'
      - id: auction_interest_clearing_price
        type: s4
        doc: 'For non-NYSE markets, the price at which all eligible auction-only interest would trade, subject to auction collars'
      - id: ssr_filing_price
        type: s4
        doc: 'For NYSE non-Regulatory imbalances, if a Sell Short Restriction is in effect, the price at which Sell Short interest will be filed'
      - id: indicative_match_price
        type: s4
        doc: 'For non-NYSE markets, the price at which the highest number of shares would trade, subject to auction collars'
      - id: upper_collar
        type: s4
        doc: 'If the IndicativeMatchPrice is not strictly between the UpperCollar and the LowerCollar, special auction rules apply'
      - id: lower_collar
        type: s4
        doc: 'If the IndicativeMatchPrice is not strictly between the UpperCollar and the LowerCollar, special auction rules apply'
      - id: auction_status
        type: u1
        enum: auction_status
        doc: 'Indicates whether the auction will run'
      - id: freeze_status
        type: u1
        enum: freeze_status
        doc: 'Freeze status is the Imbalance Freeze status'
      - id: num_extensions
        type: u1
        doc: 'Number of times the halt period has been extended'
      - id: unpaired_qty
        type: u4
        doc: 'For NYSE only, during the Closing Auction, the number of unpaired shares priced at or better than the Reference Price'
      - id: unpaired_side
        type: u1
        enum: unpaired_side
        doc: 'For NYSE only, the side of the Unpaired Qty'
      - id: significant_imbalance
        type: u1
        enum: significant_imbalance
        doc: 'Indicates whether the current Imbalance is significant'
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
  second_timestamp:
    seq:
      - id: time
        type: s4
    instances:
      hour:
        value: time / 3600 % 24
      minute:
        value: time / 60 % 60
      second:
        value: time % 60
  nanosecond_offset:
    seq:
      - id: time
        type: s4
    instances:
      millisecond:
        value: time / 1000000 % 1000
      microsecond:
        value: time / 1000 % 1000
      nanosecond:
        value: time % 1000
  hhmmssmmm_time:
    seq:
      - id: time
        type: s4
    instances:
      hour:
        value: time / 10000000 % 100
      minute:
        value: time / 100000 % 100
      second:
        value: time / 1000 % 100
      millisecond:
        value: time % 1000
  hhmmssmmm_time_nullable:
    seq:
      - id: value
        type: hhmmssmmm_time
    instances:
      is_null:
        value: value.time == 0
  str_1_nullable:
    seq:
      - id: value
        size: 1
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0

enums:
  delivery_flag:
    1:
      id: 'heartbeat'
      doc: 'Pillar Heartbeat Message'
    10:
      id: 'pillar_failover'
      doc: 'Pillar Failover'
    11:
      id: 'original_message'
      doc: 'Original Message'
    12:
      id: 'sequence_number_reset_message'
      doc: 'Sequence Number Reset Message'
    13:
      id: 'one_retransmission_packet'
      doc: 'Only one packet in retransmission sequence'
    15:
      id: 'retransmission_sequence_message'
      doc: 'Part of a retransmission sequence'
    17:
      id: 'one_refresh_packet'
      doc: 'One packet in Refresh sequence'
    18:
      id: 'refresh_sequence_start'
      doc: 'Start of Refresh sequence'
    19:
      id: 'refresh_sequence_message'
      doc: 'Part of a Refresh sequence'
    20:
      id: 'refresh_sequence_end'
      doc: 'End of Refresh Sequence'
    21:
      id: 'message_unavailable'
      doc: 'Message Unavailable'
  message_type:
    1:
      id: 'sequence_number_reset_message'
      doc: 'This message is sent to reset the Message Sequence Number at start of day, or in response to failures.'
    3:
      id: 'symbol_index_mapping_message'
      doc: 'This message is published over the real-time data channels at system startup or in the context of a refresh sequence after a Matching Engine or Pillar Publisher failover. It provides referential data for a single specified symbol.'
    32:
      id: 'symbol_clear_message'
      doc: 'In case of a failure and recovery of a Matching Engine or an Pillar Publisher, the publisher may send a full state refresh for every symbol affected. This unrequested refresh is preceded by a Symbol Clear message. The client should react to receipt of a Symbol Clear message by clearing all state information for the specified symbol in anticipation of receiving a full state refresh.'
    34:
      id: 'security_status_message'
      doc: 'This message informs clients of changes in the status of a specific security, such as Trading Halts, Short Sale Restriction state changes, etc.'
    31:
      id: 'message_unavailable_message'
      doc: 'This message will be sent over the Retransmission multicast channels to inform clients of unavailability of a range of messages (or part of a range) for which they may have requested a retransmission.'
    115:
      id: 'delta_message'
      doc: 'The Delta Message is published each time there is a change to the aggregate limit-order book quantity across the ten best price points on the buy and/or sell side for NYSE Group.'
    105:
      id: 'imbalance_message'
      doc: 'Imbalance messages are published once a second during auctions to update price and volume information.'
  market_id:
    1:
      id: 'nyse_equities'
      doc: 'NYSE Equities'
    3:
      id: 'nyse_arca_equities'
      doc: 'NYSE Arca Equities'
    4:
      id: 'nyse_arca_options'
      doc: 'NYSE Arca Options'
    5:
      id: 'nyse_bonds'
      doc: 'NYSE Bonds'
    8:
      id: 'nyse_american_options'
      doc: 'NYSE American Options'
    9:
      id: 'nyse_american_equities'
      doc: 'NYSE American Equities'
    10:
      id: 'nyse_national_equities'
      doc: 'NYSE National Equities'
    11:
      id: 'nyse_texas_equities'
      doc: 'NYSE Texas Equities'
  exchange_code:
    0x41:
      id: 'nyse_american'
      doc: 'Nyse American'
    0x4c:
      id: 'ltse'
      doc: 'Ltse'
    0x4d:
      id: 'nyse_texas'
      doc: 'Nyse Texas'
    0x4e:
      id: 'nyse'
      doc: 'Nyse'
    0x50:
      id: 'nyse_arca'
      doc: 'Nyse Arca'
    0x51:
      id: 'nasdaq'
      doc: 'Nasdaq'
    0x56:
      id: 'iex'
      doc: 'Iex'
    0x5a:
      id: 'cboe'
      doc: 'Cboe'
  security_type:
    0x41:
      id: 'adr'
      doc: 'Adr'
    0x43:
      id: 'common_stock'
      doc: 'Common Stock'
    0x44:
      id: 'debentures'
      doc: 'Debentures'
    0x45:
      id: 'etf'
      doc: 'Etf'
    0x46:
      id: 'foreign'
      doc: 'Foreign'
    0x48:
      id: 'us_depositary_shares'
      doc: 'Us Depositary Shares'
    0x49:
      id: 'units'
      doc: 'Units'
    0x4c:
      id: 'index_linked_notes'
      doc: 'Index Linked Notes'
    0x4d:
      id: 'miscliquid_trust'
      doc: 'Miscliquid Trust'
    0x4f:
      id: 'ordinary_shares'
      doc: 'Ordinary Shares'
    0x50:
      id: 'preferred_stock'
      doc: 'Preferred Stock'
    0x52:
      id: 'rights'
      doc: 'Rights'
    0x53:
      id: 'shares_of_beneficiary_interest'
      doc: 'Shares Of Beneficiary Interest'
    0x54:
      id: 'test'
      doc: 'Test'
    0x55:
      id: 'closed_end_fund'
      doc: 'Closed End Fund'
    0x57:
      id: 'warrant'
      doc: 'Warrant'
  price_resolution:
    0:
      id: 'all_penny'
      doc: 'All Penny'
    1:
      id: 'penny_nickel'
      doc: 'Penny Nickel'
    5:
      id: 'nickel_dime'
      doc: 'Nickel Dime'
  round_lot:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  security_status:
    0x34:
      id: 'trading_halt'
      doc: 'Trading Halt'
    0x35:
      id: 'resume'
      doc: 'Resume'
    0x36:
      id: 'suspend'
      doc: 'Suspend'
    0x41:
      id: 'short_sale_restriction_activated_day_1'
      doc: 'Short Sale Restriction Activated Day 1'
    0x43:
      id: 'short_sale_restriction_continued_day_2'
      doc: 'Short Sale Restriction Continued Day 2'
    0x44:
      id: 'short_sale_restriction_deactivated'
      doc: 'Short Sale Restriction Deactivated'
    0x50:
      id: 'pre_opening'
      doc: 'Pre Opening'
    0x42:
      id: 'begin_accepting_orders'
      doc: 'Begin Accepting Orders'
    0x45:
      id: 'early_session'
      doc: 'Early Session'
    0x4f:
      id: 'core_session'
      doc: 'Core Session'
    0x4c:
      id: 'late_session_non_nyse_only'
      doc: 'Late Session Non Nyse Only'
    0x58:
      id: 'closed'
      doc: 'Closed'
    0x49:
      id: 'halt_resume_price_indication'
      doc: 'Halt Resume Price Indication'
    0x47:
      id: 'pre_opening_price_indication'
      doc: 'Pre Opening Price Indication'
  halt_condition:
    0x7e:
      id: 'security_not_delayedhalted'
      doc: 'Security Not Delayedhalted'
    0x44:
      id: 'news_released_news_dissemination'
      doc: 'News Released News Dissemination'
    0x49:
      id: 'order_imbalance'
      doc: 'Order Imbalance'
    0x50:
      id: 'news_pending'
      doc: 'News Pending'
    0x4d:
      id: 'luld_pause'
      doc: 'Luld Pause'
    0x58:
      id: 'equipment_changeover'
      doc: 'Equipment Changeover'
    0x41:
      id: 'additional_information_requested'
      doc: 'Additional Information Requested'
    0x43:
      id: 'regulatory_concern'
      doc: 'Regulatory Concern'
    0x45:
      id: 'merger_effective'
      doc: 'Merger Effective'
    0x46:
      id: 'etf_component_prices_not_available'
      doc: 'Etf Component Prices Not Available'
    0x4e:
      id: 'corporate_action'
      doc: 'Corporate Action'
    0x4f:
      id: 'new_security_offering'
      doc: 'New Security Offering'
    0x56:
      id: 'intraday_indicative_value_not_available'
      doc: 'Intraday Indicative Value Not Available'
    0x36:
      id: 'suspend'
      doc: 'Suspend'
    0x31:
      id: 'market_wide_circuit_breaker_halt_level_1'
      doc: 'Market Wide Circuit Breaker Halt Level 1'
    0x32:
      id: 'market_wide_circuit_breaker_halt_level_2'
      doc: 'Market Wide Circuit Breaker Halt Level 2'
    0x33:
      id: 'market_wide_circuit_breaker_halt_level_3'
      doc: 'Market Wide Circuit Breaker Halt Level 3'
  ssr_triggering_exchange_id:
    0x41:
      id: 'nyse_american'
      doc: 'Nyse American'
    0x42:
      id: 'nasdaq_omx_bx'
      doc: 'Nasdaq Omx Bx'
    0x43:
      id: 'nyse_national'
      doc: 'Nyse National'
    0x44:
      id: 'finra'
      doc: 'Finra'
    0x47:
      id: 'n24x'
      doc: '24 X'
    0x48:
      id: 'miami_pearl'
      doc: 'Miami Pearl'
    0x49:
      id: 'nasdaq_ise'
      doc: 'Nasdaq Ise'
    0x4a:
      id: 'cboe_edga'
      doc: 'Cboe Edga'
    0x4b:
      id: 'cboe_edgx'
      doc: 'Cboe Edgx'
    0x4c:
      id: 'ltse'
      doc: 'Ltse'
    0x4d:
      id: 'nyse_texas'
      doc: 'Nyse Texas'
    0x4e:
      id: 'nyse'
      doc: 'Nyse'
    0x50:
      id: 'nyse_arca'
      doc: 'Nyse Arca'
    0x51:
      id: 'nasdaq'
      doc: 'Nasdaq'
    0x54:
      id: 'nasdaq_omx'
      doc: 'Nasdaq Omx'
    0x55:
      id: 'memx'
      doc: 'Memx'
    0x56:
      id: 'iex'
      doc: 'Iex'
    0x57:
      id: 'cbsx'
      doc: 'Cbsx'
    0x58:
      id: 'nasdaq_omx_psx'
      doc: 'Nasdaq Omx Psx'
    0x59:
      id: 'cboe_byx'
      doc: 'Cboe Byx'
    0x5a:
      id: 'cboe_bzx'
      doc: 'Cboe Bzx'
    0x20:
      id: 'no_value'
      doc: 'Default (0x20) when the field is not populated'
  ssr_state:
    0x7e:
      id: 'no_short_sale_restriction_in_effect'
      doc: 'No Short Sale Restriction In Effect'
    0x45:
      id: 'short_sale_restriction_in_effect'
      doc: 'Short Sale Restriction In Effect'
  market_state:
    0x50:
      id: 'pre_opening'
      doc: 'Pre Opening'
    0x45:
      id: 'early_session'
      doc: 'Early Session'
    0x4f:
      id: 'core_session'
      doc: 'Core Session'
    0x4c:
      id: 'late_session_non_nyse_only'
      doc: 'Late Session Non Nyse Only'
    0x58:
      id: 'closed'
      doc: 'Closed'
  side:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'
  auction_type:
    0x4f:
      id: 'early_opening_auction'
      doc: 'Early Opening Auction'
    0x4d:
      id: 'core_opening_auction'
      doc: 'Core Opening Auction'
    0x48:
      id: 'reopening_auction_halt_resume'
      doc: 'Reopening Auction Halt Resume'
    0x43:
      id: 'closing_auction'
      doc: 'Closing Auction'
    0x50:
      id: 'extreme_closing_imbalance'
      doc: 'Extreme Closing Imbalance'
    0x52:
      id: 'regulatory_closing_imbalance'
      doc: 'Regulatory Closing Imbalance'
  imbalance_side:
    0x42:
      id: 'buy_side'
      doc: 'Buy Side'
    0x53:
      id: 'sell_side'
      doc: 'Sell Side'
    0x20:
      id: 'no_imbalance'
      doc: 'No Imbalance'
  auction_status:
    0:
      id: 'will_run_as_always_for_open_and_close'
      doc: 'Will Run As Always For Open And Close'
    1:
      id: 'will_run_interest_exists_inside_or_at_the_collars_or_is_fully_paired_off'
      doc: 'Will Run Interest Exists Inside Or At The Collars Or Is Fully Paired Off'
    2:
      id: 'will_not_run_because_there_is_an_imbalance_through_the_collars'
      doc: 'Will Not Run Because There Is An Imbalance Through The Collars'
    3:
      id: 'will_not_run_will_transition_to_the_closing_auction_instead'
      doc: 'Will Not Run Will Transition To The Closing Auction Instead'
  freeze_status:
    0:
      id: 'imbalance_freeze_not_in_effect'
      doc: 'Imbalance Freeze Not In Effect'
    1:
      id: 'imbalance_freeze_is_in_effect'
      doc: 'Imbalance Freeze Is In Effect'
  unpaired_side:
    0x42:
      id: 'buy_side'
      doc: 'Buy Side'
    0x53:
      id: 'sell_side'
      doc: 'Sell Side'
    0x20:
      id: 'not_applicable'
      doc: 'Not Applicable'
  significant_imbalance:
    0x59:
      id: 'the_current_imbalance_is_significant'
      doc: 'The Current Imbalance Is Significant'
    0x20:
      id: 'default_value_till_a_future_implementation_date'
      doc: 'Default Value Till A Future Implementation Date'

