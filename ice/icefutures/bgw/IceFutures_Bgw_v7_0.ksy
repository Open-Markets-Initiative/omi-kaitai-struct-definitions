# ---------------------------------------------------------------------
# Kaitai struct definition for: Ice IceFutures Bgw Sbe v7.0
#
# Protocol:
#   Organization: Intercontinental Exchange
#   Protocol: Binary Order Gateway
#   Encoding: Simple Binary Encoding
#   Version: 7.0
#   Date: 10/24/2025
#   Specification: ICE Binary Order and Utility Service API Message Specification - Version 2.6.3 - Final - 10.24.2025.pdf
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
  id: ice_icefutures_bgw_sbe_v7_0
  title: Ice IceFutures Bgw Sbe v7.0
  license: MIT-0
  endian: le

doc: 'Intercontinental Exchange Intercontinental Exchange Futures Binary Order Gateway Sbe v7.0'
doc-ref: https://service.ice.com/s/article/Binary-Order-API

seq:
  - id: simple_open_frame
    type: simple_open_frame_struct
    repeat: eos
    doc: 'Simple Open Frame'

types:
  simple_open_frame_struct:
    seq:
      - id: simple_open_framing_header
        type: simple_open_framing_header
        doc: 'Simple Open Framing Header'
      - id: message_header
        type: message_header
        doc: 'Ice Binary Order Gateway Sbe message header'
      - id: payload
        size: simple_open_framing_header.message_length - 25
        type:
          switch-on: message_header.template_id
          cases:
            'template_id::simple_open_framing_header_message': simple_open_framing_header_message
            'template_id::logon_request_message': logon_request_message
            'template_id::logon_report_message': logon_report_message
            'template_id::logout_request_message': logout_request_message
            'template_id::logout_report_message': logout_report_message
            'template_id::error_message': error_message
            'template_id::news_message': news_message
            'template_id::security_definition_report_strategy_message': security_definition_report_strategy_message
            'template_id::security_definition_report_message': security_definition_report_message
            'template_id::security_definition_reject_message': security_definition_reject_message
            'template_id::security_definition_request_message': security_definition_request_message
            'template_id::security_definition_report_product_message': security_definition_report_product_message
            'template_id::ip_request_message': ip_request_message
            'template_id::ip_report_message': ip_report_message
            'template_id::trader_logon_request_message': trader_logon_request_message
            'template_id::trader_logon_report_message': trader_logon_report_message
            'template_id::trader_logout_request_message': trader_logout_request_message
            'template_id::trader_logout_report_message': trader_logout_report_message
            'template_id::new_order_request_message': new_order_request_message
            'template_id::cancel_replace_request_message': cancel_replace_request_message
            'template_id::cancel_request_message': cancel_request_message
            'template_id::quote_request_message': quote_request_message
            'template_id::new_order_cross_request_message': new_order_cross_request_message
            'template_id::order_mass_cancel_request_message': order_mass_cancel_request_message
            'template_id::mass_quote_request_message': mass_quote_request_message
            'template_id::quote_cancel_request_message': quote_cancel_request_message
            'template_id::security_definition_request_create_strategy_message': security_definition_request_create_strategy_message
            'template_id::security_definition_request_create_flex_message': security_definition_request_create_flex_message
            'template_id::execution_report_new_message': execution_report_new_message
            'template_id::execution_report_modify_message': execution_report_modify_message
            'template_id::execution_report_cancel_message': execution_report_cancel_message
            'template_id::execution_report_reject_message': execution_report_reject_message
            'template_id::execution_report_snapshot_message': execution_report_snapshot_message
            'template_id::execution_report_trade_message': execution_report_trade_message
            'template_id::quote_report_message': quote_report_message
            'template_id::new_order_cross_report_message': new_order_cross_report_message
            'template_id::order_mass_cancel_report_message': order_mass_cancel_report_message
            'template_id::mass_quote_report_message': mass_quote_report_message
            'template_id::resend_request_message': resend_request_message
            'template_id::resend_report_message': resend_report_message
            'template_id::sequence_reset_message': sequence_reset_message
  simple_open_framing_header:
    seq:
      - id: message_length
        type: u2
        doc: 'messageLength'
      - id: encoding_type
        type: u2
        doc: 'encodingType'
  message_header:
    seq:
      - id: block_length
        type: u2
        doc: 'blockLength'
      - id: template_id
        type: u2
        enum: template_id
      - id: schema_id
        type: u2
      - id: version
        type: u2
      - id: sequence_id
        type: u4
        doc: 'Outbound sequence number assigned per Bgw session, reset to 1 at the start of each trading session'
      - id: send_time
        type: nanosecond_timestamp
        doc: 'UTC timestamp of when the message was sent, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT). Nanoseconds since Unix epoch'
      - id: header_flags
        type: header_flags
        doc: 'Uint8 bit set carrying possDupe and possResend indicators'
  header_flags:
    meta:
      bit-endian: le
    seq:
      - id: poss_dupe
        type: b1
        doc: 'possDupe'
      - id: poss_resend
        type: b1
        doc: 'possResend'
      - id: reserved_bits
        type: b6
        doc: 'Bits reserved for future use'
  simple_open_framing_header_message:
    seq:
      - id: framing_header
        type: framing_header
        doc: 'SimpleOpenFramingHeaderMessage'
      - id: block_extension
        size: _parent.message_header.block_length - 4
        doc: 'Bytes the stated block holds beyond the 4 this version reads'
  framing_header:
    seq:
      - id: message_length
        type: u2
        doc: 'messageLength'
      - id: encoding_type
        type: u2
        doc: 'encodingType'
  logon_request_message:
    seq:
      - id: user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'userID'
      - id: client_id
        type: s4
        doc: 'clientID'
      - id: heart_beat_interval
        type: u2_nullable
        doc: 'heartBeatInterval. Nullable, No Value = 65535'
      - id: application_name
        type: str
        size: 30
        encoding: ASCII
        doc: 'applicationName'
      - id: application_version
        type: str
        size: 50
        encoding: ASCII
        doc: 'applicationVersion'
      - id: application_vendor
        type: str
        size: 30
        encoding: ASCII
        doc: 'applicationVendor'
      - id: raw_data
        type: str
        size: 50
        encoding: ASCII
        doc: 'rawData'
      - id: ip_session_token
        type: str_50_nullable
        doc: 'ipSessionToken. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 236
        doc: 'Bytes the stated block holds beyond the 236 this version reads'
  logon_report_message:
    seq:
      - id: user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'userID'
      - id: heart_beat_interval
        type: u2_nullable
        doc: 'heartBeatInterval. Nullable, No Value = 65535'
      - id: severity_level
        type: u1_nullable
        doc: 'severityLevel. Nullable, No Value = 255'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 127
        doc: 'Bytes the stated block holds beyond the 127 this version reads'
  logout_request_message:
    seq:
      - id: user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'userID'
      - id: block_extension
        size: _parent.message_header.block_length - 20
        doc: 'Bytes the stated block holds beyond the 20 this version reads'
  logout_report_message:
    seq:
      - id: user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'userID'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 124
        doc: 'Bytes the stated block holds beyond the 124 this version reads'
  error_message:
    seq:
      - id: ref_sequence_id
        type: u4
        doc: 'refSequenceId'
      - id: severity_level
        type: u1_nullable
        doc: 'severityLevel. Nullable, No Value = 255'
      - id: supported_schema_version
        type: str
        size: 20
        encoding: ASCII
        doc: 'supportedSchemaVersion'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 129
        doc: 'Bytes the stated block holds beyond the 129 this version reads'
  news_message:
    seq:
      - id: user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'userID'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: block_extension
        size: _parent.message_header.block_length - 24
        doc: 'Bytes the stated block holds beyond the 24 this version reads'
      - id: text_var_string_16_null
        type: text_var_string_16_null
        doc: 'text data struct'
  text_var_string_16_null:
    seq:
      - id: len_text_data
        type: u2
      - id: text_data
        type: str
        size: len_text_data
        encoding: ASCII
        if: len_text_data > 0
  security_definition_report_strategy_message:
    seq:
      - id: security_req_id
        type: s4
        doc: 'securityReqID'
      - id: security_response_type
        type: u1
        enum: security_response_type
        doc: 'securityResponseType'
      - id: security_response_id
        type: s4
        doc: 'securityResponseID'
      - id: market_type_id
        type: s4
        doc: 'marketTypeID'
      - id: no_rpts
        type: s4
        doc: 'noRpts'
      - id: list_seq_no
        type: s4
        doc: 'listSeqNo'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: underlying_strategy_symbol
        type: s4
        doc: 'underlyingStrategySymbol'
      - id: maturity_date
        type: epoch_date_u2_nullable
        doc: 'maturityDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: security_trading_status
        type: u1
        enum: security_trading_status
        doc: 'securityTradingStatus'
      - id: security_sub_type
        type: s2
        doc: 'securitySubType'
      - id: exchange_silo
        type: u1
        enum: exchange_silo
        doc: 'exchangeSilo'
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'transactTime. Nanoseconds since Unix epoch'
      - id: leg_deals_suppressed
        type: u1
        enum: leg_deals_suppressed
        doc: 'legDealsSuppressed'
      - id: increment_price
        type: decimal_s8_9
        doc: 'incrementPrice. Implied decimal with scale 1e-9'
      - id: increment_qty
        type: decimal_s8_9
        doc: 'incrementQty. Implied decimal with scale 1e-9'
      - id: min_price
        type: decimal_s8_9
        doc: 'minPrice. Implied decimal with scale 1e-9'
      - id: max_price
        type: decimal_s8_9
        doc: 'maxPrice. Implied decimal with scale 1e-9'
      - id: num_of_decimal_price
        type: s1
        doc: 'numOfDecimalPrice'
      - id: num_of_decimal_qty
        type: s1
        doc: 'numOfDecimalQty'
      - id: product_id
        type: s4
        doc: 'productID'
      - id: base_num_lots
        type: s4_nullable
        doc: 'baseNumLots. Nullable, No Value = -2147483648'
      - id: denominator
        type: s4
        doc: 'denominator'
      - id: implied_type
        type: str_1_nullable
        doc: 'impliedType. Nullable, No Value = 0'
      - id: off_exchange_increment_price_optional
        type: decimal_s8_9_nullable
        doc: 'offExchangeIncrementPrice. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: off_exchange_increment_qty_optional
        type: decimal_s8_9_nullable
        doc: 'offExchangeIncrementQty. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: num_of_decimal_strike_price
        type: s1_nullable
        doc: 'numOfDecimalStrikePrice. Nullable, No Value = -128'
      - id: num_of_cycles_optional
        type: s2_nullable
        doc: 'numOfCycles. Nullable, No Value = -32768'
      - id: lot_size_multiplier_optional
        type: decimal_s8_9_nullable
        doc: 'lotSizeMultiplier. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: block_only
        type: u1_nullable
        doc: 'blockOnly. Nullable, No Value = 255'
      - id: flex_allowed
        type: u1_nullable
        doc: 'flexAllowed. Nullable, No Value = 255'
      - id: gt_allowed
        type: u1_nullable
        doc: 'gtAllowed. Nullable, No Value = 255'
      - id: mifid_regulated_market
        type: u1
        enum: mifid_regulated_market
        doc: 'mifidRegulatedMarket'
      - id: strip_type
        type: s2
        doc: 'stripType'
      - id: hub_id
        type: s4
        doc: 'hubID'
      - id: override_block_min
        type: u1_nullable
        doc: 'overrideBlockMin. Nullable, No Value = 255'
      - id: test_market_indicator
        type: u1
        enum: test_market_indicator
        doc: 'testMarketIndicator'
      - id: screen_tick_value
        type: decimal_s8_9
        doc: 'screenTickValue. Implied decimal with scale 1e-9'
      - id: block_tick_value
        type: decimal_s8_9
        doc: 'blockTickValue. Implied decimal with scale 1e-9'
      - id: block_extension
        size: _parent.message_header.block_length - 146
        doc: 'Bytes the stated block holds beyond the 146 this version reads'
      - id: security_definition_report_strategy_message_no_block_details_groups
        type: security_definition_report_strategy_message_no_block_details_groups
        doc: 'noBlockDetails Block'
      - id: security_definition_report_strategy_message_no_security_alt_i_d_groups
        type: security_definition_report_strategy_message_no_security_alt_i_d_groups
        doc: 'noSecurityAltID Block'
      - id: security_definition_report_strategy_message_no_legs_groups
        type: security_definition_report_strategy_message_no_legs_groups
        doc: 'noLegs Block'
      - id: security_id
        type: security_id
        doc: 'securityID data struct'
      - id: unit_of_measure
        type: unit_of_measure
        doc: 'unitOfMeasure data struct'
      - id: price_denomination
        type: price_denomination
        doc: 'priceDenomination data struct'
      - id: cleared_alias
        type: cleared_alias
        doc: 'clearedAlias data struct'
      - id: security_desc
        type: security_desc
        doc: 'securityDesc data struct'
      - id: price_unit
        type: price_unit
        doc: 'priceUnit data struct'
      - id: strip_name
        type: strip_name
        doc: 'stripName data struct'
      - id: hub_name
        type: hub_name
        doc: 'hubName data struct'
      - id: hub_alias
        type: hub_alias
        doc: 'hubAlias data struct'
      - id: security_exchange
        type: security_exchange
        doc: 'securityExchange data struct'
      - id: strategy_security_id
        type: strategy_security_id
        doc: 'strategySecurityID data struct'
      - id: physical_code
        type: physical_code
        doc: 'physicalCode data struct'
  security_definition_report_strategy_message_no_block_details_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: security_definition_report_strategy_message_no_block_details_group
        type: security_definition_report_strategy_message_no_block_details_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noBlockDetails'
  group_size_encoding:
    seq:
      - id: block_length
        type: u2
        doc: 'blockLength'
      - id: num_in_group
        type: u2
        doc: 'numInGroup'
  security_definition_report_strategy_message_no_block_details_group:
    seq:
      - id: block_details_block_type
        type: u1
        enum: block_details_block_type
        doc: 'blockDetailsBlockType'
      - id: block_details_trade_type
        type: str_3_nullable
        doc: 'blockDetailsTradeType. Nullable, No Value = 0'
      - id: block_details_min_qty
        type: decimal_s8_9
        doc: 'blockDetailsMinQty. Implied decimal with scale 1e-9'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 12
        doc: 'Bytes the stated block holds beyond the 12 this version reads'
  security_definition_report_strategy_message_no_security_alt_i_d_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: security_definition_report_strategy_message_no_security_alt_i_d_group
        type: security_definition_report_strategy_message_no_security_alt_i_d_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noSecurityAltID'
  security_definition_report_strategy_message_no_security_alt_i_d_group:
    seq:
      - id: security_alt_id
        type: str_30_nullable
        doc: 'ISIN of equity related market if securityAltIDSource is 4 or as required by MiFID if securityAltIDSource is U4. Nullable, No Value = 0'
      - id: security_alt_id_source
        type: str_3_nullable
        doc: 'securityAltIDSource. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 33
        doc: 'Bytes the stated block holds beyond the 33 this version reads'
  security_definition_report_strategy_message_no_legs_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: security_definition_report_strategy_message_no_legs_group
        type: security_definition_report_strategy_message_no_legs_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noLegs'
  security_definition_report_strategy_message_no_legs_group:
    seq:
      - id: leg_symbol
        type: s4
        doc: 'legSymbol'
      - id: leg_security_type
        type: u1
        enum: leg_security_type
        doc: 'legSecurityType'
      - id: leg_security_sub_type
        type: s2_nullable
        doc: 'legSecuritySubType. Nullable, No Value = -32768'
      - id: leg_side
        type: u1
        enum: leg_side
        doc: 'legSide'
      - id: leg_price
        type: decimal_s8_9_nullable
        doc: 'Required if legSecurityType is FUT. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: leg_option_delta
        type: s4_nullable
        doc: 'Required if legSecurityType is FUT or CS. Nullable, No Value = -2147483648'
      - id: leg_ratio_qty_denominator
        type: s2
        doc: 'legRatioQtyDenominator'
      - id: leg_ratio_qty_numerator
        type: s2
        doc: 'legRatioQtyNumerator'
      - id: leg_ratio_price_denominator
        type: s2
        doc: 'legRatioPriceDenominator'
      - id: leg_ratio_price_numerator
        type: s2
        doc: 'legRatioPriceNumerator'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 28
        doc: 'Bytes the stated block holds beyond the 28 this version reads'
  security_id:
    seq:
      - id: len_security_id_data
        type: u2
      - id: security_id_data
        type: str
        size: len_security_id_data
        encoding: ASCII
        if: len_security_id_data > 0
  unit_of_measure:
    seq:
      - id: len_unit_of_measure_data
        type: u2
      - id: unit_of_measure_data
        type: str
        size: len_unit_of_measure_data
        encoding: ASCII
        if: len_unit_of_measure_data > 0
  price_denomination:
    seq:
      - id: len_price_denomination_data
        type: u2
      - id: price_denomination_data
        type: str
        size: len_price_denomination_data
        encoding: ASCII
        if: len_price_denomination_data > 0
  cleared_alias:
    seq:
      - id: len_cleared_alias_data
        type: u2
      - id: cleared_alias_data
        type: str
        size: len_cleared_alias_data
        encoding: ASCII
        if: len_cleared_alias_data > 0
  security_desc:
    seq:
      - id: len_security_desc_data
        type: u2
      - id: security_desc_data
        type: str
        size: len_security_desc_data
        encoding: ASCII
        if: len_security_desc_data > 0
  price_unit:
    seq:
      - id: len_price_unit_data
        type: u2
      - id: price_unit_data
        type: str
        size: len_price_unit_data
        encoding: ASCII
        if: len_price_unit_data > 0
  strip_name:
    seq:
      - id: len_strip_name_data
        type: u2
      - id: strip_name_data
        type: str
        size: len_strip_name_data
        encoding: ASCII
        if: len_strip_name_data > 0
  hub_name:
    seq:
      - id: len_hub_name_data
        type: u2
      - id: hub_name_data
        type: str
        size: len_hub_name_data
        encoding: ASCII
        if: len_hub_name_data > 0
  hub_alias:
    seq:
      - id: len_hub_alias_data
        type: u2
      - id: hub_alias_data
        type: str
        size: len_hub_alias_data
        encoding: ASCII
        if: len_hub_alias_data > 0
  security_exchange:
    seq:
      - id: len_security_exchange_data
        type: u2
      - id: security_exchange_data
        type: str
        size: len_security_exchange_data
        encoding: ASCII
        if: len_security_exchange_data > 0
  strategy_security_id:
    seq:
      - id: len_strategy_security_id_data
        type: u2
      - id: strategy_security_id_data
        type: str
        size: len_strategy_security_id_data
        encoding: ASCII
        if: len_strategy_security_id_data > 0
  physical_code:
    seq:
      - id: len_physical_code_data
        type: u2
      - id: physical_code_data
        type: str
        size: len_physical_code_data
        encoding: ASCII
        if: len_physical_code_data > 0
  security_definition_report_message:
    seq:
      - id: security_req_id
        type: s4
        doc: 'securityReqID'
      - id: security_response_type
        type: u1
        enum: security_response_type
        doc: 'securityResponseType'
      - id: security_response_id
        type: s4
        doc: 'securityResponseID'
      - id: market_type_id
        type: s4
        doc: 'marketTypeID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: exchange_silo
        type: u1
        enum: exchange_silo
        doc: 'exchangeSilo'
      - id: no_rpts
        type: s4
        doc: 'noRpts'
      - id: list_seq_no
        type: s4
        doc: 'listSeqNo'
      - id: underlying_symbol
        type: s4
        doc: 'underlyingSymbol'
      - id: cfi_code
        type: str
        size: 12
        encoding: ASCII
        doc: 'cfiCode'
      - id: security_sub_type_optional
        type: s2_nullable
        doc: 'securitySubType. Nullable, No Value = -32768'
      - id: maturity_date
        type: epoch_date_u2_nullable
        doc: 'maturityDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: screen_last_trade_date
        type: epoch_date_u2_nullable
        doc: 'screenLastTradeDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: contract_multiplier
        type: s4
        doc: 'contractMultiplier'
      - id: start_date
        type: epoch_date_u2_nullable
        doc: 'startDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: end_date
        type: epoch_date_u2_nullable
        doc: 'endDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: put_or_call
        type: u1_nullable
        doc: 'putOrCall. Nullable, No Value = 255'
      - id: strike_price
        type: decimal_s8_9_nullable
        doc: 'strikePrice. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: security_trading_status
        type: u1
        enum: security_trading_status
        doc: 'securityTradingStatus'
      - id: currency
        type: str_12_nullable
        doc: 'currency. Nullable, No Value = 0'
      - id: settl_method
        type: u1
        enum: settl_method
        doc: 'settlMethod'
      - id: strike_exercise_style
        type: u1_nullable
        doc: 'strikeExerciseStyle. Nullable, No Value = 255'
      - id: increment_qty
        type: decimal_s8_9
        doc: 'incrementQty. Implied decimal with scale 1e-9'
      - id: increment_price
        type: decimal_s8_9
        doc: 'incrementPrice. Implied decimal with scale 1e-9'
      - id: min_price
        type: decimal_s8_9
        doc: 'minPrice. Implied decimal with scale 1e-9'
      - id: max_price
        type: decimal_s8_9
        doc: 'maxPrice. Implied decimal with scale 1e-9'
      - id: off_exchange_increment_price
        type: decimal_s8_9
        doc: 'offExchangeIncrementPrice. Implied decimal with scale 1e-9'
      - id: off_exchange_increment_qty
        type: decimal_s8_9
        doc: 'offExchangeIncrementQty. Implied decimal with scale 1e-9'
      - id: screen_tick_value
        type: decimal_s8_9
        doc: 'screenTickValue. Implied decimal with scale 1e-9'
      - id: block_tick_value
        type: decimal_s8_9
        doc: 'blockTickValue. Implied decimal with scale 1e-9'
      - id: lot_size
        type: s4
        doc: 'lotSize'
      - id: contract_size
        type: s4
        doc: 'contractSize'
      - id: num_of_decimal_price
        type: s1
        doc: 'numOfDecimalPrice'
      - id: num_of_decimal_qty
        type: s1
        doc: 'numOfDecimalQty'
      - id: granularity
        type: str
        size: 12
        encoding: ASCII
        doc: 'granularity'
      - id: base_num_lots
        type: s4_nullable
        doc: 'baseNumLots. Nullable, No Value = -2147483648'
      - id: tick_value
        type: decimal_s8_9
        doc: 'tickValue. Implied decimal with scale 1e-9'
      - id: product_id
        type: s4
        doc: 'productID'
      - id: clearable
        type: u1
        enum: clearable
        doc: 'clearable'
      - id: hedge_product_id
        type: s4_nullable
        doc: 'hedgeProductID. Nullable, No Value = -2147483648'
      - id: hedge_market_id
        type: s4_nullable
        doc: 'hedgeMarketID. Nullable, No Value = -2147483648'
      - id: hedge_only
        type: u1_nullable
        doc: 'hedgeOnly. Nullable, No Value = 255'
      - id: is_dividend_adjusted
        type: u1_nullable
        doc: 'isDividendAdjusted. Nullable, No Value = 255'
      - id: denominator
        type: s4
        doc: 'denominator'
      - id: initial_margin
        type: s4
        doc: 'initialMargin'
      - id: implied_type
        type: str_1_nullable
        doc: 'impliedType. Nullable, No Value = 0'
      - id: num_of_decimal_strike_price
        type: s1_nullable
        doc: 'numOfDecimalStrikePrice. Nullable, No Value = -128'
      - id: num_of_cycles
        type: s2
        doc: 'numOfCycles'
      - id: lot_size_multiplier
        type: decimal_s8_9
        doc: 'lotSizeMultiplier. Implied decimal with scale 1e-9'
      - id: strip_type
        type: s2
        doc: 'stripType'
      - id: strip_id
        type: s4
        doc: 'stripID'
      - id: block_only
        type: u1_nullable
        doc: 'blockOnly. Nullable, No Value = 255'
      - id: flex_allowed
        type: u1_nullable
        doc: 'flexAllowed. Nullable, No Value = 255'
      - id: gt_allowed
        type: u1_nullable
        doc: 'gtAllowed. Nullable, No Value = 255'
      - id: aon_allowed
        type: u1_nullable
        doc: 'aonAllowed. Nullable, No Value = 255'
      - id: mifid_regulated_market_optional
        type: u1_nullable
        doc: 'mifidRegulatedMarket. Nullable, No Value = 255'
      - id: flex_strike_allowed
        type: u1_nullable
        doc: 'flexStrikeAllowed. Nullable, No Value = 255'
      - id: hub_id
        type: s4
        doc: 'hubID'
      - id: override_block_min
        type: u1_nullable
        doc: 'overrideBlockMin. Nullable, No Value = 255'
      - id: test_market_indicator_optional
        type: u1_nullable
        doc: 'testMarketIndicator. Nullable, No Value = 255'
      - id: ref_sprd_product_id
        type: s4_nullable
        doc: 'refSprdProductID. Nullable, No Value = -2147483648'
      - id: market_transparency_type
        type: u1_nullable
        doc: 'marketTransparencyType. Nullable, No Value = 255'
      - id: non_commoditized_market
        type: u1_nullable
        doc: 'nonCommoditizedMarket. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.message_header.block_length - 237
        doc: 'Bytes the stated block holds beyond the 237 this version reads'
      - id: security_definition_report_message_no_block_details_groups
        type: security_definition_report_message_no_block_details_groups
        doc: 'noBlockDetails Block'
      - id: security_definition_report_message_no_security_alt_i_d_groups
        type: security_definition_report_message_no_security_alt_i_d_groups
        doc: 'noSecurityAltID Block'
      - id: security_id
        type: security_id
        doc: 'securityID data struct'
      - id: unit_of_measure
        type: unit_of_measure
        doc: 'unitOfMeasure data struct'
      - id: price_denomination
        type: price_denomination
        doc: 'priceDenomination data struct'
      - id: cleared_alias
        type: cleared_alias
        doc: 'clearedAlias data struct'
      - id: security_desc
        type: security_desc
        doc: 'securityDesc data struct'
      - id: price_unit
        type: price_unit
        doc: 'priceUnit data struct'
      - id: strip_name
        type: strip_name
        doc: 'stripName data struct'
      - id: hub_name
        type: hub_name
        doc: 'hubName data struct'
      - id: hub_alias
        type: hub_alias
        doc: 'hubAlias data struct'
      - id: security_exchange
        type: security_exchange
        doc: 'securityExchange data struct'
      - id: physical_code
        type: physical_code
        doc: 'physicalCode data struct'
      - id: home_exchange
        type: home_exchange
        doc: 'homeExchange data struct'
  security_definition_report_message_no_block_details_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: security_definition_report_message_no_block_details_group
        type: security_definition_report_message_no_block_details_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noBlockDetails'
  security_definition_report_message_no_block_details_group:
    seq:
      - id: block_details_block_type
        type: u1
        enum: block_details_block_type
        doc: 'blockDetailsBlockType'
      - id: block_details_trade_type
        type: str_3_nullable
        doc: 'blockDetailsTradeType. Nullable, No Value = 0'
      - id: block_details_min_qty
        type: decimal_s8_9
        doc: 'blockDetailsMinQty. Implied decimal with scale 1e-9'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 12
        doc: 'Bytes the stated block holds beyond the 12 this version reads'
  security_definition_report_message_no_security_alt_i_d_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: security_definition_report_message_no_security_alt_i_d_group
        type: security_definition_report_message_no_security_alt_i_d_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noSecurityAltID'
  security_definition_report_message_no_security_alt_i_d_group:
    seq:
      - id: security_alt_id
        type: str_30_nullable
        doc: 'ISIN of equity related market if securityAltIDSource is 4 or as required by MiFID if securityAltIDSource is U4. Nullable, No Value = 0'
      - id: security_alt_id_source
        type: str_3_nullable
        doc: 'securityAltIDSource. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 33
        doc: 'Bytes the stated block holds beyond the 33 this version reads'
  home_exchange:
    seq:
      - id: len_home_exchange_data
        type: u2
      - id: home_exchange_data
        type: str
        size: len_home_exchange_data
        encoding: ASCII
        if: len_home_exchange_data > 0
  security_definition_reject_message:
    seq:
      - id: security_req_id
        type: s4
        doc: 'securityReqID'
      - id: security_response_type
        type: u1
        enum: security_response_type
        doc: 'securityResponseType'
      - id: security_request_type
        type: u1
        enum: security_request_type
        doc: 'securityRequestType'
      - id: market_type_id
        type: s4
        doc: 'marketTypeID'
      - id: security_type_optional
        type: u1_nullable
        doc: 'securityType. Nullable, No Value = 255'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 115
        doc: 'Bytes the stated block holds beyond the 115 this version reads'
  security_definition_request_message:
    seq:
      - id: security_req_id
        type: s4
        doc: 'securityReqID'
      - id: security_request_type
        type: u1
        enum: security_request_type
        doc: 'securityRequestType'
      - id: market_type_id
        type: s4
        doc: 'marketTypeID'
      - id: block_extension
        size: _parent.message_header.block_length - 9
        doc: 'Bytes the stated block holds beyond the 9 this version reads'
  security_definition_report_product_message:
    seq:
      - id: security_req_id
        type: s4
        doc: 'securityReqID'
      - id: security_response_type
        type: u1
        enum: security_response_type
        doc: 'securityResponseType'
      - id: security_response_id
        type: s4
        doc: 'securityResponseID'
      - id: market_type_id
        type: s4
        doc: 'marketTypeID'
      - id: no_rpts
        type: s4
        doc: 'noRpts'
      - id: list_seq_no
        type: s4
        doc: 'listSeqNo'
      - id: product_id
        type: s4
        doc: 'productID'
      - id: product_type
        type: str_12_nullable
        doc: 'productType. Nullable, No Value = 0'
      - id: mifid_regulated_market
        type: u1
        enum: mifid_regulated_market
        doc: 'mifidRegulatedMarket'
      - id: test_market_indicator
        type: u1
        enum: test_market_indicator
        doc: 'testMarketIndicator'
      - id: stops_allowed
        type: u1_nullable
        doc: 'stopsAllowed. Nullable, No Value = 255'
      - id: options_allowed
        type: u1_nullable
        doc: 'optionsAllowed. Nullable, No Value = 255'
      - id: uds_options_allowed
        type: u1_nullable
        doc: 'udsOptionsAllowed. Nullable, No Value = 255'
      - id: uds_futures_allowed
        type: u1_nullable
        doc: 'udsFuturesAllowed. Nullable, No Value = 255'
      - id: mass_quotes_allowed
        type: u1_nullable
        doc: 'massQuotesAllowed. Nullable, No Value = 255'
      - id: rfq_futures_allowed
        type: u1_nullable
        doc: 'rfqFuturesAllowed. Nullable, No Value = 255'
      - id: rfq_options_allowed
        type: u1_nullable
        doc: 'rfqOptionsAllowed. Nullable, No Value = 255'
      - id: crossing_order_futures_allowed
        type: u1_nullable
        doc: 'crossingOrderFuturesAllowed. Nullable, No Value = 255'
      - id: crossing_order_options_allowed
        type: u1_nullable
        doc: 'crossingOrderOptionsAllowed. Nullable, No Value = 255'
      - id: self_block_allowed
        type: u1_nullable
        doc: 'selfBlockAllowed. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.message_header.block_length - 49
        doc: 'Bytes the stated block holds beyond the 49 this version reads'
      - id: product_name
        type: product_name
        doc: 'productName data struct'
      - id: product_desc
        type: product_desc
        doc: 'productDesc data struct'
      - id: product_group
        type: product_group
        doc: 'productGroup data struct'
  product_name:
    seq:
      - id: len_product_name_data
        type: u2
      - id: product_name_data
        type: str
        size: len_product_name_data
        encoding: ASCII
        if: len_product_name_data > 0
  product_desc:
    seq:
      - id: len_product_desc_data
        type: u2
      - id: product_desc_data
        type: str
        size: len_product_desc_data
        encoding: ASCII
        if: len_product_desc_data > 0
  product_group:
    seq:
      - id: len_product_group_data
        type: u2
      - id: product_group_data
        type: str
        size: len_product_group_data
        encoding: ASCII
        if: len_product_group_data > 0
  ip_request_message:
    seq:
      - id: client_id
        type: s4
        doc: 'clientID'
      - id: block_extension
        size: _parent.message_header.block_length - 4
        doc: 'Bytes the stated block holds beyond the 4 this version reads'
      - id: i_p_request_message_no_users_groups
        type: i_p_request_message_no_users_groups
        doc: 'noUsers Block'
  i_p_request_message_no_users_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: i_p_request_message_no_users_group
        type: i_p_request_message_no_users_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noUsers'
  i_p_request_message_no_users_group:
    seq:
      - id: user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'userID'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 20
        doc: 'Bytes the stated block holds beyond the 20 this version reads'
  ip_report_message:
    seq:
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 104
        doc: 'Bytes the stated block holds beyond the 104 this version reads'
      - id: i_p_report_message_no_users_groups
        type: i_p_report_message_no_users_groups
        doc: 'noUsers Block'
  i_p_report_message_no_users_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: i_p_report_message_no_users_group
        type: i_p_report_message_no_users_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noUsers'
  i_p_report_message_no_users_group:
    seq:
      - id: user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'userID'
      - id: success
        type: u1_nullable
        doc: 'success. Nullable, No Value = 255'
      - id: ip_address
        type: str_15_nullable
        doc: 'ipAddress. Nullable, No Value = 0'
      - id: port
        type: s2_nullable
        doc: 'port. Nullable, No Value = -32768'
      - id: ip_session_token
        type: str_50_nullable
        doc: 'ipSessionToken. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 88
        doc: 'Bytes the stated block holds beyond the 88 this version reads'
  trader_logon_request_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: direct_electronic_access
        type: u1_nullable
        doc: 'directElectronicAccess. Nullable, No Value = 255'
      - id: trading_capacity
        type: u1_nullable
        doc: 'tradingCapacity. Nullable, No Value = 255'
      - id: liquidity_provision
        type: u1_nullable
        doc: 'liquidityProvision. Nullable, No Value = 255'
      - id: commodity_deriv_indicator
        type: u1_nullable
        doc: 'commodityDerivIndicator. Nullable, No Value = 255'
      - id: investment_decision
        type: s8_nullable
        doc: 'investmentDecision. Nullable, No Value = -9223372036854775808'
      - id: execution_decision
        type: s8_nullable
        doc: 'executionDecision. Nullable, No Value = -9223372036854775808'
      - id: client_id_code
        type: s8_nullable
        doc: 'clientIDCode. Nullable, No Value = -9223372036854775808'
      - id: mifid_id
        type: s8_nullable
        doc: 'mifidID. Nullable, No Value = -9223372036854775808'
      - id: raw_data
        type: str
        size: 50
        encoding: ASCII
        doc: 'rawData'
      - id: block_extension
        size: _parent.message_header.block_length - 106
        doc: 'Bytes the stated block holds beyond the 106 this version reads'
  trader_logon_report_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: client_id
        type: s4
        doc: 'clientID'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 128
        doc: 'Bytes the stated block holds beyond the 128 this version reads'
  trader_logout_request_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: block_extension
        size: _parent.message_header.block_length - 20
        doc: 'Bytes the stated block holds beyond the 20 this version reads'
  trader_logout_report_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 124
        doc: 'Bytes the stated block holds beyond the 124 this version reads'
  new_order_request_message:
    seq:
      - id: price_optional
        type: decimal_s8_9_nullable
        doc: 'price. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: order_qty
        type: decimal_s8_9
        doc: 'orderQty. Implied decimal with scale 1e-9'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'timeInForce'
      - id: side
        type: u1
        enum: side
        doc: 'side'
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'ordType'
      - id: manual_order_indicator
        type: u1_nullable
        doc: 'manualOrderIndicator. Nullable, No Value = 255'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: max_show
        type: decimal_s8_9_nullable
        doc: 'maxShow. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: stop_px
        type: decimal_s8_9_nullable
        doc: 'stopPx. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: give_up_clearing_firm
        type: s4_nullable
        doc: 'giveUpClearingFirm. Nullable, No Value = -2147483648'
      - id: clearing_firm
        type: s4
        doc: 'clearingFirm'
      - id: self_match_prevention_id
        type: s8_nullable
        doc: 'selfMatchPreventionID. Nullable, No Value = -9223372036854775808'
      - id: expire_date
        type: epoch_date_u2_nullable
        doc: 'expireDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: self_match_prevention_instruction
        type: u1
        enum: self_match_prevention_instruction
        doc: 'selfMatchPreventionInstruction. Nullable, No Value = 0'
      - id: exec_inst
        type: u1
        enum: exec_inst
        doc: 'execInst. Nullable, No Value = 0'
      - id: direct_electronic_access
        type: u1_nullable
        doc: 'directElectronicAccess. Nullable, No Value = 255'
      - id: trading_capacity
        type: u1_nullable
        doc: 'tradingCapacity. Nullable, No Value = 255'
      - id: liquidity_provision
        type: u1_nullable
        doc: 'liquidityProvision. Nullable, No Value = 255'
      - id: commodity_deriv_indicator
        type: u1_nullable
        doc: 'commodityDerivIndicator. Nullable, No Value = 255'
      - id: investment_decision
        type: s8_nullable
        doc: 'investmentDecision. Nullable, No Value = -9223372036854775808'
      - id: execution_decision
        type: s8_nullable
        doc: 'executionDecision. Nullable, No Value = -9223372036854775808'
      - id: client_id_code
        type: s8_nullable
        doc: 'clientIDCode. Nullable, No Value = -9223372036854775808'
      - id: mifid_id
        type: s8_nullable
        doc: 'mifidID. Nullable, No Value = -9223372036854775808'
      - id: cust_order_handling_inst
        type: u1
        enum: cust_order_handling_inst
        doc: 'custOrderHandlingInst. Nullable, No Value = 0'
      - id: position_effect
        type: u1
        enum: position_effect
        doc: 'positionEffect. Nullable, No Value = 0'
      - id: alloc_handl_inst
        type: u1
        enum: alloc_handl_inst
        doc: 'allocHandlInst. Nullable, No Value = 0'
      - id: price_type
        type: u1_nullable
        doc: 'priceType. Nullable, No Value = 255'
      - id: clearing_account
        type: str
        size: 14
        encoding: ASCII
        doc: 'clearingAccount'
      - id: customer_account_ref_id
        type: str_12_nullable
        doc: 'customerAccountRefID. Nullable, No Value = 0'
      - id: memo
        type: str_30_nullable
        doc: 'memo. Nullable, No Value = 0'
      - id: allocation_account
        type: str_20_nullable
        doc: 'allocationAccount. Nullable, No Value = 0'
      - id: on_behalf_of_comp_id
        type: str_41_nullable
        doc: 'onBehalfOfCompId. Nullable, No Value = 0'
      - id: on_behalf_of_sub_id
        type: str
        size: 41
        encoding: ASCII
        doc: 'onBehalfOfSubID'
      - id: on_behalf_of_location_id
        type: str
        size: 41
        encoding: ASCII
        doc: 'onBehalfOfLocationID'
      - id: block_extension
        size: _parent.message_header.block_length - 327
        doc: 'Bytes the stated block holds beyond the 327 this version reads'
  cancel_replace_request_message:
    seq:
      - id: price_optional
        type: decimal_s8_9_nullable
        doc: 'price. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: order_qty
        type: decimal_s8_9
        doc: 'orderQty. Implied decimal with scale 1e-9'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'timeInForce'
      - id: side
        type: u1
        enum: side
        doc: 'side'
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'ordType'
      - id: manual_order_indicator
        type: u1_nullable
        doc: 'manualOrderIndicator. Nullable, No Value = 255'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: orig_cl_ord_id
        type: s8
        doc: 'origClOrdID'
      - id: max_show
        type: decimal_s8_9_nullable
        doc: 'maxShow. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: stop_px
        type: decimal_s8_9_nullable
        doc: 'stopPx. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: give_up_clearing_firm
        type: s4_nullable
        doc: 'giveUpClearingFirm. Nullable, No Value = -2147483648'
      - id: clearing_firm
        type: s4
        doc: 'clearingFirm'
      - id: self_match_prevention_id
        type: s8_nullable
        doc: 'selfMatchPreventionID. Nullable, No Value = -9223372036854775808'
      - id: expire_date
        type: epoch_date_u2_nullable
        doc: 'expireDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: self_match_prevention_instruction
        type: u1
        enum: self_match_prevention_instruction
        doc: 'selfMatchPreventionInstruction. Nullable, No Value = 0'
      - id: exec_inst
        type: u1
        enum: exec_inst
        doc: 'execInst. Nullable, No Value = 0'
      - id: direct_electronic_access
        type: u1_nullable
        doc: 'directElectronicAccess. Nullable, No Value = 255'
      - id: trading_capacity
        type: u1_nullable
        doc: 'tradingCapacity. Nullable, No Value = 255'
      - id: liquidity_provision
        type: u1_nullable
        doc: 'liquidityProvision. Nullable, No Value = 255'
      - id: commodity_deriv_indicator
        type: u1_nullable
        doc: 'commodityDerivIndicator. Nullable, No Value = 255'
      - id: investment_decision
        type: s8_nullable
        doc: 'investmentDecision. Nullable, No Value = -9223372036854775808'
      - id: execution_decision
        type: s8_nullable
        doc: 'executionDecision. Nullable, No Value = -9223372036854775808'
      - id: client_id_code
        type: s8_nullable
        doc: 'clientIDCode. Nullable, No Value = -9223372036854775808'
      - id: mifid_id
        type: s8_nullable
        doc: 'mifidID. Nullable, No Value = -9223372036854775808'
      - id: alloc_handl_inst
        type: u1
        enum: alloc_handl_inst
        doc: 'allocHandlInst. Nullable, No Value = 0'
      - id: price_type
        type: u1_nullable
        doc: 'priceType. Nullable, No Value = 255'
      - id: clearing_account
        type: str
        size: 14
        encoding: ASCII
        doc: 'clearingAccount'
      - id: customer_account_ref_id
        type: str_12_nullable
        doc: 'customerAccountRefID. Nullable, No Value = 0'
      - id: memo
        type: str_30_nullable
        doc: 'memo. Nullable, No Value = 0'
      - id: allocation_account
        type: str_20_nullable
        doc: 'allocationAccount. Nullable, No Value = 0'
      - id: on_behalf_of_comp_id
        type: str_41_nullable
        doc: 'onBehalfOfCompId. Nullable, No Value = 0'
      - id: on_behalf_of_sub_id
        type: str
        size: 41
        encoding: ASCII
        doc: 'onBehalfOfSubID'
      - id: on_behalf_of_location_id
        type: str
        size: 41
        encoding: ASCII
        doc: 'onBehalfOfLocationID'
      - id: block_extension
        size: _parent.message_header.block_length - 333
        doc: 'Bytes the stated block holds beyond the 333 this version reads'
  cancel_request_message:
    seq:
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: orig_cl_ord_id
        type: s8
        doc: 'origClOrdID'
      - id: side
        type: u1
        enum: side
        doc: 'side'
      - id: block_extension
        size: _parent.message_header.block_length - 41
        doc: 'Bytes the stated block holds beyond the 41 this version reads'
  quote_request_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: side_optional
        type: u1_nullable
        doc: 'side. Nullable, No Value = 255'
      - id: order_qty_optional
        type: decimal_s8_9_nullable
        doc: 'orderQty. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: rfq_req_id
        type: s8
        doc: 'rfqReqID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: clearing_firm_optional
        type: s4_nullable
        doc: 'clearingFirm. Nullable, No Value = -2147483648'
      - id: clearing_account_optional
        type: str_14_nullable
        doc: 'clearingAccount. Nullable, No Value = 0'
      - id: on_behalf_of_comp_id
        type: str_41_nullable
        doc: 'onBehalfOfCompId. Nullable, No Value = 0'
      - id: on_behalf_of_sub_id
        type: str
        size: 41
        encoding: ASCII
        doc: 'onBehalfOfSubID'
      - id: on_behalf_of_location_id
        type: str
        size: 41
        encoding: ASCII
        doc: 'onBehalfOfLocationID'
      - id: block_extension
        size: _parent.message_header.block_length - 182
        doc: 'Bytes the stated block holds beyond the 182 this version reads'
  new_order_cross_request_message:
    seq:
      - id: price
        type: decimal_s8_9
        doc: 'price. Implied decimal with scale 1e-9'
      - id: order_qty
        type: decimal_s8_9
        doc: 'orderQty. Implied decimal with scale 1e-9'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'ordType'
      - id: cross_id
        type: s8
        doc: 'crossID'
      - id: cross_type
        type: u1
        enum: cross_type
        doc: 'crossType'
      - id: trade_type
        type: str_3_nullable
        doc: 'tradeType. Nullable, No Value = 0'
      - id: exec_inst
        type: u1
        enum: exec_inst
        doc: 'execInst. Nullable, No Value = 0'
      - id: price_type
        type: u1_nullable
        doc: 'priceType. Nullable, No Value = 255'
      - id: bypass_mqr
        type: u1_nullable
        doc: 'bypassMQR. Nullable, No Value = 255'
      - id: hedge_only
        type: u1_nullable
        doc: 'hedgeOnly. Nullable, No Value = 255'
      - id: benchmark_price
        type: decimal_s8_9_nullable
        doc: 'benchmarkPrice. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: bench_mark_price_type
        type: u1_nullable
        doc: 'benchMarkPriceType. Nullable, No Value = 255'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'timeInForce'
      - id: transact_details
        type: str_100_nullable
        doc: 'transactDetails. Nullable, No Value = 0'
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'transactTime. Nanoseconds since Unix epoch'
      - id: block_extension
        size: _parent.message_header.block_length - 175
        doc: 'Bytes the stated block holds beyond the 175 this version reads'
      - id: new_order_cross_request_message_no_sides_groups
        type: new_order_cross_request_message_no_sides_groups
        doc: 'noSides Block'
      - id: new_order_cross_request_message_no_legs_groups
        type: new_order_cross_request_message_no_legs_groups
        doc: 'noLegs Block'
  new_order_cross_request_message_no_sides_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: new_order_cross_request_message_no_sides_group
        type: new_order_cross_request_message_no_sides_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noSides'
  new_order_cross_request_message_no_sides_group:
    seq:
      - id: side
        type: u1
        enum: side
        doc: 'side'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: give_up_clearing_firm
        type: s4_nullable
        doc: 'giveUpClearingFirm. Nullable, No Value = -2147483648'
      - id: clearing_firm
        type: s4
        doc: 'clearingFirm'
      - id: direct_electronic_access
        type: u1_nullable
        doc: 'directElectronicAccess. Nullable, No Value = 255'
      - id: trading_capacity
        type: u1_nullable
        doc: 'tradingCapacity. Nullable, No Value = 255'
      - id: liquidity_provision
        type: u1_nullable
        doc: 'liquidityProvision. Nullable, No Value = 255'
      - id: commodity_deriv_indicator
        type: u1_nullable
        doc: 'commodityDerivIndicator. Nullable, No Value = 255'
      - id: investment_decision
        type: s8_nullable
        doc: 'investmentDecision. Nullable, No Value = -9223372036854775808'
      - id: execution_decision
        type: s8_nullable
        doc: 'executionDecision. Nullable, No Value = -9223372036854775808'
      - id: client_id_code
        type: s8_nullable
        doc: 'clientIDCode. Nullable, No Value = -9223372036854775808'
      - id: mifid_id
        type: s8_nullable
        doc: 'mifidID. Nullable, No Value = -9223372036854775808'
      - id: self_match_prevention_id
        type: s8_nullable
        doc: 'selfMatchPreventionID. Nullable, No Value = -9223372036854775808'
      - id: self_match_prevention_instruction
        type: u1
        enum: self_match_prevention_instruction
        doc: 'selfMatchPreventionInstruction. Nullable, No Value = 0'
      - id: manual_order_indicator
        type: u1_nullable
        doc: 'manualOrderIndicator. Nullable, No Value = 255'
      - id: cust_order_handling_inst
        type: u1
        enum: cust_order_handling_inst
        doc: 'custOrderHandlingInst. Nullable, No Value = 0'
      - id: position_effect
        type: u1
        enum: position_effect
        doc: 'positionEffect. Nullable, No Value = 0'
      - id: alloc_handl_inst
        type: u1
        enum: alloc_handl_inst
        doc: 'allocHandlInst. Nullable, No Value = 0'
      - id: clearing_account
        type: str
        size: 14
        encoding: ASCII
        doc: 'clearingAccount'
      - id: customer_account_ref_id
        type: str_12_nullable
        doc: 'customerAccountRefID. Nullable, No Value = 0'
      - id: memo
        type: str_30_nullable
        doc: 'memo. Nullable, No Value = 0'
      - id: allocation_account
        type: str_20_nullable
        doc: 'allocationAccount. Nullable, No Value = 0'
      - id: on_behalf_of_comp_id
        type: str_41_nullable
        doc: 'onBehalfOfCompId. Nullable, No Value = 0'
      - id: on_behalf_of_sub_id
        type: str
        size: 41
        encoding: ASCII
        doc: 'onBehalfOfSubID'
      - id: on_behalf_of_location_id
        type: str
        size: 41
        encoding: ASCII
        doc: 'onBehalfOfLocationID'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 265
        doc: 'Bytes the stated block holds beyond the 265 this version reads'
  new_order_cross_request_message_no_legs_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: new_order_cross_request_message_no_legs_group
        type: new_order_cross_request_message_no_legs_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noLegs'
  new_order_cross_request_message_no_legs_group:
    seq:
      - id: leg_symbol_optional
        type: s4_nullable
        doc: 'legSymbol. Nullable, No Value = -2147483648'
      - id: leg_security_id_source
        type: s1_nullable
        doc: 'legSecurityIDSource. Nullable, No Value = -128'
      - id: leg_opt_attribute
        type: s4_nullable
        doc: 'legOptAttribute. Nullable, No Value = -2147483648'
      - id: leg_qty
        type: decimal_s8_9_nullable
        doc: 'legQty. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: leg_price
        type: decimal_s8_9_nullable
        doc: 'Required if legSecurityType is FUT. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: leg_security_type
        type: u1
        enum: leg_security_type
        doc: 'legSecurityType'
      - id: leg_memo_field
        type: str_12_nullable
        doc: 'legMemoField. Nullable, No Value = 0'
      - id: leg_security_id
        type: str_75_nullable
        doc: 'legSecurityID. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 113
        doc: 'Bytes the stated block holds beyond the 113 this version reads'
  order_mass_cancel_request_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: ord_type_optional
        type: u1_nullable
        doc: 'ordType. Nullable, No Value = 255'
      - id: side_optional
        type: u1_nullable
        doc: 'side. Nullable, No Value = 255'
      - id: symbol_optional
        type: s4_nullable
        doc: 'symbol. Nullable, No Value = -2147483648'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: market_type_i_d_optional
        type: s4_nullable
        doc: 'marketTypeID. Nullable, No Value = -2147483648'
      - id: price_optional
        type: decimal_s8_9_nullable
        doc: 'price. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: mass_cancel_request_type
        type: u1
        enum: mass_cancel_request_type
        doc: 'massCancelRequestType'
      - id: time_in_force_optional
        type: u1_nullable
        doc: 'timeInForce. Nullable, No Value = 255'
      - id: on_behalf_of_sub_i_d_optional
        type: str_41_nullable
        doc: 'onBehalfOfSubID. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 89
        doc: 'Bytes the stated block holds beyond the 89 this version reads'
  mass_quote_request_message:
    seq:
      - id: quote_id
        type: s8
        doc: 'quoteID'
      - id: risk_protection_reset
        type: u1_nullable
        doc: 'riskProtectionReset. Nullable, No Value = 255'
      - id: self_match_prevention_id
        type: s8_nullable
        doc: 'selfMatchPreventionID. Nullable, No Value = -9223372036854775808'
      - id: self_match_prevention_instruction
        type: u1
        enum: self_match_prevention_instruction
        doc: 'selfMatchPreventionInstruction. Nullable, No Value = 0'
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: direct_electronic_access
        type: u1_nullable
        doc: 'directElectronicAccess. Nullable, No Value = 255'
      - id: trading_capacity
        type: u1_nullable
        doc: 'tradingCapacity. Nullable, No Value = 255'
      - id: liquidity_provision
        type: u1_nullable
        doc: 'liquidityProvision. Nullable, No Value = 255'
      - id: commodity_deriv_indicator
        type: u1_nullable
        doc: 'commodityDerivIndicator. Nullable, No Value = 255'
      - id: investment_decision
        type: s8_nullable
        doc: 'investmentDecision. Nullable, No Value = -9223372036854775808'
      - id: execution_decision
        type: s8_nullable
        doc: 'executionDecision. Nullable, No Value = -9223372036854775808'
      - id: client_id_code
        type: s8_nullable
        doc: 'clientIDCode. Nullable, No Value = -9223372036854775808'
      - id: mifid_id
        type: s8_nullable
        doc: 'mifidID. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.message_header.block_length - 74
        doc: 'Bytes the stated block holds beyond the 74 this version reads'
      - id: mass_quote_request_message_no_quote_sets_groups
        type: mass_quote_request_message_no_quote_sets_groups
        doc: 'noQuoteSets Block'
  mass_quote_request_message_no_quote_sets_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: mass_quote_request_message_no_quote_sets_group
        type: mass_quote_request_message_no_quote_sets_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noQuoteSets'
  mass_quote_request_message_no_quote_sets_group:
    seq:
      - id: quote_set_id
        type: s4
        doc: 'quoteSetID'
      - id: underlying_symbol
        type: s4
        doc: 'underlyingSymbol'
      - id: quote_entry_id
        type: s4
        doc: 'quoteEntryID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: bid_px
        type: decimal_s8_9
        doc: 'bidPx. Implied decimal with scale 1e-9'
      - id: offer_px
        type: decimal_s8_9
        doc: 'offerPx. Implied decimal with scale 1e-9'
      - id: bid_sz
        type: decimal_s8_9
        doc: 'bidSz. Implied decimal with scale 1e-9'
      - id: offer_sz
        type: decimal_s8_9
        doc: 'offerSz. Implied decimal with scale 1e-9'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 48
        doc: 'Bytes the stated block holds beyond the 48 this version reads'
  quote_cancel_request_message:
    seq:
      - id: quote_id
        type: s8
        doc: 'quoteID'
      - id: quote_cancel_type
        type: u1
        enum: quote_cancel_type
        doc: 'quoteCancelType'
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: block_extension
        size: _parent.message_header.block_length - 29
        doc: 'Bytes the stated block holds beyond the 29 this version reads'
      - id: quote_cancel_request_message_no_quote_entries_groups
        type: quote_cancel_request_message_no_quote_entries_groups
        doc: 'noQuoteEntries Block'
  quote_cancel_request_message_no_quote_entries_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: quote_cancel_request_message_no_quote_entries_group
        type: quote_cancel_request_message_no_quote_entries_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noQuoteEntries'
  quote_cancel_request_message_no_quote_entries_group:
    seq:
      - id: underlying_symbol_optional
        type: s4_nullable
        doc: 'underlyingSymbol. Nullable, No Value = -2147483648'
      - id: underlying_security_id
        type: s4_nullable
        doc: 'underlyingSecurityID. Nullable, No Value = -2147483648'
      - id: underlying_product
        type: s4_nullable
        doc: 'underlyingProduct. Nullable, No Value = -2147483648'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 12
        doc: 'Bytes the stated block holds beyond the 12 this version reads'
  security_definition_request_create_strategy_message:
    seq:
      - id: security_req_id
        type: s4
        doc: 'securityReqID'
      - id: security_request_type
        type: u1
        enum: security_request_type
        doc: 'securityRequestType'
      - id: market_type_id
        type: s4
        doc: 'marketTypeID'
      - id: security_sub_type_optional
        type: s2_nullable
        doc: 'securitySubType. Nullable, No Value = -32768'
      - id: product_i_d_optional
        type: s4_nullable
        doc: 'productID. Nullable, No Value = -2147483648'
      - id: start_date
        type: epoch_date_u2_nullable
        doc: 'startDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: end_date
        type: epoch_date_u2_nullable
        doc: 'endDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: security_type
        type: u1
        enum: security_type
        doc: 'securityType'
      - id: block_extension
        size: _parent.message_header.block_length - 20
        doc: 'Bytes the stated block holds beyond the 20 this version reads'
      - id: security_definition_request_create_strategy_message_no_legs_groups
        type: security_definition_request_create_strategy_message_no_legs_groups
        doc: 'noLegs Block'
  security_definition_request_create_strategy_message_no_legs_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: security_definition_request_create_strategy_message_no_legs_group
        type: security_definition_request_create_strategy_message_no_legs_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noLegs'
  security_definition_request_create_strategy_message_no_legs_group:
    seq:
      - id: leg_symbol
        type: s4
        doc: 'legSymbol'
      - id: leg_security_type
        type: u1
        enum: leg_security_type
        doc: 'legSecurityType'
      - id: leg_side
        type: u1
        enum: leg_side
        doc: 'legSide'
      - id: leg_ratio_qty_denominator_optional
        type: s2_nullable
        doc: 'Required if legSecurityType is OPT or FUT. Nullable, No Value = -32768'
      - id: leg_ratio_qty_numerator_optional
        type: s2_nullable
        doc: 'Required if legSecurityType is OPT or FUT. Nullable, No Value = -32768'
      - id: leg_price
        type: decimal_s8_9_nullable
        doc: 'Required if legSecurityType is FUT. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: leg_option_delta
        type: s4_nullable
        doc: 'Required if legSecurityType is FUT or CS. Nullable, No Value = -2147483648'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 22
        doc: 'Bytes the stated block holds beyond the 22 this version reads'
  security_definition_request_create_flex_message:
    seq:
      - id: security_req_id
        type: s4
        doc: 'securityReqID'
      - id: security_request_type
        type: u1
        enum: security_request_type
        doc: 'securityRequestType'
      - id: market_type_id
        type: s4
        doc: 'marketTypeID'
      - id: security_type
        type: u1
        enum: security_type
        doc: 'securityType'
      - id: maturity_date
        type: epoch_date_u2_nullable
        doc: 'maturityDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: product_i_d_optional
        type: s4_nullable
        doc: 'productID. Nullable, No Value = -2147483648'
      - id: symbol_optional
        type: s4_nullable
        doc: 'symbol. Nullable, No Value = -2147483648'
      - id: strike_price
        type: decimal_s8_9_nullable
        doc: 'strikePrice. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: block_extension
        size: _parent.message_header.block_length - 28
        doc: 'Bytes the stated block holds beyond the 28 this version reads'
  execution_report_new_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: exec_i_d_order_exec_id
        type: exec_i_d_order_exec_id
        doc: 'ExecutionReport_NewMessage'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'ordType'
      - id: side
        type: u1
        enum: side
        doc: 'side'
      - id: orig_order_id
        type: orig_order_id
        doc: 'ExecutionReport_NewMessage'
      - id: leaves_qty
        type: decimal_s8_9
        doc: 'leavesQty. Implied decimal with scale 1e-9'
      - id: price_optional
        type: decimal_s8_9_nullable
        doc: 'price. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: me_acceptance_time
        type: nanosecond_timestamp
        doc: 'meAcceptanceTime. Nanoseconds since Unix epoch'
      - id: time_priority
        type: nanosecond_timestamp
        doc: 'timePriority. Nanoseconds since Unix epoch'
      - id: order_status
        type: u1_nullable
        doc: 'orderStatus. Nullable, No Value = 255'
      - id: memo
        type: str_30_nullable
        doc: 'memo. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 133
        doc: 'Bytes the stated block holds beyond the 133 this version reads'
  exec_i_d_order_exec_id:
    seq:
      - id: system_id
        type: s8
        doc: 'systemID'
      - id: system_sequence_id
        type: s4
        doc: 'systemSequenceID'
      - id: transact_time_utc_timestamp
        type: nanosecond_timestamp
        doc: 'transactTime. Nanoseconds since Unix epoch'
  orig_order_id:
    seq:
      - id: original_system_id
        type: s8
        doc: 'originalSystemID'
      - id: original_creation_timestamp
        type: u8
        doc: 'originalCreationTimestamp'
  execution_report_modify_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: exec_i_d_order_exec_id
        type: exec_i_d_order_exec_id
        doc: 'ExecutionReport_NewMessage'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'ordType'
      - id: side
        type: u1
        enum: side
        doc: 'side'
      - id: orig_order_id
        type: orig_order_id
        doc: 'ExecutionReport_NewMessage'
      - id: orig_cl_ord_i_d_optional
        type: s8_nullable
        doc: 'origClOrdID. Nullable, No Value = -9223372036854775808'
      - id: leaves_qty
        type: decimal_s8_9
        doc: 'leavesQty. Implied decimal with scale 1e-9'
      - id: cum_qty
        type: decimal_s8_9
        doc: 'cumQty. Implied decimal with scale 1e-9'
      - id: price_optional
        type: decimal_s8_9_nullable
        doc: 'price. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: me_acceptance_time
        type: nanosecond_timestamp
        doc: 'meAcceptanceTime. Nanoseconds since Unix epoch'
      - id: time_priority
        type: nanosecond_timestamp
        doc: 'timePriority. Nanoseconds since Unix epoch'
      - id: exec_type
        type: u1
        enum: exec_type
        doc: 'execType'
      - id: order_status
        type: u1_nullable
        doc: 'orderStatus. Nullable, No Value = 255'
      - id: order_state
        type: u1_nullable
        doc: 'orderState. Nullable, No Value = 255'
      - id: exec_restatement_reason
        type: u1_nullable
        doc: 'execRestatementReason. Nullable, No Value = 255'
      - id: order_modification_flags
        type: order_modification_flags
        doc: 'OrderFlags bit set'
      - id: memo
        type: str_30_nullable
        doc: 'memo. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 153
        doc: 'Bytes the stated block holds beyond the 153 this version reads'
  order_modification_flags:
    meta:
      bit-endian: le
    seq:
      - id: stop_limit_price_changed
        type: b1
        doc: 'stopLimitPriceChanged'
      - id: stop_elected
        type: b1
        doc: 'stopElected'
      - id: reserved_3_to_8
        type: b6
        doc: '6 reserved bits'
  execution_report_cancel_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: exec_i_d_order_exec_id
        type: exec_i_d_order_exec_id
        doc: 'ExecutionReport_NewMessage'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'ordType'
      - id: side
        type: u1
        enum: side
        doc: 'side'
      - id: orig_order_id
        type: orig_order_id
        doc: 'ExecutionReport_NewMessage'
      - id: orig_cl_ord_i_d_optional
        type: s8_nullable
        doc: 'origClOrdID. Nullable, No Value = -9223372036854775808'
      - id: me_acceptance_time
        type: nanosecond_timestamp
        doc: 'meAcceptanceTime. Nanoseconds since Unix epoch'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: cancel_reason
        type: u1_nullable
        doc: 'cancelReason. Nullable, No Value = 255'
      - id: cross_i_d_optional
        type: s8_nullable
        doc: 'crossID. Nullable, No Value = -9223372036854775808'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 199
        doc: 'Bytes the stated block holds beyond the 199 this version reads'
  execution_report_reject_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: exec_i_d_order_exec_id
        type: exec_i_d_order_exec_id
        doc: 'ExecutionReport_NewMessage'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: ord_type_optional
        type: u1_nullable
        doc: 'ordType. Nullable, No Value = 255'
      - id: side
        type: u1
        enum: side
        doc: 'side'
      - id: orig_order_id
        type: orig_order_id
        doc: 'ExecutionReport_NewMessage'
      - id: orig_cl_ord_i_d_optional
        type: s8_nullable
        doc: 'origClOrdID. Nullable, No Value = -9223372036854775808'
      - id: order_status
        type: u1_nullable
        doc: 'orderStatus. Nullable, No Value = 255'
      - id: reject_response_to
        type: u1
        enum: reject_response_to
        doc: 'rejectResponseTo'
      - id: reject_reason
        type: u1_nullable
        doc: 'rejectReason. Nullable, No Value = 255'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: memo
        type: str_30_nullable
        doc: 'memo. Nullable, No Value = 0'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 215
        doc: 'Bytes the stated block holds beyond the 215 this version reads'
  execution_report_snapshot_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: exec_i_d_order_exec_id
        type: exec_i_d_order_exec_id
        doc: 'ExecutionReport_NewMessage'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'ordType'
      - id: side
        type: u1
        enum: side
        doc: 'side'
      - id: orig_order_id
        type: orig_order_id
        doc: 'ExecutionReport_NewMessage'
      - id: max_show
        type: decimal_s8_9_nullable
        doc: 'maxShow. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: leaves_qty
        type: decimal_s8_9
        doc: 'leavesQty. Implied decimal with scale 1e-9'
      - id: cum_qty
        type: decimal_s8_9
        doc: 'cumQty. Implied decimal with scale 1e-9'
      - id: price_optional
        type: decimal_s8_9_nullable
        doc: 'price. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: stop_px
        type: decimal_s8_9_nullable
        doc: 'stopPx. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: expire_date
        type: epoch_date_u2_nullable
        doc: 'expireDate. Days since Unix epoch. Nullable, No Value = 0'
      - id: time_priority
        type: nanosecond_timestamp
        doc: 'timePriority. Nanoseconds since Unix epoch'
      - id: time_in_force
        type: u1
        enum: time_in_force
        doc: 'timeInForce'
      - id: order_status
        type: u1_nullable
        doc: 'orderStatus. Nullable, No Value = 255'
      - id: order_state
        type: u1_nullable
        doc: 'orderState. Nullable, No Value = 255'
      - id: give_up_clearing_firm
        type: s4_nullable
        doc: 'giveUpClearingFirm. Nullable, No Value = -2147483648'
      - id: clearing_firm_optional
        type: s4_nullable
        doc: 'clearingFirm. Nullable, No Value = -2147483648'
      - id: direct_electronic_access
        type: u1_nullable
        doc: 'directElectronicAccess. Nullable, No Value = 255'
      - id: trading_capacity
        type: u1_nullable
        doc: 'tradingCapacity. Nullable, No Value = 255'
      - id: liquidity_provision
        type: u1_nullable
        doc: 'liquidityProvision. Nullable, No Value = 255'
      - id: commodity_deriv_indicator
        type: u1_nullable
        doc: 'commodityDerivIndicator. Nullable, No Value = 255'
      - id: investment_decision
        type: s8_nullable
        doc: 'investmentDecision. Nullable, No Value = -9223372036854775808'
      - id: execution_decision
        type: s8_nullable
        doc: 'executionDecision. Nullable, No Value = -9223372036854775808'
      - id: client_id_code
        type: s8_nullable
        doc: 'clientIDCode. Nullable, No Value = -9223372036854775808'
      - id: mifid_id
        type: s8_nullable
        doc: 'mifidID. Nullable, No Value = -9223372036854775808'
      - id: self_match_prevention_id
        type: s8_nullable
        doc: 'selfMatchPreventionID. Nullable, No Value = -9223372036854775808'
      - id: self_match_prevention_instruction
        type: u1
        enum: self_match_prevention_instruction
        doc: 'selfMatchPreventionInstruction. Nullable, No Value = 0'
      - id: manual_order_indicator
        type: u1_nullable
        doc: 'manualOrderIndicator. Nullable, No Value = 255'
      - id: exec_inst
        type: u1
        enum: exec_inst
        doc: 'execInst. Nullable, No Value = 0'
      - id: cust_order_handling_inst
        type: u1
        enum: cust_order_handling_inst
        doc: 'custOrderHandlingInst. Nullable, No Value = 0'
      - id: position_effect
        type: u1
        enum: position_effect
        doc: 'positionEffect. Nullable, No Value = 0'
      - id: alloc_handl_inst
        type: u1
        enum: alloc_handl_inst
        doc: 'allocHandlInst. Nullable, No Value = 0'
      - id: clearing_account_optional
        type: str_14_nullable
        doc: 'clearingAccount. Nullable, No Value = 0'
      - id: customer_account_ref_id
        type: str_12_nullable
        doc: 'customerAccountRefID. Nullable, No Value = 0'
      - id: memo
        type: str_30_nullable
        doc: 'memo. Nullable, No Value = 0'
      - id: allocation_account
        type: str_20_nullable
        doc: 'allocationAccount. Nullable, No Value = 0'
      - id: on_behalf_of_comp_id
        type: str_41_nullable
        doc: 'onBehalfOfCompId. Nullable, No Value = 0'
      - id: on_behalf_of_sub_i_d_optional
        type: str_41_nullable
        doc: 'onBehalfOfSubID. Nullable, No Value = 0'
      - id: on_behalf_of_location_i_d_optional
        type: str_41_nullable
        doc: 'onBehalfOfLocationID. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 380
        doc: 'Bytes the stated block holds beyond the 380 this version reads'
  execution_report_trade_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: exec_i_d_int_64
        type: s8
        doc: 'execID'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: ord_type
        type: u1
        enum: ord_type
        doc: 'ordType'
      - id: side
        type: u1
        enum: side
        doc: 'side'
      - id: order_id
        type: s8
        doc: 'orderID'
      - id: orig_order_id
        type: orig_order_id
        doc: 'ExecutionReport_NewMessage'
      - id: leaves_qty
        type: decimal_s8_9
        doc: 'leavesQty. Implied decimal with scale 1e-9'
      - id: cum_qty
        type: decimal_s8_9
        doc: 'cumQty. Implied decimal with scale 1e-9'
      - id: last_px
        type: decimal_s8_9_nullable
        doc: 'lastPx. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: last_shares
        type: decimal_s8_9
        doc: 'lastShares. Implied decimal with scale 1e-9'
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'transactTime. Nanoseconds since Unix epoch'
      - id: num_of_lots
        type: s8_nullable
        doc: 'numOfLots. Nullable, No Value = -9223372036854775808'
      - id: exec_type
        type: u1
        enum: exec_type
        doc: 'execType'
      - id: trade_flags
        type: trade_flags
        doc: 'TradeFlags bit set'
      - id: clearing_firm_optional
        type: s4_nullable
        doc: 'clearingFirm. Nullable, No Value = -2147483648'
      - id: clearing_account_optional
        type: str_14_nullable
        doc: 'clearingAccount. Nullable, No Value = 0'
      - id: memo
        type: str_30_nullable
        doc: 'memo. Nullable, No Value = 0'
      - id: exec_ref_id
        type: s8_nullable
        doc: 'execRefID. Nullable, No Value = -9223372036854775808'
      - id: no_leg_executions
        type: s2_nullable
        doc: 'noLegExecutions. Nullable, No Value = -32768'
      - id: secondary_exec_id
        type: s8_nullable
        doc: 'secondaryExecID. Nullable, No Value = -9223372036854775808'
      - id: link_exec_id
        type: s8_nullable
        doc: 'linkExecID. Nullable, No Value = -9223372036854775808'
      - id: last_par_px
        type: decimal_s8_9_nullable
        doc: 'lastParPx. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: delivery_start_date
        type: nanosecond_timestamp_nullable
        doc: 'deliveryStartDate. Nanoseconds since Unix epoch. Nullable, No Value = 0'
      - id: delivery_end_date
        type: nanosecond_timestamp_nullable
        doc: 'deliveryEndDate. Nanoseconds since Unix epoch. Nullable, No Value = 0'
      - id: cross_i_d_optional
        type: s8_nullable
        doc: 'crossID. Nullable, No Value = -9223372036854775808'
      - id: cross_type_optional
        type: u1
        enum: cross_type_optional
        doc: 'crossType. Nullable, No Value = 0'
      - id: waiver_indicator
        type: u1_nullable
        doc: 'waiverIndicator. Nullable, No Value = 255'
      - id: trade_type
        type: str_3_nullable
        doc: 'tradeType. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 227
        doc: 'Bytes the stated block holds beyond the 227 this version reads'
  trade_flags:
    meta:
      bit-endian: le
    seq:
      - id: liquidity_indicator
        type: b1
        doc: 'liquidityIndicator'
      - id: deal_adjust_indicator
        type: b1
        doc: 'dealAdjustIndicator'
      - id: reserved_3_to_8
        type: b6
        doc: '6 reserved bits'
  quote_report_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: side_optional
        type: u1_nullable
        doc: 'side. Nullable, No Value = 255'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: rfq_req_id
        type: s8
        doc: 'rfqReqID'
      - id: rfq_system_id
        type: s8
        doc: 'rfqSystemID'
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'transactTime. Nanoseconds since Unix epoch'
      - id: order_qty_optional
        type: decimal_s8_9_nullable
        doc: 'orderQty. Implied decimal with scale 1e-9. Nullable, No Value = -9223372036854775808'
      - id: quote_ack_status
        type: u2
        enum: quote_ack_status
        doc: 'quoteAckStatus'
      - id: quote_reject_reason
        type: u1_nullable
        doc: 'quoteRejectReason. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.message_header.block_length - 60
        doc: 'Bytes the stated block holds beyond the 60 this version reads'
  new_order_cross_report_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: cross_id
        type: s8
        doc: 'crossID'
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'transactTime. Nanoseconds since Unix epoch'
      - id: rfc_status
        type: u1
        enum: rfc_status
        doc: 'rfcStatus'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 145
        doc: 'Bytes the stated block holds beyond the 145 this version reads'
  order_mass_cancel_report_message:
    seq:
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: symbol_optional
        type: s4_nullable
        doc: 'symbol. Nullable, No Value = -2147483648'
      - id: cl_ord_id
        type: s8
        doc: 'clOrdID'
      - id: transact_time
        type: nanosecond_timestamp
        doc: 'transactTime. Nanoseconds since Unix epoch'
      - id: market_type_i_d_optional
        type: s4_nullable
        doc: 'marketTypeID. Nullable, No Value = -2147483648'
      - id: mass_cancel_request_type
        type: u1
        enum: mass_cancel_request_type
        doc: 'massCancelRequestType'
      - id: mass_cancel_response
        type: u1
        enum: mass_cancel_response
        doc: 'massCancelResponse'
      - id: mass_cancel_reject_reason
        type: u1_nullable
        doc: 'massCancelRejectReason. Nullable, No Value = 255'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 151
        doc: 'Bytes the stated block holds beyond the 151 this version reads'
  mass_quote_report_message:
    seq:
      - id: quote_id
        type: s8
        doc: 'quoteID'
      - id: originator_user_id
        type: str
        size: 20
        encoding: ASCII
        doc: 'originatorUserID'
      - id: risk_protection_reset
        type: u1_nullable
        doc: 'riskProtectionReset. Nullable, No Value = 255'
      - id: quote_ack_status
        type: u2
        enum: quote_ack_status
        doc: 'quoteAckStatus'
      - id: quote_reject_reason
        type: u1_nullable
        doc: 'quoteRejectReason. Nullable, No Value = 255'
      - id: transact_time_optional
        type: nanosecond_timestamp_nullable
        doc: 'transactTime. Nanoseconds since Unix epoch. Nullable, No Value = 0'
      - id: me_acceptance_time_optional
        type: nanosecond_timestamp_nullable
        doc: 'meAcceptanceTime. Nanoseconds since Unix epoch. Nullable, No Value = 0'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 152
        doc: 'Bytes the stated block holds beyond the 152 this version reads'
      - id: mass_quote_report_message_no_quote_sets_groups
        type: mass_quote_report_message_no_quote_sets_groups
        doc: 'noQuoteSets Block'
  mass_quote_report_message_no_quote_sets_groups:
    seq:
      - id: group_size_encoding
        type: group_size_encoding
        doc: 'GroupSizeEncoding'
      - id: mass_quote_report_message_no_quote_sets_group
        type: mass_quote_report_message_no_quote_sets_group
        repeat: expr
        repeat-expr: group_size_encoding.num_in_group
        doc: 'noQuoteSets'
  mass_quote_report_message_no_quote_sets_group:
    seq:
      - id: quote_set_id
        type: s4
        doc: 'quoteSetID'
      - id: underlying_symbol
        type: s4
        doc: 'underlyingSymbol'
      - id: quote_entry_id
        type: s4
        doc: 'quoteEntryID'
      - id: symbol
        type: s4
        doc: 'symbol'
      - id: quote_entry_reject_reason
        type: u1_nullable
        doc: 'quoteEntryRejectReason. Nullable, No Value = 255'
      - id: quote_entry_exchange_code
        type: s4_nullable
        doc: 'quoteEntryExchangeCode. Nullable, No Value = -2147483648'
      - id: quote_entry_reject_reason_text
        type: str_100_nullable
        doc: 'quoteEntryRejectReasonText. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.group_size_encoding.block_length - 121
        doc: 'Bytes the stated block holds beyond the 121 this version reads'
  resend_request_message:
    seq:
      - id: begin_seq_no
        type: u4
        doc: 'beginSeqNo'
      - id: end_seq_no
        type: u4
        doc: 'endSeqNo'
      - id: block_extension
        size: _parent.message_header.block_length - 8
        doc: 'Bytes the stated block holds beyond the 8 this version reads'
  resend_report_message:
    seq:
      - id: begin_seq_no
        type: u4
        doc: 'beginSeqNo'
      - id: end_seq_no
        type: u4
        doc: 'endSeqNo'
      - id: status
        type: u1
        enum: status
        doc: 'status'
      - id: exchange_code
        type: s4_nullable
        doc: 'exchangeCode. Nullable, No Value = -2147483648'
      - id: text
        type: str_100_nullable
        doc: 'text. Nullable, No Value = 0'
      - id: block_extension
        size: _parent.message_header.block_length - 113
        doc: 'Bytes the stated block holds beyond the 113 this version reads'
  sequence_reset_message:
    seq:
      - id: new_seq_no
        type: u4
        doc: 'newSeqNo'
      - id: gap_fill_flag
        type: u1_nullable
        doc: 'gapFillFlag. Nullable, No Value = 255'
      - id: block_extension
        size: _parent.message_header.block_length - 5
        doc: 'Bytes the stated block holds beyond the 5 this version reads'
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
  u2_nullable:
    seq:
      - id: value
        type: u2
    instances:
      is_null:
        value: value == 65535
  str_50_nullable:
    seq:
      - id: value
        size: 50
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
  s4_nullable:
    seq:
      - id: value
        type: s4
    instances:
      is_null:
        value: value == -2147483648
  str_100_nullable:
    seq:
      - id: value
        size: 100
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
        value: value.days == 0
  decimal_s8_9:
    seq:
      - id: mantissa
        type: s8
    instances:
      real:
        value: mantissa / 1000000000.0
  str_1_nullable:
    seq:
      - id: value
        size: 1
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: text == "0"
  decimal_s8_9_nullable:
    seq:
      - id: value
        type: decimal_s8_9
    instances:
      is_null:
        value: value.mantissa == -9223372036854775808
  s1_nullable:
    seq:
      - id: value
        type: s1
    instances:
      is_null:
        value: value == -128
  s2_nullable:
    seq:
      - id: value
        type: s2
    instances:
      is_null:
        value: value == -32768
  str_3_nullable:
    seq:
      - id: value
        size: 3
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
  str_15_nullable:
    seq:
      - id: value
        size: 15
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  s8_nullable:
    seq:
      - id: value
        type: s8
    instances:
      is_null:
        value: value == -9223372036854775808
  str_20_nullable:
    seq:
      - id: value
        size: 20
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_41_nullable:
    seq:
      - id: value
        size: 41
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_14_nullable:
    seq:
      - id: value
        size: 14
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 0
  str_75_nullable:
    seq:
      - id: value
        size: 75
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
        value: value.time == 0

enums:
  template_id:
    0:
      id: 'simple_open_framing_header_message'
      doc: 'SimpleOpenFramingHeaderMessage'
    1:
      id: 'logon_request_message'
      doc: 'LogonRequestMessage'
    101:
      id: 'logon_report_message'
      doc: 'LogonReportMessage'
    13:
      id: 'logout_request_message'
      doc: 'LogoutRequestMessage'
    113:
      id: 'logout_report_message'
      doc: 'LogoutReportMessage'
    51:
      id: 'heart_beat_message'
      doc: 'HeartBeatMessage'
    114:
      id: 'error_message'
      doc: 'ErrorMessage'
    116:
      id: 'news_message'
      doc: 'NewsMessage'
    112:
      id: 'security_definition_report_strategy_message'
      doc: 'SecurityDefinitionReport_StrategyMessage'
    115:
      id: 'security_definition_report_message'
      doc: 'SecurityDefinitionReportMessage'
    155:
      id: 'security_definition_reject_message'
      doc: 'SecurityDefinitionRejectMessage'
    15:
      id: 'security_definition_request_message'
      doc: 'SecurityDefinitionRequestMessage'
    154:
      id: 'security_definition_report_product_message'
      doc: 'SecurityDefinitionReport_ProductMessage'
    2001:
      id: 'ip_request_message'
      doc: 'IPRequestMessage'
    2002:
      id: 'ip_report_message'
      doc: 'IPReportMessage'
    2:
      id: 'trader_logon_request_message'
      doc: 'TraderLogonRequestMessage'
    102:
      id: 'trader_logon_report_message'
      doc: 'TraderLogonReportMessage'
    3:
      id: 'trader_logout_request_message'
      doc: 'TraderLogoutRequestMessage'
    103:
      id: 'trader_logout_report_message'
      doc: 'TraderLogoutReportMessage'
    4:
      id: 'new_order_request_message'
      doc: 'NewOrderRequestMessage'
    5:
      id: 'cancel_replace_request_message'
      doc: 'CancelReplaceRequestMessage'
    6:
      id: 'cancel_request_message'
      doc: 'CancelRequestMessage'
    7:
      id: 'quote_request_message'
      doc: 'QuoteRequestMessage'
    8:
      id: 'new_order_cross_request_message'
      doc: 'NewOrderCrossRequestMessage'
    9:
      id: 'order_mass_cancel_request_message'
      doc: 'OrderMassCancelRequestMessage'
    10:
      id: 'mass_quote_request_message'
      doc: 'MassQuoteRequestMessage'
    11:
      id: 'quote_cancel_request_message'
      doc: 'QuoteCancelRequestMessage'
    12:
      id: 'security_definition_request_create_strategy_message'
      doc: 'SecurityDefinitionRequest_CreateStrategyMessage'
    14:
      id: 'security_definition_request_create_flex_message'
      doc: 'SecurityDefinitionRequest_CreateFlexMessage'
    104:
      id: 'execution_report_new_message'
      doc: 'ExecutionReport_NewMessage'
    105:
      id: 'execution_report_modify_message'
      doc: 'ExecutionReport_ModifyMessage'
    106:
      id: 'execution_report_cancel_message'
      doc: 'ExecutionReport_CancelMessage'
    151:
      id: 'execution_report_reject_message'
      doc: 'ExecutionReport_RejectMessage'
    152:
      id: 'execution_report_snapshot_message'
      doc: 'ExecutionReport_SnapshotMessage'
    153:
      id: 'execution_report_trade_message'
      doc: 'ExecutionReport_TradeMessage'
    107:
      id: 'quote_report_message'
      doc: 'QuoteReportMessage'
    108:
      id: 'new_order_cross_report_message'
      doc: 'NewOrderCrossReportMessage'
    109:
      id: 'order_mass_cancel_report_message'
      doc: 'OrderMassCancelReportMessage'
    110:
      id: 'mass_quote_report_message'
      doc: 'MassQuoteReportMessage'
    16:
      id: 'resend_request_message'
      doc: 'ResendRequestMessage'
    117:
      id: 'resend_report_message'
      doc: 'ResendReportMessage'
    111:
      id: 'sequence_reset_message'
      doc: 'SequenceResetMessage'
  severity_level:
    1:
      id: 'info'
      doc: 'Info'
    2:
      id: 'warning'
      doc: 'Warning'
    3:
      id: 'error'
      doc: 'Error'
    4:
      id: 'fatal'
      doc: 'Fatal'
  security_response_type:
    1:
      id: 'accepted_security_as_defined'
      doc: 'AcceptedSecurityAsDefined'
    4:
      id: 'accepted_security_per_request'
      doc: 'AcceptedSecurityPerRequest'
    5:
      id: 'rejected_security_per_request'
      doc: 'RejectedSecurityPerRequest'
    10:
      id: 'security_already_defined'
      doc: 'SecurityAlreadyDefined'
  security_trading_status:
    2:
      id: 'trading_halt_suspended'
      doc: 'TradingHalt_Suspended'
    4:
      id: 'no_open_no_resume_pre_close'
      doc: 'NoOpen_NoResume_PreClose'
    17:
      id: 'ready_to_trade_open'
      doc: 'ReadyToTrade_Open'
    18:
      id: 'not_available_for_trading_close'
      doc: 'NotAvailableForTrading_Close'
    19:
      id: 'not_traded'
      doc: 'NotTraded'
    20:
      id: 'unknown_or_invalid_expired'
      doc: 'UnknownOrInvalid_Expired'
    21:
      id: 'pre_open'
      doc: 'PreOpen'
    100:
      id: 'trading_as_strategy_leg_only_open'
      doc: 'TradingAsStrategyLegOnly_Open'
  exchange_silo:
    0:
      id: 'ice'
      doc: 'ICE'
    1:
      id: 'endex'
      doc: 'ENDEX'
    2:
      id: 'liffe'
      doc: 'LIFFE'
  leg_deals_suppressed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  block_only:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  flex_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  gt_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  mifid_regulated_market:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  override_block_min:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  test_market_indicator:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  block_details_block_type:
    0:
      id: 'regular'
      doc: 'Regular'
    1:
      id: 'pnc'
      doc: 'PNC'
    2:
      id: 'dp'
      doc: 'DP'
    3:
      id: 'lis'
      doc: 'LIS'
  leg_security_type:
    1:
      id: 'fut'
      doc: 'FUT'
    2:
      id: 'opt'
      doc: 'OPT'
    3:
      id: 'common_stock'
      doc: 'CommonStock'
    4:
      id: 'mleg'
      doc: 'MLEG'
  leg_side:
    1:
      id: 'buy'
      doc: 'Buy'
    2:
      id: 'sell'
      doc: 'Sell'
  put_or_call:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  settl_method:
    0x43:
      id: 'cash_financial'
      doc: 'Cash_Financial'
    0x50:
      id: 'physical'
      doc: 'Physical'
  strike_exercise_style:
    0:
      id: 'european'
      doc: 'European'
    1:
      id: 'american'
      doc: 'American'
    3:
      id: 'asian'
      doc: 'Asian'
  clearable:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  hedge_only:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  is_dividend_adjusted:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  aon_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  mifid_regulated_market_optional:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  flex_strike_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  test_market_indicator_optional:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  market_transparency_type:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  non_commoditized_market:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  security_request_type:
    1:
      id: 'create_strategy'
      doc: 'CreateStrategy'
    3:
      id: 'request_listof_futures'
      doc: 'RequestListofFutures'
    100:
      id: 'request_listof_options'
      doc: 'RequestListofOptions'
    101:
      id: 'request_listof_strategies'
      doc: 'RequestListofStrategies'
    102:
      id: 'create_flex_option'
      doc: 'CreateFlexOption'
    103:
      id: 'create_flex_expiry'
      doc: 'CreateFlexExpiry'
    104:
      id: 'request_list_of_products'
      doc: 'RequestListOfProducts'
  security_type_optional:
    1:
      id: 'fut'
      doc: 'FUT'
    2:
      id: 'opt'
      doc: 'OPT'
    3:
      id: 'common_stock'
      doc: 'CommonStock'
    4:
      id: 'mleg'
      doc: 'MLEG'
  stops_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  options_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  uds_options_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  uds_futures_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  mass_quotes_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  rfq_futures_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  rfq_options_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  crossing_order_futures_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  crossing_order_options_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  self_block_allowed:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  success:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  direct_electronic_access:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  trading_capacity:
    0:
      id: 'deal'
      doc: 'Own account'
    1:
      id: 'mtch'
      doc: 'Matched principal'
    2:
      id: 'aotc'
      doc: 'Any other capacity'
  liquidity_provision:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  commodity_deriv_indicator:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  time_in_force:
    0:
      id: 'day'
      doc: 'Day'
    1:
      id: 'gtc'
      doc: 'GTC'
    3:
      id: 'fak'
      doc: 'FAK'
    4:
      id: 'fok'
      doc: 'FOK'
    6:
      id: 'gtd'
      doc: 'GTD'
  side:
    1:
      id: 'buy'
      doc: 'Buy'
    2:
      id: 'sell'
      doc: 'Sell'
  ord_type:
    1:
      id: 'market'
      doc: 'Market'
    2:
      id: 'limit'
      doc: 'Limit'
    3:
      id: 'stop'
      doc: 'Stop'
    4:
      id: 'stop_limit'
      doc: 'StopLimit'
  manual_order_indicator:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  self_match_prevention_instruction:
    0x52:
      id: 'cancel_resting_order'
      doc: 'CancelRestingOrder'
    0x54:
      id: 'cancel_taking_order'
      doc: 'CancelTakingOrder'
    0x42:
      id: 'cancel_both_orders'
      doc: 'CancelBothOrders'
  exec_inst:
    0x47:
      id: 'aon'
      doc: 'All or None'
    0x50:
      id: 'pnc'
      doc: 'Privately negotiated contract'
    0x44:
      id: 'dp'
      doc: 'Delayed publication'
  cust_order_handling_inst:
    0x43:
      id: 'c'
      doc: 'Vendor-provided platform billed by executing broker'
    0x44:
      id: 'd'
      doc: 'Other, including other-provided screen'
    0x47:
      id: 'g'
      doc: 'Sponsored access via exchange API or provided by executing broker'
    0x48:
      id: 'h'
      doc: 'Premium algorithmic trading provider billed by executing broker'
    0x57:
      id: 'w'
      doc: 'Desk'
    0x59:
      id: 'y'
      doc: 'Electronic'
  position_effect:
    0x4f:
      id: 'open'
      doc: 'Open'
    0x43:
      id: 'close'
      doc: 'Close'
  alloc_handl_inst:
    0x41:
      id: 'apt'
      doc: 'Average price transaction'
    0x47:
      id: 'g'
      doc: 'Give up'
  price_type:
    2:
      id: 'per_contract'
      doc: 'PerContract'
    10:
      id: 'fixed_cabinet_trade_price'
      doc: 'FixedCabinetTradePrice'
    100:
      id: 'fixed_rate'
      doc: 'FixedRate'
    101:
      id: 'npv'
      doc: 'NPV'
    102:
      id: 'rate_differential'
      doc: 'RateDifferential'
    103:
      id: 'npv_differential'
      doc: 'NPVDifferential'
  side_optional:
    1:
      id: 'buy'
      doc: 'Buy'
    2:
      id: 'sell'
      doc: 'Sell'
  cross_type:
    0x31:
      id: 'aon'
      doc: 'AON'
    0x32:
      id: 'ioc'
      doc: 'IOC'
  bypass_mqr:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  bench_mark_price_type:
    3:
      id: 'fixed_amount'
      doc: 'FixedAmount'
  ord_type_optional:
    1:
      id: 'market'
      doc: 'Market'
    2:
      id: 'limit'
      doc: 'Limit'
    3:
      id: 'stop'
      doc: 'Stop'
    4:
      id: 'stop_limit'
      doc: 'StopLimit'
  mass_cancel_request_type:
    6:
      id: 'cancel_for_trading_session'
      doc: 'CancelForTradingSession'
    10:
      id: 'cancel_all_for_trader'
      doc: 'CancelAllForTrader'
  time_in_force_optional:
    0:
      id: 'day'
      doc: 'Day'
    1:
      id: 'gtc'
      doc: 'GTC'
    3:
      id: 'fak'
      doc: 'FAK'
    4:
      id: 'fok'
      doc: 'FOK'
    6:
      id: 'gtd'
      doc: 'GTD'
  risk_protection_reset:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'
  quote_cancel_type:
    3:
      id: 'cancel_by_underlying_market'
      doc: 'CancelByUnderlyingMarket'
    4:
      id: 'cancel_all'
      doc: 'CancelAll'
    5:
      id: 'cancel_by_product_id'
      doc: 'CancelByProductID'
  security_type:
    1:
      id: 'fut'
      doc: 'FUT'
    2:
      id: 'opt'
      doc: 'OPT'
    3:
      id: 'common_stock'
      doc: 'CommonStock'
    4:
      id: 'mleg'
      doc: 'MLEG'
  order_status:
    0:
      id: 'new_field'
      doc: 'New'
    1:
      id: 'partial_fill'
      doc: 'PartialFill'
    2:
      id: 'fill'
      doc: 'Fill'
    4:
      id: 'canceled'
      doc: 'Canceled'
    5:
      id: 'replace'
      doc: 'Replace'
    8:
      id: 'rejected'
      doc: 'Rejected'
  exec_type:
    0x30:
      id: 'new_field'
      doc: 'New'
    0x31:
      id: 'partial_fill'
      doc: 'PartialFill'
    0x32:
      id: 'fill'
      doc: 'Fill'
    0x34:
      id: 'cancelled'
      doc: 'Cancelled'
    0x35:
      id: 'replaced'
      doc: 'Replaced'
    0x38:
      id: 'rejected'
      doc: 'Rejected'
    0x44:
      id: 'restated'
      doc: 'Restated'
    0x47:
      id: 'trade_correct'
      doc: 'TradeCorrect'
    0x48:
      id: 'trade_cancel'
      doc: 'TradeCancel'
  order_state:
    0:
      id: 'active'
      doc: 'Active'
    1:
      id: 'inactive'
      doc: 'Inactive'
    2:
      id: 'withdrawn'
      doc: 'Withdrawn'
    4:
      id: 'consummated'
      doc: 'Consummated'
    6:
      id: 'elected'
      doc: 'Elected'
  exec_restatement_reason:
    3:
      id: 'repriced'
      doc: 'REPRICED'
    99:
      id: 'other'
      doc: 'OTHER'
  cancel_reason:
    0:
      id: 'canceled_by_user'
      doc: 'CanceledByUser'
    7:
      id: 'canceled_by_system'
      doc: 'CanceledBySystem'
    10:
      id: 'canceled_for_reasonability_limits'
      doc: 'CanceledForReasonabilityLimits'
    11:
      id: 'canceled_at_market_close'
      doc: 'CanceledAtMarketClose'
    13:
      id: 'canceled_for_ipl'
      doc: 'CanceledForIPL'
    27:
      id: 'canceled_for_ioc'
      doc: 'CanceledForIOC'
    28:
      id: 'canceled_for_fok'
      doc: 'CanceledForFOK'
    31:
      id: 'canceled_for_market'
      doc: 'CanceledForMarket'
  reject_response_to:
    1:
      id: 'cancel'
      doc: 'Cancel'
    2:
      id: 'cancel_replace'
      doc: 'CancelReplace'
    3:
      id: 'new_order'
      doc: 'NewOrder'
  reject_reason:
    0:
      id: 'too_late_to_cancel'
      doc: 'TooLateToCancel'
    1:
      id: 'unknown_symbol'
      doc: 'UnknownSymbol'
    2:
      id: 'exchange_closed'
      doc: 'ExchangeClosed'
    3:
      id: 'order_exceeds_limit'
      doc: 'OrderExceedsLimit'
    4:
      id: 'unable_to_process_request'
      doc: 'UnableToProcessRequest'
    5:
      id: 'unknown_order'
      doc: 'UnknownOrder'
    6:
      id: 'duplicate_order'
      doc: 'DuplicateOrder'
    7:
      id: 'missing_permissions'
      doc: 'MissingPermissions'
    9:
      id: 'user_defined'
      doc: 'UserDefined'
    10:
      id: 'cancel_or_replace_pending'
      doc: 'CancelOrReplacePending'
    11:
      id: 'unsupported'
      doc: 'Unsupported'
    12:
      id: 'risk_protection_active'
      doc: 'RiskProtectionActive'
  cross_type_optional:
    0x31:
      id: 'aon'
      doc: 'AON'
    0x32:
      id: 'ioc'
      doc: 'IOC'
  waiver_indicator:
    1:
      id: 'lrgs'
      doc: 'Large In Scale (LIS): Off-exchange trade (except EFP) greater than or equal to LIS'
    2:
      id: 'size'
      doc: 'Above specified size: Off-exchange trade (except EFP) less than LIS'
    3:
      id: 'ilqd'
      doc: '= Illiquid instrument'
  quote_ack_status:
    0:
      id: 'accepted'
      doc: 'Accepted'
    4:
      id: 'cancelled_all'
      doc: 'CancelledAll'
    5:
      id: 'rejected'
      doc: 'Rejected'
    200:
      id: 'partially_cancelled'
      doc: 'PartiallyCancelled'
    300:
      id: 'unreasonable_quotes'
      doc: 'UnreasonableQuotes'
  quote_reject_reason:
    0:
      id: 'accepted'
      doc: 'Accepted'
    99:
      id: 'other'
      doc: 'Other'
    100:
      id: 'validation_failure'
      doc: 'ValidationFailure'
    101:
      id: 'invalid_user_id'
      doc: 'InvalidUserID'
    102:
      id: 'risk_protection_active'
      doc: 'RiskProtectionActive'
    104:
      id: 'no_clearing_account_for_trader'
      doc: 'NoClearingAccountForTrader'
    105:
      id: 'no_mass_quote_sets'
      doc: 'NoMassQuoteSets'
    106:
      id: 'first_set_mass_quote_is_empty'
      doc: 'FirstSetMassQuoteIsEmpty'
    107:
      id: 'invalid_clearing_account_status'
      doc: 'InvalidClearingAccountStatus'
    108:
      id: 'invalid_clearing_limits'
      doc: 'InvalidClearingLimits'
    109:
      id: 'invalid_market_id'
      doc: 'InvalidMarketID'
    110:
      id: 'exceeds_allowed_mass_quote_sets'
      doc: 'ExceedsAllowedMassQuoteSets'
    111:
      id: 'exceeds_allowed_mass_quotes'
      doc: 'ExceedsAllowedMassQuotes'
    112:
      id: 'invalid_mass_quote_id'
      doc: 'InvalidMassQuoteID'
  rfc_status:
    0:
      id: 'none'
      doc: 'None'
    1:
      id: 'success'
      doc: 'Success'
    2:
      id: 'partial_success_bid_failure'
      doc: 'PartialSuccessBidFailure'
    3:
      id: 'partial_success_offer_failure'
      doc: 'PartialSuccessOfferFailure'
    4:
      id: 'failure'
      doc: 'Failure'
  mass_cancel_response:
    0:
      id: 'rejected'
      doc: 'Rejected'
    6:
      id: 'cancel_for_trading_session'
      doc: 'CancelForTradingSession'
    10:
      id: 'cancel_all_for_trader'
      doc: 'CancelAllForTrader'
  mass_cancel_reject_reason:
    0:
      id: 'unsupported'
      doc: 'Unsupported'
    6:
      id: 'invalid_trading_session'
      doc: 'InvalidTradingSession'
    7:
      id: 'invalid_market'
      doc: 'InvalidMarket'
    99:
      id: 'other'
      doc: 'Other'
  quote_entry_reject_reason:
    99:
      id: 'other'
      doc: 'Other'
    102:
      id: 'risk_protection_active'
      doc: 'RiskProtectionActive'
    113:
      id: 'risk_protection_active_for_sell_side'
      doc: 'RiskProtectionActiveForSellSide'
  status:
    0:
      id: 'success'
      doc: 'Success'
    1:
      id: 'partial_success'
      doc: 'PartialSuccess'
    2:
      id: 'failure'
      doc: 'Failure'
  gap_fill_flag:
    0:
      id: 'false_field'
      doc: 'False'
    1:
      id: 'true_field'
      doc: 'True'

