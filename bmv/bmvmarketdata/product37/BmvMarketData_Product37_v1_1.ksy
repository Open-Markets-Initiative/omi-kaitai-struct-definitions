# ---------------------------------------------------------------------
# Kaitai struct definition for: Bmv BmvMarketData Product37 Intra v1.1
#
# Protocol:
#   Organization: Bolsa Mexicana de Valores
#   Protocol: Bmv Market Data Product 37
#   Encoding: INTRA Multicast
#   Version: 1.1
#   Date: Unknown
#   Specification: Market Data Multicast_P37_eng.pdf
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
  id: bmv_bmvmarketdata_product37_intra_v1_1
  title: Bmv BmvMarketData Product37 Intra v1.1
  license: MIT-0
  endian: be

doc: 'Bolsa Mexicana de Valores Bolsa Mexicana de Valores Market Data Bmv Market Data Product 37 Intra v1.1'
doc-ref: https://www.bmv.com.mx/es/productos-de-informacion/market-data

seq:
  - id: intra_multicast_header
    type: intra_multicast_header_struct
    doc: 'BMV INTRA Multicast Header'
  - id: message_block
    type: message_block_struct
    repeat: expr
    repeat-expr: intra_multicast_header.total_messages
    doc: 'BMV INTRA Multicast message block'

types:
  intra_multicast_header_struct:
    seq:
      - id: length
        type: s2
        doc: 'Packet length, including header and all attached messages'
      - id: total_messages
        type: s1
        doc: 'Number of messages after the header'
      - id: market_data_group
        type: s1
        enum: market_data_group
        doc: 'See Market Data Groups Catalog'
      - id: session
        type: s1
        doc: 'Current session identifier'
      - id: sequence_number
        type: s4
        doc: 'Sequence number of the first message attached to header'
      - id: datetime
        type: millisecond_timestamp
        doc: 'Date and time the packet is created. Milliseconds since Unix epoch'
  message_block_struct:
    seq:
      - id: message_header
        type: message_header
        doc: 'Message length and message type'
      - id: payload
        size: message_header.message_length + 2 - 4
        type:
          switch-on: message_header.message_type
          cases:
            'message_type::order_adition_message': order_adition_message
            'message_type::execution_of_orders_message': execution_of_orders_message
            'message_type::order_cancellation_message': order_cancellation_message
            'message_type::order_change_message': order_change_message
  message_header:
    seq:
      - id: message_length
        type: s2
        doc: 'Indicates message length contained in this message block'
      - id: message_type
        type: u2
        enum: message_type
        doc: 'Code identifying the message'
  order_adition_message:
    seq:
      - id: id_instrument
        type: s4
        doc: 'Unique code during instrument life'
      - id: date_and_hour
        type: millisecond_timestamp
        doc: 'Date and time for the order adition. Milliseconds since Unix epoch'
      - id: folio
        type: s4
        doc: 'Assigned number to the order when registered'
      - id: direction
        type: u1
        enum: direction
        doc: 'C - Bid V - Ask'
      - id: volume
        type: s4
        doc: 'Order Volume'
      - id: price
        type: decimal_s8_8
        doc: 'Order price. Implied decimal with scale 1e-8'
      - id: participant
        type: str_iso_8859_1_5_nullable
        doc: 'Short key of participant (empty field)'
      - id: operation_type
        type: u1
        enum: operation_type
        doc: 'Operation type, see operation type table in page 2'
  execution_of_orders_message:
    seq:
      - id: id_instrument
        type: s4
        doc: 'Unique code during instrument life'
      - id: date
        type: millisecond_timestamp
        doc: 'Addition order date. Milliseconds since Unix epoch'
      - id: folio
        type: s4
        doc: 'Assigned number to the order when registered'
      - id: volume
        type: s4
        doc: 'Order Volume'
      - id: trade_number
        type: s4
        doc: 'Trade number'
      - id: execution_price
        type: decimal_s8_8
        doc: 'Price. Implied decimal with scale 1e-8'
      - id: operation_type
        type: u1
        enum: operation_type
        doc: 'Operation type, see operation type table in page 2'
  order_cancellation_message:
    seq:
      - id: id_instrument
        type: s4
        doc: 'Unique code during instrument life'
      - id: date
        type: millisecond_timestamp
        doc: 'Addition order date. Milliseconds since Unix epoch'
      - id: folio
        type: s4
        doc: 'Assigned number to the order when registered'
      - id: operation_type
        type: u1
        enum: operation_type
        doc: 'Operation type, see operation type table in page 2'
  order_change_message:
    seq:
      - id: id_instrument
        type: s4
        doc: 'Unique code during instrument life'
      - id: original_date
        type: millisecond_timestamp
        doc: 'Date and time of the original order. Milliseconds since Unix epoch'
      - id: original_folio
        type: s4
        doc: 'Folio of the original order'
      - id: new_date
        type: millisecond_timestamp
        doc: 'New date and time of the order. Milliseconds since Unix epoch'
      - id: new_folio
        type: s4
        doc: 'New Folio of the order'
      - id: direction
        type: u1
        enum: direction
        doc: 'C - Bid V - Ask'
      - id: volume
        type: s4
        doc: 'Order Volume'
      - id: price
        type: decimal_s8_8
        doc: 'Order price. Implied decimal with scale 1e-8'
      - id: operation_type
        type: u1
        enum: operation_type
        doc: 'Operation type, see operation type table in page 2'
  millisecond_timestamp:
    seq:
      - id: time
        type: s8
    instances:
      hour:
        value: time / 3600000 % 24
      minute:
        value: time / 60000 % 60
      second:
        value: time / 1000 % 60
      millisecond:
        value: time % 1000
  decimal_s8_8:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 100000000.0
  str_iso_8859_1_5_nullable:
    seq:
      - id: value
        size: 5
    instances:
      text:
        value: value.to_s("ISO-8859-1")
      is_null:
        value: value[0] == 32

enums:
  market_data_group:
    1:
      id: 'indepth_local_market'
      doc: 'in-depth local market'
    2:
      id: 'indepth_global_market'
      doc: 'in-depth global market'
    3:
      id: 'twenty_price_levels_of_local_market'
      doc: '20 price levels of local market'
    4:
      id: 'twenty_price_levels_of_global_market'
      doc: '20 price levels of global market'
    5:
      id: 'best_offers_of_local_market'
      doc: 'Best offers of local market'
    6:
      id: 'best_offers_of_global_market'
      doc: 'Best offers of global market'
    7:
      id: 'ten_price_levels_of_derivative_futures'
      doc: '10 price levels of derivative futures'
    8:
      id: 'ten_price_levels_of_derivative_options'
      doc: '10 price levels of derivative options'
    9:
      id: 'best_offers_for_derivative_futures'
      doc: 'Best offers for derivative futures'
    10:
      id: 'best_offers_for_derivative_options'
      doc: 'Best offers for derivative options'
    11:
      id: 'money_market'
      doc: 'Money market'
    12:
      id: 'indices_components'
      doc: 'Indices Components'
    13:
      id: 'level_of_indices'
      doc: 'Level of Indices'
    14:
      id: 'levels_of_inavs'
      doc: 'Levels of INAV''s'
    15:
      id: 'indepth_local_and_global_market'
      doc: 'In-depth local and global market'
    16:
      id: 'twenty_price_levels_of_local_and_global_market'
      doc: '20 price levels of local and global market'
    17:
      id: 'best_offers_of_local_and_global_market_with_money_market'
      doc: 'Best offers of local and global market with Money market'
    18:
      id: 'twenty_price_levels_of_local_and_global_market_indices_components_level_of_indices_and_levels_of_inavs'
      doc: '20 price levels of local and global Market, Indices components, level of Indices and levels of INAV''s'
    19:
      id: 'ten_price_levels_of_derivative_futures_and_derivative_options'
      doc: '10 price levels of derivate futures and derivative options'
    20:
      id: 'best_offers_for_derivative_futures_and_derivative_options'
      doc: 'Best offers for derivative futures and derivative options'
    21:
      id: 'added_value_with_benchmark'
      doc: 'Added Value with Benchmark'
    22:
      id: 'added_value_with_capitalization_rules'
      doc: 'Added Value with Capitalization Rules'
    23:
      id: 'indices_levels_with_delay'
      doc: 'Indices Levels with delay'
    24:
      id: 'local_and_global_market_with_money_market_best_positions_with_delay'
      doc: 'Local and Global market with Money market best positions with delay'
    25:
      id: 'equities_market_trades_consolidated_feed'
      doc: 'Equities market trades, Consolidated Feed'
    26:
      id: 'best_bid_of_the_equities_market_consolidated_feed'
      doc: 'Best bid of the equities market, Consolidated Feed'
    27:
      id: 'full_depth_consolidated_feed'
      doc: 'Full depth, Consolidated Feed'
    28:
      id: 'closing_price_origin'
      doc: 'Closing price origin'
    29:
      id: 'analytics_price_and_market_depth'
      doc: 'Analytics Price and Market Depth'
    32:
      id: 'analytics_market_quality'
      doc: 'Analytics Market Quality'
    33:
      id: 'analytics_spread_performance'
      doc: 'Analytics Spread Performance'
    34:
      id: 'analytics_negotiation'
      doc: 'Analytics Negotiation'
    35:
      id: 'indices_components_strategy'
      doc: 'Indices Components (Strategy)'
    36:
      id: 'indices_components_esg'
      doc: 'Indices Components (ESG)'
    37:
      id: 'moc_local_and_global_market'
      doc: 'MOC local and global market'
    40:
      id: 'channel_zero_catalogs'
      doc: 'Channel Zero (catalogs)'
  message_type:
    0x4143:
      id: 'order_adition_message'
      doc: 'When the order is accepted by the BMV central system, this message is disseminated to the relevant media.'
    0x4343:
      id: 'execution_of_orders_message'
      doc: 'The message is disseminated as soon as there is a match in the BMV''s electronic system.'
    0x4443:
      id: 'order_cancellation_message'
      doc: 'This message indicates the fully elimination of an order in the trading floor'
    0x4643:
      id: 'order_change_message'
      doc: 'Message sent when the order modifies any of its data, the system assigns it a new priority in the electronic book, the order to be replaced is identified with the original Instrument, Date, and Folio, and the new priority assignment in the electronic book appears in the New Date and Folio fields.'
  direction:
    0x43:
      id: 'bid'
      doc: 'Bid'
    0x56:
      id: 'ask'
      doc: 'Ask'
  operation_type:
    0x48:
      id: 'at_close'
      doc: 'At Close'
    0x44:
      id: 'after_close'
      doc: 'After Close'
    0x50:
      id: 'average_price'
      doc: 'Average Price'
    0x28:
      id: 'inav_at_close'
      doc: 'Inav At Close'
    0x29:
      id: 'inav_after_close'
      doc: 'Inav After Close'

