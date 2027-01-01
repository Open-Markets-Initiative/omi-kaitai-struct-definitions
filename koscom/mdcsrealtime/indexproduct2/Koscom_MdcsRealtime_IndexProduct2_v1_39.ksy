# ---------------------------------------------------------------------
# Kaitai struct definition for: Koscom MdcsRealtime IndexProduct2 Exture v1.39
#
# Protocol:
#   Organization: Koscom Co., Ltd.
#   Protocol: MDCS Realtime Index Product 2
#   Encoding: Exture
#   Version: 1.39
#   Date: 5/18/2026
#   Specification: 4.KRX Next Generation System_SPEC_KRX Index_v1.39.xlsx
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
  id: koscom_mdcsrealtime_indexproduct2_exture_v1_39
  title: Koscom MdcsRealtime IndexProduct2 Exture v1.39
  license: MIT-0
  endian: be

doc: 'Koscom Co., Ltd. MDCS Realtime Market Data MDCS Realtime Index Product 2 Exture v1.39'
doc-ref: https://www.koscom.co.kr/eng

seq:
  - id: packet
    type: packet_struct
    repeat: eos
    doc: 'Koscom MDCS Exture Udp Packet'

types:
  packet_struct:
    seq:
      - id: tr_code
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Five-character ASCII TR-CODE identifying the disseminated market data record. Formed by concatenating a 2-character Data Category (message family, e.g. "IA" Krx Index, "B6" Quote, "C4" Negotiated Trade, "A7" Market Operation TS) with a 3-character Information Category (market/product variant, typically 2-digit information code plus 1-character market code, e.g. "01S" = Equities/KOSPI, "01F" = Derivatives, "000" = All Market)'
      - id: payload
        type:
          switch-on: tr_code
          cases:
            '"I2000"': polling_data_message
            '"IA000"': krx_index_message
            '"IB000"': krx_estimated_index_message
            '"J2000"': global_index_message
            '"J4000"': bond_prime_index_message
            '"K1000"': bond_ktb_index_message
            '"K8000"': bond_ktb_index_term_structure_message
            '"IG000"': bond_index_krx_message
            '"Z5000"': foreign_partnership_index_1_message
            '"Z6000"': foreign_partnership_index_2_message
            '"Z4000"': foreign_partnership_index_1_holiday_message
            '"IH000"': krx_us_treasury_bond_10_y_index_message
            '"II000"': krx_us_treasury_bond_10_y_index_constituent_message
  polling_data_message:
    seq:
      - id: current_time
        type: hhmm_ascii_time
        doc: 'Current time in HHMM format, transmitted at one-minute intervals'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  krx_index_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index identifier. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: isin_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN code for the index. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Index calculation time as HHMMSS, or a session code'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current index value'
      - id: index_change_sign_against_the_previous_day
        type: u1
        enum: index_change_sign_against_the_previous_day
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' unchanged, ''-'' declined'
      - id: index_change_against_the_previous_day
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading volume. Always 000000000000'
      - id: accumulated_trading_value
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading value. Always 000000000000'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. Always 4 ASCII space characters'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  krx_estimated_index_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index identifier. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: isin_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN code for the index. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Index calculation time as HHMMSS, or a session code'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current index value'
      - id: index_change_sign_against_the_previous_day
        type: u1
        enum: index_change_sign_against_the_previous_day
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' unchanged, ''-'' declined'
      - id: index_change_against_the_previous_day
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading volume. Always 000000000000'
      - id: accumulated_trading_value
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading value. Always 000000000000'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. Always 4 ASCII space characters'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  global_index_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index identifier. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: isin_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN code for the index. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: business_date
        type: yyyymmdd_ascii_date
        doc: 'Business Date. YYYYMMDD'
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Index calculation time as HHMMSS, or a session code'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current index value'
      - id: index_change_sign_against_the_previous_day
        type: u1
        enum: index_change_sign_against_the_previous_day
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' unchanged, ''-'' declined'
      - id: index_change_against_the_previous_day
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day'
      - id: currency_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Currency Code'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. Always 4 ASCII space characters'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  bond_prime_index_message:
    seq:
      - id: calculating_date
        type: yyyymmdd_ascii_date
        doc: 'Calculating Date. YYYYMMDD'
      - id: calculating_time
        type: hhmmss_ascii_time_8
        doc: 'Calculation time in HHMMSS plus two trailing spaces'
      - id: group_code
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Bond Prime Index Group Code. JA000 group identifier; check the TR-CODE for the specific group'
      - id: maturity_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Bond Prime Index Maturity Code. JA000 maturity identifier; check the TR-CODE for the specific maturity bucket'
      - id: clean_price_index_krx
        type: str
        size: 16
        encoding: ASCII
        doc: 'Clean price index value (16 ASCII digits with 6 implied decimal places)'
      - id: total_earnings_index
        type: str
        size: 16
        encoding: ASCII
        doc: 'Total Earnings Index'
      - id: clean_price_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Weighted clean price index value (16 ASCII digits with 6 implied decimal places)'
      - id: total_earnings_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Weighted total earnings index value (16 ASCII digits with 6 implied decimal places)'
      - id: weight_of_clean_index_value_for_integrity_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Integrity-index weight for the clean index value (16 ASCII digits with 6 implied decimal places)'
      - id: weight_of_sum_index_value_for_integrity_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Integrity-index weight for the sum index value (16 ASCII digits with 6 implied decimal places)'
      - id: average_duration
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average Duration'
      - id: average_convexity
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average Convexity'
      - id: average_yld
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average YLD. Unit: percent'
      - id: transmission_time
        type: hhmmsscc_ascii_time
        doc: 'Transmission time in HHMMSSMM format (8 ASCII digits)'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  bond_ktb_index_message:
    seq:
      - id: bond_index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Bond index identifier. Examples: BGG01T (KTB Index), BGG03T (KTB 10Y Index)'
      - id: base_date
        type: yyyymmdd_ascii_date
        doc: 'Base date for the index calculation in YYYYMMDD format'
      - id: base_time
        type: hhmmss_ascii_time_6
        doc: 'Base time for the index calculation in HHMMSS format'
      - id: total_profit_index
        type: str
        size: 11
        encoding: ASCII
        doc: 'Total profit index (11 ASCII digits with 4 implied decimal places)'
      - id: clean_price_index_ktb
        type: str
        size: 11
        encoding: ASCII
        doc: 'Clean price index (11 ASCII digits with 4 implied decimal places)'
      - id: market_price_index_ktb
        type: str
        size: 11
        encoding: ASCII
        doc: 'Market price index (11 ASCII digits with 4 implied decimal places)'
      - id: call_reinvestment_index_ktb
        type: str
        size: 11
        encoding: ASCII
        doc: 'Call re-investment index (11 ASCII digits with 4 implied decimal places)'
      - id: zero_reinvestment_index_ktb
        type: str
        size: 11
        encoding: ASCII
        doc: 'Zero re-investment index (11 ASCII digits with 4 implied decimal places)'
      - id: futures_basis_price
        type: str
        size: 10
        encoding: ASCII
        doc: 'Futures basis price (10 ASCII digits with 2 implied decimal places)'
      - id: duration
        type: str
        size: 7
        encoding: ASCII
        doc: 'Bond index average duration (7 ASCII digits with 3 implied decimal places)'
      - id: convexity
        type: str
        size: 7
        encoding: ASCII
        doc: 'Bond index average convexity (7 ASCII digits with 3 implied decimal places)'
      - id: average_ytm
        type: str
        size: 7
        encoding: ASCII
        doc: 'Average yield to maturity (7 ASCII digits with 3 implied decimal places). Unit: percent'
      - id: average_forward_ytm
        type: str
        size: 7
        encoding: ASCII
        doc: 'Average forward yield to maturity (7 ASCII digits with 3 implied decimal places). Unit: percent'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  bond_ktb_index_term_structure_message:
    seq:
      - id: bond_index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Bond index identifier. Examples: BGG01T (KTB Index), BGG03T (KTB 10Y Index)'
      - id: base_date
        type: yyyymmdd_ascii_date
        doc: 'Base date for the index calculation in YYYYMMDD format'
      - id: base_time
        type: hhmmss_ascii_time_6
        doc: 'Base time for the index calculation in HHMMSS format'
      - id: isin_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN code for the index. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: basis_price
        type: str
        size: 10
        encoding: ASCII
        doc: 'Basis price of the constituent (10 ASCII digits with 2 implied decimal places)'
      - id: clean_price
        type: str
        size: 10
        encoding: ASCII
        doc: 'Clean price of the constituent (10 ASCII digits with 2 implied decimal places)'
      - id: average_ytm
        type: str
        size: 7
        encoding: ASCII
        doc: 'Average yield to maturity (7 ASCII digits with 3 implied decimal places). Unit: percent'
      - id: index_constituent
        type: u1
        enum: index_constituent
        doc: 'Flag identifying whether the security is included in the index. ''0'' securities are included in the ETF but not in the Index; ''1'' securities are included in the Index'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  bond_index_krx_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'Message sequence number assigned by the Market Engine. Nullable, No Value ='
      - id: calculating_date
        type: yyyymmdd_ascii_date
        doc: 'Calculating Date. YYYYMMDD'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index identifier. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: clean_price_index_krx
        type: str
        size: 16
        encoding: ASCII
        doc: 'Clean price index value (16 ASCII digits with 6 implied decimal places)'
      - id: total_earnings_index
        type: str
        size: 16
        encoding: ASCII
        doc: 'Total Earnings Index'
      - id: market_price_index_krx
        type: str
        size: 16
        encoding: ASCII
        doc: 'Market price index value (16 ASCII digits with 6 implied decimal places)'
      - id: zero_reinvestment_index_krx
        type: str
        size: 16
        encoding: ASCII
        doc: 'Zero re-investment index value (16 ASCII digits with 6 implied decimal places)'
      - id: call_reinvestment_index_krx
        type: str
        size: 16
        encoding: ASCII
        doc: 'Call re-investment index value (16 ASCII digits with 6 implied decimal places)'
      - id: clean_price_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Weighted clean price index value (16 ASCII digits with 6 implied decimal places)'
      - id: total_earnings_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Weighted total earnings index value (16 ASCII digits with 6 implied decimal places)'
      - id: market_price_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Weighted market price index value (16 ASCII digits with 6 implied decimal places)'
      - id: zero_re_investment_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Weighted zero re-investment index value (16 ASCII digits with 6 implied decimal places)'
      - id: call_re_investment_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Weighted call re-investment index value (16 ASCII digits with 6 implied decimal places)'
      - id: weight_of_clean_index_value_for_integrity_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Integrity-index weight for the clean index value (16 ASCII digits with 6 implied decimal places)'
      - id: weight_of_sum_index_value_for_integrity_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Integrity-index weight for the sum index value (16 ASCII digits with 6 implied decimal places)'
      - id: weight_of_zero_re_investment_index_value_for_integrity_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Integrity-index weight for the zero re-investment index value (16 ASCII digits with 6 implied decimal places)'
      - id: weight_of_call_re_investment_index_value_for_integrity_index_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Integrity-index weight for the call re-investment index value (16 ASCII digits with 6 implied decimal places)'
      - id: average_duration
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average Duration'
      - id: average_convexity
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average Convexity'
      - id: average_yld
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average YLD. Unit: percent'
      - id: average_coupon_price
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average Coupon Price. Unit: percent'
      - id: average_remaining_maturity_price
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average Remaining Maturity Price. Unit: year'
      - id: average_current_yield
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average current yield (16 ASCII digits with 6 implied decimal places)'
      - id: average_spread_sign
        type: u1
        enum: average_spread_sign
        doc: 'Sign of the average spread. ''+'' ascended, '' '' unchanged, ''-'' declined'
      - id: average_spread
        type: str
        size: 16
        encoding: ASCII
        doc: 'Magnitude of the average spread (16 ASCII digits with 6 implied decimal places)'
      - id: index_number_of_securities
        type: str
        size: 8
        encoding: ASCII
        doc: 'Number of constituent securities included in the index (8 ASCII digits)'
      - id: issued_amount
        type: str
        size: 20
        encoding: ASCII
        doc: 'Total issued amount across constituents (20 ASCII digits). Unit: KRW'
      - id: issued_amount_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Weighted issued amount (16 ASCII digits with 6 implied decimal places)'
      - id: index_market_capitalization
        type: str
        size: 20
        encoding: ASCII
        doc: 'Total market capitalization of the index constituents (20 ASCII digits). Unit: KRW'
      - id: market_capitalization_weight
        type: str
        size: 16
        encoding: ASCII
        doc: 'Weighted market capitalization (16 ASCII digits with 6 implied decimal places)'
      - id: accumulated_cash
        type: str
        size: 26
        encoding: ASCII
        doc: 'Accumulated cash position (26 ASCII digits with 6 implied decimal places)'
      - id: cash_inflow
        type: str
        size: 26
        encoding: ASCII
        doc: 'Cash inflow during the calculation period (26 ASCII digits with 6 implied decimal places)'
      - id: reinvest_call_cash
        type: str
        size: 26
        encoding: ASCII
        doc: 'Reinvested call cash during the calculation period (26 ASCII digits with 6 implied decimal places)'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  foreign_partnership_index_1_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index identifier. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: isin_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN code for the index. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Index calculation time as HHMMSS, or a session code'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current index value'
      - id: closing_price_type_code
        type: u1
        enum: closing_price_type_code
        doc: 'Space during the regular session, 0 the day''s closing price, 1 the previous day''s closing price, 2 no calculation during the regular session'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. Always 4 ASCII space characters'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  foreign_partnership_index_2_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index identifier. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: isin_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN code for the index. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Index calculation time as HHMMSS, or a session code'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current index value'
      - id: index_change_sign_against_the_previous_day
        type: u1
        enum: index_change_sign_against_the_previous_day
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' unchanged, ''-'' declined'
      - id: index_change_against_the_previous_day
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading volume. Always 000000000000'
      - id: accumulated_trading_value
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading value. Always 000000000000'
      - id: closing_price_type_code
        type: u1
        enum: closing_price_type_code
        doc: 'Space during the regular session, 0 the day''s closing price, 1 the previous day''s closing price, 2 no calculation during the regular session'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. Always 4 ASCII space characters'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  foreign_partnership_index_1_holiday_message:
    seq:
      - id: batch_date
        type: yyyymmdd_ascii_date
        doc: 'Batch Date. YYYYMMDD'
      - id: business_date
        type: yyyymmdd_ascii_date
        doc: 'Business Date. YYYYMMDD'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index identifier. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: isin_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN code for the index. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current index value'
      - id: closing_price_type_code
        type: u1
        enum: closing_price_type_code
        doc: 'Space during the regular session, 0 the day''s closing price, 1 the previous day''s closing price, 2 no calculation during the regular session'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. Always 4 ASCII space characters'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  krx_us_treasury_bond_10_y_index_message:
    seq:
      - id: message_sequence_number_treasury
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Message Sequence Number'
      - id: calculating_date
        type: yyyymmdd_ascii_date
        doc: 'Calculating Date. YYYYMMDD'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index identifier. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: total_earnings_index
        type: str
        size: 16
        encoding: ASCII
        doc: 'Total Earnings Index'
      - id: clean_price_index
        type: str
        size: 16
        encoding: ASCII
        doc: 'Clean Price Index'
      - id: market_price_index
        type: str
        size: 16
        encoding: ASCII
        doc: 'Market Price Index'
      - id: average_duration
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average Duration'
      - id: average_convexity
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average Convexity'
      - id: average_yld
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average YLD. Unit: percent'
      - id: average_coupon_price
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average Coupon Price. Unit: percent'
      - id: average_remaining_maturity_price
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average Remaining Maturity Price. Unit: year'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  krx_us_treasury_bond_10_y_index_constituent_message:
    seq:
      - id: sequence_number
        type: str
        size: 11
        encoding: ASCII
        doc: 'Sequence Number'
      - id: date
        type: yyyymmdd_ascii_date
        doc: 'Date. YYYYMMDD'
      - id: index_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN code of the index: KRD020020JY7'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index identifier. Refer to Code Table sheet "Index List by Contracts (Real-Time)"'
      - id: index_name
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index Name: KRX U.S. Treasury Bond 10Y Index'
      - id: index_name_in_en
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index Name in EN: KRX U.S. Treasury Bond 10Y Index'
      - id: issue_isin
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Issue ISIN'
      - id: issue_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Issue Name'
      - id: issuer_name
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Issuer Name'
      - id: issue_date
        type: yyyymmdd_ascii_date
        doc: 'Issue Date. YYYYMMDD'
      - id: maturity_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date. YYYYMMDD'
      - id: remaining_expiration
        type: str
        size: 22
        encoding: ASCII
        doc: 'Remaining Expiration. Unit: year'
      - id: face_yield
        type: str
        size: 14
        encoding: ASCII
        doc: 'Face Yield. Unit: percent'
      - id: interest_calculation_cycle
        type: str
        size: 4
        encoding: ASCII
        doc: 'Interest Calculation Cycle'
      - id: currency_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Currency Code'
      - id: credit_grade
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Credit Grade'
      - id: sector_class
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: 'Sector Class'
      - id: valuation_base_date
        type: yyyymmdd_ascii_date
        doc: 'Valuation Base Date. YYYYMMDD'
      - id: today_clean_price
        type: str
        size: 16
        encoding: ASCII
        doc: 'Today Clean Price'
      - id: today_price
        type: str
        size: 16
        encoding: ASCII
        doc: 'Today Price'
      - id: today_weight
        type: str
        size: 13
        encoding: ASCII
        doc: 'Today Weight'
      - id: today_ytm_market_value
        type: str
        size: 13
        encoding: ASCII
        doc: 'Today YTM Market Value. Unit: percent'
      - id: today_bond_accrued_interest
        type: str
        size: 16
        encoding: ASCII
        doc: 'Today Bond Accrued Interest'
      - id: today_occurrence_cash
        type: str
        size: 26
        encoding: ASCII
        doc: 'Today Occurrence Cash'
      - id: today_duration
        type: str
        size: 17
        encoding: ASCII
        doc: 'Today Duration'
      - id: today_convexity
        type: str
        size: 17
        encoding: ASCII
        doc: 'Today Convexity'
      - id: last_valuation_base_date
        type: yyyymmdd_ascii_date
        doc: 'Last Valuation Base Date. YYYYMMDD'
      - id: previous_day_clean_price
        type: str
        size: 16
        encoding: ASCII
        doc: 'Previous Day Clean Price'
      - id: previous_day_price
        type: str
        size: 16
        encoding: ASCII
        doc: 'Previous Day Price'
      - id: previous_day_weight
        type: str
        size: 13
        encoding: ASCII
        doc: 'Previous Day Weight'
      - id: previous_day_ytm_market_value
        type: str
        size: 13
        encoding: ASCII
        doc: 'Previous Day YTM Market Value. Unit: percent'
      - id: previous_day_bond_accrued_interest
        type: str
        size: 16
        encoding: ASCII
        doc: 'Previous Day Bond Accrued Interest'
      - id: previous_day_occurrence_cash
        type: str
        size: 26
        encoding: ASCII
        doc: 'Previous Day Occurrence Cash'
      - id: previous_day_duration
        type: str
        size: 17
        encoding: ASCII
        doc: 'Previous Day Duration'
      - id: previous_day_convexity
        type: str
        size: 17
        encoding: ASCII
        doc: 'Previous Day Convexity'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF) marking the end of the message'
  hhmm_ascii_time:
    seq:
      - id: text
        type: str
        size: 4
        encoding: ASCII
    instances:
      hour:
        value: text.substring(0, 2).to_i
      minute:
        value: text.substring(2, 4).to_i
  hhmmss_ascii_time_6:
    seq:
      - id: text
        type: str
        size: 6
        encoding: ASCII
    instances:
      hour:
        value: text.substring(0, 2).to_i
      minute:
        value: text.substring(2, 4).to_i
      second:
        value: text.substring(4, 6).to_i
  yyyymmdd_ascii_date:
    seq:
      - id: text
        type: str
        size: 8
        encoding: ASCII
    instances:
      year:
        value: text.substring(0, 4).to_i
      month:
        value: text.substring(4, 6).to_i
      day:
        value: text.substring(6, 8).to_i
  hhmmss_ascii_time_8:
    seq:
      - id: text
        type: str
        size: 8
        encoding: ASCII
    instances:
      hour:
        value: text.substring(0, 2).to_i
      minute:
        value: text.substring(2, 4).to_i
      second:
        value: text.substring(4, 6).to_i
  hhmmsscc_ascii_time:
    seq:
      - id: text
        type: str
        size: 8
        encoding: ASCII
    instances:
      hour:
        value: text.substring(0, 2).to_i
      minute:
        value: text.substring(2, 4).to_i
      second:
        value: text.substring(4, 6).to_i
      hundredth:
        value: text.substring(6, 8).to_i
  str_8_nullable:
    seq:
      - id: value
        size: 8
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: text == "        "

enums:
  end_keyword:
    255:
      id: 'end_of_message'
      doc: 'End Of Message'
  index_change_sign_against_the_previous_day:
    0x2b:
      id: 'ascended'
      doc: 'Ascended'
    0x20:
      id: 'unchanged'
      doc: 'Unchanged'
    0x2d:
      id: 'declined'
      doc: 'Declined'
  index_constituent:
    0x30:
      id: 'included_in_etf_not_in_index'
      doc: 'Included In Etf Not In Index'
    0x31:
      id: 'included_in_index'
      doc: 'Included In Index'
  average_spread_sign:
    0x2b:
      id: 'ascended'
      doc: 'Ascended'
    0x20:
      id: 'unchanged'
      doc: 'Unchanged'
    0x2d:
      id: 'declined'
      doc: 'Declined'
  closing_price_type_code:
    0x20:
      id: 'regular_session'
      doc: 'Regular Session'
    0x30:
      id: 'closing_price'
      doc: 'Closing Price'
    0x31:
      id: 'previous_days_closing_price'
      doc: 'Previous Days Closing Price'
    0x32:
      id: 'no_calculation_during_regular_session'
      doc: 'No Calculation During Regular Session'

