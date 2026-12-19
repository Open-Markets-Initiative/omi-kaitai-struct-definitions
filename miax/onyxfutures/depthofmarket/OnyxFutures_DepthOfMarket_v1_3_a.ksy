# ---------------------------------------------------------------------
# Kaitai struct definition for: Miax OnyxFutures DepthOfMarket Mach v1.3.a
#
# Protocol:
#   Organization: Miami International Holdings
#   Protocol: Depth Of Market
#   Encoding: Mach
#   Version: 1.3.a
#   Date: 7/31/2026
#   Specification: ONYX_DoM_Feed_v1.3a.pdf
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
  id: miax_onyxfutures_depthofmarket_mach_v1_3_a
  title: Miax OnyxFutures DepthOfMarket Mach v1.3.a
  license: MIT-0
  endian: le

doc: 'Miami International Holdings MIAX Futures Onyx Depth Of Market Mach v1.3.a'
doc-ref: https://www.miaxglobal.com/markets/futures/miax-futures/onyx-interface-specifications

seq:
  - id: mach_message
    type: mach_message_struct
    repeat: eos

types:
  mach_message_struct:
    seq:
      - id: mach_packet_header
        type: mach_packet_header
        doc: 'Mach packet header (12 bytes)'
      - id: payload
        size: mach_packet_header.packet_length - 12
        type:
          switch-on: mach_packet_header.packet_type
          cases:
            'packet_type::application_message': application_message
  mach_packet_header:
    seq:
      - id: sequence_number
        type: u8
        doc: 'Sequence number of this data packet'
      - id: packet_length
        type: u2
        doc: 'Length of the packet, including the header and application data'
      - id: packet_type
        type: u1
        enum: packet_type
        doc: 'Mach protocol packet type'
      - id: session_number
        type: u1
        doc: 'The Session this packet was generated from'
  application_message:
    seq:
      - id: message_type
        type: u1
        enum: message_type
        doc: 'Code identifying this message type'
      - id: data
        size: _parent.mach_packet_header.packet_length - 12 - 1
        type:
          switch-on: message_type
          cases:
            'message_type::simple_instrument_definition_message': simple_instrument_definition_message
            'message_type::complex_instrument_definition_message': complex_instrument_definition_message
            'message_type::complex_instrument_definition_deprecated_message': complex_instrument_definition_deprecated_message
            'message_type::system_state_message': system_state_message
            'message_type::instrument_trading_status_notification_message': instrument_trading_status_notification_message
            'message_type::anticipated_opening_price_message': anticipated_opening_price_message
            'message_type::settlement_price_update_message': settlement_price_update_message
            'message_type::open_interest_update_message': open_interest_update_message
            'message_type::total_volume_update_message': total_volume_update_message
            'message_type::instrument_clear_message': instrument_clear_message
            'message_type::add_order_message': add_order_message
            'message_type::modify_order_message': modify_order_message
            'message_type::delete_order_message': delete_order_message
            'message_type::order_execution_message': order_execution_message
            'message_type::trade_cancel_message': trade_cancel_message
  simple_instrument_definition_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: underlying_asset_type
        type: u1
        enum: underlying_asset_type
        doc: 'Underlying Asset Type of this instrument:'
      - id: underlying_asset_alphanumeric_4
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying Asset Code'
      - id: product_group_code_alphanumeric_6
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Product Group Code: e.g.: MWE for Hard Red Spring Wheat Standard Deliverable (5000 Bushels)'
      - id: exchange
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
      - id: instrument_id_source
        type: u1
        enum: instrument_id_source
        doc: 'Indicates whether the Instrument ID has been assigned by the exchange or from an external industry source'
      - id: instrument_type
        type: u1
        enum: instrument_type
      - id: instrument_listing_status
        type: u1
        enum: instrument_listing_status
      - id: reserved_3
        size: 3
        doc: 'Currently reserved for future use'
      - id: currency
        type: u1
        enum: currency
        doc: 'The currency in which all Futures Instruments of the Futures Product will trade'
      - id: settlement_currency
        type: u1
        enum: settlement_currency
        doc: 'The Currency in which the Product settles'
      - id: match_algorithm
        type: u1
        enum: match_algorithm
        doc: 'The allocation model used by the MIAX Futures Onyx Trading Platform for the Product'
      - id: minimum_size
        type: u4
        doc: 'Minimum Order Size'
      - id: maximum_size
        type: u4
        doc: 'Maximum Order Size'
      - id: tick
        type: decimal_s8_9
        doc: 'Order Entry Price Tick of the Product. Implied decimal with scale 1e-9'
      - id: unit_of_measure
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Individual unit of the Deliverable of the Underlying Asset associated with the Futures Contract'
      - id: unit_of_measure_quantity
        type: u4
        doc: 'The quantity of the Underlying Asset that is required for the Deliverable associated with the Futures Contract'
      - id: settlement_price
        type: decimal_s8_9
        doc: 'The previous day. Implied decimal with scale 1e-9'
      - id: settlement_price_type_calc_method
        type: u1
        enum: settlement_price_type_calc_method
        doc: 'Actual or Theoretical Settlement Price Indicator'
      - id: total_volume
        type: u4
        doc: 'The aggregate amount of volume that has traded from the prior Trading Day'
      - id: open_interest_quantity
        type: u4
        doc: 'The amount of aggregate open contracts in a Simple Instrument'
      - id: high_limit_price
        type: decimal_s8_9_xde0b6b3a763ffff_nullable
        doc: 'The Upper Band of the Daily Trading Limit of a Futures Product. Implied decimal with scale 1e-9. Nullable, No Limit = 999999999999999999'
      - id: low_limit_price
        type: decimal_s8_9_xf21f494c589c0001_nullable
        doc: 'The Lower Band of the Daily Trading Limit of a Futures Product. Implied decimal with scale 1e-9. Nullable, No Limit = -999999999999999999'
      - id: trading_collar_variation_type
        type: u1
        enum: trading_collar_variation_type
      - id: trading_collar_variation
        type: decimal_s8_9
        doc: 'The Dollar Value or Percentage Value used in the calculation of the Trading Collar. Implied decimal with scale 1e-9'
      - id: contract_date
        type: u4_nullable
        doc: 'The Contract Date will be assigned to each Simple Instrument. Nullable, Not Applicable = 0'
      - id: maturity_date
        type: epoch_date_u2
        doc: 'Maturity Date is the expiration date of a Simple Instrument. Days since Unix epoch'
      - id: valuation_date
        type: epoch_date_u2
        doc: 'The date that the Final Settlement Price will be calculated for purposes of Simple Instrument expiration. Days since Unix epoch'
      - id: first_trade_date
        type: epoch_date_u2
        doc: 'First Trade Date will be the Trading Date that the Simple Instrument is initially made available for Trading on MIAX Futures Onyx. Days since Unix epoch'
      - id: last_trade_date
        type: epoch_date_u2
        doc: 'Last Trade Date will be the Maturity Date of the Simple Instrument. Days since Unix epoch'
      - id: first_notice_date
        type: epoch_date_u2
        doc: 'Last business date of the month preceding the month of the Maturity Date of the Simple Instrument. Days since Unix epoch'
      - id: last_notice_date
        type: epoch_date_u2
        doc: 'Last Notice Date will be the business day preceding the Last Delivery Date of the Simple Instrument. Days since Unix epoch'
      - id: first_delivery_date
        type: epoch_date_u2
        doc: 'First Delivery Date will be the first business day of the month of the Maturity Date of the Simple Instrument. Days since Unix epoch'
      - id: last_delivery_date
        type: epoch_date_u2
        doc: 'Last Delivery Date will be the seventh business day following the Last Trading Date of the Simple Instrument. Days since Unix epoch'
      - id: option_strike_price
        type: decimal_s8_9_xde0b6b3a763ffff_nullable
        doc: 'NULL when Instrument Type not equal to. Implied decimal with scale 1e-9. Nullable, Not An Option = 999999999999999999'
      - id: option_strike_currency
        type: u1
        enum: option_strike_currency
      - id: option_type
        type: u1
        enum: option_type
      - id: option_expiration_type
        type: u1
        enum: option_expiration_type
      - id: underlying_future_instrument_id
        type: u4
        doc: 'The Instrument ID of the Futures Instrument that is the Underlying Asset of the Options on Futures , TAS, or BTIC, Instrument Value of 0 when Instrument Type is'
  complex_instrument_definition_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: underlying_asset_type
        type: u1
        enum: underlying_asset_type
        doc: 'Underlying Asset Type of this instrument:'
      - id: underlying_asset_alphanumeric_9
        type: str
        size: 9
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying Asset Code'
      - id: product_group_code_alphanumeric_13
        type: str
        size: 13
        encoding: ASCII
        pad-right: 0x20
        doc: 'Product Group Code: e.g.: MWE for Hard Red Spring Wheat Standard Deliverable (5000 Bushels) Cross Product Spread example: XXX-YYY'
      - id: spread_type
        type: u1
        enum: spread_type
        doc: 'Spread Type'
      - id: exchange
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
      - id: instrument_id_source
        type: u1
        enum: instrument_id_source
        doc: 'Indicates whether the Instrument ID has been assigned by the exchange or from an external industry source'
      - id: instrument_type
        type: u1
        enum: instrument_type
      - id: currency
        type: u1
        enum: currency
        doc: 'The currency in which all Futures Instruments of the Futures Product will trade'
      - id: settlement_currency
        type: u1
        enum: settlement_currency
        doc: 'The Currency in which the Product settles'
      - id: match_algorithm
        type: u1
        enum: match_algorithm
        doc: 'The allocation model used by the MIAX Futures Onyx Trading Platform for the Product'
      - id: minimum_size
        type: u4
        doc: 'Minimum Order Size'
      - id: maximum_size
        type: u4
        doc: 'Maximum Order Size'
      - id: tick
        type: decimal_s8_9
        doc: 'Order Entry Price Tick of the Product. Implied decimal with scale 1e-9'
      - id: unit_of_measure
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Individual unit of the Deliverable of the Underlying Asset associated with the Futures Contract'
      - id: unit_of_measure_quantity
        type: u4
        doc: 'The quantity of the Underlying Asset that is required for the Deliverable associated with the Futures Contract'
      - id: settlement_price
        type: decimal_s8_9
        doc: 'The previous day. Implied decimal with scale 1e-9'
      - id: settlement_price_type_calc_method
        type: u1
        enum: settlement_price_type_calc_method
        doc: 'Actual or Theoretical Settlement Price Indicator'
      - id: trading_collar_variation_type
        type: u1
        enum: trading_collar_variation_type
      - id: trading_collar_variation
        type: decimal_s8_9
        doc: 'The Dollar Value or Percentage Value used in the calculation of the Trading Collar. Implied decimal with scale 1e-9'
      - id: instrument_listing_status
        type: u1
        enum: instrument_listing_status
      - id: first_trade_date
        type: epoch_date_u2
        doc: 'First Trade Date will be the Trading Date that the Simple Instrument is initially made available for Trading on MIAX Futures Onyx. Days since Unix epoch'
      - id: reserved_64
        size: 64
        doc: 'Reserved for future use'
      - id: num_instrument_leg
        type: u1
        doc: 'Number of strategy legs'
      - id: instrument_leg
        type: instrument_leg
        repeat: expr
        repeat-expr: num_instrument_leg
        doc: 'Complex Strategy Number of Legs'
  instrument_leg:
    seq:
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: leg_ratio_and_side
        type: s4
        doc: 'Leg ratio for the specified instrument Positive indicates Buy Negative indicates Sell'
      - id: maturity_date
        type: epoch_date_u2
        doc: 'Maturity Date is the expiration date of a Simple Instrument. Days since Unix epoch'
      - id: reserved_32
        size: 32
        doc: 'Currently reserved for future use'
  complex_instrument_definition_deprecated_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: instrument_id_formerly_known_as_strategy_id
        type: u4
        doc: 'Unique ID assigned by MIAX Futures Onyx for a Complex instrument and is permanent for the life of an instrument'
      - id: underlying_asset_type
        type: u1
        enum: underlying_asset_type
        doc: 'Underlying Asset Type of this instrument:'
      - id: underlying_asset_alphanumeric_4
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying Asset Code'
      - id: product_group_code_alphanumeric_6
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Product Group Code: e.g.: MWE for Hard Red Spring Wheat Standard Deliverable (5000 Bushels)'
      - id: spread_type
        type: u1
        enum: spread_type
        doc: 'Spread Type'
      - id: exchange
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
      - id: instrument_id_source
        type: u1
        enum: instrument_id_source
        doc: 'Indicates whether the Instrument ID has been assigned by the exchange or from an external industry source'
      - id: instrument_type
        type: u1
        enum: instrument_type
      - id: currency
        type: u1
        enum: currency
        doc: 'The currency in which all Futures Instruments of the Futures Product will trade'
      - id: settlement_currency
        type: u1
        enum: settlement_currency
        doc: 'The Currency in which the Product settles'
      - id: match_algorithm
        type: u1
        enum: match_algorithm
        doc: 'The allocation model used by the MIAX Futures Onyx Trading Platform for the Product'
      - id: minimum_size
        type: u4
        doc: 'Minimum Order Size'
      - id: maximum_size
        type: u4
        doc: 'Maximum Order Size'
      - id: tick
        type: decimal_s8_9
        doc: 'Order Entry Price Tick of the Product. Implied decimal with scale 1e-9'
      - id: unit_of_measure
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Individual unit of the Deliverable of the Underlying Asset associated with the Futures Contract'
      - id: unit_of_measure_quantity
        type: u4
        doc: 'The quantity of the Underlying Asset that is required for the Deliverable associated with the Futures Contract'
      - id: trading_collar_variation_type
        type: u1
        enum: trading_collar_variation_type
      - id: trading_collar_variation
        type: decimal_s8_9
        doc: 'The Dollar Value or Percentage Value used in the calculation of the Trading Collar. Implied decimal with scale 1e-9'
      - id: reserved_16
        size: 16
        doc: 'Reserved for future use'
      - id: num_deprecated_instrument_leg
        type: u1
        doc: 'Number of strategy legs'
      - id: deprecated_instrument_leg
        type: deprecated_instrument_leg
        repeat: expr
        repeat-expr: num_deprecated_instrument_leg
        doc: 'Complex Strategy Number of Legs'
  deprecated_instrument_leg:
    seq:
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: leg_ratio_and_side
        type: s4
        doc: 'Leg ratio for the specified instrument Positive indicates Buy Negative indicates Sell'
      - id: reserved_4
        size: 4
        doc: 'Previously was Maturity Month-Year field; replaced by the Maturity Date field below'
      - id: maturity_date
        type: epoch_date_u2
        doc: 'Maturity Date is the expiration date of a Simple Instrument. Days since Unix epoch'
      - id: reserved_6
        size: 6
        doc: 'Reserved for future use'
  system_state_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: do_m_version
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'e.g.: DoM1.0'
      - id: session_id
        type: u1
        doc: 'Current trading session identifier'
      - id: system_status
        type: u1
        enum: system_status
  instrument_trading_status_notification_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: trading_status
        type: u1
        enum: trading_status
        doc: '1 - Pre-Open 2 - Opening Freeze 3 - Trading 4 - Halt 5 - Operational Halt 6 - Closed'
      - id: market_state
        type: u1
        enum: market_state
        doc: '1 - Pre-Opening 2 - Extended 1 Trading Session 3 - Regular Trading Session 4 - Extended 2 Trading Session'
  anticipated_opening_price_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: anticipated_opening_price
        type: decimal_s8_9_xde0b6b3a763ffff_nullable
        doc: 'Anticipated Opening Price. Implied decimal with scale 1e-9. Nullable, No Opening Price = 999999999999999999'
      - id: opening_match_quantity
        type: u4
        doc: 'Opening Matched Quantity'
      - id: instrument_type
        type: u1
        enum: instrument_type
  settlement_price_update_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: trade_date
        type: epoch_date_u2
        doc: 'Trade Date. Days since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: settlement_price
        type: decimal_s8_9
        doc: 'The previous day. Implied decimal with scale 1e-9'
      - id: settlement_price_type
        type: u1
        enum: settlement_price_type
        doc: 'Daily or Final Settlement Price Indicator'
      - id: settlement_price_type_calc_method
        type: u1
        enum: settlement_price_type_calc_method
        doc: 'Actual or Theoretical Settlement Price Indicator'
  open_interest_update_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: trade_date
        type: epoch_date_u2
        doc: 'Trade Date. Days since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: open_interest_quantity
        type: u4
        doc: 'The amount of aggregate open contracts in a Simple Instrument'
  total_volume_update_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: trade_date
        type: epoch_date_u2
        doc: 'Trade Date. Days since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: total_volume
        type: u4
        doc: 'The aggregate amount of volume that has traded from the prior Trading Day'
  instrument_clear_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
  add_order_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: order_type
        type: u1
        enum: order_type
        doc: 'Order type'
      - id: order_id
        type: u8
        doc: 'Matching engine assigned Order ID'
      - id: order_side
        type: u1
        enum: order_side
        doc: 'Side of order'
      - id: price
        type: decimal_s8_9
        doc: 'Order price. Implied decimal with scale 1e-9'
      - id: size
        type: u4
        doc: 'Open order size'
      - id: instrument_type
        type: u1
        enum: instrument_type
  modify_order_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: order_id
        type: u8
        doc: 'Matching engine assigned Order ID'
      - id: price
        type: decimal_s8_9
        doc: 'Order price. Implied decimal with scale 1e-9'
      - id: size_flags
        type: u4
        doc: 'Open order size after this modify'
      - id: order_side
        type: u1
        enum: order_side
        doc: 'Side of order'
      - id: instrument_type
        type: u1
        enum: instrument_type
  delete_order_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: order_id
        type: u8
        doc: 'Matching engine assigned Order ID'
      - id: order_side
        type: u1
        enum: order_side
        doc: 'Side of order'
      - id: instrument_type
        type: u1
        enum: instrument_type
  order_execution_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: trade_date
        type: epoch_date_u2
        doc: 'Trade Date. Days since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: buy_order_id
        type: u8
        doc: 'Provided in the Add Order message'
      - id: sell_order_id
        type: u8
        doc: 'Provided in the Add Order message'
      - id: aggressor_side
        type: u1
        enum: aggressor_side
        doc: 'Side of the trade that was the Aggressor:'
      - id: trade_id
        type: u8
        doc: 'Unique ID assigned by the Matching Engine'
      - id: correction_number
        type: u1
        doc: 'Trade correction number'
      - id: price
        type: decimal_s8_9
        doc: 'Order price. Implied decimal with scale 1e-9'
      - id: size
        type: u4
        doc: 'Open order size'
      - id: trade_type
        type: u1
        enum: trade_type
      - id: complex_trade_id
        type: u8
        doc: 'For Trade Type'
      - id: instrument_type
        type: u1
        enum: instrument_type
  trade_cancel_message:
    seq:
      - id: timestamp
        type: nanosecond_timestamp
        doc: 'Matching Engine time. Nanoseconds since Unix epoch'
      - id: trade_date
        type: epoch_date_u2
        doc: 'Trade Date. Days since Unix epoch'
      - id: instrument_id
        type: u4
        doc: 'Unique numeric ID assigned by MIAX Futures Onyx for a Simple instrument and is permanent for the life of a Simple instrument'
      - id: trade_id
        type: u8
        doc: 'Unique ID assigned by the Matching Engine'
      - id: correction_number
        type: u1
        doc: 'Trade correction number'
      - id: price
        type: decimal_s8_9
        doc: 'Order price. Implied decimal with scale 1e-9'
      - id: size
        type: u4
        doc: 'Open order size'
      - id: instrument_type
        type: u1
        enum: instrument_type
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
  decimal_s8_9:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 1000000000.0
  decimal_s8_9_xde0b6b3a763ffff_nullable:
    seq:
      - id: value
        type: decimal_s8_9
    instances:
      is_null:
        value: value.mantissa == 999999999999999999
  decimal_s8_9_xf21f494c589c0001_nullable:
    seq:
      - id: value
        type: decimal_s8_9
    instances:
      is_null:
        value: value.mantissa == -999999999999999999
  u4_nullable:
    seq:
      - id: value
        type: u4
    instances:
      is_null:
        value: value == 0
  epoch_date_u2:
    seq:
      - id: days
        type: u2
    instances:
      unix_seconds:
        value: days * 86400

enums:
  packet_type:
    0:
      id: 'heartbeat'
      doc: 'Mach Heartbeat Message'
    1:
      id: 'start_of_session'
      doc: 'Mach Start Of Session Message'
    2:
      id: 'end_of_session'
      doc: 'Mach end of session Message'
    3:
      id: 'application_message'
      doc: 'Mach Application Message'
  message_type:
    1:
      id: 'simple_instrument_definition_message'
      doc: 'Simple Instrument Definition'
    17:
      id: 'complex_instrument_definition_message'
      doc: 'Complex Instrument Definition'
    2:
      id: 'complex_instrument_definition_deprecated_message'
      doc: 'Complex Instrument Definition (deprecated)'
    3:
      id: 'system_state_message'
      doc: 'System State'
    4:
      id: 'instrument_trading_status_notification_message'
      doc: 'Instrument Trading Status Notification'
    5:
      id: 'anticipated_opening_price_message'
      doc: 'Anticipated Opening Price'
    6:
      id: 'settlement_price_update_message'
      doc: 'Settlement Price Update'
    7:
      id: 'open_interest_update_message'
      doc: 'Open Interest Update'
    8:
      id: 'total_volume_update_message'
      doc: 'Total Volume Update'
    9:
      id: 'instrument_clear_message'
      doc: 'Instrument Clear Message'
    10:
      id: 'add_order_message'
      doc: 'Add Order Message'
    11:
      id: 'modify_order_message'
      doc: 'Modify Order Message'
    12:
      id: 'delete_order_message'
      doc: 'Delete Order Message'
    13:
      id: 'order_execution_message'
      doc: 'Order Execution Message'
    14:
      id: 'trade_cancel_message'
      doc: 'Trade Cancel Message'
  underlying_asset_type:
    0x45:
      id: 'equity_index'
      doc: 'Equity Index'
    0x41:
      id: 'commodity_agriculture'
      doc: 'Commodity Agriculture'
    0x46:
      id: 'futures_contract'
      doc: 'Futures Contract'
    0x4e:
      id: 'not_applicable'
      doc: 'Not Applicable'
  instrument_id_source:
    0x45:
      id: 'exchange'
      doc: 'Exchange'
  instrument_type:
    0x46:
      id: 'futures'
      doc: 'Futures'
    0x4f:
      id: 'options_on_futures'
      doc: 'Options On Futures'
    0x54:
      id: 'trade_at_settlement_tas'
      doc: 'Trade At Settlement Tas'
    0x42:
      id: 'basis_trade_at_index_close_btic'
      doc: 'Basis Trade At Index Close Btic'
  instrument_listing_status:
    0x41:
      id: 'active'
      doc: 'Active'
    0x49:
      id: 'inactive'
      doc: 'Inactive'
  currency:
    0x55:
      id: 'usd'
      doc: 'Usd'
  settlement_currency:
    0x55:
      id: 'usd'
      doc: 'Usd'
  match_algorithm:
    0x50:
      id: 'price_time'
      doc: 'Price Time'
  settlement_price_type_calc_method:
    0x41:
      id: 'actual'
      doc: 'Actual'
    0x54:
      id: 'theoretical'
      doc: 'Theoretical'
  trading_collar_variation_type:
    0x44:
      id: 'product_dollar_collar_value'
      doc: 'Product Dollar Collar Value'
    0x50:
      id: 'product_collar_percentage_value'
      doc: 'Product Collar Percentage Value'
    0x4e:
      id: 'not_applicable'
      doc: 'Not Applicable'
  option_strike_currency:
    0x55:
      id: 'us_dollar'
      doc: 'Us Dollar'
    0x4e:
      id: 'na_when_instrument_type_not_equal_to_o'
      doc: 'Na When Instrument Type Not Equal To O'
  option_type:
    0x43:
      id: 'call_options'
      doc: 'Call Options'
    0x50:
      id: 'put_options'
      doc: 'Put Options'
    0x4e:
      id: 'na_when_instrument_type_not_equal_to_o'
      doc: 'Na When Instrument Type Not Equal To O'
  option_expiration_type:
    0x41:
      id: 'american_style_options'
      doc: 'American Style Options'
    0x45:
      id: 'european_style_options'
      doc: 'European Style Options'
    0x4e:
      id: 'na_when_instrument_type_not_equal_to_o'
      doc: 'Na When Instrument Type Not Equal To O'
  spread_type:
    0x53:
      id: 'standard_calendar_spread'
      doc: 'Standard Calendar Spread'
    0x45:
      id: 'equity_calendar_spread'
      doc: 'Equity Calendar Spread'
    0x42:
      id: 'butterfly_spread'
      doc: 'Butterfly Spread'
    0x43:
      id: 'cross_product_spread'
      doc: 'Cross Product Spread'
  system_status:
    0x53:
      id: 'start_of_system_hours'
      doc: 'Start Of System Hours'
    0x43:
      id: 'end_of_system_hours'
      doc: 'End Of System Hours'
    0x31:
      id: 'start_of_test_session_sent_before_tests'
      doc: 'Start Of Test Session Sent Before Tests'
    0x32:
      id: 'end_of_test_session'
      doc: 'End Of Test Session'
  trading_status:
    1:
      id: 'pre_open'
      doc: 'Pre Open'
    2:
      id: 'opening_freeze'
      doc: 'Opening Freeze'
    3:
      id: 'trading'
      doc: 'Trading'
    4:
      id: 'halt'
      doc: 'Halt'
    5:
      id: 'operational_halt'
      doc: 'Operational Halt'
    6:
      id: 'closed'
      doc: 'Closed'
  market_state:
    1:
      id: 'pre_opening'
      doc: 'Pre Opening'
    2:
      id: 'extended_1_trading_session'
      doc: 'Extended 1 Trading Session'
    3:
      id: 'regular_trading_session'
      doc: 'Regular Trading Session'
    4:
      id: 'extended_2_trading_session'
      doc: 'Extended 2 Trading Session'
  settlement_price_type:
    0x44:
      id: 'daily'
      doc: 'Daily'
    0x46:
      id: 'final_field'
      doc: 'Final'
  order_type:
    0x53:
      id: 'simple_order'
      doc: 'Simple Order'
    0x43:
      id: 'complex_order'
      doc: 'Complex Order'
    0x44:
      id: 'derived_order'
      doc: 'Derived Order'
  order_side:
    0x42:
      id: 'buy'
      doc: 'Buy'
    0x53:
      id: 'sell'
      doc: 'Sell'
  aggressor_side:
    0x42:
      id: 'buy_side'
      doc: 'Buy Side'
    0x53:
      id: 'sell_side'
      doc: 'Sell Side'
    0x4e:
      id: 'not_applicable'
      doc: 'Not Applicable'
  trade_type:
    0x4f:
      id: 'outright_trade_between_two_simple_orders'
      doc: 'Outright Trade Between Two Simple Orders'
    0x53:
      id: 'strategy_match_net_level_trade'
      doc: 'Strategy Match Net Level Trade'
    0x4d:
      id: 'strategy_match_component_leg_trade'
      doc: 'Strategy Match Component Leg Trade'
    0x43:
      id: 'complex_legging_derived_net_level_trade'
      doc: 'Complex Legging Derived Net Level Trade'
    0x4c:
      id: 'complex_legging_derived_component_leg_trade'
      doc: 'Complex Legging Derived Component Leg Trade'
    0x41:
      id: 'adjusted_late_manual_trade'
      doc: 'Adjusted Late Manual Trade'

