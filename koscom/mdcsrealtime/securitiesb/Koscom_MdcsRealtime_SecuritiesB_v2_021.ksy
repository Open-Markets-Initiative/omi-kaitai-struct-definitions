# ---------------------------------------------------------------------
# Kaitai struct definition for: Koscom MdcsRealtime SecuritiesB Exture v2.021
#
# Protocol:
#   Organization: Koscom Co., Ltd.
#   Protocol: MDCS Realtime Securities B
#   Encoding: Exture
#   Version: 2.021
#   Date: 1/18/2027
#   Specification: 2. KRX Next Generation System_SPEC_KRX Market data_v2.021.xlsx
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
  id: koscom_mdcsrealtime_securitiesb_exture_v2_021
  title: Koscom MdcsRealtime SecuritiesB Exture v2.021
  license: MIT-0
  endian: be

doc: 'Koscom Co., Ltd. MDCS Realtime Market Data MDCS Realtime Securities B Exture v2.021'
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
            '"B601S"': securities_quote_mm_lp_excluded_message
            '"B601Q"': securities_quote_mm_lp_excluded_message
            '"B601X"': securities_quote_mm_lp_excluded_message
            '"B702S"': securities_quote_mm_lp_included_message
            '"B703S"': securities_quote_mm_lp_included_message
            '"B704S"': securities_quote_mm_lp_included_message
            '"B705S"': securities_quote_mm_lp_included_message
            '"B201S"': securities_snapshot_mm_lp_excluded_message
            '"B201Q"': securities_snapshot_mm_lp_excluded_message
            '"B202S"': securities_snapshot_mm_lp_included_message
            '"B203S"': securities_snapshot_mm_lp_included_message
            '"B204S"': securities_snapshot_mm_lp_included_message
            '"B205S"': securities_snapshot_mm_lp_included_message
            '"A301S"': securities_order_filled_message
            '"A302S"': securities_order_filled_message
            '"A303S"': securities_order_filled_message
            '"A304S"': securities_order_filled_message
            '"A305S"': securities_order_filled_message
            '"A301Q"': securities_order_filled_message
            '"A301X"': securities_order_filled_message
            '"C401S"': securities_negotiated_trade_message
            '"C402S"': securities_negotiated_trade_message
            '"C403S"': securities_negotiated_trade_message
            '"C404S"': securities_negotiated_trade_message
            '"C405S"': securities_negotiated_trade_message
            '"C401Q"': securities_negotiated_trade_message
            '"C401X"': securities_negotiated_trade_message
            '"A701S"': securities_market_operation_ts_message
            '"A702S"': securities_market_operation_ts_message
            '"A703S"': securities_market_operation_ts_message
            '"A704S"': securities_market_operation_ts_message
            '"A705S"': securities_market_operation_ts_message
            '"A701Q"': securities_market_operation_ts_message
            '"A701X"': securities_market_operation_ts_message
            '"A701B"': securities_market_operation_ts_message
            '"A701M"': securities_market_operation_ts_message
            '"A701K"': securities_market_operation_ts_message
            '"A701R"': securities_market_operation_ts_message
            '"A701F"': securities_market_operation_ts_message
            '"A702F"': securities_market_operation_ts_message
            '"A703F"': securities_market_operation_ts_message
            '"A704F"': securities_market_operation_ts_message
            '"A705F"': securities_market_operation_ts_message
            '"A706F"': securities_market_operation_ts_message
            '"A707F"': securities_market_operation_ts_message
            '"A708F"': securities_market_operation_ts_message
            '"A709F"': securities_market_operation_ts_message
            '"A710F"': securities_market_operation_ts_message
            '"A711F"': securities_market_operation_ts_message
            '"A712F"': securities_market_operation_ts_message
            '"A713F"': securities_market_operation_ts_message
            '"A715F"': securities_market_operation_ts_message
            '"A716F"': securities_market_operation_ts_message
            '"A717F"': securities_market_operation_ts_message
            '"A718F"': securities_market_operation_ts_message
            '"A701G"': securities_market_operation_ts_message
            '"A701E"': securities_market_operation_ts_message
            '"A401S"': securities_determination_of_base_price_message
            '"A403S"': securities_determination_of_base_price_message
            '"A404S"': securities_determination_of_base_price_message
            '"A405S"': securities_determination_of_base_price_message
            '"A401Q"': securities_determination_of_base_price_message
            '"A401X"': securities_determination_of_base_price_message
            '"A601S"': securities_issue_closing_message
            '"A602S"': securities_issue_closing_message
            '"A603S"': securities_issue_closing_message
            '"A604S"': securities_issue_closing_message
            '"A605S"': securities_issue_closing_message
            '"A601Q"': securities_issue_closing_message
            '"A601X"': securities_issue_closing_message
            '"A601G"': securities_issue_closing_message
            '"A601E"': securities_issue_closing_message
            '"M401S"': securities_market_operation_schedule_message
            '"M402S"': securities_market_operation_schedule_message
            '"M403S"': securities_market_operation_schedule_message
            '"M404S"': securities_market_operation_schedule_message
            '"M405S"': securities_market_operation_schedule_message
            '"M401Q"': securities_market_operation_schedule_message
            '"M401X"': securities_market_operation_schedule_message
            '"M401B"': securities_market_operation_schedule_message
            '"M401M"': securities_market_operation_schedule_message
            '"M401K"': securities_market_operation_schedule_message
            '"M401R"': securities_market_operation_schedule_message
            '"M401F"': securities_market_operation_schedule_message
            '"M402F"': securities_market_operation_schedule_message
            '"M403F"': securities_market_operation_schedule_message
            '"M404F"': securities_market_operation_schedule_message
            '"M405F"': securities_market_operation_schedule_message
            '"M406F"': securities_market_operation_schedule_message
            '"M407F"': securities_market_operation_schedule_message
            '"M408F"': securities_market_operation_schedule_message
            '"M409F"': securities_market_operation_schedule_message
            '"M410F"': securities_market_operation_schedule_message
            '"M411F"': securities_market_operation_schedule_message
            '"M412F"': securities_market_operation_schedule_message
            '"M413F"': securities_market_operation_schedule_message
            '"M415F"': securities_market_operation_schedule_message
            '"M416F"': securities_market_operation_schedule_message
            '"M417F"': securities_market_operation_schedule_message
            '"M418F"': securities_market_operation_schedule_message
            '"M401G"': securities_market_operation_schedule_message
            '"M401E"': securities_market_operation_schedule_message
            '"A501X"': securities_random_end_message
            '"A501G"': securities_random_end_message
            '"R801S"': securities_triggering_vi_message
            '"R803S"': securities_triggering_vi_message
            '"R804S"': securities_triggering_vi_message
            '"R805S"': securities_triggering_vi_message
            '"R801Q"': securities_triggering_vi_message
            '"O601S"': securities_quantity_allocation_message
            '"O603S"': securities_quantity_allocation_message
            '"O604S"': securities_quantity_allocation_message
            '"O605S"': securities_quantity_allocation_message
            '"O601Q"': securities_quantity_allocation_message
            '"O601X"': securities_quantity_allocation_message
            '"O601F"': securities_quantity_allocation_message
            '"O602F"': securities_quantity_allocation_message
            '"O603F"': securities_quantity_allocation_message
            '"O604F"': securities_quantity_allocation_message
            '"O605F"': securities_quantity_allocation_message
            '"O606F"': securities_quantity_allocation_message
            '"O607F"': securities_quantity_allocation_message
            '"O608F"': securities_quantity_allocation_message
            '"O609F"': securities_quantity_allocation_message
            '"O610F"': securities_quantity_allocation_message
            '"O611F"': securities_quantity_allocation_message
            '"O612F"': securities_quantity_allocation_message
            '"O613F"': securities_quantity_allocation_message
            '"O615F"': securities_quantity_allocation_message
            '"O616F"': securities_quantity_allocation_message
            '"O617F"': securities_quantity_allocation_message
            '"O618F"': securities_quantity_allocation_message
            '"R301S"': securities_member_firm_sanctions_message
            '"R302S"': securities_member_firm_sanctions_message
            '"R303S"': securities_member_firm_sanctions_message
            '"R304S"': securities_member_firm_sanctions_message
            '"R305S"': securities_member_firm_sanctions_message
            '"R301Q"': securities_member_firm_sanctions_message
            '"R301X"': securities_member_firm_sanctions_message
            '"R301B"': securities_member_firm_sanctions_message
            '"R301M"': securities_member_firm_sanctions_message
            '"R301K"': securities_member_firm_sanctions_message
            '"R301R"': securities_member_firm_sanctions_message
            '"A801S"': securities_equities_changes_of_batch_data_message
            '"A802S"': securities_equities_changes_of_batch_data_message
            '"A803S"': securities_equities_changes_of_batch_data_message
            '"A804S"': securities_equities_changes_of_batch_data_message
            '"A805S"': securities_equities_changes_of_batch_data_message
            '"A801Q"': securities_equities_changes_of_batch_data_message
            '"A801X"': securities_equities_changes_of_batch_data_message
            '"IF01S"': securities_group_order_acceptance_halt_message
            '"IF02S"': securities_group_order_acceptance_halt_message
            '"IF03S"': securities_group_order_acceptance_halt_message
            '"IF04S"': securities_group_order_acceptance_halt_message
            '"IF05S"': securities_group_order_acceptance_halt_message
            '"IF01Q"': securities_group_order_acceptance_halt_message
            '"IF01F"': securities_group_order_acceptance_halt_message
            '"IF02F"': securities_group_order_acceptance_halt_message
            '"IF03F"': securities_group_order_acceptance_halt_message
            '"IF04F"': securities_group_order_acceptance_halt_message
            '"IF05F"': securities_group_order_acceptance_halt_message
            '"IF06F"': securities_group_order_acceptance_halt_message
            '"IF07F"': securities_group_order_acceptance_halt_message
            '"IF08F"': securities_group_order_acceptance_halt_message
            '"IF09F"': securities_group_order_acceptance_halt_message
            '"IF10F"': securities_group_order_acceptance_halt_message
            '"IF11F"': securities_group_order_acceptance_halt_message
            '"IF12F"': securities_group_order_acceptance_halt_message
            '"IF13F"': securities_group_order_acceptance_halt_message
            '"IF15F"': securities_group_order_acceptance_halt_message
            '"IF16F"': securities_group_order_acceptance_halt_message
            '"IF17F"': securities_group_order_acceptance_halt_message
            '"IF18F"': securities_group_order_acceptance_halt_message
            '"A001S"': securities_equities_batch_data_message
            '"A002S"': securities_equities_batch_data_message
            '"A003S"': securities_equities_batch_data_message
            '"A004S"': securities_equities_batch_data_message
            '"A005S"': securities_equities_batch_data_message
            '"A001Q"': securities_equities_batch_data_message
            '"A001X"': securities_equities_batch_data_message
            '"I501S"': securities_closing_date_message
            '"I501Q"': securities_closing_date_message
            '"I501X"': securities_closing_date_message
            '"I701S"': securities_mm_lp_information_message
            '"I702S"': securities_mm_lp_information_message
            '"I703S"': securities_mm_lp_information_message
            '"I704S"': securities_mm_lp_information_message
            '"I705S"': securities_mm_lp_information_message
            '"I701Q"': securities_mm_lp_information_message
            '"I701X"': securities_mm_lp_information_message
            '"M900S"': securities_member_information_message
            '"M900Q"': securities_member_information_message
            '"M900X"': securities_member_information_message
            '"A901S"': securities_treasury_stocks_batch_message
            '"A901Q"': securities_treasury_stocks_batch_message
            '"A901X"': securities_treasury_stocks_batch_message
            '"CA01S"': securities_equity_index_indicator_message
            '"CA01Q"': securities_equity_index_indicator_message
            '"P200S"': securities_dividend_yield_per_industry_message
            '"P200Q"': securities_dividend_yield_per_industry_message
            '"C001S"': securities_investor_activities_per_industry_message
            '"C001Q"': securities_investor_activities_per_industry_message
            '"C001X"': securities_investor_activities_per_industry_message
            '"C101S"': securities_investor_activities_per_issue_eod_message
            '"C102S"': securities_investor_activities_per_issue_eod_message
            '"C103S"': securities_investor_activities_per_issue_eod_message
            '"C104S"': securities_investor_activities_per_issue_eod_message
            '"C105S"': securities_investor_activities_per_issue_eod_message
            '"C101Q"': securities_investor_activities_per_issue_eod_message
            '"C101X"': securities_investor_activities_per_issue_eod_message
            '"C101G"': securities_investor_activities_per_issue_eod_message
            '"IC02S"': securities_investor_activities_per_commodities_message
            '"IC03S"': securities_investor_activities_per_commodities_message
            '"IC04S"': securities_investor_activities_per_commodities_message
            '"IC05S"': securities_investor_activities_per_commodities_message
            '"IC01G"': securities_investor_activities_per_commodities_message
            '"I801S"': securities_short_selling_message
            '"I803S"': securities_short_selling_message
            '"I804S"': securities_short_selling_message
            '"I805S"': securities_short_selling_message
            '"I801Q"': securities_short_selling_message
            '"B001S"': securities_treasury_stocks_traded_message
            '"B001Q"': securities_treasury_stocks_traded_message
            '"B001X"': securities_treasury_stocks_traded_message
            '"O401S"': securities_buy_in_volume_message
            '"O402S"': securities_buy_in_volume_message
            '"O403S"': securities_buy_in_volume_message
            '"O404S"': securities_buy_in_volume_message
            '"O401Q"': securities_buy_in_volume_message
            '"O401X"': securities_buy_in_volume_message
            '"A102S"': securities_elw_batch_data_message
            '"A104S"': securities_etn_batch_data_message
            '"X304S"': securities_etn_early_redemption_message
            '"V600S"': securities_etp_constituents_message
            '"M602S"': securities_knock_out_elw_message
            '"M502S"': securities_knock_out_underlying_message
            '"P001S"': securities_program_trading_activity_per_investor_message
            '"P001Q"': securities_program_trading_activity_per_investor_message
            '"C301S"': securities_program_trading_information_per_issue_aggregated_message
            '"C301Q"': securities_program_trading_information_per_issue_aggregated_message
            '"J001S"': securities_program_trading_information_of_total_aggregated_message
            '"J001Q"': securities_program_trading_information_of_total_aggregated_message
            '"B901S"': securities_top_five_traders_activities_message
            '"B901Q"': securities_top_five_traders_activities_message
            '"B901X"': securities_top_five_traders_activities_message
            '"B902S"': securities_top_five_traders_activities_message
            '"B903S"': securities_top_five_traders_activities_message
            '"B904S"': securities_top_five_traders_activities_message
            '"B905S"': securities_top_five_traders_activities_message
            '"B501S"': securities_current_movement_message
            '"B501Q"': securities_current_movement_message
            '"B501X"': securities_current_movement_message
            '"B801S"': securities_closing_price_trade_remaining_quantity_on_quotes_message
            '"B801Q"': securities_closing_price_trade_remaining_quantity_on_quotes_message
            '"B801X"': securities_closing_price_trade_remaining_quantity_on_quotes_message
            '"B803S"': securities_closing_price_trade_remaining_quantity_on_quotes_message
            '"B804S"': securities_closing_price_trade_remaining_quantity_on_quotes_message
            '"B805S"': securities_closing_price_trade_remaining_quantity_on_quotes_message
            '"IE01S"': securities_a_blox_trade_quotes_message
            '"IE01Q"': securities_a_blox_trade_quotes_message
            '"IE03S"': securities_a_blox_trade_quotes_message
            '"IE04S"': securities_a_blox_trade_quotes_message
            '"IE05S"': securities_a_blox_trade_quotes_message
            '"Q001X"': securities_one_sided_auction_message
            '"B201X"': securities_snapshot_mm_lp_excluded_konex_message
            '"A001B"': bonds_batch_data_message
            '"A001R"': repo_batch_data_message
            '"I601S"': issue_event_message
            '"I602S"': issue_event_message
            '"I603S"': issue_event_message
            '"I604S"': issue_event_message
            '"I605S"': issue_event_message
            '"I601Q"': issue_event_message
            '"I601X"': issue_event_message
            '"I601B"': issue_event_message
            '"I601M"': issue_event_message
            '"I601K"': issue_event_message
            '"I601R"': issue_event_message
            '"F901B"': corporate_bonds_reference_message
            '"F901M"': corporate_bonds_reference_message
            '"BN01B"': regular_bonds_installment_repayment_date_message
            '"CB01R"': repo_classification_data_message
            '"S001R"': repo_trade_availability_per_term_message
            '"G300B"': retail_bonds_type_code_message
  polling_data_message:
    seq:
      - id: current_time
        type: hhmm_ascii_time
        doc: 'Current time in HHMM format, transmitted at one-minute intervals'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  krx_index_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index ID comprising of 6 digits'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Calculation Time (HHMMSS)'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current index value (9 ASCII digits with 2 implied decimal places)'
      - id: index_change_sign_against_the_previous_day
        type: u1
        enum: index_change_sign_against_the_previous_day
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' unchanged, ''-'' declined'
      - id: index_change_against_the_previous_day
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day (9 ASCII digits with 2 implied decimal places)'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Trading Volume'
      - id: index_accumulated_trading_value
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading value of the index constituents (12 ASCII digits). Unit: Million KRW'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  krx_estimated_index_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index ID comprising of 6 digits'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Calculation Time (HHMMSS)'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current index value (9 ASCII digits with 2 implied decimal places)'
      - id: index_change_sign_against_the_previous_day
        type: u1
        enum: index_change_sign_against_the_previous_day
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' unchanged, ''-'' declined'
      - id: index_change_against_the_previous_day
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day (9 ASCII digits with 2 implied decimal places)'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Trading Volume'
      - id: index_accumulated_trading_value
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading value of the index constituents (12 ASCII digits). Unit: Million KRW'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  global_index_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index ID comprising of 6 digits'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: business_date
        type: yyyymmdd_ascii_date
        doc: 'Business Date'
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Calculation Time (HHMMSS)'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current index value (9 ASCII digits with 2 implied decimal places)'
      - id: index_change_sign_against_the_previous_day
        type: u1
        enum: index_change_sign_against_the_previous_day
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' unchanged, ''-'' declined'
      - id: index_change_against_the_previous_day
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day (9 ASCII digits with 2 implied decimal places)'
      - id: currency_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISO 4217 currency code of the index value'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  bond_prime_index_message:
    seq:
      - id: calculating_date
        type: yyyymmdd_ascii_date
        doc: 'Calculation date in YYYYMMDD format'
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
        doc: 'Total earnings index value (16 ASCII digits with 6 implied decimal places)'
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
        doc: 'Average duration across the index constituents (16 ASCII digits with 6 implied decimal places)'
      - id: average_convexity
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average convexity across the index constituents (16 ASCII digits with 6 implied decimal places)'
      - id: average_yld
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average yield across the index constituents (16 ASCII digits with 6 implied decimal places). Unit: percent'
      - id: transmission_time
        type: hhmmsscc_ascii_time
        doc: 'Transmission time in HHMMSSMM format (8 ASCII digits)'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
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
        doc: 'End of text sentinel (0xFF)'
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
        type: str_12_nullable
        doc: 'ISIN Code'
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
        doc: 'End of text sentinel (0xFF)'
  bond_index_krx_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: calculating_date
        type: yyyymmdd_ascii_date
        doc: 'Calculation date in YYYYMMDD format'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index ID comprising of 6 digits'
      - id: clean_price_index_krx
        type: str
        size: 16
        encoding: ASCII
        doc: 'Clean price index value (16 ASCII digits with 6 implied decimal places)'
      - id: total_earnings_index
        type: str
        size: 16
        encoding: ASCII
        doc: 'Total earnings index value (16 ASCII digits with 6 implied decimal places)'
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
        doc: 'Average duration across the index constituents (16 ASCII digits with 6 implied decimal places)'
      - id: average_convexity
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average convexity across the index constituents (16 ASCII digits with 6 implied decimal places)'
      - id: average_yld
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average yield across the index constituents (16 ASCII digits with 6 implied decimal places). Unit: percent'
      - id: average_coupon_price
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average coupon price (16 ASCII digits with 6 implied decimal places)'
      - id: average_remaining_maturity_price
        type: str
        size: 16
        encoding: ASCII
        doc: 'Average remaining maturity (16 ASCII digits with 6 implied decimal places). Unit: year'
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
        doc: 'End of text sentinel (0xFF)'
  securities_quote_mm_lp_excluded_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: session_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'A Session is a subordinate concept of a Board and each session follows different trading methods and rules'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: processing_time_of_trading_system
        type: hhmmssuuuuuu_ascii_time
        doc: 'HHMMSSuuuuuu'
      - id: ask_level_1_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The best ask'
      - id: bid_level_1_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The best bid'
      - id: ask_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The best ask volume'
      - id: bid_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The best bid volume'
      - id: ask_level_2_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The second highest ask price'
      - id: bid_level_2_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The second lowest bid price'
      - id: ask_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The second highest ask volume'
      - id: bid_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The second lowest bid volume'
      - id: ask_level_3_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The third highest ask price'
      - id: bid_level_3_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The third lowest bid price'
      - id: ask_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The third highest ask volume'
      - id: bid_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The third lowest bid volume'
      - id: ask_level_4_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fourth highest ask price'
      - id: bid_level_4_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fourth lowest bid price'
      - id: ask_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fourth highest ask volume'
      - id: bid_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fourth lowest bid volume'
      - id: ask_level_5_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fifth highest ask price'
      - id: bid_level_5_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fifth lowest bid price'
      - id: ask_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fifth highest ask volume'
      - id: bid_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fifth lowest bid volume'
      - id: ask_level_6_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The sixth highest ask price'
      - id: bid_level_6_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The sixth lowest bid price'
      - id: ask_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The sixth highest ask volume'
      - id: bid_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The sixth lowest bid volume'
      - id: ask_level_7_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The seventh highest ask price'
      - id: bid_level_7_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The seventh lowest bid price'
      - id: ask_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The seventh highest ask volume'
      - id: bid_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The seventh lowest bid volume'
      - id: ask_level_8_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The eighth highest ask price'
      - id: bid_level_8_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The eighth lowest bid price'
      - id: ask_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The eighth highest ask volume'
      - id: bid_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The eighth lowest bid volume'
      - id: ask_level_9_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The ninth highest ask price'
      - id: bid_level_9_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The ninth lowest bid price'
      - id: ask_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The ninth highest ask volume'
      - id: bid_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The ninth lowest bid volume'
      - id: ask_level_10_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The tenth highest ask price'
      - id: bid_level_10_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The tenth lowest bid price'
      - id: ask_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The tenth highest ask volume'
      - id: bid_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The tenth lowest bid volume'
      - id: total_ask_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total ask volume'
      - id: total_bid_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total bid volume'
      - id: estimated_trading_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An estimated trading price before the single price trade session'
      - id: estimated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'An estimated trading volume before the single price trade session'
      - id: midpoint
        type: str
        size: 11
        encoding: ASCII
        doc: 'The mid-point between the quoted Bid Price and Ask Price'
      - id: ask_mid_price_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask Mid Price Total Volume'
      - id: bid_mid_price_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid Mid Price Total Volume'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_quote_mm_lp_included_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: session_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'A Session is a subordinate concept of a Board and each session follows different trading methods and rules'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: processing_time_of_trading_system
        type: hhmmssuuuuuu_ascii_time
        doc: 'HHMMSSuuuuuu'
      - id: ask_level_1_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The best ask'
      - id: bid_level_1_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The best bid'
      - id: ask_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The best ask volume'
      - id: bid_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The best bid volume'
      - id: lp_ask_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The best ask volume'
      - id: lp_bid_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The best bid volume'
      - id: ask_level_2_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The second highest ask price'
      - id: bid_level_2_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The second lowest bid price'
      - id: ask_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The second highest ask volume'
      - id: bid_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The second lowest bid volume'
      - id: lp_ask_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The second highest ask volume'
      - id: lp_bid_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The second lowest bid volume'
      - id: ask_level_3_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The third highest ask price'
      - id: bid_level_3_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The third lowest bid price'
      - id: ask_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The third highest ask volume'
      - id: bid_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The third lowest bid volume'
      - id: lp_ask_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The third highest ask volume'
      - id: lp_bid_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The third lowest bid volume'
      - id: ask_level_4_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fourth highest ask price'
      - id: bid_level_4_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fourth lowest bid price'
      - id: ask_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fourth highest ask volume'
      - id: bid_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fourth lowest bid volume'
      - id: lp_ask_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The fourth highest ask volume'
      - id: lp_bid_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The fourth lowest bid volume'
      - id: ask_level_5_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fifth highest ask price'
      - id: bid_level_5_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fifth lowest bid price'
      - id: ask_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fifth highest ask volume'
      - id: bid_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fifth lowest bid volume'
      - id: lp_ask_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The fifth highest ask volume'
      - id: lp_bid_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The fifth lowest bid volume'
      - id: ask_level_6_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The sixth highest ask price'
      - id: bid_level_6_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The sixth lowest bid price'
      - id: ask_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The sixth highest ask volume'
      - id: bid_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The sixth lowest bid volume'
      - id: lp_ask_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The sixth highest ask volume'
      - id: lp_bid_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The sixth lowest bid volume'
      - id: ask_level_7_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The seventh highest ask price'
      - id: bid_level_7_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The seventh lowest bid price'
      - id: ask_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The seventh highest ask volume'
      - id: bid_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The seventh lowest bid volume'
      - id: lp_ask_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The seventh highest ask volume'
      - id: lp_bid_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The seventh lowest bid volume'
      - id: ask_level_8_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The eighth highest ask price'
      - id: bid_level_8_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The eighth lowest bid price'
      - id: ask_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The eighth highest ask volume'
      - id: bid_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The eighth lowest bid volume'
      - id: lp_ask_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The eighth highest ask volume'
      - id: lp_bid_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The eighth lowest bid volume'
      - id: ask_level_9_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The ninth highest ask price'
      - id: bid_level_9_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The ninth lowest bid price'
      - id: ask_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The ninth highest ask volume'
      - id: bid_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The ninth lowest bid volume'
      - id: lp_ask_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The ninth highest ask volume'
      - id: lp_bid_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The ninth lowest bid volume'
      - id: ask_level_10_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The tenth highest ask price'
      - id: bid_level_10_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The tenth lowest bid price'
      - id: ask_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The tenth highest ask volume'
      - id: bid_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The tenth lowest bid volume'
      - id: lp_ask_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The tenth highest ask volume'
      - id: lp_bid_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The tenth lowest bid volume'
      - id: total_ask_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total ask volume'
      - id: total_bid_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total bid volume'
      - id: estimated_trading_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An estimated trading price before the single price trade session'
      - id: estimated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'An estimated trading volume before the single price trade session'
      - id: midpoint
        type: str
        size: 11
        encoding: ASCII
        doc: 'The mid-point between the quoted Bid Price and Ask Price'
      - id: ask_mid_price_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask Mid Price Total Volume'
      - id: bid_mid_price_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid Mid Price Total Volume'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_snapshot_mm_lp_excluded_message:
    seq:
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: session_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'A Session is a subordinate concept of a Board and each session follows different trading methods and rules'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: price_change_against_previous_day
        type: u1
        enum: price_change_against_previous_day
        doc: '0: Mark Impossible 1:high limit 2:ascended 3:unchanged 4:low limit 5:declined'
      - id: a_price_change_against_the_previous_day
        type: str
        size: 11
        encoding: ASCII
        doc: 'A Price change against the previous day'
      - id: upper_limit_price
        type: str_11_x3030393939393939393939_nullable
        doc: 'A price adding up the price limit to the base price. Nullable, No Price Limit = 00999999999'
      - id: lower_limit_price
        type: str_11_x2d30303939393939393939_nullable
        doc: 'A price subtracting the price limit from the base price. Nullable, No Price Limit = -0099999999'
      - id: current_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The last traded price at the current page'
      - id: opening_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The first price that a security traded upon the opening of the regular session'
      - id: todays_high
        type: str
        size: 11
        encoding: ASCII
        doc: 'The highest price at which an issue traded during the course of the trading day. Also, the record high of a year refers to the highest price of a year'
      - id: todays_low
        type: str
        size: 11
        encoding: ASCII
        doc: 'The lowest price or index at which an issue traded during the course of a day, week, month or year'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Trading Volume'
      - id: accumulated_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated trading value Trading value=trading amount*trading price'
      - id: final_ask_bid_type_code
        type: u1
        enum: final_ask_bid_type_code
        doc: 'Ask/Bid Type Code space: order filled with single price 0: N/A 1: ASK 2: BID'
      - id: ask_level_1_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The best ask'
      - id: bid_level_1_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The best bid'
      - id: ask_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The best ask volume'
      - id: bid_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The best bid volume'
      - id: ask_level_2_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The second highest ask price'
      - id: bid_level_2_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The second lowest bid price'
      - id: ask_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The second highest ask volume'
      - id: bid_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The second lowest bid volume'
      - id: ask_level_3_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The third highest ask price'
      - id: bid_level_3_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The third lowest bid price'
      - id: ask_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The third highest ask volume'
      - id: bid_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The third lowest bid volume'
      - id: ask_level_4_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fourth highest ask price'
      - id: bid_level_4_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fourth lowest bid price'
      - id: ask_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fourth highest ask volume'
      - id: bid_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fourth lowest bid volume'
      - id: ask_level_5_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fifth highest ask price'
      - id: bid_level_5_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fifth lowest bid price'
      - id: ask_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fifth highest ask volume'
      - id: bid_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fifth lowest bid volume'
      - id: ask_level_6_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The sixth highest ask price'
      - id: bid_level_6_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The sixth lowest bid price'
      - id: ask_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The sixth highest ask volume'
      - id: bid_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The sixth lowest bid volume'
      - id: ask_level_7_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The seventh highest ask price'
      - id: bid_level_7_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The seventh lowest bid price'
      - id: ask_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The seventh highest ask volume'
      - id: bid_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The seventh lowest bid volume'
      - id: ask_level_8_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The eighth highest ask price'
      - id: bid_level_8_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The eighth lowest bid price'
      - id: ask_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The eighth highest ask volume'
      - id: bid_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The eighth lowest bid volume'
      - id: ask_level_9_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The ninth highest ask price'
      - id: bid_level_9_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The ninth lowest bid price'
      - id: ask_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The ninth highest ask volume'
      - id: bid_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The ninth lowest bid volume'
      - id: ask_level_10_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The tenth highest ask price'
      - id: bid_level_10_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The tenth lowest bid price'
      - id: ask_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The tenth highest ask volume'
      - id: bid_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The tenth lowest bid volume'
      - id: total_ask_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total ask volume'
      - id: total_bid_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total bid volume'
      - id: estimated_trading_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An estimated trading price before the single price trade session'
      - id: estimated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'An estimated trading volume before the single price trade session'
      - id: closing_price_type_code
        type: u1
        enum: closing_price_type_code
        doc: '1: Closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of which base price is settled with a today''s single price. Nullable, No Value ='
      - id: trading_halt
        type: u1
        enum: trading_halt
        doc: 'Y/N to Trading Halt'
      - id: midpoint
        type: str
        size: 11
        encoding: ASCII
        doc: 'The mid-point between the quoted Bid Price and Ask Price'
      - id: ask_mid_price_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask Mid Price Total Volume'
      - id: bid_mid_price_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid Mid Price Total Volume'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_snapshot_mm_lp_included_message:
    seq:
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: session_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'A Session is a subordinate concept of a Board and each session follows different trading methods and rules'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: price_change_against_previous_day
        type: u1
        enum: price_change_against_previous_day
        doc: '0: Mark Impossible 1:high limit 2:ascended 3:unchanged 4:low limit 5:declined'
      - id: a_price_change_against_the_previous_day
        type: str
        size: 11
        encoding: ASCII
        doc: 'A Price change against the previous day'
      - id: upper_limit_price
        type: str_11_x3030393939393939393939_nullable
        doc: 'A price adding up the price limit to the base price. Nullable, No Price Limit = 00999999999'
      - id: lower_limit_price
        type: str_11_x2d30303939393939393939_nullable
        doc: 'A price subtracting the price limit from the base price. Nullable, No Price Limit = -0099999999'
      - id: current_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The last traded price at the current page'
      - id: opening_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The first price that a security traded upon the opening of the regular session'
      - id: todays_high
        type: str
        size: 11
        encoding: ASCII
        doc: 'The highest price at which an issue traded during the course of the trading day. Also, the record high of a year refers to the highest price of a year'
      - id: todays_low
        type: str
        size: 11
        encoding: ASCII
        doc: 'The lowest price or index at which an issue traded during the course of a day, week, month or year'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Trading Volume'
      - id: accumulated_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated trading value Trading value=trading amount*trading price'
      - id: final_ask_bid_type_code
        type: u1
        enum: final_ask_bid_type_code
        doc: 'Ask/Bid Type Code space: order filled with single price 0: N/A 1: ASK 2: BID'
      - id: ask_level_1_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The best ask'
      - id: bid_level_1_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The best bid'
      - id: ask_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The best ask volume'
      - id: bid_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The best bid volume'
      - id: lp_ask_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The best ask volume'
      - id: lp_bid_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The best bid volume'
      - id: ask_level_2_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The second highest ask price'
      - id: bid_level_2_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The second lowest bid price'
      - id: ask_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The second highest ask volume'
      - id: bid_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The second lowest bid volume'
      - id: lp_ask_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The second highest ask volume'
      - id: lp_bid_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The second lowest bid volume'
      - id: ask_level_3_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The third highest ask price'
      - id: bid_level_3_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The third lowest bid price'
      - id: ask_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The third highest ask volume'
      - id: bid_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The third lowest bid volume'
      - id: lp_ask_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The third highest ask volume'
      - id: lp_bid_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The third lowest bid volume'
      - id: ask_level_4_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fourth highest ask price'
      - id: bid_level_4_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fourth lowest bid price'
      - id: ask_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fourth highest ask volume'
      - id: bid_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fourth lowest bid volume'
      - id: lp_ask_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The fourth highest ask volume'
      - id: lp_bid_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The fourth lowest bid volume'
      - id: ask_level_5_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fifth highest ask price'
      - id: bid_level_5_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fifth lowest bid price'
      - id: ask_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fifth highest ask volume'
      - id: bid_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fifth lowest bid volume'
      - id: lp_ask_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The fifth highest ask volume'
      - id: lp_bid_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The fifth lowest bid volume'
      - id: ask_level_6_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The sixth highest ask price'
      - id: bid_level_6_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The sixth lowest bid price'
      - id: ask_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The sixth highest ask volume'
      - id: bid_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The sixth lowest bid volume'
      - id: lp_ask_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The sixth highest ask volume'
      - id: lp_bid_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The sixth lowest bid volume'
      - id: ask_level_7_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The seventh highest ask price'
      - id: bid_level_7_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The seventh lowest bid price'
      - id: ask_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The seventh highest ask volume'
      - id: bid_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The seventh lowest bid volume'
      - id: lp_ask_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The seventh highest ask volume'
      - id: lp_bid_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The seventh lowest bid volume'
      - id: ask_level_8_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The eighth highest ask price'
      - id: bid_level_8_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The eighth lowest bid price'
      - id: ask_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The eighth highest ask volume'
      - id: bid_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The eighth lowest bid volume'
      - id: lp_ask_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The eighth highest ask volume'
      - id: lp_bid_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The eighth lowest bid volume'
      - id: ask_level_9_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The ninth highest ask price'
      - id: bid_level_9_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The ninth lowest bid price'
      - id: ask_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The ninth highest ask volume'
      - id: bid_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The ninth lowest bid volume'
      - id: lp_ask_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The ninth highest ask volume'
      - id: lp_bid_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The ninth lowest bid volume'
      - id: ask_level_10_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The tenth highest ask price'
      - id: bid_level_10_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The tenth lowest bid price'
      - id: ask_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The tenth highest ask volume'
      - id: bid_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The tenth lowest bid volume'
      - id: lp_ask_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The tenth highest ask volume'
      - id: lp_bid_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'LP_The tenth lowest bid volume'
      - id: total_ask_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total ask volume'
      - id: total_bid_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total bid volume'
      - id: estimated_trading_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An estimated trading price before the single price trade session'
      - id: estimated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'An estimated trading volume before the single price trade session'
      - id: closing_price_type_code
        type: u1
        enum: closing_price_type_code
        doc: '1: Closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of which base price is settled with a today''s single price. Nullable, No Value ='
      - id: trading_halt
        type: u1
        enum: trading_halt
        doc: 'Y/N to Trading Halt'
      - id: knock_out_elw_type_code
        type: u1
        enum: knock_out_elw_type_code
        doc: 'The status of warrants "Y": Knock-out'
      - id: knock_out_elw_triggering_time
        type: hhmmssmmm_ascii_time
        doc: 'The time when Knock-out ELW reaches to the designated price HH(0-23) MM(0-59) SS(0-59)'
      - id: midpoint
        type: str
        size: 11
        encoding: ASCII
        doc: 'The mid-point between the quoted Bid Price and Ask Price'
      - id: ask_mid_price_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask Mid Price Total Volume'
      - id: bid_mid_price_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid Mid Price Total Volume'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_order_filled_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: session_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'A Session is a subordinate concept of a Board and each session follows different trading methods and rules'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: processing_time_of_trading_system
        type: hhmmssuuuuuu_ascii_time
        doc: 'HHMMSSuuuuuu'
      - id: price_change_against_previous_day
        type: u1
        enum: price_change_against_previous_day
        doc: '0: Mark Impossible 1:high limit 2:ascended 3:unchanged 4:low limit 5:declined'
      - id: a_price_change_against_the_previous_day
        type: str
        size: 11
        encoding: ASCII
        doc: 'A Price change against the previous day'
      - id: trading_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The price at which a security is currently selling in the market'
      - id: trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Trading volume'
      - id: opening_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The first price that a security traded upon the opening of the regular session'
      - id: todays_high
        type: str
        size: 11
        encoding: ASCII
        doc: 'The highest price at which an issue traded during the course of the trading day. Also, the record high of a year refers to the highest price of a year'
      - id: todays_low
        type: str
        size: 11
        encoding: ASCII
        doc: 'The lowest price or index at which an issue traded during the course of a day, week, month or year'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Trading Volume'
      - id: accumulated_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated trading value Trading value=trading amount*trading price'
      - id: final_ask_bid_type_code
        type: u1
        enum: final_ask_bid_type_code
        doc: 'Ask/Bid Type Code space: order filled with single price 0: N/A 1: ASK 2: BID'
      - id: lp_holding_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'LP holding quantity per each account'
      - id: the_best_ask
        type: str
        size: 11
        encoding: ASCII
        doc: 'The lowest offer price'
      - id: the_best_bid
        type: str
        size: 11
        encoding: ASCII
        doc: 'The highest quoted bid'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_negotiated_trade_message:
    seq:
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Trading Volume'
      - id: accumulated_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated trading value Trading value=trading amount*trading price'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_market_operation_ts_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: session_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'A Session is a subordinate concept of a Board and each session follows different trading methods and rules'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: processing_time_of_trading_system
        type: hhmmssuuuuuu_ascii_time
        doc: 'HHMMSSuuuuuu'
      - id: board_event_id
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'An ID indicates an event that occurs on a Board in a designated time'
      - id: start_time_of_a_board_event
        type: hhmmssmmm_ascii_time
        doc: 'The time when a Board Event occurs'
      - id: board_event_group_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Board Event Group Code (Bitwise operation) ▦▦ Code ▦▦ 1: A regular Issue (Not an issue on the last trading day) 2: An issue on the Last trading day 4: A regular issue (Not a discrete-time traded issue'
      - id: trading_halt_reason_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading Halt Reason Code 1XX~301: KOSPI 6XX: KOSDAQ + KONEX 7XX: KONEX BXX: Bond RXX: REPO'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_determination_of_base_price_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: base_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'A base price of a day. A base price to calculate a upper/lower price'
      - id: upper_limit_of_base_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'Upper Price of Base Price'
      - id: lower_limit_of_base_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'Lower Price of Base Price'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_issue_closing_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: closing_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'Closing price on the day''s regular session'
      - id: closing_price_type_code
        type: u1
        enum: closing_price_type_code
        doc: '1: Closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of which base price is settled with a today''s single price. Nullable, No Value ='
      - id: filler_11
        size: 11
        doc: 'Upper Limit Price on the Single Price Trade in the Off-Hours Session'
      - id: second_filler_11
        size: 11
        doc: 'Upper Limit Price on the Single Price Trade in the Off-Hours Session'
      - id: closing_price_weighted_stock_price_average
        type: str
        size: 11
        encoding: ASCII
        doc: '- Weighted Average is calculated by adding up an issue''s aggregated market value, which is part of a certain index or markets, and dividing it with the total shares listed. - Weighted Stock Price Aver'
      - id: closing_price_base_price_of_buy_in
        type: str
        size: 11
        encoding: ASCII
        doc: 'Closing Price_Base Price of Buy-In'
      - id: closing_price_upper_limit_of_buy_in
        type: str
        size: 11
        encoding: ASCII
        doc: 'Closing Price_Upper Limit of Buy-In'
      - id: closing_price_lower_limit_of_buy_in
        type: str
        size: 11
        encoding: ASCII
        doc: 'Closing Price_Lower Limit of Buy-In'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_market_operation_schedule_message:
    seq:
      - id: market_operation_product_id
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'The ID refers to a group of products that are traded with the same trading schedule control'
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: board_event_id
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'An ID indicates an event that occurs on a Board in a designated time'
      - id: start_time_of_a_board_event
        type: hhmmssmmm_ascii_time
        doc: 'The time when a Board Event occurs'
      - id: board_event_group_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Board Event Group Code (Bitwise operation) ▦▦ Code ▦▦ 1: A regular Issue (Not an issue on the last trading day) 2: An issue on the Last trading day 4: A regular issue (Not a discrete-time traded issue'
      - id: session_start_end_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'A code refers to the start/end of session. Board will end when the last session ends. BS: Board Start BE: Board End SS: Session Start SE: Session End SH: Session Halt SR: Session Resumption'
      - id: session_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'A Session is a subordinate concept of a Board and each session follows different trading methods and rules'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: isin_code_of_a_common_stock
        type: str_12_nullable
        doc: 'ISIN code of a Common Stock'
      - id: product_id
        type: str_11_first_x20_nullable
        doc: 'Product ID'
      - id: trading_halt_reason_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading Halt Reason Code 1XX~301: KOSPI 6XX: KOSDAQ + KONEX 7XX: KONEX BXX: Bond RXX: REPO'
      - id: trading_halt_type_code
        type: u1
        enum: trading_halt_type_code
        doc: '1: Treasury Stock 2: Warrant 3: Right 4: Underlying Asset ELW 5: Issue ELW 6: Listed Company 7: Underlying Asset Applied Market 8: Index(not using) 9: Issue ETN D: Issue (New securities)'
      - id: step_applied
        type: str
        size: 2
        encoding: ASCII
        doc: 'Managing steps to be applied'
      - id: price_limit_range_expansion_for_base_issue_type_code
        type: u1
        enum: price_limit_range_expansion_for_base_issue_type_code
        doc: 'A code to expand price limit range for Base Issue D: descending U: Up X: N/A'
      - id: expected_time_of_expanding_price_limit_range
        type: hhmmssmmm_ascii_time
        doc: 'Expected Time of Expanding Price Limit Range'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_random_end_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: random_end_event_trigger_code
        type: u1
        enum: random_end_event_trigger_code
        doc: '1: Trigger of Random End in the opening single price session 2: Removal of Random End in the opening single price session 3: Trigger of Random End in the closing single price session 4: Removal of Ran'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_triggering_vi_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: processing_time_of_trading_system
        type: hhmmssuuuuuu_ascii_time
        doc: 'HHMMSSuuuuuu'
      - id: the_time_ending_vi
        type: hhmmssmmm_ascii_time
        doc: 'The time ending VI'
      - id: vi_status_code
        type: u1
        enum: vi_status_code
        doc: 'A code to show triggering or removal of VI 1: VI triggered 2: VI removed'
      - id: vi_type_code
        type: u1
        enum: vi_type_code
        doc: 'A code to distinguish static VI or dynamic VI 1: Static VI 2: Dynamic VI 3: Static/Dynamic VI'
      - id: a_base_price_to_trigger_static_vi
        type: str
        size: 11
        encoding: ASCII
        doc: 'A Base Price to trigger Static VI'
      - id: a_base_price_to_trigger_dynamic_vi
        type: str
        size: 11
        encoding: ASCII
        doc: 'A Base Price to trigger dynamic VI'
      - id: vi_triggering_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'A price to tigger VI'
      - id: disparate_ratio_to_trigger_static_vi
        type: str
        size: 13
        encoding: ASCII
        doc: 'A disparate ratio of a base price to an expected price to trigger static VI'
      - id: disparate_ratio_to_trigger_dynamic_vi
        type: str
        size: 13
        encoding: ASCII
        doc: 'A disparate ratio of a previously traded price to an expected price to trigger dynamic VI'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_quantity_allocation_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: start_end_of_allocation
        type: u1
        enum: start_end_of_allocation
        doc: '1: Start of Allocation 2: End of Allocation'
      - id: allocation_type_code
        type: u1
        enum: allocation_type_code
        doc: '1: Bid_Upper Limit 2: Bid_Lower Limit 3: Ask_Upper Limit 4: Ask_Lower Limit'
      - id: time_when_allocation_ended
        type: hhmmssmmm_ascii_time
        doc: 'Time when Allocation ended'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_member_firm_sanctions_message:
    seq:
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: disclosing_data_type_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'A data type code indicating a Batch data change and imposing/lifting sanctions to/from member firm'
      - id: disclosure_time
        type: hhmmssmmm_ascii_time
        doc: 'The time to disclose market operation information and market measures for trade such as corrections for the previous day''s notice, and today''s notice'
      - id: member_number
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Member Number'
      - id: member_firm_trust_principal_type_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Allowance or sanctions for member''s trading. Bitwise operation. 1: Ask Trust 2: Ask Principal 4: Bid Trust 8: Bid Principal'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_equities_changes_of_batch_data_message:
    seq:
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: disclosing_data_type_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'A data type code indicating a Batch data change and imposing/lifting sanctions to/from member firm'
      - id: base_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'A base price of a day. A base price to calculate a upper/lower price'
      - id: upper_limit_price
        type: str_11_x3030393939393939393939_nullable
        doc: 'A price adding up the price limit to the base price. Nullable, No Price Limit = 00999999999'
      - id: lower_limit_price
        type: str_11_x2d30303939393939393939_nullable
        doc: 'A price subtracting the price limit from the base price. Nullable, No Price Limit = -0099999999'
      - id: appraised_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An appraised price is a base price of an Issue of which base price is settled with today''s single price, and it determines an upper/lower limit price for its opening price'
      - id: highest_order_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An upper limit price of an issue of which base price is settled with today''s single price'
      - id: lowest_order_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An lower limit price of an issue of which base price is settled with today''s single price'
      - id: type_code_for_an_issue_of_which_base_price_is_settled_with_a_todays_single_price
        type: u1
        enum: type_code_for_an_issue_of_which_base_price_is_settled_with_a_todays_single_price
        doc: 'When a company implements a right/bonus issue or an issue is suspended in the long-term, such issue will use an opening price as a base price instead of closing price. Y/N refers to yes/no to this dec'
      - id: rights_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Rights Type Code (spot) is the same as adjustment code (derivatives) 00: N/A 01: Ex-rights 02: Ex-dividends 03: Ex-distribution 04: Ex-rights and Ex-dividends 05: Interim(quarterly) ex-dividend 06: In. Nullable, No Value ='
      - id: par_value_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '00: N/A 01: Split at par value 02: Consolidation at par value 03: Stock split 04: Reverse stock split 99: Others'
      - id: lot_sizes
        type: str
        size: 11
        encoding: ASCII
        doc: 'A lot size is an unit of a quote for a financial issue traded on an exchange. The quotes should be submitted with integer multiples'
      - id: number_of_listed_shares
        type: str
        size: 16
        encoding: ASCII
        doc: 'Number of listed shares'
      - id: designation
        type: str
        size: 1
        encoding: ASCII
        pad-right: 0x20
        doc: 'Information whether it is a designated issue for administration, liquidation trade, feverish issue in the short-term and issue with super low liquidity'
      - id: closing_price_trading_in_the_pre_opening_market
        type: u1
        enum: closing_price_trading_in_the_pre_opening_market
        doc: 'Y/N to a Closing Price Trading in the Pre-opening Market'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_group_order_acceptance_halt_message:
    seq:
      - id: market_id
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Market ID (KOSPI, KOSDAQ, Index Derivatives, Equities Derivatives, Bonds Derivatives etc.)'
      - id: me_group_number
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Matching Engine Group Number'
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: board_event_id
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'An ID indicates an event that occurs on a Board in a designated time'
      - id: board_event_group_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Board Event Group Code (Bitwise operation) ▦▦ Code ▦▦ 1: A regular Issue (Not an issue on the last trading day) 2: An issue on the Last trading day 4: A regular issue (Not a discrete-time traded issue'
      - id: board_event_processing_time
        type: hhmmssmmm_ascii_time
        doc: 'Board Event Processing Time'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_equities_batch_data_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: total_number_of_instruments_of_the_contract
        type: str
        size: 6
        encoding: ASCII
        doc: '- Total number of instruments per each Information Category'
      - id: business_date
        type: yyyymmdd_ascii_date
        doc: 'Business Date'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: abbreviated_issue_code
        type: str
        size: 9
        encoding: ASCII
        pad-right: 0x20
        doc: 'Abbreviated Issue Code'
      - id: abbreviated_issue_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Abbreviated issue Name'
      - id: abbreviated_issue_name_in_en
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Abbreviated issue Name in EN'
      - id: group_number
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Group Number'
      - id: market_operation_product_id
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'The ID refers to a group of products that are traded with the same trading schedule control'
      - id: security_group_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Security Group ID (Equities, Investment firms, ETF, ELW, Futures, Options etc.)'
      - id: discrete_time_trading
        type: u1
        enum: discrete_time_trading
        doc: 'Y/N to discrete-time trading. (Eligibility for periodic discrete-time trading execution)'
      - id: rights_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Rights Type Code (spot) is the same as adjustment code (derivatives) 00: N/A 01: Ex-rights 02: Ex-dividends 03: Ex-distribution 04: Ex-rights and Ex-dividends 05: Interim(quarterly) ex-dividend 06: In. Nullable, No Value ='
      - id: par_value_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '00: N/A 01: Split at par value 02: Consolidation at par value 03: Stock split 04: Reverse stock split 99: Others'
      - id: an_issue_of_which_base_price_is_settled_with_a_todays_single_price
        type: u1
        enum: an_issue_of_which_base_price_is_settled_with_a_todays_single_price
        doc: 'Y/N to an Issue of which base price is settled with a today''s single price'
      - id: reevaluation_reason_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Re-evaluation Reason Code 00: N/A 01: Split-off 02: Reduction of capital 03: Long term-Business stop 04: Excessive dividends 05: Large-scale dividends 06: Split-merger 07: Consolidation or Split-up of'
      - id: base_price_change
        type: u1
        enum: base_price_change
        doc: 'Y/N to change of base price due to par-value change or increase of capital'
      - id: random_end_trigger_code
        type: u1
        enum: random_end_trigger_code
        doc: 'In case of trigger and conditional trigger(2) of random end in single price session, random end will be triggered if price requirements defined in the random end rules are met. ##Code Values## 0: No t'
      - id: market_alert
        type: u1
        enum: market_alert
        doc: 'Market Alert'
      - id: market_alert_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Market Alert_Type Code 00: N/A (None of items chosen for those may notified market warning) 01: Investment Warning 02: Investment Alert 03: Investment Danger'
      - id: korea_corporate_governance_stock_price_index_kogi
        type: u1
        enum: korea_corporate_governance_stock_price_index_kogi
        doc: 'Y/N to whether an issuer has a good governance (only for KOSDAQ)'
      - id: issue_for_administration
        type: u1
        enum: issue_for_administration
        doc: 'Issue for Administration'
      - id: unfaithful_disclosure
        type: u1
        enum: unfaithful_disclosure
        doc: 'Y/N to Unfaithful Disclosure'
      - id: back_door_listing
        type: u1
        enum: back_door_listing
        doc: 'Y/N to Back-door Listing'
      - id: trading_halt
        type: u1
        enum: trading_halt
        doc: 'Y/N to Trading Halt'
      - id: industry_id
        type: str_10_nullable
        doc: 'Industry ID'
      - id: small_medium_sized_business
        type: u1
        enum: small_medium_sized_business
        doc: 'Small & Medium Sized Business (only for KOSDAQ)'
      - id: section_type_code
        type: u1
        enum: section_type_code
        doc: '1: KOSDAQ Prime 2: KOSDAQ Venture 3: KOSDAQ Standard 4: KOSDAQ Growth A: Foreign Company(No Section Type) B: Investment Company(No Section Type) C: SPAC(No Section Type) D: ETF(No Section Type) E: Adm'
      - id: investment_institution_type_code
        type: u1
        enum: investment_institution_type_code
        doc: '"0":N/A, "1": stock overhead investment org. "2": derivative overhead investment org. "3": real-estate overhead investment org. "4": spot goods overhead investment org. "5": short-term financial overh'
      - id: base_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'A base price of a day. A base price to calculate a upper/lower price'
      - id: yesterdays_closing_price_type_code
        type: u1
        enum: yesterdays_closing_price_type_code
        doc: '1: Regular closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of which base price is settled with a today''s single price'
      - id: yesterdays_closing_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'Yesterday''s Closing Price'
      - id: yesterdays_accumulated_trading_amount
        type: str
        size: 12
        encoding: ASCII
        doc: 'Yesterday''s Accumulated Trading Amount'
      - id: yesterdays_accumulated_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Yesterday''s Accumulated Trading Value'
      - id: upper_limit_price
        type: str_11_x3030393939393939393939_nullable
        doc: 'A price adding up the price limit to the base price. Nullable, No Price Limit = 00999999999'
      - id: lower_limit_price
        type: str_11_x2d30303939393939393939_nullable
        doc: 'A price subtracting the price limit from the base price. Nullable, No Price Limit = -0099999999'
      - id: substitute_price_of_securities
        type: str
        size: 11
        encoding: ASCII
        doc: 'Substitute price of securities as a consignment guarantee money'
      - id: par_value
        type: str
        size: 11
        encoding: ASCII
        doc: 'Par Value'
      - id: issuing_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'Issuing price'
      - id: listing_date
        type: yyyymmdd_ascii_date
        doc: 'Listing Date of derivatives(CLASS) or issues'
      - id: number_of_listed_shares
        type: str
        size: 16
        encoding: ASCII
        doc: 'Number of listed shares'
      - id: liquidation_trade
        type: u1
        enum: liquidation_trade
        doc: 'Liquidation Trade'
      - id: the_establishment_date
        type: yyyymmdd_ascii_date
        doc: 'The establishment date of an investment company, REITs, the ship investment corporation'
      - id: maturity_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity date of Mutual Fund, REITs, Shipbuilding Company'
      - id: exercising_period
        type: yyyymmdd_ascii_date
        doc: 'Exercising Period'
      - id: expiration_date_for_right
        type: yyyymmdd_ascii_date
        doc: 'Expiration Date for Right'
      - id: exercise_price_of_elw_or_bw
        type: str
        size: 13
        encoding: ASCII
        doc: 'Exercise Price of ELW or BW'
      - id: capital
        type: str
        size: 22
        encoding: ASCII
        doc: 'Capital'
      - id: credit_order_possibillity
        type: u1
        enum: credit_order_possibillity
        doc: 'Y/N to Credit Order Possibillity'
      - id: limit_order_permission_type_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date)'
      - id: market_price_order_permission_type_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date)'
      - id: conditioned_order_permission_type_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date)'
      - id: best_favorable_order_permission_type_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date)'
      - id: first_best_order_permission_type_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date)'
      - id: mid_price_order_permission_type_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date)'
      - id: stop_limit_price_order_permission_type_code
        type: str
        size: 5
        encoding: ASCII
        doc: 'Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date)'
      - id: capital_increase_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '00:N/A 01: Paid In Capital Increase 02: Free Capital Increase 03: Paid In Capital & Free Capital Increase 99: Others'
      - id: other_stock_type_code
        type: u1
        enum: other_stock_type_code
        doc: '0: N/A(Common Stock) 1: Old Preferred Stock 2: New Preferred Stock 9: Other types of Stocks'
      - id: national_stock
        type: u1
        enum: national_stock
        doc: 'National Stock (only for KOSPI)'
      - id: appraised_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An appraised price is a base price of an Issue of which base price is settled with today''s single price, and it determines an upper/lower limit price for its opening price'
      - id: lowest_order_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An lower limit price of an issue of which base price is settled with today''s single price'
      - id: highest_order_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An upper limit price of an issue of which base price is settled with today''s single price'
      - id: unit_of_volume_in_main_board
        type: str
        size: 11
        encoding: ASCII
        doc: 'Unit of Volume in Main Board'
      - id: lot_size_after_hours_trading
        type: str
        size: 11
        encoding: ASCII
        doc: 'Lot Size(After-hours Trading)'
      - id: rei_ts_type_code
        type: u1
        enum: rei_ts_type_code
        doc: '1: General REITs 2: CRV REITs'
      - id: target_stock_isin_code
        type: str_12_nullable
        doc: 'Target Stock_ISIN Code'
      - id: currency_iso_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Currency Codes (ISO 4217) AUD: Austrailian Dollar EUR: Euro GBP: Pound Sterling HKD: Hong Kong Dollar JPY: Japanese Yen KRW: Korean Won SGD: Singapore Dollar USD: US Dollar CHF: Swiss Franc CAD: Canad'
      - id: country_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Country Code'
      - id: market_making_possibility
        type: u1
        enum: market_making_possibility
        doc: 'Market Making Possibility'
      - id: closing_price_trading_possibility_in_the_after_hours
        type: u1
        enum: closing_price_trading_possibility_in_the_after_hours
        doc: 'Closing PriceTrading Possibility in the After Hours'
      - id: closing_price_trading_in_the_pre_opening_market
        type: u1
        enum: closing_price_trading_in_the_pre_opening_market
        doc: 'Y/N to a Closing Price Trading in the Pre-opening Market'
      - id: block_trading_in_the_pre_opening_market
        type: u1
        enum: block_trading_in_the_pre_opening_market
        doc: 'Block Trading in the Pre-opening Market'
      - id: basket_trading_in_the_pre_opening_market
        type: u1
        enum: basket_trading_in_the_pre_opening_market
        doc: 'Basket Trading in the Pre-opening Market'
      - id: announcement_of_estimated_trading_price
        type: u1
        enum: announcement_of_estimated_trading_price
        doc: 'Announcement of Estimated Trading Price'
      - id: short_selling
        type: u1
        enum: short_selling
        doc: 'Y/N to Short Selling'
      - id: etf_tracking_difference
        type: str
        size: 13
        encoding: ASCII
        doc: 'ETF Tracking Difference'
      - id: regs
        type: u1
        enum: regs
        doc: 'Y/N to REGS'
      - id: spac
        type: u1
        enum: spac
        doc: 'Y/N to SPAC (Special Purpose Acquisition Company)'
      - id: tax_type_code
        type: u1
        enum: tax_type_code
        doc: 'Dividend Income Tax, Securities Transaction Tax, etc'
      - id: appraisal_ratio_of_substitute_price
        type: str
        size: 13
        encoding: ASCII
        doc: 'Appraisal ratio of substitute price'
      - id: investment_caution_issue
        type: u1
        enum: investment_caution_issue
        doc: 'Y/N to whether an issue to be an administrative issue or delisted (only for KOSDAQ)'
      - id: delisting_date
        type: yyyymmdd_ascii_date
        doc: 'Delisting date for Issues (Spot: the next of a last trading date, Derv: the last payment date)'
      - id: short_term_overheat_issue_type_code
        type: u1
        enum: short_term_overheat_issue_type_code
        doc: '0: N/A 1: Designation Alert 2: Designation 3: Extension of Designation(Delay in lifting)'
      - id: etf_replication_methods_type_code
        type: u1
        enum: etf_replication_methods_type_code
        doc: 'ETF''s underlying assets replication methods type code'
      - id: expiration_date
        type: yyyymmdd_ascii_date
        doc: 'Expiration Date'
      - id: distribution_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Distribution Type Code 01: Unpaid 02: Paid(indicative value is applied ) 03: Paid(indicative value is not applied) 04: Paid(reinvestment) 05: Paid(others)'
      - id: calculation_of_redemption_price_start_date
        type: yyyymmdd_ascii_date
        doc: 'Calculation of Redemption Price_Start Date'
      - id: calculation_of_redemption_price_end_date
        type: yyyymmdd_ascii_date
        doc: 'Calculation of Redemption Price_End Date'
      - id: etp_product_type_code
        type: u1
        enum: etp_product_type_code
        doc: 'ETP Product Type Code'
      - id: index_calculation_institution_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index Calculation Institution_Type Code'
      - id: index_market_classification_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: '*Level 1_classification(2 digits) + Level 2_classification(2 digits) + Level 3 classification(2 digits). - ''00'' is marked in case the value(s) of each classification is(are) omitted. However, the valu'
      - id: index_sequence_number
        type: str_3_nullable
        doc: 'Index Sequence Number'
      - id: tracking_index_leverage_inverse_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Tracking Index Leverage/Inverse Type Code'
      - id: reference_index_leverage_inverse_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Reference Index Leverage/Inverse Type Code'
      - id: index_asset_classification_id_1
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: '*Level 1_classification(2 digits) + Level 2_classification(2 digits) + Level 3 classification(2 digits). - ''00'' is marked in case the value(s) of each classification is(are) omitted. However, the valu'
      - id: index_asset_classification_id_2
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: '*Level 1_classification(2 digits) + Level 2_classification(2 digits) + Level 3 classification(2 digits). - ''00'' is marked in case the value(s) of each classification is(are) omitted. However, the valu'
      - id: ipo_underwriter_member_number
        type: str_5_nullable
        doc: 'IPO Underwriter_Member Number'
      - id: lp_order
        type: u1
        enum: lp_order
        doc: 'Y/N to LP Order'
      - id: low_liquidity
        type: u1
        enum: low_liquidity
        doc: 'Low Liquidity'
      - id: abnormal_rise
        type: u1
        enum: abnormal_rise
        doc: 'Abnormal Rise'
      - id: upper_limit_quantity
        type: str
        size: 23
        encoding: ASCII
        doc: 'Upper Limit Quantity'
      - id: investment_precaution_issue
        type: u1
        enum: investment_precaution_issue
        doc: 'Investment Precaution Issue'
      - id: preferred_stocks_with_lesser_shares
        type: u1
        enum: preferred_stocks_with_lesser_shares
        doc: 'Y/N to possibility of lack of listed shares on a certain time compared to the standard'
      - id: spac_merger
        type: u1
        enum: spac_merger
        doc: 'Y/N'
      - id: segment_type_code
        type: u1
        enum: segment_type_code
        doc: 'KOSDAQ Market Segment type code'
      - id: after_market_possibility
        type: u1
        enum: after_market_possibility
        doc: 'Y/N to after-market possibility'
      - id: pre_market_possibility
        type: u1
        enum: pre_market_possibility
        doc: 'Y/N to pre-market possibility'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_closing_date_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: closing_date
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Closing date of a listed company (Dec 31, June 30, Mar 31)'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_mm_lp_information_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: market_participant_number
        type: str_5_nullable
        doc: 'A number given to each market participants. If a participant is a member of more than two exchanges, different numbers to be given by exchanges'
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: market_making_lp_type_code
        type: u1
        enum: market_making_lp_type_code
        doc: 'Whether the contract is classified as market making or liquidity provision M: Market making L: Liquidity provision'
      - id: lp_start_date
        type: yyyymmdd_ascii_date
        doc: 'Start date of Liquidity Provide'
      - id: lp_end_date
        type: yyyymmdd_ascii_date
        doc: 'End date of Liquidity Provide'
      - id: minimum_order_volume
        type: str
        size: 11
        encoding: ASCII
        doc: 'Minimum number of trading unit for LP/MM placing an order Eg) If the value is 10 and trading_x000D_ unit is 10 shares, LP/MM Quote should be_x000D_ more than 100 shares (Contract)'
      - id: maximum_volume_of_multiple_order
        type: str
        size: 11
        encoding: ASCII
        doc: 'Maximum number of trading unit for LP/MM placing an order'
      - id: bid_ask_spread_unit_code
        type: u1
        enum: bid_ask_spread_unit_code
        doc: 'R: Price Ratio Y: Yield Ratio T: Tick'
      - id: upper_limit_of_bid_ask_spread
        type: str
        size: 22
        encoding: ASCII
        doc: 'Upper limit of bid-ask spread. A trade can be made within a fixed upper limit of bid-ask spread'
      - id: spread_multiple_for_market_holidays
        type: str
        size: 11
        encoding: ASCII
        doc: 'In case the underlying assets for Derivatives, ELW, ETF are indices or issues of foreign market, when the present value of tracking assets is unable to be judged because of the holiday, pre-hours sess'
      - id: an_obligatory_time_interval_to_place_an_order
        type: str
        size: 6
        encoding: ASCII
        doc: 'A time interval that a market maker should obey between placing an bid/ask order. Unit: Sec'
      - id: minimum_ask_price
        type: str
        size: 22
        encoding: ASCII
        doc: 'LP_Minimum ask price'
      - id: maximum_bid_price
        type: str
        size: 22
        encoding: ASCII
        doc: 'LP_Maximum bid price'
      - id: minimum_order_price
        type: str
        size: 22
        encoding: ASCII
        doc: 'A minimum order price for Block/Basket Trading. (Block: 100 million KRW, Basket: more than 1 billion KRW)'
      - id: maximum_order_price
        type: str
        size: 22
        encoding: ASCII
        doc: 'Maximum Order Price'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_member_information_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: business_date
        type: yyyymmdd_ascii_date
        doc: 'Business Date'
      - id: market_participant_number
        type: str_5_nullable
        doc: 'A number given to each market participants. If a participant is a member of more than two exchanges, different numbers to be given by exchanges'
      - id: name_of_a_market_participant_in_kr
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Name of a Market Participant in KR'
      - id: name_of_a_market_participant_in_en
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Name of a Market Participant in EN'
      - id: an_abbreviated_name_of_a_market_participant_in_kr
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'Managing an abbreviated name of a market participant in KR'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_treasury_stocks_batch_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: treasury_stock_report_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: '0: N/A N: Treasury Stock_direct_general S: Treasury Stock_direct_stock options 1 - 99999 Treasury Stock_Trust(report sequence number)'
      - id: treasury_stock_ask_bid_type_code
        type: u1
        enum: treasury_stock_ask_bid_type_code
        doc: 'Ask/Bid_Type Code 1. Ask 2. Bid 3. Ask + Bid'
      - id: treasury_stock_application_date
        type: yyyymmdd_ascii_date
        doc: 'A date to submit a bid price for treasury stock'
      - id: treasury_stock_trading_start_date
        type: yyyymmdd_ascii_date
        doc: 'Start date of buying treasury stock'
      - id: treasury_stock_trading_end_date
        type: yyyymmdd_ascii_date
        doc: 'End date of buying treasury stock'
      - id: trearsury_stock_trading_method_type_code
        type: u1
        enum: trearsury_stock_trading_method_type_code
        doc: 'Trading Method Type Code 0: N/A 1: Treasury Stocks in General 2: Treasury Stocks including Bank of Korea 3.Treasury Stocks including Government *2,3: The trade is only available with block trading in'
      - id: market_participant_number
        type: str_5_nullable
        doc: 'A number given to each market participants. If a participant is a member of more than two exchanges, different numbers to be given by exchanges'
      - id: buying_volume_open_single_price_session
        type: str
        size: 12
        encoding: ASCII
        doc: 'An amount of treasury stock that a company plans to buy during the opening single price session'
      - id: buying_volume_regular_session
        type: str
        size: 12
        encoding: ASCII
        doc: 'An amount of treasury stock that a company plans to buy during the regular session'
      - id: buying_volume_block_trading_in_off_hours_session
        type: str
        size: 12
        encoding: ASCII
        doc: 'An amount of treasury stock that a company plans to buy during off-hours session'
      - id: accumulated_trading_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Accumulated trading quantity of treasury stock'
      - id: accumulated_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated trading value Trading value=trading amount*trading price'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_equity_index_indicator_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: security_group_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Security Group ID (Equities, Investment firms, ETF, ELW, Futures, Options etc.)'
      - id: eps_calculation
        type: u1
        enum: eps_calculation
        doc: 'Y/N to EPS Calculation'
      - id: eps
        type: str
        size: 22
        encoding: ASCII
        doc: 'EPS'
      - id: loss_category
        type: u1
        enum: loss_category
        doc: 'Y/N to Loss(whether a value of EPS is positive or negative)'
      - id: per
        type: str
        size: 13
        encoding: ASCII
        doc: 'PER'
      - id: bps_calculation
        type: u1
        enum: bps_calculation
        doc: 'BPS Calculation'
      - id: bps
        type: str
        size: 22
        encoding: ASCII
        doc: 'Book-value Per Share'
      - id: pbr
        type: str
        size: 13
        encoding: ASCII
        doc: 'Price-to-book Ratio'
      - id: dps_calculation
        type: u1
        enum: dps_calculation
        doc: 'Y/N to DPS Calculation'
      - id: dps
        type: str
        size: 22
        encoding: ASCII
        doc: 'Dividend per Share'
      - id: dividend_yield
        type: str
        size: 13
        encoding: ASCII
        doc: 'The dividend yield is a ratio that how much dividends an investor would receive relative to the amounts of investment'
      - id: market_capitalization_type_code
        type: u1
        enum: market_capitalization_type_code
        doc: 'Market Capitalization Type Code KOSPI(0: N/A, 1: Large, 2: Medium, 3: Small) KOSDAQ(0: N/A, 1: Large, 2: Medium, 3: Small)'
      - id: filler_1
        size: 1
        doc: 'Reserved filler. ASCII spaces'
      - id: index_classification_level_1
        type: str_6_nullable
        doc: 'Index Classification_Level 1(Six digits)'
      - id: index_classification_level_2
        type: str_6_nullable
        doc: 'Index Classification_Level 2(Six digits)'
      - id: index_classification_level_3
        type: str_6_nullable
        doc: 'Index Classification_Level 3(Six digits)'
      - id: kospi_200_sector_code_1
        type: u1
        enum: kospi_200_sector_code_1
        doc: 'KOSPI200 Sector Index Industry Code (ST,MF,RT,SC,IF) 0: N/A 1: Constructions 2: Heavy Industries 3: Steels & Materials 4: Energy & Chemicals 5: IT 6: Finances 7: Consumer Staples 8: Consumer Discretio'
      - id: kospi_200_sector_code_2
        type: u1
        enum: kospi_200_sector_code_2
        doc: 'KOSPI200 Sector Index Industry Code (ST,MF,RT,SC,IF) 0: N/A 1: Constructions 2: Heavy Industries 3: Steels & Materials 4: Energy & Chemicals 5: IT 6: Finances 7: Consumer Staples 8: Consumer Discretio'
      - id: kospi
        type: u1
        enum: kospi
        doc: 'Y/N (whether an issue is a constituent of KOSPI)'
      - id: kosdaq
        type: u1
        enum: kosdaq
        doc: 'Y/N (whether an issue is a constituent of KOSDAQ)'
      - id: kospi_100
        type: u1
        enum: kospi_100
        doc: 'Y/N (whether an issue is a constituent of KOSPI 100)'
      - id: kospi_50
        type: u1
        enum: kospi_50
        doc: 'Y/N (whether an issue is a constituent of KOSPI 50)'
      - id: kosdaq_150
        type: u1
        enum: kosdaq_150
        doc: 'Y/N (whether an issue is a constituent of KOSDAQ 150)'
      - id: krx_100
        type: u1
        enum: krx_100
        doc: 'Y/N (whether an issue is a constituent of KRX100)'
      - id: krx_300
        type: u1
        enum: krx_300
        doc: 'Y/N (whether an issue is a constituent of KRX 300)'
      - id: kospi_200_high_dividend_yield_index
        type: u1
        enum: kospi_200_high_dividend_yield_index
        doc: 'Y/N (whether an issue is a constituent of KOSPI200 High Dividend Yield Index)'
      - id: krx_bbig_index
        type: u1
        enum: krx_bbig_index
        doc: 'Y/N (whether an issue is a constituent of KRX BBIG Index)'
      - id: krx_secondary_battery_top_10_index
        type: u1
        enum: krx_secondary_battery_top_10_index
        doc: 'Y/N (whether an issue is a constituent of KRX Secondary Battery TOP 10 Index)'
      - id: krx_bio_top_10_index
        type: u1
        enum: krx_bio_top_10_index
        doc: 'Y/N (whether an issue is a constituent of KRX Bio TOP 10 Index)'
      - id: korea_value_up_index
        type: u1
        enum: korea_value_up_index
        doc: 'Y/N (whether an issue is a constituent of Korea Value-up Index)'
      - id: filler_8
        size: 8
        doc: 'Filler 8'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_dividend_yield_per_industry_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index ID comprising of 6 digits'
      - id: dividend_yield
        type: str
        size: 13
        encoding: ASCII
        doc: 'The dividend yield is a ratio that how much dividends an investor would receive relative to the amounts of investment'
      - id: filler_3
        size: 3
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_investor_activities_per_industry_message:
    seq:
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Calculation Time (HHMMSS)'
      - id: investor_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Investor category code (e.g. 1000 Financial Investors, 2000 Insurance, 3000 Asset Management, etc.)'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index ID comprising of 6 digits'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: accumulated_ask_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Ask Trading Volume'
      - id: accumulated_ask_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated Ask Trading Value'
      - id: accumulated_bid_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Bid Trading Volume'
      - id: accumulated_bid_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated Bid Trading Volume'
      - id: filler_3
        size: 3
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_investor_activities_per_issue_eod_message:
    seq:
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: investor_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Investor category code (e.g. 1000 Financial Investors, 2000 Insurance, 3000 Asset Management, etc.)'
      - id: accumulated_ask_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Ask Trading Volume'
      - id: accumulated_ask_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated Ask Trading Value'
      - id: accumulated_bid_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Bid Trading Volume'
      - id: accumulated_bid_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated Bid Trading Volume'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_investor_activities_per_commodities_message:
    seq:
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Calculation Time (HHMMSS)'
      - id: investor_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Investor category code (e.g. 1000 Financial Investors, 2000 Insurance, 3000 Asset Management, etc.)'
      - id: accumulated_ask_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Ask Trading Volume'
      - id: accumulated_ask_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated Ask Trading Value'
      - id: accumulated_bid_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Bid Trading Volume'
      - id: accumulated_bid_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated Bid Trading Volume'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_short_selling_message:
    seq:
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: covered_short_selling_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Covered Short Selling_Trading Volume'
      - id: covered_short_selling_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Covered Short Selling_Trading Value'
      - id: uptick_rule_applied_covered_short_selling_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Uptick Rule Applied Covered Short Selling Trading Volume'
      - id: uptick_rule_applied_covered_short_selling_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Uptick Rule Applied Covered Short Selling Trading Value'
      - id: uptick_rule_unapplied_covered_short_selling_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Uptick Rule Unapplied Covered Short Selling Trading Volume'
      - id: uptick_rule_unapplied_covered_short_selling_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Uptick Rule Unapplied Covered Short Selling Trading Value'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_treasury_stocks_traded_message:
    seq:
      - id: session_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'A Session is a subordinate concept of a Board and each session follows different trading methods and rules'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: trading_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The price at which a security is currently selling in the market'
      - id: trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Trading volume'
      - id: bid_treasury_stock_declaration_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Bid_Treasury Stock Declaration ID 0: N/A N: Treasury Stock_direct_general S: Treasury Stock_direct_stock options 1 - 99999 Treasury Stock_Trust(report sequence number)'
      - id: ask_treasury_stock_declaration_id
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Ask_Treasury Stock Declaration ID 0: N/A N: Treasury Stock_direct_general S: Treasury Stock_direct_stock options 1 - 99999 Treasury Stock_Trust(report sequence number)'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_buy_in_volume_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: transmission_date
        type: yyyymmdd_ascii_date
        doc: 'Transmission Date'
      - id: buy_in_type_code
        type: u1
        enum: buy_in_type_code
        doc: 'Buy-in Type Code 1: Regular Buy-in 2: Same day Buy-in'
      - id: security_group_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Security Group ID (Equities, Investment firms, ETF, ELW, Futures, Options etc.)'
      - id: buy_in_volume
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-in Volume'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_elw_batch_data_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: name_of_issuer
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Name of issuer such as institutions, exchanges and members'
      - id: english_name_of_issuer
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'English name of issuer such as institutions, exchanges and members'
      - id: numbers_of_issuer
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Numbers of issuer such as institutions, exchanges and members'
      - id: market_id_1_for_underlying_assets_indices
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Market ID (KOSPI, KOSDAQ, Stock Market Index Derivatives, Equities Derivatives and Bond Derivatives)'
      - id: market_id_2_for_underlying_assets_indices
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Market ID (KOSPI, KOSDAQ, Stock Market Index Derivatives, Equities Derivatives and Bond Derivatives)'
      - id: market_id_3_for_underlying_assets_indices
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Market ID (KOSPI, KOSDAQ, Stock Market Index Derivatives, Equities Derivatives and Bond Derivatives)'
      - id: market_id_4_for_underlying_assets_indices
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Market ID (KOSPI, KOSDAQ, Stock Market Index Derivatives, Equities Derivatives and Bond Derivatives)'
      - id: market_id_5_for_underlying_assets_indices
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Market ID (KOSPI, KOSDAQ, Stock Market Index Derivatives, Equities Derivatives and Bond Derivatives)'
      - id: underlying_asset_type_code_1
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying Asset Type Code 1'
      - id: underlying_asset_type_code_2
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying Asset Type Code 2'
      - id: underlying_asset_type_code_3
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying Asset Type Code 3'
      - id: underlying_asset_type_code_4
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying Asset Type Code 4'
      - id: underlying_asset_type_code_5
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Underlying Asset Type Code 5'
      - id: underlying_asset_composition_ratio_1
        type: str
        size: 13
        encoding: ASCII
        doc: 'Underlying Asset Composition Ratio 1'
      - id: underlying_asset_composition_ratio_2
        type: str
        size: 13
        encoding: ASCII
        doc: 'Underlying Asset Composition Ratio 2'
      - id: underlying_asset_composition_ratio_3
        type: str
        size: 13
        encoding: ASCII
        doc: 'Underlying Asset Composition Ratio 3'
      - id: underlying_asset_composition_ratio_4
        type: str
        size: 13
        encoding: ASCII
        doc: 'Underlying Asset Composition Ratio 4'
      - id: underlying_asset_composition_ratio_5
        type: str
        size: 13
        encoding: ASCII
        doc: 'Underlying Asset Composition Ratio 5'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index ID comprising of 6 digits'
      - id: option_rights_type_code
        type: u1
        enum: option_rights_type_code
        doc: '(Option) Rights_Type Code C: Call P: Put'
      - id: rights_execution_type_code
        type: u1
        enum: rights_execution_type_code
        doc: 'Rights Execution_Type Code A: American E: European Z: Others'
      - id: payment_methods
        type: u1
        enum: payment_methods
        doc: 'Payment methods C: Cash D: Spot A: Cash + Spot O: N/A'
      - id: last_trading_date
        type: yyyymmdd_ascii_date
        doc: 'Last Trading Date'
      - id: elw_payment_date
        type: yyyymmdd_ascii_date
        doc: 'The date when a payment is being made due to the execution of ELW rights'
      - id: base_price_of_underlying_asset
        type: str
        size: 13
        encoding: ASCII
        doc: 'A price of underlying asset which is a basis for exercise price and issue price'
      - id: details_of_rights
        type: str
        size: 200
        encoding: ASCII
        pad-right: 0x20
        doc: 'Details of Options/Warrants Rights'
      - id: elw_conversion_rate
        type: str
        size: 13
        encoding: ASCII
        doc: 'A ratio of number of equities between ELW and underlying asset'
      - id: elw_guaranteed_rate_for_price_increases
        type: str
        size: 10
        encoding: ASCII
        doc: 'A guaranteed minimum ratio of increase for underlying asset'
      - id: elw_guaranteed_rate_for_price_decreases
        type: str
        size: 10
        encoding: ASCII
        doc: 'A guaranteed minimum ratio of decrease for underlying asset. In case of knock-out ELW, the ratio is being used to calculate a minimum payment'
      - id: elw_fixed_payment
        type: str
        size: 22
        encoding: ASCII
        doc: 'An amount of payment due to an execution of ELW rights'
      - id: elw_payment_agent
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'The agent which makes a premium payment on a maturity date. (KB Bank, Yeoui-do Branch)'
      - id: calculation_methods_of_appraised_price_at_maturity
        type: str
        size: 200
        encoding: ASCII
        pad-right: 0x20
        doc: 'A method to calculate an appraised price at maturity'
      - id: elw_rights_type_code
        type: u1
        enum: elw_rights_type_code
        doc: 'ELW rights type code such as standard and digital. * Digital ELW: An ELW adopting digital option that makes a payment if a price exceeds certain level rather than a profit is being made depends on und'
      - id: elw_lp_holding_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'An amount of ELW that LP accounts hold'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_etn_batch_data_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: name_of_issuer
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Name of issuer such as institutions, exchanges and members'
      - id: english_name_of_issuer
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'English name of issuer such as institutions, exchanges and members'
      - id: numbers_of_issuer
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Numbers of issuer such as institutions, exchanges and members'
      - id: payment_methods
        type: u1
        enum: payment_methods
        doc: 'Payment methods C: Cash D: Spot A: Cash + Spot O: N/A'
      - id: last_trading_date
        type: yyyymmdd_ascii_date
        doc: 'Last Trading Date'
      - id: etn_payment_date
        type: yyyymmdd_ascii_date
        doc: 'The date when a payment is being made due to the execution of ETN rights'
      - id: etn_lp_holding_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'An amount of ETN that LP accounts hold'
      - id: loss_protection_etn_profit_structure_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'An ETN product that its profit is based on differences of underlying asset and limits loss at certain level to minimizes a sudden increase/decrease of a price. 01: Call 02: Put 03: Call spread 04: Put'
      - id: etn_maximum_redemption_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'A maximum redemption price before subtracting expenses'
      - id: etn_minimum_redemption_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'A mimimum redemption price before subtracting expenses'
      - id: etn_early_redemption_possibility
        type: u1
        enum: etn_early_redemption_possibility
        doc: 'Y/N to the possibility of early redemption'
      - id: etn_early_redemption_period
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'To identify the period of early redemption for loss protection ETN Available to choose only if ETN Early Redemption Possibility is [Y] ▦▦Code Values▦▦ 01: Permanent(everyday) 02: Every three months 03'
      - id: institution_code_1_appraised_price_calculation
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Institutions calculating appraised price for ETN - Code 1 ▦▦Code Values▦▦ 01:Korea Asset Pricing(KAP) 02:NICE P&I 03:KIS Pricing 04:FnPricing'
      - id: institution_code_2_appraised_price_calculation
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Institutions calculating appraised price for ETN - Code 2 ▦▦Code Values▦▦ 01:Korea Asset Pricing(KAP) 02:NICE P&I 03:KIS Pricing 04:FnPricing'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_etn_early_redemption_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: etn_early_redemption_period
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'To identify the period of early redemption for loss protection ETN Available to choose only if ETN Early Redemption Possibility is [Y] ▦▦Code Values▦▦ 01: Permanent(everyday) 02: Every three months 03'
      - id: early_redemption_appraisal_date
        type: yyyymmdd_ascii_date
        doc: 'Early Redemption Appraisal Date'
      - id: early_redemption_criteria_code
        type: u1
        enum: early_redemption_criteria_code
        doc: 'Criteria-Relation Code between Early Redemption Base Index 1 and Early Redemption Base Index 2 In case of multiple criteria, the constraint is Base Index 1 < Base Index 2 ▦▦Code Values▦▦ 1:Single Crit'
      - id: early_redemption_base_index_1
        type: str
        size: 10
        encoding: ASCII
        doc: 'Early Redemption_Base Index 1'
      - id: early_redemption_base_index_2
        type: str
        size: 10
        encoding: ASCII
        doc: 'Early Redemption_Base Index 2'
      - id: early_redemption_price
        type: str
        size: 23
        encoding: ASCII
        doc: 'Early Redemption Price'
      - id: early_repemption_payment_date
        type: yyyymmdd_ascii_date
        doc: 'Early Repemption Payment Date'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_etp_constituents_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: index_calculation_institution_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index Calculation Institution_Type Code'
      - id: index_market_classification_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: '*Level 1_classification(2 digits) + Level 2_classification(2 digits) + Level 3 classification(2 digits). - ''00'' is marked in case the value(s) of each classification is(are) omitted. However, the valu'
      - id: index_sequence_number
        type: str_3_nullable
        doc: 'Index Sequence Number'
      - id: index_leverage_inverse_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '## Code Value ## P1: General(1) P2: 2X Leverage(2) P3: 3X Leverage(3) PA: 0.5X Leverage(0.5) PB: 1.5X Leverage(1.5) PC: 2.5X Leverage(2.5) PD: 1.3X Leverage(1.3) N1: 1X Inverse(-1) N2: 2X Inverse(-2)'
      - id: index_name
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index Name'
      - id: index_name_in_en
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index Name in EN'
      - id: index_asset_classification_id_1
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: '*Level 1_classification(2 digits) + Level 2_classification(2 digits) + Level 3 classification(2 digits). - ''00'' is marked in case the value(s) of each classification is(are) omitted. However, the valu'
      - id: index_asset_classification_id_2
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: '*Level 1_classification(2 digits) + Level 2_classification(2 digits) + Level 3 classification(2 digits). - ''00'' is marked in case the value(s) of each classification is(are) omitted. However, the valu'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index ID comprising of 6 digits'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_knock_out_elw_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: base_price_to_knock_out_elw
        type: str
        size: 13
        encoding: ASCII
        doc: 'Base Price to knock-out ELW'
      - id: knock_out_elw_rights
        type: str
        size: 200
        encoding: ASCII
        pad-right: 0x20
        doc: 'Knock-out ELW_Rights'
      - id: knock_out_elw_calculation_of_appraised_price
        type: str
        size: 300
        encoding: ASCII
        pad-right: 0x20
        doc: 'A method to calculate an appraised price of an knock-out ELW issue'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_knock_out_underlying_message:
    seq:
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: transmission_date
        type: yyyymmdd_ascii_date
        doc: 'Transmission Date'
      - id: trading_date_of_underlying_asset
        type: yyyymmdd_ascii_date
        doc: 'Trading Date of Underlying Asset'
      - id: the_date_knock_out_occurred
        type: yyyymmdd_ascii_date
        doc: 'The Date Knock-out occurred'
      - id: ampm_type_code
        type: u1
        enum: ampm_type_code
        doc: 'A: A.M. P: P.M'
      - id: underlying_isin_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN Code'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Index ID comprising of 6 digits'
      - id: underlying_todays_high
        type: str
        size: 11
        encoding: ASCII
        doc: 'The highest price at which an issue traded during the course of the trading day. Also, the record high of a year refers to the highest price of a year'
      - id: underlying_todays_low
        type: str
        size: 11
        encoding: ASCII
        doc: 'The lowest price or index at which an issue traded during the course of a day, week, month or year'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_program_trading_activity_per_investor_message:
    seq:
      - id: calculation_time
        type: hhmmss_ascii_time_6
        doc: 'Calculation Time (HHMMSS)'
      - id: investor_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Investor category code (e.g. 1000 Financial Investors, 2000 Insurance, 3000 Asset Management, etc.)'
      - id: sell_side_arbitrage_volume
        type: str
        size: 15
        encoding: ASCII
        doc: 'Sell-side Arbitrage Volume'
      - id: sell_side_arbitrage_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Sell-side Arbitrage Value'
      - id: sell_side_non_arbitrage_volume
        type: str
        size: 15
        encoding: ASCII
        doc: 'Sell-side Non-arbitrage Volume'
      - id: sell_side_non_arbitrage_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Sell-side Non-arbitrage Value'
      - id: buy_side_arbitrage_volume
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-side Arbitrage Volume'
      - id: buy_side_arbitrage_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Buy-side Arbitrage Value'
      - id: buy_side_non_arbitrage_volume
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-side Non-arbitrage Volume'
      - id: buy_side_non_arbitrage_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Buy-side Non-arbitrage Value'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_program_trading_information_per_issue_aggregated_message:
    seq:
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: sell_side_arbitrage_trading_remaining_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Sell-side Arbitrage Trading Remaining Quantity'
      - id: buy_side_arbitrage_trading_remaining_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-side Arbitrage Trading Remaining Quantity'
      - id: sell_side_non_arbitrage_remaining_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Sell-side Non-arbitrage Remaining Quantity'
      - id: buy_side_non_arbitrage_remaining_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-side Non-arbitrage Remaining Quantity'
      - id: sell_side_arbitrage_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Sell-side Arbitrage Quantity'
      - id: buy_side_arbitrage_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-side Arbitrage Quantity'
      - id: sell_side_non_arbitrage_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Sell-side Non-arbitrage Quantity'
      - id: buy_side_non_arbitrage_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-side Non-arbitrage Quantity'
      - id: arbitrage_ask_trust_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Arbitrage Ask Trust Trading Volume'
      - id: arbitrage_ask_principal_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Arbitrage Ask Principal Trading Volume'
      - id: arbitrage_bid_trust_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Arbitrage Bid Trust Trading Volume'
      - id: arbitrage_bid_principal_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Arbitrage Bid Principal Trading Volume'
      - id: non_arbitrage_ask_trust_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Non-Arbitrage Ask Trust Trading Volume'
      - id: non_arbitrage_ask_principal_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Non-Arbitrage Ask Principal Trading Volume'
      - id: non_arbitrage_bid_trust_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Non-Arbitrage Bid Trust Trading Volume'
      - id: non_arbitrage_bid_principal_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Non-Arbitrage Bid Principal Trading Volume'
      - id: arbitrage_ask_trust_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Arbitrage Ask Trust Trading Value'
      - id: arbitrage_ask_principal_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Arbitrage Ask Principal Trading Value'
      - id: arbitrage_bid_trust_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Arbitrage Bid Trust Trading Value'
      - id: arbitrage_bid_principal_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Arbitrage Bid Principal Trading Value'
      - id: non_arbitrage_ask_trust_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Non-Arbitrage Ask Trust Trading Value'
      - id: non_arbitrage_ask_principal_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Non-Arbitrage Ask Principal Trading Value'
      - id: non_arbitrage_bid_trust_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Non-Arbitrage Bid Trust Trading Value'
      - id: non_arbitrage_bid_principal_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Non-Arbitrage Bid Principal Trading Value'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_program_trading_information_of_total_aggregated_message:
    seq:
      - id: sell_side_arbitrage_trading_remaining_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Sell-side Arbitrage Trading Remaining Quantity'
      - id: buy_side_arbitrage_trading_remaining_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-side Arbitrage Trading Remaining Quantity'
      - id: sell_side_non_arbitrage_remaining_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Sell-side Non-arbitrage Remaining Quantity'
      - id: buy_side_non_arbitrage_remaining_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-side Non-arbitrage Remaining Quantity'
      - id: sell_side_arbitrage_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Sell-side Arbitrage Quantity'
      - id: buy_side_arbitrage_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-side Arbitrage Quantity'
      - id: sell_side_non_arbitrage_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Sell-side Non-arbitrage Quantity'
      - id: buy_side_non_arbitrage_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Buy-side Non-arbitrage Quantity'
      - id: arbitrage_ask_trust_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Arbitrage Ask Trust Trading Volume'
      - id: arbitrage_ask_principal_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Arbitrage Ask Principal Trading Volume'
      - id: arbitrage_bid_trust_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Arbitrage Bid Trust Trading Volume'
      - id: arbitrage_bid_principal_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Arbitrage Bid Principal Trading Volume'
      - id: non_arbitrage_ask_trust_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Non-Arbitrage Ask Trust Trading Volume'
      - id: non_arbitrage_ask_principal_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Non-Arbitrage Ask Principal Trading Volume'
      - id: non_arbitrage_bid_trust_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Non-Arbitrage Bid Trust Trading Volume'
      - id: non_arbitrage_bid_principal_trading_volume
        type: str
        size: 10
        encoding: ASCII
        doc: 'Non-Arbitrage Bid Principal Trading Volume'
      - id: arbitrage_ask_trust_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Arbitrage Ask Trust Trading Value'
      - id: arbitrage_ask_principal_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Arbitrage Ask Principal Trading Value'
      - id: arbitrage_bid_trust_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Arbitrage Bid Trust Trading Value'
      - id: arbitrage_bid_principal_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Arbitrage Bid Principal Trading Value'
      - id: non_arbitrage_ask_trust_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Non-Arbitrage Ask Trust Trading Value'
      - id: non_arbitrage_ask_principal_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Non-Arbitrage Ask Principal Trading Value'
      - id: non_arbitrage_bid_trust_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Non-Arbitrage Bid Trust Trading Value'
      - id: non_arbitrage_bid_principal_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Non-Arbitrage Bid Principal Trading Value'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_top_five_traders_activities_message:
    seq:
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: member_number_1_for_ask
        type: str_5_nullable
        doc: 'Member firm identifier for the #1 ask-side trader'
      - id: ask_trading_volume_1
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask-side trading volume for the #1 trader'
      - id: ask_trading_value_1
        type: str
        size: 22
        encoding: ASCII
        doc: 'Ask-side trading value for the #1 trader'
      - id: member_number_1_for_bid
        type: str_5_nullable
        doc: 'Member firm identifier for the #1 bid-side trader'
      - id: bid_trading_volume_1
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid-side trading volume for the #1 trader'
      - id: bid_trading_value_1
        type: str
        size: 22
        encoding: ASCII
        doc: 'Bid-side trading value for the #1 trader'
      - id: member_number_2_for_ask
        type: str_5_nullable
        doc: 'Member firm identifier for the #2 ask-side trader'
      - id: ask_trading_volume_2
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask-side trading volume for the #2 trader'
      - id: ask_trading_value_2
        type: str
        size: 22
        encoding: ASCII
        doc: 'Ask-side trading value for the #2 trader'
      - id: member_number_2_for_bid
        type: str_5_nullable
        doc: 'Member firm identifier for the #2 bid-side trader'
      - id: bid_trading_volume_2
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid-side trading volume for the #2 trader'
      - id: bid_trading_value_2
        type: str
        size: 22
        encoding: ASCII
        doc: 'Bid-side trading value for the #2 trader'
      - id: member_number_3_for_ask
        type: str_5_nullable
        doc: 'Member firm identifier for the #3 ask-side trader'
      - id: ask_trading_volume_3
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask-side trading volume for the #3 trader'
      - id: ask_trading_value_3
        type: str
        size: 22
        encoding: ASCII
        doc: 'Ask-side trading value for the #3 trader'
      - id: member_number_3_for_bid
        type: str_5_nullable
        doc: 'Member firm identifier for the #3 bid-side trader'
      - id: bid_trading_volume_3
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid-side trading volume for the #3 trader'
      - id: bid_trading_value_3
        type: str
        size: 22
        encoding: ASCII
        doc: 'Bid-side trading value for the #3 trader'
      - id: member_number_4_for_ask
        type: str_5_nullable
        doc: 'Member firm identifier for the #4 ask-side trader'
      - id: ask_trading_volume_4
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask-side trading volume for the #4 trader'
      - id: ask_trading_value_4
        type: str
        size: 22
        encoding: ASCII
        doc: 'Ask-side trading value for the #4 trader'
      - id: member_number_4_for_bid
        type: str_5_nullable
        doc: 'Member firm identifier for the #4 bid-side trader'
      - id: bid_trading_volume_4
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid-side trading volume for the #4 trader'
      - id: bid_trading_value_4
        type: str
        size: 22
        encoding: ASCII
        doc: 'Bid-side trading value for the #4 trader'
      - id: member_number_5_for_ask
        type: str_5_nullable
        doc: 'Member firm identifier for the #5 ask-side trader'
      - id: ask_trading_volume_5
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask-side trading volume for the #5 trader'
      - id: ask_trading_value_5
        type: str
        size: 22
        encoding: ASCII
        doc: 'Ask-side trading value for the #5 trader'
      - id: member_number_5_for_bid
        type: str_5_nullable
        doc: 'Member firm identifier for the #5 bid-side trader'
      - id: bid_trading_volume_5
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid-side trading volume for the #5 trader'
      - id: bid_trading_value_5
        type: str
        size: 22
        encoding: ASCII
        doc: 'Bid-side trading value for the #5 trader'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_current_movement_message:
    seq:
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: total_number_of_issues
        type: str
        size: 5
        encoding: ASCII
        doc: 'A number of issues subjec to calculation of movement'
      - id: number_of_issues_for_movement_calculation
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Issues for Movement Calculation'
      - id: number_of_issues_of_upper_limit
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Issues of Upper Limit'
      - id: number_of_issues_of_going_up
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Issues of Going Up'
      - id: number_of_issues_of_steadiness
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Issues of steadiness'
      - id: number_of_issues_of_lower_limit
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Issues of Lower Limit'
      - id: number_of_issues_of_going_down
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Issues of Going Down'
      - id: number_of_issues_having_quotes
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Issues having Quotes'
      - id: number_of_issues_of_which_quotes_are_increasing
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Issues of which Quotes are Increasing'
      - id: number_of_issues_of_which_quotes_are_decreasing
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Issues of which Quotes are Decreasing'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_closing_price_trade_remaining_quantity_on_quotes_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: processing_time_of_trading_system
        type: hhmmssuuuuuu_ascii_time
        doc: 'HHMMSSuuuuuu'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Trading Volume'
      - id: ask_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask Total Volume'
      - id: bid_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid Total Volume'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_a_blox_trade_quotes_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: processing_time_of_trading_system
        type: hhmmssuuuuuu_ascii_time
        doc: 'HHMMSSuuuuuu'
      - id: ask_bid_type_code
        type: u1
        enum: ask_bid_type_code
        doc: 'Ask/Bid Type Code 1: ASK 2: BID 3: BID + ASK'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_one_sided_auction_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: ask_bid_type_code
        type: u1
        enum: ask_bid_type_code
        doc: 'Ask/Bid Type Code 1: ASK 2: BID 3: BID + ASK'
      - id: member_number
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Member Number'
      - id: one_sided_auction_application_quantity
        type: str
        size: 12
        encoding: ASCII
        doc: 'One-Sided Auction_Ask Application Quantity'
      - id: one_sided_auction_minimum_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'One-Sided Auction_Minimum Ask Trading Volume'
      - id: one_sided_auction_minimum_bidding_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'One-Sided Auction_Minimum Bidding Price'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  securities_snapshot_mm_lp_excluded_konex_message:
    seq:
      - id: board_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board''s schedule and with d'
      - id: session_id
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'A Session is a subordinate concept of a Board and each session follows different trading methods and rules'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: price_change_against_previous_day
        type: u1
        enum: price_change_against_previous_day
        doc: '0: Mark Impossible 1:high limit 2:ascended 3:unchanged 4:low limit 5:declined'
      - id: a_price_change_against_the_previous_day
        type: str
        size: 11
        encoding: ASCII
        doc: 'A Price change against the previous day'
      - id: upper_limit_price
        type: str_11_x3030393939393939393939_nullable
        doc: 'A price adding up the price limit to the base price. Nullable, No Price Limit = 00999999999'
      - id: lower_limit_price
        type: str_11_x2d30303939393939393939_nullable
        doc: 'A price subtracting the price limit from the base price. Nullable, No Price Limit = -0099999999'
      - id: current_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The last traded price at the current page'
      - id: opening_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The first price that a security traded upon the opening of the regular session'
      - id: todays_high
        type: str
        size: 11
        encoding: ASCII
        doc: 'The highest price at which an issue traded during the course of the trading day. Also, the record high of a year refers to the highest price of a year'
      - id: todays_low
        type: str
        size: 11
        encoding: ASCII
        doc: 'The lowest price or index at which an issue traded during the course of a day, week, month or year'
      - id: accumulated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated Trading Volume'
      - id: accumulated_trading_value
        type: str
        size: 22
        encoding: ASCII
        doc: 'Accumulated trading value Trading value=trading amount*trading price'
      - id: final_ask_bid_type_code
        type: u1
        enum: final_ask_bid_type_code
        doc: 'Ask/Bid Type Code space: order filled with single price 0: N/A 1: ASK 2: BID'
      - id: ask_level_1_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The best ask'
      - id: bid_level_1_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The best bid'
      - id: ask_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The best ask volume'
      - id: bid_level_1_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The best bid volume'
      - id: ask_level_2_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The second highest ask price'
      - id: bid_level_2_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The second lowest bid price'
      - id: ask_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The second highest ask volume'
      - id: bid_level_2_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The second lowest bid volume'
      - id: ask_level_3_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The third highest ask price'
      - id: bid_level_3_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The third lowest bid price'
      - id: ask_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The third highest ask volume'
      - id: bid_level_3_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The third lowest bid volume'
      - id: ask_level_4_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fourth highest ask price'
      - id: bid_level_4_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fourth lowest bid price'
      - id: ask_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fourth highest ask volume'
      - id: bid_level_4_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fourth lowest bid volume'
      - id: ask_level_5_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fifth highest ask price'
      - id: bid_level_5_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The fifth lowest bid price'
      - id: ask_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fifth highest ask volume'
      - id: bid_level_5_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The fifth lowest bid volume'
      - id: ask_level_6_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The sixth highest ask price'
      - id: bid_level_6_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The sixth lowest bid price'
      - id: ask_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The sixth highest ask volume'
      - id: bid_level_6_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The sixth lowest bid volume'
      - id: ask_level_7_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The seventh highest ask price'
      - id: bid_level_7_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The seventh lowest bid price'
      - id: ask_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The seventh highest ask volume'
      - id: bid_level_7_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The seventh lowest bid volume'
      - id: ask_level_8_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The eighth highest ask price'
      - id: bid_level_8_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The eighth lowest bid price'
      - id: ask_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The eighth highest ask volume'
      - id: bid_level_8_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The eighth lowest bid volume'
      - id: ask_level_9_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The ninth highest ask price'
      - id: bid_level_9_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The ninth lowest bid price'
      - id: ask_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The ninth highest ask volume'
      - id: bid_level_9_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The ninth lowest bid volume'
      - id: ask_level_10_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The tenth highest ask price'
      - id: bid_level_10_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'The tenth lowest bid price'
      - id: ask_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The tenth highest ask volume'
      - id: bid_level_10_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'The tenth lowest bid volume'
      - id: total_ask_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total ask volume'
      - id: total_bid_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total bid volume'
      - id: estimated_trading_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'An estimated trading price before the single price trade session'
      - id: estimated_trading_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'An estimated trading volume before the single price trade session'
      - id: closing_price_type_code
        type: u1
        enum: closing_price_type_code
        doc: '1: Closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of which base price is settled with a today''s single price. Nullable, No Value ='
      - id: trading_halt
        type: u1
        enum: trading_halt
        doc: 'Y/N to Trading Halt'
      - id: midpoint
        type: str
        size: 11
        encoding: ASCII
        doc: 'The mid-point between the quoted Bid Price and Ask Price'
      - id: ask_mid_price_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Ask Mid Price Total Volume'
      - id: bid_mid_price_total_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Bid Mid Price Total Volume'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  bonds_batch_data_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: total_number_of_instruments_of_the_contract
        type: str
        size: 6
        encoding: ASCII
        doc: '- Total number of instruments per each Information Category'
      - id: business_date
        type: yyyymmdd_ascii_date
        doc: 'Business Date'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: retail_bond_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'BA: Financial Bonds CA: Corporate Bonds ET: Municipal Bonds EC: Others GA: KTB MA: MSB'
      - id: abbreviated_issue_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Abbreviated issue Name'
      - id: abbreviated_issue_name_in_en
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Abbreviated issue Name in EN'
      - id: market_operation_product_id
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'The ID refers to a group of products that are traded with the same trading schedule control'
      - id: bond_listing_type_code
        type: u1
        enum: bond_listing_type_code
        doc: 'Listing type code D:Delisted E: Others I: Pre-Issue N: Not Listed Y:Listed'
      - id: bond_category_code
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Category code'
      - id: bond_guaranteed_type_code
        type: u1
        enum: bond_guaranteed_type_code
        doc: 'Bond_Guaranteed Type Code 1:Guaranteed 2:Partial Guaranteed 3:Collateral-backed 4:Non-Guaranteed 5:Government Guaranteed 6:Covered Bond. Nullable, No Value ='
      - id: coupon_payment_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '11: Fixed Rate_Discount Bond 12: Fixed Rate_Compounding Interest Bond 13: Fixed Rate_Coupon Bond 14: Fixed Rate_Simple Interest Bond 15: Fixed Rate_Compound(5yrs)+Simple(2yrs) 19: Fixed Rate_Others 21. Nullable, No Value ='
      - id: listing_date
        type: yyyymmdd_ascii_date
        doc: 'Listing Date of derivatives(CLASS) or issues'
      - id: issue_date
        type: yyyymmdd_ascii_date
        doc: 'Issue Date'
      - id: redemption_date
        type: yyyymmdd_ascii_date
        doc: 'Redemption Date'
      - id: sale_date
        type: yyyymmdd_ascii_date
        doc: 'Sale Date'
      - id: bond_issuance_rate
        type: str
        size: 13
        encoding: ASCII
        doc: 'Issuance rate of Bond'
      - id: coupon_rate
        type: str
        size: 14
        encoding: ASCII
        doc: 'A coupon rate=an amount of yearly interest/A bond''s face value'
      - id: monthly_cycle_of_coupon_payment
        type: str
        size: 4
        encoding: ASCII
        doc: '0: Irregular 0: Coupon Bond, Compound Interest Bond and others are not transmitted'
      - id: coupon_payment_timing_code
        type: u1
        enum: coupon_payment_timing_code
        doc: '1: Paid in advance 2: Paid afterwards. Nullable, No Value ='
      - id: interest_payment
        type: u1
        enum: interest_payment
        doc: '1: Issuing date 2: Redemption date. Nullable, No Value ='
      - id: coupon_payment_date_type_code
        type: u1
        enum: coupon_payment_date_type_code
        doc: 'Coupon Payment Date Type Code 1: Based on the date 2: Based on the last date. Nullable, No Value ='
      - id: decimal_point_of_coupon_type_code
        type: u1
        enum: decimal_point_of_coupon_type_code
        doc: '0: No 1: Floor 2: Ceiling 3: Rounding up. Nullable, No Value ='
      - id: pre_issue_sale_coupon_payment_type_code
        type: u1
        enum: pre_issue_sale_coupon_payment_type_code
        doc: 'A method of paying an interest during the period from sale date to issue date when pre-sale occurs before issue date. 1: At sales 2: At 1st coupon payment 3. At maturity 4. At sales (KTB Types). Nullable, No Value ='
      - id: issuing_amount
        type: str
        size: 22
        encoding: ASCII
        doc: 'Issuing Amount'
      - id: listed_amount
        type: str
        size: 22
        encoding: ASCII
        doc: 'Listed Amount'
      - id: redemption_ratio_at_maturity
        type: str
        size: 13
        encoding: ASCII
        doc: 'Redemption Ratio at Maturity'
      - id: amortization_type_code
        type: u1
        enum: amortization_type_code
        doc: 'Amortization Type Code 1: Level Payment of Principal 2: Level Payment of Principal and Interest 3: Un-level Payment'
      - id: number_of_months_for_grace
        type: str
        size: 4
        encoding: ASCII
        doc: 'Number of Months for Grace'
      - id: number_of_amortization
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Amortization'
      - id: trading_halt
        type: u1
        enum: trading_halt
        doc: 'Y/N to Trading Halt'
      - id: prior_coupon_payment_date
        type: yyyymmdd_ascii_date
        doc: 'Prior Coupon Payment Date'
      - id: next_coupon_payment_date
        type: yyyymmdd_ascii_date
        doc: 'Next Coupon Payment Date'
      - id: perpetual_bond_maturity_structure_status
        type: u1
        enum: perpetual_bond_maturity_structure_status
        doc: 'Perpetual Bond_Maturity Structure Status Y: Applicable N: Not Applicable'
      - id: strip_bond_type_code
        type: u1
        enum: strip_bond_type_code
        doc: 'Strip Bond Type Code 1: General bond 2: Separation of Principal 3: Separation of Interest. Nullable, No Value ='
      - id: base_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'A base price of a day. A base price to calculate a upper/lower price'
      - id: liquidation_trade
        type: u1
        enum: liquidation_trade
        doc: 'Liquidation Trade'
      - id: investment_caution_bond_type_code
        type: u1
        enum: investment_caution_bond_type_code
        doc: 'Investment caution Bond Type Code 0: N/A 1: Designation Alert 2: Designation'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  repo_batch_data_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: total_number_of_instruments_of_the_contract
        type: str
        size: 6
        encoding: ASCII
        doc: '- Total number of instruments per each Information Category'
      - id: business_date
        type: yyyymmdd_ascii_date
        doc: 'Business Date'
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: a_designated_number_for_an_issue
        type: str
        size: 6
        encoding: ASCII
        doc: 'A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit'
      - id: market_operation_product_id
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'The ID refers to a group of products that are traded with the same trading schedule control'
      - id: abbreviated_issue_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Abbreviated issue Name'
      - id: market_value
        type: str
        size: 11
        encoding: ASCII
        doc: 'Market Value'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  issue_event_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: event_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Event Type Code 01: Trading Halt 02: Oversight Issues 03: Unfaithful Disclosure 04: Liquidation Trade 05: Backdoor Listing 06: Abeyance of Collateralized Security 07: Superior Corporate Governance 08:'
      - id: event_reason_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'When Event Type Code is 01(Trading Halt), 02(Oversight Issues), 05(Backdoor Listing), please refer to the below for more details. "0000" is N/A. 01: (Designation Alert) Application for restoration pro'
      - id: event_start_date
        type: yyyymmdd_ascii_date
        doc: 'Start date of Issue Event'
      - id: event_end_date
        type: yyyymmdd_ascii_date
        doc: 'End date of Issue Event'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  corporate_bonds_reference_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: abbreviated_issue_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Abbreviated issue Name'
      - id: issue_date
        type: yyyymmdd_ascii_date
        doc: 'Issue Date'
      - id: redemption_date
        type: yyyymmdd_ascii_date
        doc: 'Redemption Date'
      - id: listing_date
        type: yyyymmdd_ascii_date
        doc: 'Listing Date of derivatives(CLASS) or issues'
      - id: coupon_payment_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '11: Fixed Rate_Discount Bond 12: Fixed Rate_Compounding Interest Bond 13: Fixed Rate_Coupon Bond 14: Fixed Rate_Simple Interest Bond 15: Fixed Rate_Compound(5yrs)+Simple(2yrs) 19: Fixed Rate_Others 21. Nullable, No Value ='
      - id: issuing_amount
        type: str
        size: 22
        encoding: ASCII
        doc: 'Issuing Amount'
      - id: listed_amount
        type: str
        size: 22
        encoding: ASCII
        doc: 'Listed Amount'
      - id: coupon_payment_timing_code
        type: u1
        enum: coupon_payment_timing_code
        doc: '1: Paid in advance 2: Paid afterwards. Nullable, No Value ='
      - id: number_of_months_for_grace
        type: str
        size: 4
        encoding: ASCII
        doc: 'Number of Months for Grace'
      - id: number_of_amortization
        type: str
        size: 5
        encoding: ASCII
        doc: 'Number of Amortization'
      - id: interest_payment
        type: u1
        enum: interest_payment
        doc: '1: Issuing date 2: Redemption date. Nullable, No Value ='
      - id: coupon_payment_date_type_code
        type: u1
        enum: coupon_payment_date_type_code
        doc: 'Coupon Payment Date Type Code 1: Based on the date 2: Based on the last date. Nullable, No Value ='
      - id: coupon_rate
        type: str
        size: 14
        encoding: ASCII
        doc: 'A coupon rate=an amount of yearly interest/A bond''s face value'
      - id: substitute_price_of_securities
        type: str
        size: 11
        encoding: ASCII
        doc: 'Substitute price of securities as a consignment guarantee money'
      - id: isin
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'ISIN'
      - id: date_to_start_exercising
        type: yyyymmdd_ascii_date
        doc: 'Date to Start Exercising'
      - id: date_to_end_exercising
        type: yyyymmdd_ascii_date
        doc: 'Date to End Exercising'
      - id: record_date_of_dividend_payout
        type: u1
        enum: record_date_of_dividend_payout
        doc: 'Record date of dividend payout 1: Exercise day 2: Last day of previous year 3: Last day of current year'
      - id: exercise_ratio
        type: str
        size: 7
        encoding: ASCII
        doc: 'Exercise Ratio'
      - id: yield_to_maturity
        type: str
        size: 13
        encoding: ASCII
        doc: 'Yield to Maturity'
      - id: corporate_bonds_related_to_securities_exercise_price
        type: str
        size: 11
        encoding: ASCII
        doc: 'Equity-linked Bond Exercise Price'
      - id: abbreviated_issue_code
        type: str
        size: 9
        encoding: ASCII
        pad-right: 0x20
        doc: 'Abbreviated Issue Code'
      - id: baby_bonds_type_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Baby Bonds Type Code'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  regular_bonds_installment_repayment_date_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: installment_repayment_date
        type: yyyymmdd_ascii_date
        doc: 'Redemption at maturity date with level/un-leveled payment'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  repo_classification_data_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: business_date
        type: yyyymmdd_ascii_date
        doc: 'Business Date'
      - id: repo_classification_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'REPO Classification Code'
      - id: repo_classification_name
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'REPO Classification Name'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  repo_trade_availability_per_term_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: isin_code
        type: str_12_nullable
        doc: 'ISIN Code'
      - id: number_of_repo_trade_periods
        type: str
        size: 3
        encoding: ASCII
        doc: 'Acutal number of Repo trade periods in Spec'
      - id: repo_trade_period_1
        type: str
        size: 3
        encoding: ASCII
        doc: 'Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days)'
      - id: repo_trade_period_2
        type: str
        size: 3
        encoding: ASCII
        doc: 'Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days)'
      - id: repo_trade_period_3
        type: str
        size: 3
        encoding: ASCII
        doc: 'Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days)'
      - id: repo_trade_period_4
        type: str
        size: 3
        encoding: ASCII
        doc: 'Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days)'
      - id: repo_trade_period_5
        type: str
        size: 3
        encoding: ASCII
        doc: 'Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days)'
      - id: repo_trade_period_6
        type: str
        size: 3
        encoding: ASCII
        doc: 'Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days)'
      - id: repo_trade_period_7
        type: str
        size: 3
        encoding: ASCII
        doc: 'Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days)'
      - id: repo_trade_period_8
        type: str
        size: 3
        encoding: ASCII
        doc: 'Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days)'
      - id: repo_trade_period_9
        type: str
        size: 3
        encoding: ASCII
        doc: 'Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days)'
      - id: repo_trade_period_10
        type: str
        size: 3
        encoding: ASCII
        doc: 'Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days)'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  retail_bonds_type_code_message:
    seq:
      - id: message_sequence_number
        type: str_8_nullable
        doc: 'A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca. Nullable, No Value ='
      - id: retail_bond_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'BA: Financial Bonds CA: Corporate Bonds ET: Municipal Bonds EC: Others GA: KTB MA: MSB'
      - id: retail_bond_category_name
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'Retail Bond_Category Name'
      - id: retail_bond_category_name_in_en
        type: str
        size: 20
        encoding: ASCII
        pad-right: 0x20
        doc: 'Retail Bond_Category Name in EN'
      - id: retail_bond_generated_quotes
        type: u1
        enum: retail_bond_generated_quotes
        doc: 'Y/N to Generated Quotes'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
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
  str_12_nullable:
    seq:
      - id: value
        size: 12
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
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
  hhmmssuuuuuu_ascii_time:
    seq:
      - id: text
        type: str
        size: 12
        encoding: ASCII
    instances:
      hour:
        value: text.substring(0, 2).to_i
      minute:
        value: text.substring(2, 4).to_i
      second:
        value: text.substring(4, 6).to_i
      microsecond:
        value: text.substring(6, 12).to_i
  str_11_x3030393939393939393939_nullable:
    seq:
      - id: value
        size: 11
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: text == "00999999999"
  str_11_x2d30303939393939393939_nullable:
    seq:
      - id: value
        size: 11
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: text == "-0099999999"
  hhmmssmmm_ascii_time:
    seq:
      - id: text
        type: str
        size: 9
        encoding: ASCII
    instances:
      hour:
        value: text.substring(0, 2).to_i
      minute:
        value: text.substring(2, 4).to_i
      second:
        value: text.substring(4, 6).to_i
      millisecond:
        value: text.substring(6, 9).to_i
  str_11_first_x20_nullable:
    seq:
      - id: value
        size: 11
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_10_nullable:
    seq:
      - id: value
        size: 10
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_3_nullable:
    seq:
      - id: value
        size: 3
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_5_nullable:
    seq:
      - id: value
        size: 5
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_6_nullable:
    seq:
      - id: value
        size: 6
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32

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
  price_change_against_previous_day:
    0x30:
      id: 'mark_impossible'
      doc: 'Mark Impossible'
    0x31:
      id: 'high_limit'
      doc: 'High Limit'
    0x32:
      id: 'ascended'
      doc: 'Ascended'
    0x33:
      id: 'unchanged'
      doc: 'Unchanged'
    0x34:
      id: 'low_limit'
      doc: 'Low Limit'
    0x35:
      id: 'declined'
      doc: 'Declined'
  final_ask_bid_type_code:
    0x20:
      id: 'single_price'
      doc: 'Order filled with single price.'
    0x30:
      id: 'not_applicable'
      doc: 'Not Applicable'
    0x31:
      id: 'ask'
      doc: 'Ask'
    0x32:
      id: 'bid'
      doc: 'Bid'
  closing_price_type_code:
    0x31:
      id: 'closing_price'
      doc: 'Closing Price'
    0x32:
      id: 'quotation'
      doc: 'Quotation'
    0x33:
      id: 'no_trades'
      doc: 'No Trades'
    0x34:
      id: 'quotation_with_todays_single_price_as_base_price'
      doc: 'Quotation of an Issue of which base price is settled with a today''s single price'
    0x30:
      id: 'not_applicable'
      doc: 'Initial value or not applicable'
  trading_halt:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  knock_out_elw_type_code:
    0x59:
      id: 'knock_out'
      doc: 'Knock Out'
  trading_halt_type_code:
    0x31:
      id: 'treasury_stock'
      doc: 'Treasury Stock'
    0x32:
      id: 'warrant'
      doc: 'Warrant'
    0x33:
      id: 'right'
      doc: 'Right'
    0x34:
      id: 'underlying_asset_elw'
      doc: 'Underlying Asset Elw'
    0x35:
      id: 'issue_elw'
      doc: 'Issue Elw'
    0x36:
      id: 'listed_company'
      doc: 'Listed Company'
    0x37:
      id: 'underlying_asset_applied_market'
      doc: 'Underlying Asset Applied Market'
    0x38:
      id: 'index'
      doc: 'Index(not using)'
    0x39:
      id: 'issue_etn'
      doc: 'Issue Etn'
    0x44:
      id: 'issue'
      doc: 'Issue (New securities)'
  price_limit_range_expansion_for_base_issue_type_code:
    0x44:
      id: 'descending'
      doc: 'Descending'
    0x55:
      id: 'up'
      doc: 'Up'
    0x58:
      id: 'not_applicable'
      doc: 'N/A'
  random_end_event_trigger_code:
    0x31:
      id: 'trigger_of_random_end_in_the_opening_single_price_session'
      doc: 'Trigger Of Random End In The Opening Single Price Session'
    0x32:
      id: 'removal_of_random_end_in_the_opening_single_price_session'
      doc: 'Removal Of Random End In The Opening Single Price Session'
    0x33:
      id: 'trigger_of_random_end_in_the_closing_single_price_session'
      doc: 'Trigger Of Random End In The Closing Single Price Session'
    0x34:
      id: 'removal_of_random_end_in_the_closing_single_price_session'
      doc: 'Removal Of Random End In The Closing Single Price Session'
    0x35:
      id: 'trigger_of_random_end_in_the_single_price_in_off_hours_session'
      doc: 'Trigger Of Random End In The Single Price In Off Hours Session'
    0x36:
      id: 'removal_of_random_end_in_the_single_price_in_off_hours_session'
      doc: 'Removal Of Random End In The Single Price In Off Hours Session'
  vi_status_code:
    0x31:
      id: 'vi_triggered'
      doc: 'Vi Triggered'
    0x32:
      id: 'vi_removed'
      doc: 'Vi Removed'
  vi_type_code:
    0x31:
      id: 'static_vi'
      doc: 'Static Vi'
    0x32:
      id: 'dynamic_vi'
      doc: 'Dynamic Vi'
    0x33:
      id: 'static_and_dynamic_vi'
      doc: 'Static/Dynamic VI'
  start_end_of_allocation:
    0x31:
      id: 'start_of_allocation'
      doc: 'Start Of Allocation'
    0x32:
      id: 'end_of_allocation'
      doc: 'End Of Allocation'
  allocation_type_code:
    0x31:
      id: 'bid_upper_limit'
      doc: 'Bid Upper Limit'
    0x32:
      id: 'bid_lower_limit'
      doc: 'Bid Lower Limit'
    0x33:
      id: 'ask_upper_limit'
      doc: 'Ask Upper Limit'
    0x34:
      id: 'ask_lower_limit'
      doc: 'Ask Lower Limit'
  type_code_for_an_issue_of_which_base_price_is_settled_with_a_todays_single_price:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  closing_price_trading_in_the_pre_opening_market:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  discrete_time_trading:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  an_issue_of_which_base_price_is_settled_with_a_todays_single_price:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  base_price_change:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  random_end_trigger_code:
    0x30:
      id: 'no_trigger'
      doc: 'No Trigger'
    0x31:
      id: 'trigger'
      doc: 'Trigger'
    0x32:
      id: 'conditional_trigger'
      doc: 'Conditional Trigger (depending on price requirements)'
  market_alert:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  korea_corporate_governance_stock_price_index_kogi:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  issue_for_administration:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  unfaithful_disclosure:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  back_door_listing:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  small_medium_sized_business:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  section_type_code:
    0x31:
      id: 'kosdaq_prime'
      doc: 'Kosdaq Prime'
    0x32:
      id: 'kosdaq_venture'
      doc: 'Kosdaq Venture'
    0x33:
      id: 'kosdaq_standard'
      doc: 'Kosdaq Standard'
    0x34:
      id: 'kosdaq_growth'
      doc: 'Kosdaq Growth'
    0x41:
      id: 'foreign_company'
      doc: 'Foreign Company(No Section Type)'
    0x42:
      id: 'investment_company'
      doc: 'Investment Company(No Section Type)'
    0x43:
      id: 'spac'
      doc: 'SPAC(No Section Type)'
    0x44:
      id: 'etf'
      doc: 'ETF(No Section Type)'
    0x45:
      id: 'administrative_issues'
      doc: 'Administrative Issues(No Section Type)'
    0x46:
      id: 'investment_caution_attention_issue'
      doc: 'Investment caution Attention issue(No Section Type)'
    0x5a:
      id: 'others'
      doc: 'Others(No Section Type)'
    0x58:
      id: 'general_company'
      doc: 'General Company'
    0x59:
      id: 'start_up_company'
      doc: 'Start Up Company'
    0x57:
      id: 'crowdfunding_company'
      doc: 'Crowdfunding Company'
    0x54:
      id: 'market_transfer_company_division'
      doc: 'Market Transfer Company Division'
  investment_institution_type_code:
    0x30:
      id: 'not_applicable'
      doc: 'N/A'
    0x31:
      id: 'stock_overhead_investment_org'
      doc: 'Stock Overhead Investment Org'
    0x32:
      id: 'derivative_overhead_investment_org'
      doc: 'Derivative Overhead Investment Org'
    0x33:
      id: 'real_estate_overhead_investment_org'
      doc: 'Real Estate Overhead Investment Org'
    0x34:
      id: 'spot_goods_overhead_investment_org'
      doc: 'Spot Goods Overhead Investment Org'
    0x35:
      id: 'short_term_financial_overhead_investment_org'
      doc: 'Short Term Financial Overhead Investment Org'
    0x36:
      id: 'recycling_overhead_investment_org'
      doc: 'Recycling Overhead Investment Org'
    0x37:
      id: 'special_assets_overhead_investment_org'
      doc: 'Special Assets Overhead Investment Org'
    0x38:
      id: 'bdc_investment_company'
      doc: 'Bdc Investment Company'
    0x39:
      id: 'bdc_beneficiary_certificate'
      doc: 'Bdc Beneficiary Certificate'
  yesterdays_closing_price_type_code:
    0x31:
      id: 'regular_closing_price'
      doc: 'Regular Closing Price'
    0x32:
      id: 'quotation'
      doc: 'Quotation'
    0x33:
      id: 'no_trades'
      doc: 'No Trades'
    0x34:
      id: 'quotation_with_todays_single_price_as_base_price'
      doc: 'Quotation of an Issue of which base price is settled with a today''s single price'
  liquidation_trade:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  credit_order_possibillity:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  other_stock_type_code:
    0x30:
      id: 'common_stock'
      doc: 'N/A(Common Stock)'
    0x31:
      id: 'old_preferred_stock'
      doc: 'Old Preferred Stock'
    0x32:
      id: 'new_preferred_stock'
      doc: 'New Preferred Stock'
    0x39:
      id: 'other_types_of_stocks'
      doc: 'Other Types Of Stocks'
  national_stock:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  rei_ts_type_code:
    0x31:
      id: 'general_rei_ts'
      doc: 'General Rei Ts'
    0x32:
      id: 'crv_rei_ts'
      doc: 'Crv Rei Ts'
  market_making_possibility:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  closing_price_trading_possibility_in_the_after_hours:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  block_trading_in_the_pre_opening_market:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  basket_trading_in_the_pre_opening_market:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  announcement_of_estimated_trading_price:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  short_selling:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  regs:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  spac:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  tax_type_code:
    0x30:
      id: 'not_applicable'
      doc: 'N/A'
    0x31:
      id: 'non_taxation'
      doc: 'Non Taxation'
    0x32:
      id: 'dividend_income_tax_holding_period_tax'
      doc: 'Dividend Income Tax Holding Period Tax'
    0x33:
      id: 'securities_transaction_tax_corporate_type_etf'
      doc: 'Securities Transaction Tax Corporate Type Etf'
    0x34:
      id: 'dividend_income_tax_foreign_stock_investment_etf'
      doc: 'Dividend Income Tax Foreign Stock Investment Etf'
    0x35:
      id: 'dividend_income_tax_separate_taxation_real_estate_etf'
      doc: 'Dividend Income Tax Separate Taxation Real Estate Etf'
    0x36:
      id: 'securities_transaction_tax_bdc_investment_company'
      doc: 'Securities Transaction Tax Bdc Investment Company'
    0x37:
      id: 'dividend_income_tax_bdc_beneficiary_certificate'
      doc: 'Dividend Income Tax Bdc Beneficiary Certificate'
    0x38:
      id: 'non_taxation_separate_taxation_on_real_estate_etf'
      doc: 'Non Taxation Separate Taxation On Real Estate Etf'
  investment_caution_issue:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  short_term_overheat_issue_type_code:
    0x30:
      id: 'not_applicable'
      doc: 'N/A'
    0x31:
      id: 'designation_alert'
      doc: 'Designation Alert'
    0x32:
      id: 'designation'
      doc: 'Designation'
    0x33:
      id: 'extension_of_designation'
      doc: 'Extension of Designation(Delay in lifting)'
  etf_replication_methods_type_code:
    0x50:
      id: 'physical_passive'
      doc: 'Physical Passive'
    0x53:
      id: 'synthetic_passive'
      doc: 'Synthetic Passive'
    0x41:
      id: 'physical_active'
      doc: 'Physical Active'
    0x54:
      id: 'synthetic_active'
      doc: 'Synthetic Active'
    0x4e:
      id: 'pof_listed_class'
      doc: 'N/A(POF Listed Class)'
  etp_product_type_code:
    0x31:
      id: 'etf_investment_company_type'
      doc: 'Etf Investment Company Type'
    0x32:
      id: 'etf_beneficiary_fund_type'
      doc: 'Etf Beneficiary Fund Type'
    0x33:
      id: 'etn'
      doc: 'Etn'
    0x34:
      id: 'loss_protection_etn'
      doc: 'Loss Protection Etn'
    0x35:
      id: 'pof_listed_class'
      doc: 'Pof Listed Class'
    0x38:
      id: 'single_stock_etf'
      doc: 'Single Stock Etf'
    0x39:
      id: 'single_stock_etn'
      doc: 'Single Stock Etn'
  lp_order:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  low_liquidity:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  abnormal_rise:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  investment_precaution_issue:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  preferred_stocks_with_lesser_shares:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  spac_merger:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  segment_type_code:
    0x31:
      id: 'kosdaq_global'
      doc: 'Kosdaq Global'
    0x32:
      id: 'general'
      doc: 'General'
  after_market_possibility:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  pre_market_possibility:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  market_making_lp_type_code:
    0x4d:
      id: 'market_making'
      doc: 'Market Making'
    0x4c:
      id: 'liquidity_provision'
      doc: 'Liquidity Provision'
  bid_ask_spread_unit_code:
    0x52:
      id: 'price_ratio'
      doc: 'Price Ratio'
    0x59:
      id: 'yield_ratio'
      doc: 'Yield Ratio'
    0x54:
      id: 'tick'
      doc: 'Tick'
    0x41:
      id: 'absolute_value'
      doc: 'Absolute Value (Bond)'
  treasury_stock_ask_bid_type_code:
    0x31:
      id: 'ask'
      doc: 'Ask'
    0x32:
      id: 'bid'
      doc: 'Bid'
    0x33:
      id: 'ask_and_bid'
      doc: 'Ask + Bid'
    0x30:
      id: 'trust'
      doc: 'Trust'
  trearsury_stock_trading_method_type_code:
    0x30:
      id: 'not_applicable'
      doc: 'N/A'
    0x31:
      id: 'treasury_stocks_in_general'
      doc: 'Treasury Stocks In General'
    0x32:
      id: 'treasury_stocks_including_bank_of_korea'
      doc: 'Treasury Stocks Including Bank Of Korea'
    0x33:
      id: 'treasury_stocks_including_government'
      doc: 'Treasury Stocks Including Government'
  eps_calculation:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  loss_category:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  bps_calculation:
    0x59:
      id: 'yes_field'
      doc: 'Y'
    0x4e:
      id: 'no_field'
      doc: 'N'
  dps_calculation:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  market_capitalization_type_code:
    0x30:
      id: 'not_applicable'
      doc: 'N/A'
    0x31:
      id: 'large'
      doc: 'Large'
    0x32:
      id: 'medium'
      doc: 'Medium'
    0x33:
      id: 'small'
      doc: 'Small'
  kospi_200_sector_code_1:
    0x30:
      id: 'not_applicable'
      doc: 'N/A'
    0x31:
      id: 'constructions'
      doc: 'Constructions'
    0x32:
      id: 'heavy_industries'
      doc: 'Heavy Industries'
    0x33:
      id: 'steels_and_materials'
      doc: 'Steels & Materials'
    0x34:
      id: 'energy_and_chemicals'
      doc: 'Energy & Chemicals'
    0x35:
      id: 'it'
      doc: 'It'
    0x36:
      id: 'finances'
      doc: 'Finances'
    0x37:
      id: 'consumer_staples'
      doc: 'Consumer Staples'
    0x38:
      id: 'consumer_discretionary'
      doc: 'Consumer Discretionary'
    0x39:
      id: 'industrials'
      doc: 'Industrials'
    0x41:
      id: 'health_care'
      doc: 'Health Care'
    0x42:
      id: 'communication_service'
      doc: 'Communication Service'
  kospi_200_sector_code_2:
    0x30:
      id: 'not_applicable'
      doc: 'N/A'
    0x31:
      id: 'constructions'
      doc: 'Constructions'
    0x32:
      id: 'heavy_industries'
      doc: 'Heavy Industries'
    0x33:
      id: 'steels_and_materials'
      doc: 'Steels & Materials'
    0x34:
      id: 'energy_and_chemicals'
      doc: 'Energy & Chemicals'
    0x35:
      id: 'it'
      doc: 'It'
    0x36:
      id: 'finances'
      doc: 'Finances'
    0x37:
      id: 'consumer_staples'
      doc: 'Consumer Staples'
    0x38:
      id: 'consumer_discretionary'
      doc: 'Consumer Discretionary'
    0x39:
      id: 'industrials'
      doc: 'Industrials'
    0x41:
      id: 'health_care'
      doc: 'Health Care'
    0x42:
      id: 'communication_service'
      doc: 'Communication Service'
  kospi:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  kosdaq:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  kospi_100:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  kospi_50:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  kosdaq_150:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  krx_100:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  krx_300:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  kospi_200_high_dividend_yield_index:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  krx_bbig_index:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  krx_secondary_battery_top_10_index:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  krx_bio_top_10_index:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  korea_value_up_index:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  buy_in_type_code:
    0x31:
      id: 'regular_buy_in'
      doc: 'Regular Buy In'
    0x32:
      id: 'same_day_buy_in'
      doc: 'Same Day Buy In'
  option_rights_type_code:
    0x43:
      id: 'call'
      doc: 'Call'
    0x50:
      id: 'put'
      doc: 'Put'
  rights_execution_type_code:
    0x41:
      id: 'american'
      doc: 'American'
    0x45:
      id: 'european'
      doc: 'European'
    0x5a:
      id: 'others'
      doc: 'Others'
  payment_methods:
    0x43:
      id: 'cash'
      doc: 'Cash'
    0x44:
      id: 'spot'
      doc: 'Spot'
    0x41:
      id: 'cash_and_spot'
      doc: 'Cash + Spot'
    0x4f:
      id: 'not_applicable'
      doc: 'N/A'
  elw_rights_type_code:
    0x30:
      id: 'standard'
      doc: 'Standard'
    0x31:
      id: 'digital'
      doc: 'Digital'
    0x32:
      id: 'knock_out'
      doc: 'Knock Out'
  etn_early_redemption_possibility:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'
  early_redemption_criteria_code:
    0x31:
      id: 'single_criterion_more_than_base_index_1'
      doc: 'Single Criterion More Than Base Index 1'
    0x32:
      id: 'single_criterion_less_than_base_index_1'
      doc: 'Single Criterion Less Than Base Index 1'
    0x33:
      id: 'multiple_criteria_less_than_base_index_1_more_than_base_index_2'
      doc: 'Multiple Criteria Less Than Base Index 1 More Than Base Index 2'
    0x34:
      id: 'multiple_criteria_more_than_base_index_1_less_than_base_index_2'
      doc: 'Multiple Criteria More Than Base Index 1 Less Than Base Index 2'
  ampm_type_code:
    0x41:
      id: 'am'
      doc: 'Am'
    0x50:
      id: 'pm'
      doc: 'Pm'
  ask_bid_type_code:
    0x31:
      id: 'ask'
      doc: 'Ask'
    0x32:
      id: 'bid'
      doc: 'Bid'
    0x33:
      id: 'bid_and_ask'
      doc: 'BID + ASK'
    0x30:
      id: 'not_applicable'
      doc: 'N/A'
  bond_listing_type_code:
    0x44:
      id: 'delisted'
      doc: 'Delisted'
    0x45:
      id: 'others'
      doc: 'Others'
    0x49:
      id: 'pre_issue'
      doc: 'Pre Issue'
    0x4e:
      id: 'not_listed'
      doc: 'Not Listed'
    0x59:
      id: 'listed'
      doc: 'Listed'
  bond_guaranteed_type_code:
    0x31:
      id: 'guaranteed'
      doc: 'Guaranteed'
    0x32:
      id: 'partial_guaranteed'
      doc: 'Partial Guaranteed'
    0x33:
      id: 'collateral_backed'
      doc: 'Collateral Backed'
    0x34:
      id: 'non_guaranteed'
      doc: 'Non Guaranteed'
    0x35:
      id: 'government_guaranteed'
      doc: 'Government Guaranteed'
    0x36:
      id: 'covered_bond'
      doc: 'Covered Bond'
  coupon_payment_timing_code:
    0x31:
      id: 'paid_in_advance'
      doc: 'Paid in advance'
    0x32:
      id: 'paid_afterwards'
      doc: 'Paid afterwards'
  interest_payment:
    0x31:
      id: 'issuing_date'
      doc: 'Issuing Date'
    0x32:
      id: 'redemption_date'
      doc: 'Redemption Date'
  coupon_payment_date_type_code:
    0x31:
      id: 'based_on_the_date'
      doc: 'Based On The Date'
    0x32:
      id: 'based_on_the_last_date'
      doc: 'Based On The Last Date'
  decimal_point_of_coupon_type_code:
    0x30:
      id: 'no_rounding'
      doc: 'No'
    0x31:
      id: 'floor'
      doc: 'Floor'
    0x32:
      id: 'ceiling'
      doc: 'Ceiling'
    0x33:
      id: 'rounding_up'
      doc: 'Rounding Up'
  pre_issue_sale_coupon_payment_type_code:
    0x31:
      id: 'at_sales'
      doc: 'At Sales'
    0x32:
      id: 'at_1_st_coupon_payment'
      doc: 'At 1 St Coupon Payment'
    0x33:
      id: 'at_maturity'
      doc: 'At Maturity'
    0x34:
      id: 'at_sales_ktb_types'
      doc: 'At Sales Ktb Types'
  amortization_type_code:
    0x31:
      id: 'level_payment_of_principal'
      doc: 'Level Payment Of Principal'
    0x32:
      id: 'level_payment_of_principal_and_interest'
      doc: 'Level Payment Of Principal And Interest'
    0x33:
      id: 'un_level_payment'
      doc: 'Un Level Payment'
  perpetual_bond_maturity_structure_status:
    0x59:
      id: 'applicable'
      doc: 'Applicable'
    0x4e:
      id: 'not_applicable'
      doc: 'Not Applicable'
  strip_bond_type_code:
    0x31:
      id: 'general_bond'
      doc: 'General Bond'
    0x32:
      id: 'separation_of_principal'
      doc: 'Separation Of Principal'
    0x33:
      id: 'separation_of_interest'
      doc: 'Separation Of Interest'
  investment_caution_bond_type_code:
    0x30:
      id: 'not_applicable'
      doc: 'N/A'
    0x31:
      id: 'designation_alert'
      doc: 'Designation Alert'
    0x32:
      id: 'designation'
      doc: 'Designation'
  record_date_of_dividend_payout:
    0x31:
      id: 'exercise_day'
      doc: 'Exercise Day'
    0x32:
      id: 'last_day_of_previous_year'
      doc: 'Last Day Of Previous Year'
    0x33:
      id: 'last_day_of_current_year'
      doc: 'Last Day Of Current Year'
  retail_bond_generated_quotes:
    0x59:
      id: 'yes_field'
      doc: 'Yes'
    0x4e:
      id: 'no_field'
      doc: 'No'

