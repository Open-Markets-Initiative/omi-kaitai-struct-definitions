# ---------------------------------------------------------------------
# Kaitai struct definition for: Siac Opra Input Obi v5.1.b
#
# Protocol:
#   Organization: The Securities Industry Automation Corporation
#   Protocol: Input
#   Encoding: Opra Binary Interface
#   Version: 5.1.b
#   Date: 11/17/2026
#   Specification: OPRA_Pillar_Input_Specification.pdf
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
  id: siac_opra_input_obi_v5_1_b
  title: Siac Opra Input Obi v5.1.b
  license: MIT-0
  endian: be

doc: 'The Securities Industry Automation Corporation Options Price Reporting Authority Input Obi v5.1.b'
doc-ref: https://www.opraplan.com/document-library

seq:
  - id: block_separator
    type: u2
    doc: 'Two byte sequence (Hex 0xA5 0x5A) preceding every block'
  - id: block_header
    type: block_header_struct
    doc: 'Opra Tcp block header'
  - id: message
    type: message_struct
    repeat: expr
    repeat-expr: block_header.messages_in_block
    doc: 'Opra Obi Block Data containing messages'
  - id: block_pad_byte
    type: u1
    if: _io.pos % 2 != 0
    doc: 'Block Pad Byte'

types:
  block_header_struct:
    seq:
      - id: version
        type: u1
        doc: 'Indicates The Opra Binary Protocol Version'
      - id: block_size
        type: u2
        doc: 'Size In Bytes Of Entire Transmission Block'
      - id: reserved
        type: u1
        doc: 'Reserved for future use'
      - id: second_reserved
        type: u1
        doc: 'Reserved for future use'
      - id: third_reserved
        type: u1
        doc: 'Reserved for future use'
      - id: block_sequence_number
        type: u4
        doc: 'Last Block Sequence Number received on the input line'
      - id: messages_in_block
        type: u1
        doc: 'The Number Of Messages Contained In The Block Data'
      - id: block_timestamp
        type: block_timestamp
        doc: 'Opra block timestamp. Nanoseconds since Unix epoch'
      - id: block_checksum
        type: u2
        doc: 'Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block Checksum Field'
  block_timestamp:
    seq:
      - id: seconds
        type: second_timestamp
        doc: 'Number Of Seconds From Epoch 1/1/1970 00:00:00 UTC. Seconds since Unix epoch'
      - id: nanoseconds
        type: nanosecond_offset
        doc: 'The Nanosecond Portion Of The Time. Nanoseconds since Second epoch'
  message_struct:
    seq:
      - id: message_header
        type: message_header
        doc: 'Opra Message Header first level dispatch'
      - id: payload
        type:
          switch-on: message_header.message_category
          cases:
            'message_category::equity_and_index_last_sale': equity_and_index_last_sale_category
            'message_category::equity_and_index_end_of_day_summary': equity_and_index_end_of_day_summary_category
            'message_category::long_equity_and_index_quote': long_equity_and_index_quote_category
            'message_category::short_equity_and_index_quote': short_equity_and_index_quote_category
            'message_category::administrative': administrative_category
            'message_category::control': control_category
            'message_category::sequence_number_status': sequence_number_status_category
            'message_category::underlying_value_message': underlying_value_message_category
  message_header:
    seq:
      - id: participant_id
        type: u1
        enum: participant_id
        doc: 'Identifies the Participant or Processor that initiated the message'
      - id: message_category
        type: u1
        enum: message_category
        doc: 'Identifies the message category, drives first level dispatch'
  equity_and_index_last_sale_category:
    seq:
      - id: equity_and_index_last_sale_message_type
        type: u1
        enum: equity_and_index_last_sale_message_type
        doc: 'Equity And Index Last Sale message type'
      - id: equity_and_index_last_sale_message_payload
        type:
          switch-on: equity_and_index_last_sale_message_type
          cases:
            'equity_and_index_last_sale_message_type::canc': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::oseq': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::cncl': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::late': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::cnco': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::open': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::cnol': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::opnl': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::auto_field': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::reop': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::isoi': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::slan': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::slai': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::slcn': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::scli': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::slft': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::mlet': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::mlat': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::mlct': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::mlft': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::mesl': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::tlat': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::masl': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::mfsl': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::tlet': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::tlct': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::tlft': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::tesl': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::tasl': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::tfsl': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::cbmo': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::mctp': equity_and_index_last_sale_message
            'equity_and_index_last_sale_message_type::exht': equity_and_index_last_sale_message
  equity_and_index_last_sale_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: security_symbol
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'The security symbol is used for Equity and Index options. It identifies the unique symbol assigned to the underlying security. Left justified, space filled'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use. Filled with Hex 0x00'
      - id: expiration_block
        type: expiration_block
        doc: 'Expiration Block'
      - id: strike_price_denominator_code
        type: u1
        enum: strike_price_denominator_code
        doc: 'Indicates the position of the floating decimal point within the Strike Price field'
      - id: strike_price
        type: s4
        doc: 'The Strike Price of the option series'
      - id: volume
        type: u4
        doc: 'Number of contracts traded'
      - id: premium_price_denominator_code
        type: u1
        enum: premium_price_denominator_code
        doc: 'Indicates the position of the floating decimal point within the Premium Price field'
      - id: premium_price
        type: s4
        doc: 'Premium Price of the option'
      - id: trade_identifier
        type: u4
        doc: 'Reserved for future use. Filled with Hex 0x00'
      - id: trading_session_identifier
        type: u1
        enum: trading_session_identifier
        doc: 'Field is used to indicate the applicable trading session for a trade'
      - id: reserved_3
        size: 3
        doc: 'Reserved for future use. Filled with Hex 0x00'
    instances:
      scaled_strike_price:
        value: 'strike_price_denominator_code == strike_price_denominator_code::ten ? strike_price / 10.0 : strike_price_denominator_code == strike_price_denominator_code::hundred ? strike_price / 100.0 : strike_price_denominator_code == strike_price_denominator_code::thousand ? strike_price / 1000.0 : strike_price_denominator_code == strike_price_denominator_code::ten_thousand ? strike_price / 10000.0 : strike_price_denominator_code == strike_price_denominator_code::hundred_thousand ? strike_price / 100000.0 : strike_price_denominator_code == strike_price_denominator_code::no_fraction ? strike_price * 1.0 : strike_price * 1.0'
        doc: 'Strike Price scaled by the decimals Strike Price Denominator Code states'
      scaled_premium_price:
        value: 'premium_price_denominator_code == premium_price_denominator_code::ten ? premium_price / 10.0 : premium_price_denominator_code == premium_price_denominator_code::hundred ? premium_price / 100.0 : premium_price_denominator_code == premium_price_denominator_code::thousand ? premium_price / 1000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_thousand ? premium_price / 10000.0 : premium_price_denominator_code == premium_price_denominator_code::hundred_thousand ? premium_price / 100000.0 : premium_price_denominator_code == premium_price_denominator_code::million ? premium_price / 1000000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_million ? premium_price / 10000000.0 : premium_price_denominator_code == premium_price_denominator_code::no_fraction ? premium_price * 1.0 : premium_price * 1.0'
        doc: 'Premium Price scaled by the decimals Premium Price Denominator Code states'
  expiration_block:
    seq:
      - id: expiration_month
        type: u1
        enum: expiration_month
        doc: 'Expiration Month identifying Call or Put'
      - id: expiration_day
        type: u1
        doc: 'Day of the month the series expires. Hex 0x01 to 0x1F'
      - id: expiration_year
        type: u1
        doc: 'Year starting with year 2000. Hex 0x00 to 0x63'
  equity_and_index_end_of_day_summary_category:
    seq:
      - id: equity_and_index_end_of_day_summary_message_type
        type: u1
        enum: equity_and_index_end_of_day_summary_message_type
        doc: 'Equity And Index End Of Day Summary message type'
      - id: equity_and_index_end_of_day_summary_message_payload
        type:
          switch-on: equity_and_index_end_of_day_summary_message_type
          cases:
            'equity_and_index_end_of_day_summary_message_type::end_of_day_summary': equity_and_index_end_of_day_summary_message
  equity_and_index_end_of_day_summary_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: security_symbol
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'The security symbol is used for Equity and Index options. It identifies the unique symbol assigned to the underlying security. Left justified, space filled'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use. Filled with Hex 0x00'
      - id: expiration_block
        type: expiration_block
        doc: 'Expiration Block'
      - id: strike_price_denominator_code
        type: u1
        enum: strike_price_denominator_code
        doc: 'Indicates the position of the floating decimal point within the Strike Price field'
      - id: strike_price
        type: s4
        doc: 'The Strike Price of the option series'
      - id: volume
        type: u4
        doc: 'Number of contracts traded'
      - id: open_interest_volume
        type: u4
        doc: 'Total open option contracts'
      - id: premium_price_denominator_code
        type: u1
        enum: premium_price_denominator_code
        doc: 'Indicates the position of the floating decimal point within the Premium Price field'
      - id: open_price
        type: s4
        doc: 'Opening price for the day'
      - id: high_price
        type: s4
        doc: 'Highest price paid during the day'
      - id: low_price
        type: s4
        doc: 'Lowest price paid during the day'
      - id: last_price
        type: s4
        doc: 'Last price paid during the day'
      - id: net_change
        type: s4
        doc: 'Change from previous day close'
      - id: underlying_price_denominator_code
        type: u1
        enum: underlying_price_denominator_code
        doc: 'Indicates the position of the floating decimal point within the Underlying Price field'
      - id: underlying_price
        type: s8
        doc: 'Price of the underlying security'
      - id: bid_price
        type: s4
        doc: 'Represents the price at which a buyer is willing to buy an option'
      - id: offer_price
        type: s4
        doc: 'Represents the price at which a seller is offering to sell an option'
    instances:
      scaled_strike_price:
        value: 'strike_price_denominator_code == strike_price_denominator_code::ten ? strike_price / 10.0 : strike_price_denominator_code == strike_price_denominator_code::hundred ? strike_price / 100.0 : strike_price_denominator_code == strike_price_denominator_code::thousand ? strike_price / 1000.0 : strike_price_denominator_code == strike_price_denominator_code::ten_thousand ? strike_price / 10000.0 : strike_price_denominator_code == strike_price_denominator_code::hundred_thousand ? strike_price / 100000.0 : strike_price_denominator_code == strike_price_denominator_code::no_fraction ? strike_price * 1.0 : strike_price * 1.0'
        doc: 'Strike Price scaled by the decimals Strike Price Denominator Code states'
      scaled_open_price:
        value: 'premium_price_denominator_code == premium_price_denominator_code::ten ? open_price / 10.0 : premium_price_denominator_code == premium_price_denominator_code::hundred ? open_price / 100.0 : premium_price_denominator_code == premium_price_denominator_code::thousand ? open_price / 1000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_thousand ? open_price / 10000.0 : premium_price_denominator_code == premium_price_denominator_code::hundred_thousand ? open_price / 100000.0 : premium_price_denominator_code == premium_price_denominator_code::million ? open_price / 1000000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_million ? open_price / 10000000.0 : premium_price_denominator_code == premium_price_denominator_code::no_fraction ? open_price * 1.0 : open_price * 1.0'
        doc: 'Open Price scaled by the decimals Premium Price Denominator Code states'
      scaled_high_price:
        value: 'premium_price_denominator_code == premium_price_denominator_code::ten ? high_price / 10.0 : premium_price_denominator_code == premium_price_denominator_code::hundred ? high_price / 100.0 : premium_price_denominator_code == premium_price_denominator_code::thousand ? high_price / 1000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_thousand ? high_price / 10000.0 : premium_price_denominator_code == premium_price_denominator_code::hundred_thousand ? high_price / 100000.0 : premium_price_denominator_code == premium_price_denominator_code::million ? high_price / 1000000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_million ? high_price / 10000000.0 : premium_price_denominator_code == premium_price_denominator_code::no_fraction ? high_price * 1.0 : high_price * 1.0'
        doc: 'High Price scaled by the decimals Premium Price Denominator Code states'
      scaled_low_price:
        value: 'premium_price_denominator_code == premium_price_denominator_code::ten ? low_price / 10.0 : premium_price_denominator_code == premium_price_denominator_code::hundred ? low_price / 100.0 : premium_price_denominator_code == premium_price_denominator_code::thousand ? low_price / 1000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_thousand ? low_price / 10000.0 : premium_price_denominator_code == premium_price_denominator_code::hundred_thousand ? low_price / 100000.0 : premium_price_denominator_code == premium_price_denominator_code::million ? low_price / 1000000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_million ? low_price / 10000000.0 : premium_price_denominator_code == premium_price_denominator_code::no_fraction ? low_price * 1.0 : low_price * 1.0'
        doc: 'Low Price scaled by the decimals Premium Price Denominator Code states'
      scaled_last_price:
        value: 'premium_price_denominator_code == premium_price_denominator_code::ten ? last_price / 10.0 : premium_price_denominator_code == premium_price_denominator_code::hundred ? last_price / 100.0 : premium_price_denominator_code == premium_price_denominator_code::thousand ? last_price / 1000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_thousand ? last_price / 10000.0 : premium_price_denominator_code == premium_price_denominator_code::hundred_thousand ? last_price / 100000.0 : premium_price_denominator_code == premium_price_denominator_code::million ? last_price / 1000000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_million ? last_price / 10000000.0 : premium_price_denominator_code == premium_price_denominator_code::no_fraction ? last_price * 1.0 : last_price * 1.0'
        doc: 'Last Price scaled by the decimals Premium Price Denominator Code states'
      scaled_net_change:
        value: 'premium_price_denominator_code == premium_price_denominator_code::ten ? net_change / 10.0 : premium_price_denominator_code == premium_price_denominator_code::hundred ? net_change / 100.0 : premium_price_denominator_code == premium_price_denominator_code::thousand ? net_change / 1000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_thousand ? net_change / 10000.0 : premium_price_denominator_code == premium_price_denominator_code::hundred_thousand ? net_change / 100000.0 : premium_price_denominator_code == premium_price_denominator_code::million ? net_change / 1000000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_million ? net_change / 10000000.0 : premium_price_denominator_code == premium_price_denominator_code::no_fraction ? net_change * 1.0 : net_change * 1.0'
        doc: 'Net Change scaled by the decimals Premium Price Denominator Code states'
      scaled_underlying_price:
        value: 'underlying_price_denominator_code == underlying_price_denominator_code::ten ? underlying_price / 10.0 : underlying_price_denominator_code == underlying_price_denominator_code::hundred ? underlying_price / 100.0 : underlying_price_denominator_code == underlying_price_denominator_code::thousand ? underlying_price / 1000.0 : underlying_price_denominator_code == underlying_price_denominator_code::ten_thousand ? underlying_price / 10000.0 : underlying_price_denominator_code == underlying_price_denominator_code::hundred_thousand ? underlying_price / 100000.0 : underlying_price_denominator_code == underlying_price_denominator_code::million ? underlying_price / 1000000.0 : underlying_price_denominator_code == underlying_price_denominator_code::ten_million ? underlying_price / 10000000.0 : underlying_price_denominator_code == underlying_price_denominator_code::hundred_million ? underlying_price / 100000000.0 : underlying_price_denominator_code == underlying_price_denominator_code::no_fraction ? underlying_price * 1.0 : underlying_price * 1.0'
        doc: 'Underlying Price scaled by the decimals Underlying Price Denominator Code states'
      scaled_bid_price:
        value: 'premium_price_denominator_code == premium_price_denominator_code::ten ? bid_price / 10.0 : premium_price_denominator_code == premium_price_denominator_code::hundred ? bid_price / 100.0 : premium_price_denominator_code == premium_price_denominator_code::thousand ? bid_price / 1000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_thousand ? bid_price / 10000.0 : premium_price_denominator_code == premium_price_denominator_code::hundred_thousand ? bid_price / 100000.0 : premium_price_denominator_code == premium_price_denominator_code::million ? bid_price / 1000000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_million ? bid_price / 10000000.0 : premium_price_denominator_code == premium_price_denominator_code::no_fraction ? bid_price * 1.0 : bid_price * 1.0'
        doc: 'Bid Price scaled by the decimals Premium Price Denominator Code states'
      scaled_offer_price:
        value: 'premium_price_denominator_code == premium_price_denominator_code::ten ? offer_price / 10.0 : premium_price_denominator_code == premium_price_denominator_code::hundred ? offer_price / 100.0 : premium_price_denominator_code == premium_price_denominator_code::thousand ? offer_price / 1000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_thousand ? offer_price / 10000.0 : premium_price_denominator_code == premium_price_denominator_code::hundred_thousand ? offer_price / 100000.0 : premium_price_denominator_code == premium_price_denominator_code::million ? offer_price / 1000000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_million ? offer_price / 10000000.0 : premium_price_denominator_code == premium_price_denominator_code::no_fraction ? offer_price * 1.0 : offer_price * 1.0'
        doc: 'Offer Price scaled by the decimals Premium Price Denominator Code states'
  long_equity_and_index_quote_category:
    seq:
      - id: long_equity_and_index_quote_message_type
        type: u1
        enum: long_equity_and_index_quote_message_type
        doc: 'Long Equity And Index Quote message type'
      - id: long_equity_and_index_quote_message_payload
        type:
          switch-on: long_equity_and_index_quote_message_type
          cases:
            'long_equity_and_index_quote_message_type::regular_trading': long_equity_and_index_quote_message
            'long_equity_and_index_quote_message_type::non_firm_quote': long_equity_and_index_quote_message
            'long_equity_and_index_quote_message_type::indicative_value': long_equity_and_index_quote_message
            'long_equity_and_index_quote_message_type::rotation': long_equity_and_index_quote_message
            'long_equity_and_index_quote_message_type::trading_halted': long_equity_and_index_quote_message
            'long_equity_and_index_quote_message_type::eligible_for_automatic_execution': long_equity_and_index_quote_message
            'long_equity_and_index_quote_message_type::bid_contains_customer_trading_interest': long_equity_and_index_quote_message
            'long_equity_and_index_quote_message_type::offer_contains_customer_trading_interest': long_equity_and_index_quote_message
            'long_equity_and_index_quote_message_type::both_bid_and_offer_contain_customer_trading_interest': long_equity_and_index_quote_message
            'long_equity_and_index_quote_message_type::offer_side_of_quote_not_firm_bid_side_firm': long_equity_and_index_quote_message
            'long_equity_and_index_quote_message_type::bid_side_of_quote_not_firm_offer_side_firm': long_equity_and_index_quote_message
  long_equity_and_index_quote_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: security_symbol
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'The security symbol is used for Equity and Index options. It identifies the unique symbol assigned to the underlying security. Left justified, space filled'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use. Filled with Hex 0x00'
      - id: expiration_block
        type: expiration_block
        doc: 'Expiration Block'
      - id: strike_price_denominator_code
        type: u1
        enum: strike_price_denominator_code
        doc: 'Indicates the position of the floating decimal point within the Strike Price field'
      - id: strike_price
        type: s4
        doc: 'The Strike Price of the option series'
      - id: premium_price_denominator_code
        type: u1
        enum: premium_price_denominator_code
        doc: 'Indicates the position of the floating decimal point within the Premium Price field'
      - id: bid_price
        type: s4
        doc: 'Represents the price at which a buyer is willing to buy an option'
      - id: bid_size
        type: u4
        doc: 'Number of contracts at the Bid Price'
      - id: offer_price
        type: s4
        doc: 'Represents the price at which a seller is offering to sell an option'
      - id: offer_size
        type: u4
        doc: 'Number of contracts at the Offer Price'
    instances:
      scaled_strike_price:
        value: 'strike_price_denominator_code == strike_price_denominator_code::ten ? strike_price / 10.0 : strike_price_denominator_code == strike_price_denominator_code::hundred ? strike_price / 100.0 : strike_price_denominator_code == strike_price_denominator_code::thousand ? strike_price / 1000.0 : strike_price_denominator_code == strike_price_denominator_code::ten_thousand ? strike_price / 10000.0 : strike_price_denominator_code == strike_price_denominator_code::hundred_thousand ? strike_price / 100000.0 : strike_price_denominator_code == strike_price_denominator_code::no_fraction ? strike_price * 1.0 : strike_price * 1.0'
        doc: 'Strike Price scaled by the decimals Strike Price Denominator Code states'
      scaled_bid_price:
        value: 'premium_price_denominator_code == premium_price_denominator_code::ten ? bid_price / 10.0 : premium_price_denominator_code == premium_price_denominator_code::hundred ? bid_price / 100.0 : premium_price_denominator_code == premium_price_denominator_code::thousand ? bid_price / 1000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_thousand ? bid_price / 10000.0 : premium_price_denominator_code == premium_price_denominator_code::hundred_thousand ? bid_price / 100000.0 : premium_price_denominator_code == premium_price_denominator_code::million ? bid_price / 1000000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_million ? bid_price / 10000000.0 : premium_price_denominator_code == premium_price_denominator_code::no_fraction ? bid_price * 1.0 : bid_price * 1.0'
        doc: 'Bid Price scaled by the decimals Premium Price Denominator Code states'
      scaled_offer_price:
        value: 'premium_price_denominator_code == premium_price_denominator_code::ten ? offer_price / 10.0 : premium_price_denominator_code == premium_price_denominator_code::hundred ? offer_price / 100.0 : premium_price_denominator_code == premium_price_denominator_code::thousand ? offer_price / 1000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_thousand ? offer_price / 10000.0 : premium_price_denominator_code == premium_price_denominator_code::hundred_thousand ? offer_price / 100000.0 : premium_price_denominator_code == premium_price_denominator_code::million ? offer_price / 1000000.0 : premium_price_denominator_code == premium_price_denominator_code::ten_million ? offer_price / 10000000.0 : premium_price_denominator_code == premium_price_denominator_code::no_fraction ? offer_price * 1.0 : offer_price * 1.0'
        doc: 'Offer Price scaled by the decimals Premium Price Denominator Code states'
  short_equity_and_index_quote_category:
    seq:
      - id: short_equity_and_index_quote_message_type
        type: u1
        enum: short_equity_and_index_quote_message_type
        doc: 'Short Equity And Index Quote message type'
      - id: short_equity_and_index_quote_message_payload
        type:
          switch-on: short_equity_and_index_quote_message_type
          cases:
            'short_equity_and_index_quote_message_type::regular_trading': short_equity_and_index_quote_message
            'short_equity_and_index_quote_message_type::non_firm_quote': short_equity_and_index_quote_message
            'short_equity_and_index_quote_message_type::indicative_value': short_equity_and_index_quote_message
            'short_equity_and_index_quote_message_type::rotation': short_equity_and_index_quote_message
            'short_equity_and_index_quote_message_type::trading_halted': short_equity_and_index_quote_message
            'short_equity_and_index_quote_message_type::eligible_for_automatic_execution': short_equity_and_index_quote_message
            'short_equity_and_index_quote_message_type::bid_contains_customer_trading_interest': short_equity_and_index_quote_message
            'short_equity_and_index_quote_message_type::offer_contains_customer_trading_interest': short_equity_and_index_quote_message
            'short_equity_and_index_quote_message_type::both_bid_and_offer_contain_customer_trading_interest': short_equity_and_index_quote_message
            'short_equity_and_index_quote_message_type::offer_side_of_quote_not_firm_bid_side_firm': short_equity_and_index_quote_message
            'short_equity_and_index_quote_message_type::bid_side_of_quote_not_firm_offer_side_firm': short_equity_and_index_quote_message
  short_equity_and_index_quote_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: security_symbol_short
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Security Symbol restricted to four characters for short quote messages (category ''q''). Left justified, space filled'
      - id: expiration_block
        type: expiration_block
        doc: 'Expiration Block'
      - id: strike_price_short
        type: decimal_u2_1
        doc: 'The Strike Price of the option series with implied Denominator Code A. Short quote variant. Implied decimal with scale 1e-1'
      - id: bid_price_short
        type: decimal_u2_2
        doc: 'Bid Price with implied Premium Denominator Code B. Short quote variant. Implied decimal with scale 1e-2'
      - id: bid_size_short
        type: u2
        doc: 'Number of contracts at the Bid Price. Short quote variant'
      - id: offer_price_short
        type: decimal_u2_2
        doc: 'Offer Price with implied Premium Denominator Code B. Short quote variant. Implied decimal with scale 1e-2'
      - id: offer_size_short
        type: u2
        doc: 'Number of contracts at the Offer Price. Short quote variant'
  administrative_category:
    seq:
      - id: administrative_message_type
        type: u1
        enum: administrative_message_type
        doc: 'Administrative message type'
      - id: administrative_message_payload
        type:
          switch-on: administrative_message_type
          cases:
            'administrative_message_type::administrative': administrative_message
  administrative_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: message_data_length
        type: u2
        doc: 'Length of the Message Data field, can be zero'
      - id: message_data
        type: str
        size: message_data_length
        encoding: ASCII
        pad-right: 0x20
        if: message_data_length > 0
        doc: 'Variable length printable Ascii text up to 200 characters'
  control_category:
    seq:
      - id: control_message_type
        type: u1
        enum: control_message_type
        doc: 'Control message type'
      - id: control_message_payload
        type:
          switch-on: control_message_type
          cases:
            'control_message_type::start_of_day': control_message
            'control_message_type::start_of_summary': control_message
            'control_message_type::end_of_summary': control_message
            'control_message_type::end_of_day': control_message
            'control_message_type::line_integrity': control_message
  control_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
  sequence_number_status_category:
    seq:
      - id: sequence_number_status_message_type
        type: str
        size: 1
        encoding: ASCII
        doc: 'Sequence Number Status message type'
      - id: sequence_number_status_message_payload
        type:
          switch-on: sequence_number_status_message_type
          cases:
            '"L"': block_sequence_number_status_inquiry_request_message
            '"M"': block_sequence_number_status_response_message
            '"R"': message_count_status_inquiry_request_message
            '"S"': message_count_status_response_message
  block_sequence_number_status_inquiry_request_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: reserved_4
        size: 4
        doc: 'Reserved for future use. Filled with Hex 0x00'
      - id: second_reserved_4
        size: 4
        doc: 'Reserved for future use. Filled with Hex 0x00'
  block_sequence_number_status_response_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: block_sequence_number
        type: u4
        doc: 'Last Block Sequence Number received on the input line'
      - id: reserved_4
        size: 4
        doc: 'Reserved for future use. Filled with Hex 0x00'
  message_count_status_inquiry_request_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: reserved_8
        size: 8
        doc: 'Reserved for future use. Filled with Hex 0x00'
  message_count_status_response_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: message_count
        type: u8
        doc: 'Count of messages received on the line since startup'
  underlying_value_message_category:
    seq:
      - id: underlying_value_message_message_type
        type: str
        size: 1
        encoding: ASCII
        doc: 'Underlying Value Message message type'
      - id: underlying_value_message_message_payload
        type:
          switch-on: underlying_value_message_message_type
          cases:
            '" "': underlying_value_last_sale_message
            '"I"': underlying_value_bid_and_offer_message
  underlying_value_last_sale_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: security_symbol
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'The security symbol is used for Equity and Index options. It identifies the unique symbol assigned to the underlying security. Left justified, space filled'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use. Filled with Hex 0x00'
      - id: index_value_denominator_code
        type: u1
        enum: index_value_denominator_code
        doc: 'Indicates the position of the floating decimal point within the Index Value field'
      - id: index_value
        type: s4
        doc: 'Last Sale Index Value'
      - id: reserved_4
        size: 4
        doc: 'Reserved for future use. Filled with Hex 0x00'
    instances:
      scaled_index_value:
        value: 'index_value_denominator_code == index_value_denominator_code::ten ? index_value / 10.0 : index_value_denominator_code == index_value_denominator_code::hundred ? index_value / 100.0 : index_value_denominator_code == index_value_denominator_code::thousand ? index_value / 1000.0 : index_value_denominator_code == index_value_denominator_code::ten_thousand ? index_value / 10000.0 : index_value_denominator_code == index_value_denominator_code::hundred_thousand ? index_value / 100000.0 : index_value_denominator_code == index_value_denominator_code::million ? index_value / 1000000.0 : index_value_denominator_code == index_value_denominator_code::ten_million ? index_value / 10000000.0 : index_value_denominator_code == index_value_denominator_code::no_fraction ? index_value * 1.0 : index_value * 1.0'
        doc: 'Index Value scaled by the decimals Index Value Denominator Code states'
  underlying_value_bid_and_offer_message:
    seq:
      - id: session_indicator
        type: u1
        enum: session_indicator
        doc: 'Session Indicator value on messages from Participant to OPRA. 0x00 for regular trading session, 0x01 to 0x05 for Pre-Market trading session (Global Trading Hours)'
      - id: participant_reference_number
        type: u4
        doc: 'Optional reference number for use by the Participant. Does not need to be unique on a per security basis'
      - id: security_symbol
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'The security symbol is used for Equity and Index options. It identifies the unique symbol assigned to the underlying security. Left justified, space filled'
      - id: reserved_1
        size: 1
        doc: 'Reserved for future use. Filled with Hex 0x00'
      - id: index_value_denominator_code
        type: u1
        enum: index_value_denominator_code
        doc: 'Indicates the position of the floating decimal point within the Index Value field'
      - id: bid_index_value
        type: s4
        doc: 'Index value using current bid values of component securities'
      - id: offer_index_value
        type: s4
        doc: 'Index value using current offer values of component securities'
    instances:
      scaled_bid_index_value:
        value: 'index_value_denominator_code == index_value_denominator_code::ten ? bid_index_value / 10.0 : index_value_denominator_code == index_value_denominator_code::hundred ? bid_index_value / 100.0 : index_value_denominator_code == index_value_denominator_code::thousand ? bid_index_value / 1000.0 : index_value_denominator_code == index_value_denominator_code::ten_thousand ? bid_index_value / 10000.0 : index_value_denominator_code == index_value_denominator_code::hundred_thousand ? bid_index_value / 100000.0 : index_value_denominator_code == index_value_denominator_code::million ? bid_index_value / 1000000.0 : index_value_denominator_code == index_value_denominator_code::ten_million ? bid_index_value / 10000000.0 : index_value_denominator_code == index_value_denominator_code::no_fraction ? bid_index_value * 1.0 : bid_index_value * 1.0'
        doc: 'Bid Index Value scaled by the decimals Index Value Denominator Code states'
      scaled_offer_index_value:
        value: 'index_value_denominator_code == index_value_denominator_code::ten ? offer_index_value / 10.0 : index_value_denominator_code == index_value_denominator_code::hundred ? offer_index_value / 100.0 : index_value_denominator_code == index_value_denominator_code::thousand ? offer_index_value / 1000.0 : index_value_denominator_code == index_value_denominator_code::ten_thousand ? offer_index_value / 10000.0 : index_value_denominator_code == index_value_denominator_code::hundred_thousand ? offer_index_value / 100000.0 : index_value_denominator_code == index_value_denominator_code::million ? offer_index_value / 1000000.0 : index_value_denominator_code == index_value_denominator_code::ten_million ? offer_index_value / 10000000.0 : index_value_denominator_code == index_value_denominator_code::no_fraction ? offer_index_value * 1.0 : offer_index_value * 1.0'
        doc: 'Offer Index Value scaled by the decimals Index Value Denominator Code states'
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
  decimal_u2_1:
    seq:
      - id: mantissa
        type: u2
    instances:
      real:
        value: mantissa / 10.0
  decimal_u2_2:
    seq:
      - id: mantissa
        type: u2
    instances:
      real:
        value: mantissa / 100.0

enums:
  participant_id:
    0x41:
      id: 'amex'
      doc: 'NYSE American'
    0x42:
      id: 'box_field'
      doc: 'Boston Options Exchange'
    0x43:
      id: 'cboe'
      doc: 'Cboe Options Exchange'
    0x44:
      id: 'emerald'
      doc: 'MIAX Emerald'
    0x45:
      id: 'edgx'
      doc: 'Cboe EDGX Options'
    0x47:
      id: 'mx2'
      doc: 'MX2 Options'
    0x48:
      id: 'gemx'
      doc: 'Nasdaq GEMX'
    0x49:
      id: 'ise'
      doc: 'Nasdaq ISE'
    0x4a:
      id: 'mrx'
      doc: 'Nasdaq MRX'
    0x4d:
      id: 'miax'
      doc: 'Miami International'
    0x4e:
      id: 'nyse'
      doc: 'NYSE ARCA'
    0x4f:
      id: 'opra'
      doc: 'Options Price Reporting'
    0x50:
      id: 'pearl'
      doc: 'MIAX PEARL'
    0x51:
      id: 'nasd'
      doc: 'NASDAQ Options Market'
    0x53:
      id: 'sphr'
      doc: 'MIAX Sapphire'
    0x54:
      id: 'bx'
      doc: 'NASDAQ BX Options'
    0x55:
      id: 'memx'
      doc: 'Members Options Exchange'
    0x56:
      id: 'iex'
      doc: 'IEX Options LLC'
    0x57:
      id: 'c2'
      doc: 'Cboe C2 Options Exchange'
    0x58:
      id: 'phlx'
      doc: 'NASDAQ PHLX'
    0x5a:
      id: 'bats'
      doc: 'Cboe BZX Options'
  message_category:
    0x61:
      id: 'equity_and_index_last_sale'
      doc: 'Equity And Index Last Sale Message Used To Report Equity And Index Options Last Sale Information'
    0x66:
      id: 'equity_and_index_end_of_day_summary'
      doc: 'Equity And Index End Of Day Summary Message Providing Per Symbol Open High Low Last Net Change And Underlying Information'
    0x6b:
      id: 'long_equity_and_index_quote'
      doc: 'Long Equity And Index Quote Message Containing A Full Quote Using Four Byte Integers For Prices And Sizes'
    0x71:
      id: 'short_equity_and_index_quote'
      doc: 'Short Equity And Index Quote Message Containing A Short Quote Using Two Byte Unsigned Integers For Prices And Sizes'
    0x43:
      id: 'administrative'
      doc: 'Administrative Unformatted Message Carrying Free Form Printable Ascii Text Up To 200 Characters'
    0x48:
      id: 'control'
      doc: 'Control Message Performs Specified Control Functions Consists Of Standard Message Header Only'
    0x4e:
      id: 'sequence_number_status'
      doc: 'Sequence Number Status Messages Synchronize Block Sequence Numbers And Retrieve Message Counts'
    0x59:
      id: 'underlying_value_message'
      doc: 'Underlying Value Message Containing Index Values For The Underlying Security'
  equity_and_index_last_sale_message_type:
    0x41:
      id: 'canc'
      doc: 'Canc'
    0x42:
      id: 'oseq'
      doc: 'Oseq'
    0x43:
      id: 'cncl'
      doc: 'Cncl'
    0x44:
      id: 'late'
      doc: 'Late'
    0x45:
      id: 'cnco'
      doc: 'Cnco'
    0x46:
      id: 'open'
      doc: 'Open'
    0x47:
      id: 'cnol'
      doc: 'Cnol'
    0x48:
      id: 'opnl'
      doc: 'Opnl'
    0x49:
      id: 'auto_field'
      doc: 'Auto'
    0x4a:
      id: 'reop'
      doc: 'Reop'
    0x53:
      id: 'isoi'
      doc: 'Isoi'
    0x61:
      id: 'slan'
      doc: 'Slan'
    0x62:
      id: 'slai'
      doc: 'Slai'
    0x63:
      id: 'slcn'
      doc: 'Slcn'
    0x64:
      id: 'scli'
      doc: 'Scli'
    0x65:
      id: 'slft'
      doc: 'Slft'
    0x66:
      id: 'mlet'
      doc: 'Mlet'
    0x67:
      id: 'mlat'
      doc: 'Mlat'
    0x68:
      id: 'mlct'
      doc: 'Mlct'
    0x69:
      id: 'mlft'
      doc: 'Mlft'
    0x6a:
      id: 'mesl'
      doc: 'Mesl'
    0x6b:
      id: 'tlat'
      doc: 'Tlat'
    0x6c:
      id: 'masl'
      doc: 'Masl'
    0x6d:
      id: 'mfsl'
      doc: 'Mfsl'
    0x6e:
      id: 'tlet'
      doc: 'Tlet'
    0x6f:
      id: 'tlct'
      doc: 'Tlct'
    0x70:
      id: 'tlft'
      doc: 'Tlft'
    0x71:
      id: 'tesl'
      doc: 'Tesl'
    0x72:
      id: 'tasl'
      doc: 'Tasl'
    0x73:
      id: 'tfsl'
      doc: 'Tfsl'
    0x74:
      id: 'cbmo'
      doc: 'Cbmo'
    0x75:
      id: 'mctp'
      doc: 'Mctp'
    0x76:
      id: 'exht'
      doc: 'Exht'
  session_indicator:
    0:
      id: 'regular'
      doc: 'Regular trading session (only used for Regular OPRA Session)'
    1:
      id: 'gth_monday'
      doc: 'Pre-Market trading session (Global Trading Hours): trade day Monday'
    2:
      id: 'gth_tuesday'
      doc: 'Pre-Market trading session (Global Trading Hours): trade day Tuesday'
    3:
      id: 'gth_wednesday'
      doc: 'Pre-Market trading session (Global Trading Hours): trade day Wednesday'
    4:
      id: 'gth_thursday'
      doc: 'Pre-Market trading session (Global Trading Hours): trade day Thursday'
    5:
      id: 'gth_friday'
      doc: 'Pre-Market trading session (Global Trading Hours): trade day Friday'
  expiration_month:
    0x41:
      id: 'call_january'
      doc: 'Call January'
    0x42:
      id: 'call_february'
      doc: 'Call February'
    0x43:
      id: 'call_march'
      doc: 'Call March'
    0x44:
      id: 'call_april'
      doc: 'Call April'
    0x45:
      id: 'call_may'
      doc: 'Call May'
    0x46:
      id: 'call_june'
      doc: 'Call June'
    0x47:
      id: 'call_july'
      doc: 'Call July'
    0x48:
      id: 'call_august'
      doc: 'Call August'
    0x49:
      id: 'call_september'
      doc: 'Call September'
    0x4a:
      id: 'call_october'
      doc: 'Call October'
    0x4b:
      id: 'call_november'
      doc: 'Call November'
    0x4c:
      id: 'call_december'
      doc: 'Call December'
    0x4d:
      id: 'put_january'
      doc: 'Put January'
    0x4e:
      id: 'put_february'
      doc: 'Put February'
    0x4f:
      id: 'put_march'
      doc: 'Put March'
    0x50:
      id: 'put_april'
      doc: 'Put April'
    0x51:
      id: 'put_may'
      doc: 'Put May'
    0x52:
      id: 'put_june'
      doc: 'Put June'
    0x53:
      id: 'put_july'
      doc: 'Put July'
    0x54:
      id: 'put_august'
      doc: 'Put August'
    0x55:
      id: 'put_september'
      doc: 'Put September'
    0x56:
      id: 'put_october'
      doc: 'Put October'
    0x57:
      id: 'put_november'
      doc: 'Put November'
    0x58:
      id: 'put_december'
      doc: 'Put December'
  strike_price_denominator_code:
    0x41:
      id: 'ten'
      doc: '10'
    0x42:
      id: 'hundred'
      doc: '100'
    0x43:
      id: 'thousand'
      doc: '1,000'
    0x44:
      id: 'ten_thousand'
      doc: '10,000'
    0x45:
      id: 'hundred_thousand'
      doc: '100,000'
    0x49:
      id: 'no_fraction'
      doc: 'No Fraction'
  premium_price_denominator_code:
    0x41:
      id: 'ten'
      doc: '10'
    0x42:
      id: 'hundred'
      doc: '100'
    0x43:
      id: 'thousand'
      doc: '1,000'
    0x44:
      id: 'ten_thousand'
      doc: '10,000'
    0x45:
      id: 'hundred_thousand'
      doc: '100,000'
    0x46:
      id: 'million'
      doc: '1,000,000'
    0x47:
      id: 'ten_million'
      doc: '10,000,000'
    0x49:
      id: 'no_fraction'
      doc: 'No Fraction'
  trading_session_identifier:
    0:
      id: 'regular_trading_session'
      doc: 'Regular Trading Session'
    1:
      id: 'extended_trading_session'
      doc: 'Extended Trading Session'
  equity_and_index_end_of_day_summary_message_type:
    0x20:
      id: 'end_of_day_summary'
      doc: 'End Of Day Summary'
  underlying_price_denominator_code:
    0x41:
      id: 'ten'
      doc: '10'
    0x42:
      id: 'hundred'
      doc: '100'
    0x43:
      id: 'thousand'
      doc: '1,000'
    0x44:
      id: 'ten_thousand'
      doc: '10,000'
    0x45:
      id: 'hundred_thousand'
      doc: '100,000'
    0x46:
      id: 'million'
      doc: '1,000,000'
    0x47:
      id: 'ten_million'
      doc: '10,000,000'
    0x48:
      id: 'hundred_million'
      doc: '100,000,000'
    0x49:
      id: 'no_fraction'
      doc: 'No Fraction'
  long_equity_and_index_quote_message_type:
    0x20:
      id: 'regular_trading'
      doc: 'Regular Trading'
    0x46:
      id: 'non_firm_quote'
      doc: 'Non Firm Quote'
    0x49:
      id: 'indicative_value'
      doc: 'Indicative Value'
    0x52:
      id: 'rotation'
      doc: 'Rotation'
    0x54:
      id: 'trading_halted'
      doc: 'Trading Halted'
    0x41:
      id: 'eligible_for_automatic_execution'
      doc: 'Eligible For Automatic Execution'
    0x42:
      id: 'bid_contains_customer_trading_interest'
      doc: 'Bid Contains Customer Trading Interest'
    0x4f:
      id: 'offer_contains_customer_trading_interest'
      doc: 'Offer Contains Customer Trading Interest'
    0x43:
      id: 'both_bid_and_offer_contain_customer_trading_interest'
      doc: 'Both Bid And Offer Contain Customer Trading Interest'
    0x58:
      id: 'offer_side_of_quote_not_firm_bid_side_firm'
      doc: 'Offer Side Of Quote Not Firm Bid Side Firm'
    0x59:
      id: 'bid_side_of_quote_not_firm_offer_side_firm'
      doc: 'Bid Side Of Quote Not Firm Offer Side Firm'
  short_equity_and_index_quote_message_type:
    0x20:
      id: 'regular_trading'
      doc: 'Regular Trading'
    0x46:
      id: 'non_firm_quote'
      doc: 'Non Firm Quote'
    0x49:
      id: 'indicative_value'
      doc: 'Indicative Value'
    0x52:
      id: 'rotation'
      doc: 'Rotation'
    0x54:
      id: 'trading_halted'
      doc: 'Trading Halted'
    0x41:
      id: 'eligible_for_automatic_execution'
      doc: 'Eligible For Automatic Execution'
    0x42:
      id: 'bid_contains_customer_trading_interest'
      doc: 'Bid Contains Customer Trading Interest'
    0x4f:
      id: 'offer_contains_customer_trading_interest'
      doc: 'Offer Contains Customer Trading Interest'
    0x43:
      id: 'both_bid_and_offer_contain_customer_trading_interest'
      doc: 'Both Bid And Offer Contain Customer Trading Interest'
    0x58:
      id: 'offer_side_of_quote_not_firm_bid_side_firm'
      doc: 'Offer Side Of Quote Not Firm Bid Side Firm'
    0x59:
      id: 'bid_side_of_quote_not_firm_offer_side_firm'
      doc: 'Bid Side Of Quote Not Firm Offer Side Firm'
  administrative_message_type:
    0x20:
      id: 'administrative'
      doc: 'Administrative'
  control_message_type:
    0x43:
      id: 'start_of_day'
      doc: 'Start Of Day'
    0x45:
      id: 'start_of_summary'
      doc: 'Start Of Summary'
    0x46:
      id: 'end_of_summary'
      doc: 'End Of Summary'
    0x4a:
      id: 'end_of_day'
      doc: 'End Of Day'
    0x4f:
      id: 'line_integrity'
      doc: 'Line Integrity'
  index_value_denominator_code:
    0x41:
      id: 'ten'
      doc: '10'
    0x42:
      id: 'hundred'
      doc: '100'
    0x43:
      id: 'thousand'
      doc: '1,000'
    0x44:
      id: 'ten_thousand'
      doc: '10,000'
    0x45:
      id: 'hundred_thousand'
      doc: '100,000'
    0x46:
      id: 'million'
      doc: '1,000,000'
    0x47:
      id: 'ten_million'
      doc: '10,000,000'
    0x49:
      id: 'no_fraction'
      doc: 'No Fraction'

