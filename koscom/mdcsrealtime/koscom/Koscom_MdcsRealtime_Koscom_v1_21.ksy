# ---------------------------------------------------------------------
# Kaitai struct definition for: Koscom MdcsRealtime Koscom Exture v1.21
#
# Protocol:
#   Organization: Koscom Co., Ltd.
#   Protocol: MDCS Realtime Koscom
#   Encoding: Exture
#   Version: 1.21
#   Date: 9/14/2026
#   Specification: 8. (Revised) KOSCOM DATA SPEC-UDP Realtime_v1.21.xlsm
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
  id: koscom_mdcsrealtime_koscom_exture_v1_21
  title: Koscom MdcsRealtime Koscom Exture v1.21
  license: MIT-0
  endian: be

doc: 'Koscom Co., Ltd. MDCS Realtime Market Data MDCS Realtime Koscom Exture v1.21'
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
            '"A6013"': k_otc_issue_closing_message
            '"A7013"': k_otc_market_operation_message
            '"G5013"': k_otc_market_action_message
            '"A2013"': k_otc_quote_message
            '"A3013"': k_otc_order_filled_message
            '"A0013"': k_otc_issue_batch_message
            '"E9013"': k_otc_public_disclosure_batch_message
            '"F0013"': k_otc_public_disclosure_message
            '"J6077"': otc_bond_traded_info_message
            '"J7077"': otc_bond_trades_per_institution_message
            '"C1077"': otc_bond_types_per_investor_message
            '"L9077"': k_bond_message
            '"J5077"': otc_bond_final_quotes_yield_message
            '"E2000"': mkf_index_message
            '"O9000"': mkf_index_jpy_message
            '"P3000"': wisefn_index_message
            '"BP000"': kis_index_message
            '"K0000"': mkf_bond_index_message
            '"L6000"': kis_bond_index_message
            '"K6000"': kebi_bond_index_message
            '"Q6000"': kabi_bond_index_message
            '"CE000"': nicepni_bond_index_message
            '"BV03S"': domestic_etf_inav_message
            '"BW03S"': domestic_etf_estimated_inav_message
            '"L503S"': global_etf_inav_message
            '"P603S"': etf_tracking_error_message
            '"P703S"': global_etf_tracking_error_message
            '"F803S"': etp_pdf_message
            '"M803S"': etp_operator_information_message
            '"M805S"': etp_operator_information_message
            '"M801Q"': etp_operator_information_message
            '"N803S"': etp_transfer_agent_batch_message
            '"N805S"': etp_transfer_agent_batch_message
            '"N801Q"': etp_transfer_agent_batch_message
            '"Q403S"': etf_risk_appraisement_message
            '"Q503S"': synthetic_etf_constituents_message
            '"C702S"': elw_investment_indicator_sensitivity_message
            '"N302S"': elw_lp_quotes_implied_volatility_message
            '"S304S"': etn_iiv_message
            '"X404S"': etn_disparate_ratio_message
            '"S104S"': etn_transfer_agent_batch_message
            '"S204S"': etn_index_constituents_message
            '"CC000"': loan_transaction_available_quantity_message
            '"F101S"': foreigner_investment_information_message
            '"F101Q"': foreigner_investment_information_message
            '"F101X"': foreigner_investment_information_message
            '"F1013"': foreigner_investment_information_message
            '"F100B"': foreigner_investment_information_message
            '"F201S"': foreigner_available_quantity_message
            '"F201Q"': foreigner_available_quantity_message
            '"F201X"': foreigner_available_quantity_message
            '"F2013"': foreigner_available_quantity_message
            '"F200B"': foreigner_available_quantity_message
            '"F301S"': foreigner_preliminary_order_message
            '"F301Q"': foreigner_preliminary_order_message
            '"F301X"': foreigner_preliminary_order_message
            '"F3013"': foreigner_preliminary_order_message
            '"F300B"': foreigner_preliminary_order_message
            '"F401S"': foreigner_confirmed_data_retransmission_message
            '"F401Q"': foreigner_confirmed_data_retransmission_message
            '"F401X"': foreigner_confirmed_data_retransmission_message
            '"F4013"': foreigner_confirmed_data_retransmission_message
            '"F400B"': foreigner_confirmed_data_retransmission_message
            '"F501S"': foreigner_limit_reduction_message
            '"F501Q"': foreigner_limit_reduction_message
            '"F501X"': foreigner_limit_reduction_message
            '"F5013"': foreigner_limit_reduction_message
            '"F500B"': foreigner_limit_reduction_message
            '"F601S"': foreigner_trading_settlement_message
            '"F601Q"': foreigner_trading_settlement_message
            '"F601X"': foreigner_trading_settlement_message
            '"J8077"': bond_idb_message
            '"H8000"': lean_hog_message
            '"H906F"': commodity_spot_market_message
            '"I006F"': commodity_spot_batch_message
            '"I106F"': commodity_spot_real_time_message
            '"I2000"': polling_data_message
  k_otc_issue_closing_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: data_seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 To check number of orders'
      - id: closing_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Closing Price'
      - id: quotation_category
        type: u1
        enum: quotation_category
        doc: '0:Weighted Avg Price,1:Quotation,2:No Trade'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  k_otc_market_operation_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: data_seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 To check number of orders'
      - id: type_field
        type: u1
        enum: type_field
        doc: '1:trading halt 2: lift after trading halt'
      - id: reason
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Reason'
      - id: filler_1
        size: 1
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  k_otc_market_action_message:
    seq:
      - id: isin_nullable
        type: str_12_x30_nullable
        doc: 'Standard Code(ISIN) ISIN ← Issue code (in case that data type is not 01, then "0"). Nullable, No Value = 0'
      - id: data_type
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '01: change of basis price and upper/lower limit price 02: temporary halt, 03: resumption after temporary halt'
      - id: change_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD(in case that data type is not 01, then "0"). Nullable, No Value = 0'
      - id: change_time
        type: hhmmsscc_ascii_time
        doc: 'HHMMSSMM(in case that data type is not 01, then "0"). Nullable, No Value = 0'
      - id: basis_price_before_action
        type: str_9_x30_nullable
        doc: 'Unit: KRW (in case that data type is not 01, then "0"). Nullable, No Value = 0'
      - id: upper_limit_price_before_action
        type: str_9_x30_nullable
        doc: 'Unit: KRW (in case that data type is not 01, then "0"). Nullable, No Value = 0'
      - id: lower_limit_price_before_action
        type: str_9_x30_nullable
        doc: 'Unit: KRW (in case that data type is not 01, then "0"). Nullable, No Value = 0'
      - id: basis_price_after_action
        type: str_9_x30_nullable
        doc: 'Unit: KRW (in case that data type is not 01, then "0"). Nullable, No Value = 0'
      - id: upper_limit_price_after_action
        type: str_9_x30_nullable
        doc: 'Unit: KRW (in case that data type is not 01, then "0"). Nullable, No Value = 0'
      - id: lower_limit_price_after_action
        type: str_9_x30_nullable
        doc: 'Unit: KRW (in case that data type is not 01, then "0"). Nullable, No Value = 0'
      - id: filler_10
        size: 10
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  k_otc_quote_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: data_seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 To check number of orders'
      - id: process_type
        type: u1
        enum: process_type
        doc: '1: normal 2: correction 3: cancellation'
      - id: quote_number
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Quote number in case of normal process'
      - id: original_quote_number
        type: str_6_x30_nullable
        doc: 'Normal: 0, in case of correction/cancellation, relevant original quote is number. Nullable, No Value = 0'
      - id: original_quote_price
        type: str_9_x30_nullable
        doc: 'Normal: 0, in case of correction/cancellation, original price. Nullable, No Value = 0'
      - id: bidask_type
        type: u1
        enum: bidask_type
        doc: '1: ask, 2:bid'
      - id: price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Normal: order price Correction: correction price'
      - id: quantity
        type: str
        size: 10
        encoding: ASCII
        doc: 'Normal: order quantity Correction/cancellation: actual correction/cancellation quantity'
      - id: subscription_time
        type: hhmmss_ascii_time
        doc: 'Subscription time'
      - id: total_remaining_quantity_of_ask
        type: str
        size: 10
        encoding: ASCII
        doc: 'Total remaining quantity of ask'
      - id: total_remaining_quantity_of_bid
        type: str
        size: 10
        encoding: ASCII
        doc: 'Total remaining quantity of bid'
      - id: ask_best_order
        type: str
        size: 9
        encoding: ASCII
        doc: 'Ask best order'
      - id: remaining_quantity_of_ask_best_order
        type: str
        size: 10
        encoding: ASCII
        doc: 'Remaining quantity of ask best order'
      - id: bid_best_order
        type: str
        size: 9
        encoding: ASCII
        doc: 'Bid best order'
      - id: remaining_quantity_of_bid_best_order
        type: str
        size: 10
        encoding: ASCII
        doc: 'Remaining quantity of bid best order'
      - id: price_compare_remaining_quantity_of_order
        type: str
        size: 10
        encoding: ASCII
        doc: 'Normal: remaining quantity of order Correction: remaining quantity of correction'
      - id: original_price_compare_remaining_quantity_of_order
        type: str_10_nullable
        doc: 'Normal: 0, in case of correction/cancellation, original remaining quantity. Nullable, No Value = 0'
      - id: securities_company_number
        type: str
        size: 3
        encoding: ASCII
        doc: 'Refer to trading original type code'
      - id: branch_name
        type: str_12_first_x20_nullable
        doc: 'SPACE'
      - id: filler_33
        size: 33
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  k_otc_order_filled_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: data_seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 To check number of orders'
      - id: trading_number
        type: str
        size: 6
        encoding: ASCII
        doc: 'Trading number for each issue'
      - id: trading_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Trading price'
      - id: trading_volume_short
        type: str
        size: 10
        encoding: ASCII
        doc: 'Trading volume for each issue'
      - id: trading_time
        type: hhmmss_ascii_time
        doc: 'Trading time'
      - id: ask_quote_number
        type: str
        size: 6
        encoding: ASCII
        doc: 'quote number for each issue'
      - id: bid_quote_number
        type: str
        size: 6
        encoding: ASCII
        doc: 'quote number for each issue'
      - id: high_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'High price'
      - id: low_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Low price'
      - id: weighted_average_stock_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Weighted average stock price'
      - id: total_trading_accumulated_volume
        type: str
        size: 12
        encoding: ASCII
        doc: 'Total trading accumulated Volume'
      - id: total_trading_accumulated_value
        type: str
        size: 14
        encoding: ASCII
        doc: 'Total trading accumulated value'
      - id: total_remaining_quantity_of_ask
        type: str
        size: 10
        encoding: ASCII
        doc: 'Total remaining quantity of ask'
      - id: total_remaining_quantity_of_bid
        type: str
        size: 10
        encoding: ASCII
        doc: 'Total remaining quantity of bid'
      - id: best_ask_order
        type: str
        size: 9
        encoding: ASCII
        doc: 'Best ask order'
      - id: remaining_quantity_of_best_ask_order
        type: str
        size: 10
        encoding: ASCII
        doc: 'Remaining quantity of best ask order'
      - id: best_bid_order
        type: str
        size: 9
        encoding: ASCII
        doc: 'Best bid order'
      - id: remaining_quantity_of_best_bid_order
        type: str
        size: 10
        encoding: ASCII
        doc: 'Remaining quantity of Best bid order'
      - id: compared_to_previous_day_type
        type: u1
        enum: compared_to_previous_day_type
        doc: '+: up -: down space: steadiness'
      - id: compared_to_previous_day
        type: str
        size: 9
        encoding: ASCII
        pad-right: 0x20
        doc: 'Compared to previous day'
      - id: trading_price_compare_remaining_quantity_of_ask
        type: str
        size: 10
        encoding: ASCII
        doc: 'Trading price compare remaining quantity of ask'
      - id: trading_price_compare_remaining_quantity_of_bid
        type: str
        size: 10
        encoding: ASCII
        doc: 'Trading price compare remaining quantity of bid'
      - id: filler_40
        size: 40
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  k_otc_issue_batch_message:
    seq:
      - id: issue_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Standard code'
      - id: seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 for check'
      - id: shorten_code
        type: str
        size: 9
        encoding: ASCII
        pad-right: 0x20
        doc: 'Left justified (ex) stock 6->7, the rest of them are SPACE'
      - id: process_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: korean_issue_name
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Korean Issue name'
      - id: shorten_english_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Shorten English name'
      - id: english_issuename
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'English Issuename'
      - id: issue_nameshorten_korean_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Issue name(shorten Korean name)'
      - id: issue_seq_number
        type: str
        size: 5
        encoding: ASCII
        doc: 'Issue seq. number'
      - id: issue_type
        type: u1
        enum: issue_type
        doc: '0: normal 1: new 2: addition'
      - id: small_or_medium_middle_standing_enterprise_category_article_94_of_the_income_tax_act
        type: u1
        enum: small_or_medium_middle_standing_enterprise_category_article_94_of_the_income_tax_act
        doc: '4: small or medium sized enterprise; 5: middle-standing enterprise; 6: else; 7. not determined'
      - id: standard_industry_business_code
        type: str
        size: 7
        encoding: ASCII
        pad-right: 0x20
        doc: 'Standard industry business code'
      - id: trading_basis_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Weighted average stock, in case of occurring "off", trading basis price set.; in case of quotation, quotation price set'
      - id: previous_closing_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Unit: KRW'
      - id: previous_weighted_average_stockprice
        type: str
        size: 9
        encoding: ASCII
        doc: 'Unit: KRW'
      - id: issued_securities_number
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit: share'
      - id: par_value
        type: str
        size: 9
        encoding: ASCII
        doc: 'Unit: KRW'
      - id: accounting_closing_month
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'MM'
      - id: accounting_closing_type
        type: u1
        enum: accounting_closing_type
        doc: '0: common stock consolidation(1~4); 5: 1 preferred stock consolidation; 6: 2 preferred stock consolidation'
      - id: per
        type: str
        size: 6
        encoding: ASCII
        doc: '9999V99. Implied decimal with scale 1e-2'
      - id: eps
        type: str
        size: 9
        encoding: ASCII
        doc: 'Unit: KRW'
      - id: trading_halt_yn
        type: u1
        enum: trading_halt_yn
        doc: '0: normal 1: halt'
      - id: trading_halt_reason
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Refer to Code Table'
      - id: off_type
        type: u1
        enum: off_type
        doc: '0: normal 1: ex-rights 2: stock split; 3: par value consolidation 4 capital reduction; 5: consolidation 6: ex-dividends'
      - id: registered_applicant
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Item name changed(ASIS Authorized applicant)'
      - id: trading_start_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: lift_category
        type: u1
        enum: lift_category
        doc: 'Item name changed(ASIS Cancellation type); 0:Normal; 1:Lift Due to Consolidation of New and Old Stock; 2:Designation/Registration Lift'
      - id: mid_year_highest_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Mid-year highest price'
      - id: mid_year_lowest_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Mid-year lowest price'
      - id: mid_year_highest_date
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'MMDD'
      - id: mid_year_lowest_date
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'MMDD'
      - id: year_accumulation_trading_quantity
        type: str
        size: 17
        encoding: ASCII
        doc: 'Year accumulation trading quantity'
      - id: year_accumulation_trading_amount
        type: str
        size: 18
        encoding: ASCII
        doc: 'Unit: KRW'
      - id: public_offering_type
        type: u1
        enum: public_offering_type
        doc: '0: non-public offering,; 1: public offering'
      - id: public_offering_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Unit: KRW'
      - id: section_type
        type: u1
        enum: section_type
        doc: '4: Registered Division,; 5: Designated Division,; 6: Delisting Division; (0: normal, 1: venture, 2:techno park-normal, 3:techno-park-venture)'
      - id: exchange_delisting_history
        type: u1
        enum: exchange_delisting_history
        doc: '0: normal; 1: KRX exchange delisting(KOSDAQ),; 2: KRX exchange delisting(KOSPI),; 3: KRX exchange delisting(KONEX)'
      - id: previous_trading_amount
        type: str
        size: 14
        encoding: ASCII
        doc: 'Previous trading amount'
      - id: upper_limit_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Upper limit price'
      - id: lower_limit_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Lower limit price'
      - id: unfaithful_disclosure
        type: u1
        enum: unfaithful_disclosure
        doc: '0: normal; 1~5: unfaithful disclosure 1~5times'
      - id: unfaithful_disclosure_designated_date_1
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: unfaithful_disclosure_expiry_date_1
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: unfaithful_disclosure_designated_date_2
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: unfaithful_disclosure_expiry_date_2
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: unfaithful_disclosure_designated_date_3
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: unfaithful_disclosure_expiry_date_3
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: unfaithful_disclosure_designated_date_4
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: unfaithful_disclosure_expiry_date_4
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: unfaithful_disclosure_designated_date_5
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: unfaithful_disclosure_expiry_date_5
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_yn
        type: u1
        enum: investment_warning_yn
        doc: '0: normal, 1:investment warning'
      - id: investment_warning_reason_code_1
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '04:Downturn in trading (4months); 12:Unfaithful disclosure(4 or more times); 13:Failure in timely submission of annual disclosure documents for the last fiscal year; 14:Failure in timely submission of semiannual disclosure documents within the last 4 business years (1 or more times); 21:Disclaimer of Opinion,22:Adverse Opinion; 23:Limited audit opinion,31:Capital impairment; 32:Failure in sales achievement,33:Failure to deliver shares of minority shareholders; 34:Filing for Corporate rehabilitation; 35:Deregistration (scheduled at the end of 2016)'
      - id: investment_warning_designation_date_1
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_2
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_2
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_3
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_3
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_4
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_4
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_5
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_5
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_6
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_6
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_7
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_7
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_8
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_8
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_9
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_9
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_10
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_10
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_11
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_11
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_12
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_12
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_13
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_13
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_14
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_14
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: investment_warning_reason_code_15
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'See Investment warning reason code1'
      - id: investment_warning_designation_date_15
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: filler_1
        size: 1
        doc: 'Reserved filler. ASCII spaces'
      - id: market_capitalization_scale
        type: str_1_nullable
        doc: 'SPACE set until Index is provided'
      - id: index_business_large
        type: str_2_nullable
        doc: 'SPACE set until Index is provided'
      - id: index_business_medium
        type: str_2_nullable
        doc: 'SPACE set until Index is provided'
      - id: index_business_small
        type: str_3_nullable
        doc: 'SPACE set until Index is provided'
      - id: venture_category
        type: u1
        enum: venture_category
        doc: '0:Normal Company, 1:Venture Company'
      - id: quotation_category
        type: u1
        enum: quotation_category
        doc: '0:Weighted Avg Price,1:Quotation,2:No Trade'
      - id: clear_off_allowance
        type: u1
        enum: clear_off_allowance
        doc: '0:Normal,1:Clear off'
      - id: market_alert_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '00: N/A (None of items chosen for those may notified market warning); 01: Investment Warning; 02: Investment Alert; 03: Investment Danger'
      - id: filler_130
        size: 130
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  k_otc_public_disclosure_batch_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: public_information_isin
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Yearly ※ SPEC Guide Reference 2'
      - id: public_information_total_page_seq_index
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Public Information Total Page seq. Index'
      - id: public_information_per_page_isin
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Public Information per Page ISIN'
      - id: public_information_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: transmission_date
        type: yyyymmdd_ascii_date
        doc: 'Transmission Date'
      - id: announcement_market_category
        type: u1
        enum: announcement_market_category
        doc: 'K: K-OTC'
      - id: type_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Type Name'
      - id: process
        type: u1
        enum: process
        doc: '1: Normal 2:Revision 3:Deleted'
      - id: disclosure_reason
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: '※ Refer to ''K-OTC Public Disclosure reason code"'
      - id: korean_english_category
        type: u1
        enum: korean_english_category
        doc: '1:Korean'
      - id: announcement_title
        type: str
        size: 264
        encoding: ASCII
        pad-right: 0x20
        doc: 'TEXT Format'
      - id: announcement_detail
        type: str
        size: 1000
        encoding: ASCII
        pad-right: 0x20
        doc: 'HTML Format'
      - id: listing_status
        type: u1
        enum: listing_status
        doc: 'N:unused'
      - id: announcement_contents_listed_status
        type: u1
        enum: announcement_contents_listed_status
        doc: 'N:unused'
      - id: security_code_number
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '"00":unused'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  k_otc_public_disclosure_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: public_information_isin
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Yearly ※ SPEC Guide Reference 2'
      - id: public_information_total_page_seq_index
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Public Information Total Page seq. Index'
      - id: public_information_per_page_isin
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: 'Public Information per Page ISIN'
      - id: public_information_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: transmission_date
        type: yyyymmdd_ascii_date
        doc: 'Transmission Date'
      - id: announcement_market_category
        type: u1
        enum: announcement_market_category
        doc: 'K: K-OTC'
      - id: type_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Type Name'
      - id: process
        type: u1
        enum: process
        doc: '1: Normal 2:Revision 3:Deleted'
      - id: disclosure_reason
        type: str
        size: 5
        encoding: ASCII
        pad-right: 0x20
        doc: '※ Refer to ''K-OTC Public Disclosure reason code"'
      - id: korean_english_category
        type: u1
        enum: korean_english_category
        doc: '1:Korean'
      - id: announcement_title
        type: str
        size: 264
        encoding: ASCII
        pad-right: 0x20
        doc: 'TEXT Format'
      - id: announcement_detail
        type: str
        size: 1000
        encoding: ASCII
        pad-right: 0x20
        doc: 'HTML Format'
      - id: listing_status
        type: u1
        enum: listing_status
        doc: 'N:unused'
      - id: announcement_contents_listed_status
        type: u1
        enum: announcement_contents_listed_status
        doc: 'N:unused'
      - id: security_code_number
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '"00":unused'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  otc_bond_traded_info_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: subcategory
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '51:Today''s Trading History in OTC 52:Previous Day''s Trading History in OTC 53:Omitted Info. in past OTC Trading History 54:Changed/Canceled Info. in past OTC Trading History'
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: registered_time
        type: hhmmss_ascii_time
        doc: 'HHMMSS'
      - id: process_category
        type: u1
        enum: process_category
        doc: '1:Normal 2:Amended 3:Cancel'
      - id: registered_number
        type: str
        size: 8
        encoding: ASCII
        doc: 'Registered Number'
      - id: originally_registered_number
        type: str_8_nullable
        doc: '0:Normal Originally Registered Number:Change/Cancel. Nullable, No Value = 0'
      - id: trading_type_category
        type: u1
        enum: trading_type_category
        doc: '1:Self-dealings 2:Cross Trading 3:Brokerage 9:Other'
      - id: volume
        type: str
        size: 16
        encoding: ASCII
        doc: 'Unit: 1 KRW, 1 USD, 1 YEN, 1 EURO, 1 CNY, 1 GBP, 1 HKD, 1 AUD, 1 SGD, miscellaneous'
      - id: pretax_unit_price
        type: str
        size: 8
        encoding: ASCII
        doc: '999999V99(Unit:1 KRW, 1 USD, 1YEN, 1 EURO, 1CNY, 1GBP, 1HKD, 1AUD, 1SGD, miscellaneous). Implied decimal with scale 1e-2'
      - id: pretax_yield
        type: str
        size: 8
        encoding: ASCII
        doc: '999V99999. Implied decimal with scale 1e-5'
      - id: settlement_date_otc
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: market_base_rate
        type: str
        size: 8
        encoding: ASCII
        doc: '999V99999, FRN. Implied decimal with scale 1e-5'
      - id: fx_category
        type: u1
        enum: fx_category
        doc: '1:KRW 2:USD 3:YEN 4:EURO 5:CNY 6:GBP 7:HKD 8:AUD 9:SGD 0:miscellaneous'
      - id: based_fx
        type: str
        size: 8
        encoding: ASCII
        doc: '9999V9999(KRW/USD, KRW/YEN, KRW/EURO, KRW/CNY, KRW/GBP, KRW/HKD, KRW/AUD, KRW/SGD, KRW/miscellaneous). Implied decimal with scale 1e-4'
      - id: trading_category
        type: u1
        enum: trading_category
        doc: '2:Brokerage 4:Direct Participant'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  otc_bond_trades_per_institution_message:
    seq:
      - id: data_process_category
        type: u1
        enum: data_process_category
        doc: 'I:Normal D:Delete E:End'
      - id: date
        type: yyyymmdd_ascii_date
        doc: 'YYYMMDD:Last business day'
      - id: institution_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Refer to Code Table'
      - id: bond_type_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: '1:KTB 2:MB 3:Special Bond 4:MSB 5:Financial Bond 6:Corporate Bond'
      - id: ask_yield_institution
        type: str
        size: 8
        encoding: ASCII
        doc: '9999V9999. Implied decimal with scale 1e-4'
      - id: ask_trading_volume_institution
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit:Thousand KRW'
      - id: ask_trading_value_institution
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit:Thousand KRW'
      - id: bid_yield_institution
        type: str
        size: 8
        encoding: ASCII
        doc: '9999V9999. Implied decimal with scale 1e-4'
      - id: bid_trading_volume_institution
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit:Thousand KRW'
      - id: bid_trading_value_institution
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit:Thousand KRW'
      - id: filler_11
        size: 11
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  otc_bond_types_per_investor_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: sequence_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 Records Checking Purpose'
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: investor_category
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Refer to Code Table'
      - id: ask_yield_investor
        type: str
        size: 10
        encoding: ASCII
        doc: '99999V99999. Implied decimal with scale 1e-5'
      - id: bid_yield_investor
        type: str
        size: 10
        encoding: ASCII
        doc: '99999V99999. Implied decimal with scale 1e-5'
      - id: ask_trading_volume_investor
        type: str
        size: 20
        encoding: ASCII
        doc: 'Ask Trading Volume'
      - id: bid_trading_volume_investor
        type: str
        size: 20
        encoding: ASCII
        doc: 'Bid Trading Volume'
      - id: ask_trading_value_investor
        type: str
        size: 20
        encoding: ASCII
        doc: 'Ask Trading Value'
      - id: bid_trading_value_investor
        type: str
        size: 20
        encoding: ASCII
        doc: 'Bid Trading Value'
      - id: filler_2
        size: 2
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  k_bond_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: data_small_category
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'H1:Quotes /Trading H2:Quotes /Trading Change Detail'
      - id: data_source_type
        type: str_1_nullable
        doc: 'SPACE set to FILLER'
      - id: sequence_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 Records Checking Purpose'
      - id: original_sequence_number
        type: str_8_nullable
        doc: 'In case of H1 data : 00000000 Original Sequence Number ← Previous ISIN. Nullable, No Value = 0'
      - id: replacement_type
        type: u1
        enum: replacement_type
        doc: '0:ordinary order, 1:replacement order'
      - id: previous_isin_of_replacement
        type: str_8_nullable
        doc: 'Except for the second price of replacement order : 00000000. Nullable, No Value = 0'
      - id: input_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: quotes_offer_time
        type: hhmmss_ascii_time
        doc: 'Quotes generated time(HHMMSS)'
      - id: bond_type_name
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Traded Bond Type Name'
      - id: change_category
        type: u1
        enum: change_category
        doc: '1:Newly added, 2:Update a current announcemet, 3:Deleted'
      - id: market_data_type
        type: u1
        enum: market_data_type
        doc: '1:Profit rate, 2:Price'
      - id: profit_rate_quotes_trading
        type: str
        size: 8
        encoding: ASCII
        doc: '999V99999. Implied decimal with scale 1e-5'
      - id: price_quotes_trading
        type: str
        size: 8
        encoding: ASCII
        doc: '99999V999 Unit: KRW. Implied decimal with scale 1e-3'
      - id: contract_category
        type: u1
        enum: contract_category
        doc: '1:Bid 2:Ask 3: Trading'
      - id: quotes_amount
        type: str
        size: 16
        encoding: ASCII
        pad-right: 0x20
        doc: 'KRW(Data transmitted only for Bid(1)/Ask(2) on ''Contract category'' field)'
      - id: contract_date
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '1:Outstanding Negotiation, 2:T+0, 3:T+1, 4:T+2, ~ 32:T+30'
      - id: settlement_date_k_bond
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '2:T+0(On one day), 3:T+1(Next day), 4:T+2, ~ 32:T+30'
      - id: filler_11
        size: 11
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  otc_bond_final_quotes_yield_message:
    seq:
      - id: filler_12
        size: 12
        doc: 'Reserved filler. ASCII spaces'
      - id: subcategory
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '51:Today''s Trading History in OTC 52:Previous Day''s Trading History in OTC 53:Omitted Info. in past OTC Trading History 54:Changed/Canceled Info. in past OTC Trading History'
      - id: disclosure_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: disclosed_time
        type: hhmmss_ascii_time
        doc: 'Disclosed Time, HHMMSS (the workbook prints HHMMDD)'
      - id: process_category
        type: u1
        enum: process_category
        doc: '1:Normal 2:Amended 3:Cancel'
      - id: entry_number
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: '1130:AM, 1530:PM'
      - id: disclosure_type_category
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '10:Final Quotes Yield; 11:CD_91st day Final Quotes Yield; 12:CP_91st day Final Quotes Yield'
      - id: disclosure_issue_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Refer to attached Code table'
      - id: yield_field
        type: str
        size: 9
        encoding: ASCII
        doc: '999.99999'
      - id: filler_446
        size: 446
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  mkf_index_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'MKF Bond Index identifier. Refer to the Code Table sheet'
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: time
        type: hhmmss_ascii_time
        doc: 'Calculation time as HHMMSS, or a session code'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current MKF Index value (999999.99, the decimal point written)'
      - id: sign
        type: u1
        enum: sign
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' steadiness, ''-'' declined'
      - id: comparison
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day (999999.99, the decimal point written)'
      - id: trading_volume_long
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading volume (12 ASCII digits). Unit: 1,000 shares'
      - id: trading_value
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading value (12 ASCII digits). Unit: 1,000,000 KRW'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  mkf_index_jpy_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'MKF Bond Index identifier. Refer to the Code Table sheet'
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: time
        type: hhmmss_ascii_time
        doc: 'Calculation time as HHMMSS, or a session code'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current MKF Index value (999999.99, the decimal point written)'
      - id: sign
        type: u1
        enum: sign
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' steadiness, ''-'' declined'
      - id: comparison
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day (999999.99, the decimal point written)'
      - id: trading_volume_long
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading volume (12 ASCII digits). Unit: 1,000 shares'
      - id: trading_value
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading value (12 ASCII digits). Unit: 1,000,000 KRW'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  wisefn_index_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'MKF Bond Index identifier. Refer to the Code Table sheet'
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: time
        type: hhmmss_ascii_time
        doc: 'Calculation time as HHMMSS, or a session code'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current MKF Index value (999999.99, the decimal point written)'
      - id: sign
        type: u1
        enum: sign
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' steadiness, ''-'' declined'
      - id: comparison
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day (999999.99, the decimal point written)'
      - id: trading_volume_long
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading volume (12 ASCII digits). Unit: 1,000 shares'
      - id: trading_value
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading value (12 ASCII digits). Unit: 1,000,000 KRW'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  kis_index_message:
    seq:
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'MKF Bond Index identifier. Refer to the Code Table sheet'
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: time
        type: hhmmss_ascii_time
        doc: 'Calculation time as HHMMSS, or a session code'
      - id: index
        type: str
        size: 9
        encoding: ASCII
        doc: 'Current MKF Index value (999999.99, the decimal point written)'
      - id: sign
        type: u1
        enum: sign
        doc: 'Sign of the index change against the previous day. ''+'' ascended, '' '' steadiness, ''-'' declined'
      - id: comparison
        type: str
        size: 9
        encoding: ASCII
        doc: 'Magnitude of the index change against the previous day (999999.99, the decimal point written)'
      - id: trading_volume_long
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading volume (12 ASCII digits). Unit: 1,000 shares'
      - id: trading_value
        type: str
        size: 12
        encoding: ASCII
        doc: 'Accumulated trading value (12 ASCII digits). Unit: 1,000,000 KRW'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  mkf_bond_index_message:
    seq:
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'MKF Bond Index identifier. Refer to the Code Table sheet'
      - id: standard_date
        type: yyyymmdd_ascii_date
        doc: 'Standard date for the index calculation in YYYYMMDD format'
      - id: standard_time
        type: hhmmss_ascii_time
        doc: 'Standard time in HHMMSS. Range 09:00:00 to ~15:30. Cycle: 1 min'
      - id: total_profit_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Total profit index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: clean_price_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Clean price index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: market_price_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Market price index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: call_re_investment_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Call re-investment index (10 ASCII digits with 4 implied decimal places). Implied decimal with scale 1e-4'
      - id: zero_re_investment_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Zero re-investment index (10 ASCII digits with 4 implied decimal places). Implied decimal with scale 1e-4'
      - id: futures_basis_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Futures basis price (9 ASCII digits with 2 implied decimal places). Implied decimal with scale 1e-2'
      - id: average_duration_nullable
        type: str_6_x30_nullable
        doc: 'Average duration (6 ASCII digits with 3 implied decimal places). Not calculated for MKF; set to ''0''. Implied decimal with scale 1e-3. Nullable, No Value = 0'
      - id: average_convexity
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average convexity (6 ASCII digits with 3 implied decimal places). Implied decimal with scale 1e-3'
      - id: average_ytm
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average yield to maturity (6 ASCII digits with 3 implied decimal places). Unit: percent. Implied decimal with scale 1e-3'
      - id: average_forward_ytm
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average forward yield to maturity (6 ASCII digits with 3 implied decimal places). Unit: percent. Implied decimal with scale 1e-3'
      - id: filler_1
        size: 1
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  kis_bond_index_message:
    seq:
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'MKF Bond Index identifier. Refer to the Code Table sheet'
      - id: standard_date
        type: yyyymmdd_ascii_date
        doc: 'Standard date for the index calculation in YYYYMMDD format'
      - id: standard_time
        type: hhmmss_ascii_time
        doc: 'Standard time in HHMMSS. Range 09:00:00 to ~15:30. Cycle: 1 min'
      - id: total_profit_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Total profit index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: clean_price_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Clean price index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: market_price_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Market price index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: call_re_investment_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Call re-investment index (10 ASCII digits with 4 implied decimal places). Implied decimal with scale 1e-4'
      - id: zero_re_investment_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Zero re-investment index (10 ASCII digits with 4 implied decimal places). Implied decimal with scale 1e-4'
      - id: futures_basis_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Futures basis price (9 ASCII digits with 2 implied decimal places). Implied decimal with scale 1e-2'
      - id: average_duration
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average duration. Implied decimal with scale 1e-3'
      - id: average_convexity
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average convexity (6 ASCII digits with 3 implied decimal places). Implied decimal with scale 1e-3'
      - id: average_ytm
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average yield to maturity (6 ASCII digits with 3 implied decimal places). Unit: percent. Implied decimal with scale 1e-3'
      - id: average_forward_ytm
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average forward yield to maturity (6 ASCII digits with 3 implied decimal places). Unit: percent. Implied decimal with scale 1e-3'
      - id: filler_1
        size: 1
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  kebi_bond_index_message:
    seq:
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'MKF Bond Index identifier. Refer to the Code Table sheet'
      - id: standard_date
        type: yyyymmdd_ascii_date
        doc: 'Standard date for the index calculation in YYYYMMDD format'
      - id: standard_time
        type: hhmmss_ascii_time
        doc: 'Standard time in HHMMSS. Range 09:00:00 to ~15:30. Cycle: 1 min'
      - id: total_profit_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Total profit index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: clean_price_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Clean price index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: market_price_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Market price index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: call_re_investment_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Call re-investment index (10 ASCII digits with 4 implied decimal places). Implied decimal with scale 1e-4'
      - id: zero_re_investment_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Zero re-investment index (10 ASCII digits with 4 implied decimal places). Implied decimal with scale 1e-4'
      - id: futures_basis_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Futures basis price (9 ASCII digits with 2 implied decimal places). Implied decimal with scale 1e-2'
      - id: average_duration_nullable
        type: str_6_x30_nullable
        doc: 'Average duration (6 ASCII digits with 3 implied decimal places). Not calculated for MKF; set to ''0''. Implied decimal with scale 1e-3. Nullable, No Value = 0'
      - id: average_convexity
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average convexity (6 ASCII digits with 3 implied decimal places). Implied decimal with scale 1e-3'
      - id: average_ytm
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average yield to maturity (6 ASCII digits with 3 implied decimal places). Unit: percent. Implied decimal with scale 1e-3'
      - id: average_forward_ytm
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average forward yield to maturity (6 ASCII digits with 3 implied decimal places). Unit: percent. Implied decimal with scale 1e-3'
      - id: filler_1
        size: 1
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  kabi_bond_index_message:
    seq:
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'MKF Bond Index identifier. Refer to the Code Table sheet'
      - id: standard_date
        type: yyyymmdd_ascii_date
        doc: 'Standard date for the index calculation in YYYYMMDD format'
      - id: standard_time
        type: hhmmss_ascii_time
        doc: 'Standard time in HHMMSS. Range 09:00:00 to ~15:30. Cycle: 1 min'
      - id: total_profit_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Total profit index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: clean_price_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Clean price index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: market_price_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Market price index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: call_re_investment_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Call re-investment index (10 ASCII digits with 4 implied decimal places). Implied decimal with scale 1e-4'
      - id: zero_re_investment_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Zero re-investment index (10 ASCII digits with 4 implied decimal places). Implied decimal with scale 1e-4'
      - id: futures_basis_price_nullable
        type: str_9_x30_nullable
        doc: 'Futures basis price. Not calculated; set to ''0''. Implied decimal with scale 1e-2. Nullable, No Value = 0'
      - id: average_duration
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average duration. Implied decimal with scale 1e-3'
      - id: average_convexity
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average convexity (6 ASCII digits with 3 implied decimal places). Implied decimal with scale 1e-3'
      - id: average_ytm
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average yield to maturity (6 ASCII digits with 3 implied decimal places). Unit: percent. Implied decimal with scale 1e-3'
      - id: average_forward_ytm_nullable
        type: str_6_x30_nullable
        doc: 'Average forward YTM. Unit: percent. Not calculated; set to ''0''. Implied decimal with scale 1e-3. Nullable, No Value = 0'
      - id: filler_1
        size: 1
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  nicepni_bond_index_message:
    seq:
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: index_id
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'MKF Bond Index identifier. Refer to the Code Table sheet'
      - id: standard_date
        type: yyyymmdd_ascii_date
        doc: 'Standard date for the index calculation in YYYYMMDD format'
      - id: standard_time
        type: hhmmss_ascii_time
        doc: 'Standard time in HHMMSS. Range 09:00:00 to ~15:30. Cycle: 1 min'
      - id: total_profit_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Total profit index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: clean_price_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Clean price index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: market_price_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Market price index (10 ASCII digits with 4 implied decimal places). Standard 10,000. Implied decimal with scale 1e-4'
      - id: call_re_investment_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Call re-investment index (10 ASCII digits with 4 implied decimal places). Implied decimal with scale 1e-4'
      - id: zero_re_investment_index
        type: str
        size: 10
        encoding: ASCII
        doc: 'Zero re-investment index (10 ASCII digits with 4 implied decimal places). Implied decimal with scale 1e-4'
      - id: futures_basis_price
        type: str
        size: 9
        encoding: ASCII
        doc: 'Futures basis price (9 ASCII digits with 2 implied decimal places). Implied decimal with scale 1e-2'
      - id: average_duration_nullable
        type: str_6_x30_nullable
        doc: 'Average duration (6 ASCII digits with 3 implied decimal places). Not calculated for MKF; set to ''0''. Implied decimal with scale 1e-3. Nullable, No Value = 0'
      - id: average_convexity
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average convexity (6 ASCII digits with 3 implied decimal places). Implied decimal with scale 1e-3'
      - id: average_ytm
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average yield to maturity (6 ASCII digits with 3 implied decimal places). Unit: percent. Implied decimal with scale 1e-3'
      - id: average_forward_ytm
        type: str
        size: 6
        encoding: ASCII
        doc: 'Average forward yield to maturity (6 ASCII digits with 3 implied decimal places). Unit: percent. Implied decimal with scale 1e-3'
      - id: filler_1
        size: 1
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  domestic_etf_inav_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: time
        type: hhmmss_ascii_time
        doc: 'Calculation time as HHMMSS, or a session code'
      - id: previous_nav
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2) Information Category 03S: Fund unit, 05S: TU unit. Implied decimal with scale 1e-2'
      - id: during_marketfinal_nav
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2) Information Category 03S: Fund unit, 05S: TU unit. Implied decimal with scale 1e-2'
      - id: filler_28
        size: 28
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  domestic_etf_estimated_inav_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: time
        type: hhmmss_ascii_time
        doc: 'Calculation time as HHMMSS, or a session code'
      - id: previous_nav
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2) Information Category 03S: Fund unit, 05S: TU unit. Implied decimal with scale 1e-2'
      - id: during_marketfinal_market_nav
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2) Information Category 03S: Fund unit, 05S: TU unit. Implied decimal with scale 1e-2'
      - id: filler_8
        size: 8
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  global_etf_inav_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: time
        type: hhmmss_ascii_time
        doc: 'Calculation time as HHMMSS, or a session code'
      - id: previous_nav
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2) Information Category 03S: Fund unit, 05S: TU unit. Implied decimal with scale 1e-2'
      - id: during_marketfinal_nav
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2) Information Category 03S: Fund unit, 05S: TU unit. Implied decimal with scale 1e-2'
      - id: filler_28
        size: 28
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  etf_tracking_error_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 for check'
      - id: date
        type: yyyymmdd_ascii_date
        doc: 'YYYMMDD:Last business day'
      - id: tracking_error
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2), Unit:%. Implied decimal with scale 1e-2'
      - id: disparate_ratio_sign
        type: u1
        enum: disparate_ratio_sign
        doc: 'SPACE:0, ''+'':>0, ''-'':<0'
      - id: disparate_ratio
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2), Unit:%. Implied decimal with scale 1e-2'
      - id: filler_7
        size: 7
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  global_etf_tracking_error_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 for check'
      - id: date
        type: yyyymmdd_ascii_date
        doc: 'YYYMMDD:Last business day'
      - id: tracking_error
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2), Unit:%. Implied decimal with scale 1e-2'
      - id: disparate_ratio_sign
        type: u1
        enum: disparate_ratio_sign
        doc: 'SPACE:0, ''+'':>0, ''-'':<0'
      - id: disparate_ratio
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2), Unit:%. Implied decimal with scale 1e-2'
      - id: filler_7
        size: 7
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  etp_pdf_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: data_seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 To check number of orders'
      - id: date
        type: yyyymmdd_ascii_date
        doc: 'YYYMMDD:Last business day'
      - id: office_consignment_companys_registration_number
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: '''903'' : Korea Securities Depository, ''049'' : Korea Fund Partners,; ''905'' : Shinhan Fund Partners, ''907'' : Hana Fund Service'
      - id: composition_issue_number
        type: str
        size: 4
        encoding: ASCII
        doc: 'Unit: issue (including cash)'
      - id: composition_issue_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'KRD010010001:KRW CASH listed futures: isin code, in case of non-listed, separated definition: futures in case of non-listed, separate definition CP added : KRZ + 9 digits FXFWD0000USD : FX Forward(USD'
      - id: cu_unit_sharenumber_of_contractkrw_cashusd_cashconverted_amountkrw
        type: str
        size: 18
        encoding: ASCII
        doc: 'Value of the constituent in 1 CU, 99999999999999V9999, "-" as its first character when negative. Its unit follows the composition issue code: shares for a stock (negative for a short sale), KRW for KRW cash, swap and FX forward, contracts for futures, USD for USD cash, kg for warehouse warrants. Implied decimal with scale 1e-4'
      - id: composition_issue_market_type
        type: u1
        enum: composition_issue_market_type
        doc: '0: KOSPI(Including cash,KSP200T00001,FKSP200T0001) 1:KOSDAQ 2: Others 3:Bond 4: Futures 2010.04.09 5: spot'
      - id: composition_issue_name
        type: str_40_nullable
        doc: 'In case of foreign issue is issue name. For others, ''0'' or SPACE'
      - id: par_value_amount_cash_amount_converted_amount_krw
        type: str
        size: 18
        encoding: ASCII
        doc: 'Par value amount, cash amount or converted amount (KRW), as the composition issue code says; "-" as its first character for a futures bid position'
      - id: profit_distribution_basis_date
        type: yyyymmdd_ascii_date
        doc: 'only for bond etf. date when profit distribution occurs for the following etf. same value about the special date''s duplicate etf code default : space or "0", yyyymmdd. Nullable, No Value = 0'
      - id: appraised_value
        type: str
        size: 18
        encoding: ASCII
        doc: 'Appraised Value'
      - id: filler_4
        size: 4
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  etp_operator_information_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 for check'
      - id: office_consignment_companys_registration_number
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: '''903'' : Korea Securities Depository, ''049'' : Korea Fund Partners,; ''905'' : Shinhan Fund Partners, ''907'' : Hana Fund Service'
      - id: operator_code
        type: str
        size: 6
        encoding: ASCII
        pad-right: 0x20
        doc: 'Operator Code'
      - id: operator_abbreviated_name_korean
        type: str
        size: 50
        encoding: ASCII
        pad-right: 0x20
        doc: 'Operator Abbreviated Name (Korean)'
      - id: operator_abbreviated_name_english
        type: str
        size: 40
        encoding: ASCII
        pad-right: 0x20
        doc: 'Operator Abbreviated Name (English)'
      - id: filler_5
        size: 5
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  etp_transfer_agent_batch_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: data_seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 To check number of orders'
      - id: filler_10
        size: 10
        doc: 'Reserved filler. ASCII spaces'
      - id: etf_flow_net_asset_total_amount
        type: str
        size: 15
        encoding: ASCII
        doc: 'ETF Flow Net Asset total amount'
      - id: etf_foreign_net_asset_value_amount
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit: KRW'
      - id: etf_net_asset_value_amount
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2) Information Category 03S: Final NAV of the previous business day, Fund unit Information Category 05S: TU unit Information Category 01Q: Final NAV of the previous business day, Fund unit. Implied decimal with scale 1e-2'
      - id: etf_foreign_flow_net_asset_total_amount
        type: str
        size: 15
        encoding: ASCII
        doc: 'ETF Foreign Flow Net Asset Total Amount'
      - id: etf_foreign_net_asset_total
        type: str
        size: 15
        encoding: ASCII
        pad-right: 0x20
        doc: 'ETF Foreign Net Asset Total'
      - id: etf_foreign_final_net_asset_value
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2). Implied decimal with scale 1e-2'
      - id: etf_cu_quantity
        type: str
        size: 8
        encoding: ASCII
        doc: 'Unit: Securities'
      - id: previous_days_tax_base_nav
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99 Information Category 03S: Fund unit, 05S: TU unit. Implied decimal with scale 1e-2'
      - id: previous_days_tax_base_nav_before_dividend
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99 Information Category 03S: Fund unit, 05S: TU unit. Implied decimal with scale 1e-2'
      - id: previous_days_cash_dividend_amount
        type: str
        size: 12
        encoding: ASCII
        doc: '9999999999V99 Information Category 03S: Fund unit, 05S: TU unit. Implied decimal with scale 1e-2'
      - id: tax_base_nav_as_of_the_day_before_the_previous_day
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99 Information Category 03S: Fund unit, 05S: TU unit. Implied decimal with scale 1e-2'
      - id: previous_days_non_taxable_base_price_for_overseas_stocks
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99. Implied decimal with scale 1e-2'
      - id: previous_days_non_taxable_base_price_before_dividend_for_overseas_stocks
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99. Implied decimal with scale 1e-2'
      - id: day_before_previous_days_non_taxable_base_price_for_overseas_stocks
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99. Implied decimal with scale 1e-2'
      - id: number_of_free_floating_etf_shares
        type: str
        size: 16
        encoding: ASCII
        doc: 'Information Category 03S: Fund unit, 05S: TU unit'
      - id: filler_46
        size: 46
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  etf_risk_appraisement_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: data_seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 To check number of orders'
      - id: date
        type: yyyymmdd_ascii_date
        doc: 'YYYMMDD:Last business day'
      - id: office_consignment_companys_registration_number
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: '''903'' : Korea Securities Depository, ''049'' : Korea Fund Partners,; ''905'' : Shinhan Fund Partners, ''907'' : Hana Fund Service'
      - id: name_of_counterparty
        type: str
        size: 50
        encoding: ASCII
        pad-right: 0x20
        doc: 'Name of counterparty'
      - id: otc_derivatives_type
        type: u1
        enum: otc_derivatives_type
        doc: '0:funded 1:Unfunded'
      - id: net_assets_amount
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit:Won'
      - id: total_danger_exposure_amount
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit:Won'
      - id: security_appraisal_amount
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit:Won'
      - id: security_rate
        type: str
        size: 7
        encoding: ASCII
        doc: '99999V99 Unit:%. Implied decimal with scale 1e-2'
      - id: risk_appraisal_amount
        type: str
        size: 15
        encoding: ASCII
        doc: '단위:원'
      - id: risk_appraisal_amount_rate
        type: str
        size: 7
        encoding: ASCII
        doc: '99999V99 Unit:%. Implied decimal with scale 1e-2'
      - id: filler_38
        size: 38
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  synthetic_etf_constituents_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: data_seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 To check number of orders'
      - id: date
        type: yyyymmdd_ascii_date
        doc: 'YYYMMDD:Last business day'
      - id: office_consignment_companys_registration_number
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: '''903'' : Korea Securities Depository, ''049'' : Korea Fund Partners,; ''905'' : Shinhan Fund Partners, ''907'' : Hana Fund Service'
      - id: composition_constituents_number
        type: str
        size: 4
        encoding: ASCII
        doc: 'Unit: constituents (including cash)'
      - id: composition_constituents_code
        type: str_12_first_x20_nullable
        doc: 'ISIN Code; In case it''s foreign issue, it may be set as ''0'' or SPACE'
      - id: composition_constituents_name
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Name of constitution'
      - id: composition_ratio
        type: str
        size: 7
        encoding: ASCII
        doc: 'Composition ratio within Indices 99999V99 Unit:%. Implied decimal with scale 1e-2'
      - id: filler_60
        size: 60
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  elw_investment_indicator_sensitivity_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: time
        type: hhmmss_ascii_time
        doc: 'Calculation time as HHMMSS, or a session code'
      - id: theoretical_warrant_price
        type: str
        size: 10
        encoding: ASCII
        doc: '9(8)9V9(2). Implied decimal with scale 1e-2'
      - id: sensitivity_delta_sign
        type: u1
        enum: sensitivity_delta_sign
        doc: '"+", "-", " "'
      - id: sensitivity_delta
        type: str
        size: 7
        encoding: ASCII
        doc: '9V9(6). Implied decimal with scale 1e-6'
      - id: sensitivity_gamma_sign
        type: u1
        enum: sensitivity_gamma_sign
        doc: '"+", "-", " "'
      - id: sensitivity_gamma
        type: str
        size: 7
        encoding: ASCII
        doc: '9V9(6). Implied decimal with scale 1e-6'
      - id: sensitivity_theta_sign
        type: u1
        enum: sensitivity_theta_sign
        doc: '"+", "-", " "'
      - id: sensitivity_theta
        type: str
        size: 12
        encoding: ASCII
        doc: '9(6)V9(6). Implied decimal with scale 1e-6'
      - id: sensitivity_vega_sign
        type: u1
        enum: sensitivity_vega_sign
        doc: '"+", "-", " "'
      - id: sensitivity_vega
        type: str
        size: 12
        encoding: ASCII
        doc: '9(6)V9(6). Implied decimal with scale 1e-6'
      - id: sensitivity_rho_sign
        type: u1
        enum: sensitivity_rho_sign
        doc: '"+", "-", " "'
      - id: sensitivity_rho
        type: str
        size: 12
        encoding: ASCII
        doc: '9(6)V9(6). Implied decimal with scale 1e-6'
      - id: intrinsic_volatility
        type: str_5_nullable
        doc: '9(3)V9(2) "0" for Early Closed ELW. Implied decimal with scale 1e-2. Nullable, No Value = 0'
      - id: prerequisite_cost
        type: str_10_nullable
        doc: '9(8)V9(2) "0" for Standard ELW. Implied decimal with scale 1e-2. Nullable, No Value = 0'
      - id: filler_6
        size: 6
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  elw_lp_quotes_implied_volatility_message:
    seq:
      - id: time
        type: hhmmss_ascii_time
        doc: 'Calculation time as HHMMSS, or a session code'
      - id: implied_volatility_entry
        type: implied_volatility_entry
        repeat: expr
        repeat-expr: 50
        doc: 'Implied volatility of one issue'
      - id: filler_8
        size: 8
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  implied_volatility_entry:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: implied_volatility
        type: str
        size: 5
        encoding: ASCII
        doc: '9(3)V9(2). Implied decimal with scale 1e-2'
  etn_iiv_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: hours
        type: hhmmss_ascii_time
        doc: 'Calculation time as HHMMSS, or a session code'
      - id: previous_days_iv
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2). Implied decimal with scale 1e-2'
      - id: during_market_hours_final_iv
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2). Implied decimal with scale 1e-2'
      - id: filler_28
        size: 28
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  etn_disparate_ratio_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 for check'
      - id: date
        type: yyyymmdd_ascii_date
        doc: 'YYYMMDD:Last business day'
      - id: disparate_ratio_sign
        type: u1
        enum: disparate_ratio_sign
        doc: 'SPACE:0, ''+'':>0, ''-'':<0'
      - id: disparate_ratio
        type: str
        size: 9
        encoding: ASCII
        doc: '9(7)V9(2), Unit:%. Implied decimal with scale 1e-2'
      - id: filler_56
        size: 56
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  etn_transfer_agent_batch_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 for check'
      - id: final_index_value
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99 final IV from Just before Business day,Unit: Won(KRW). Implied decimal with scale 1e-2'
      - id: index_value_in_sum_of_money
        type: str
        size: 15
        encoding: ASCII
        doc: 'Index Value in sum of money'
      - id: previous_days_taxable_basic_price
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99. Implied decimal with scale 1e-2'
      - id: previous_days_taxable_basic_price_before_dividend
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99. Implied decimal with scale 1e-2'
      - id: previous_days_cash_dividend_price
        type: str
        size: 12
        encoding: ASCII
        doc: '9999999999V99. Implied decimal with scale 1e-2'
      - id: a_day_before_previous_days_taxable_basic_price
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99. Implied decimal with scale 1e-2'
      - id: volatility_futures_type
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '0:Volatility Futures ETN; 1:Others'
      - id: minimum_quantity_of_call
        type: str
        size: 10
        encoding: ASCII
        doc: 'Unit:Stock'
      - id: interest_rate_of_call
        type: str
        size: 10
        encoding: ASCII
        doc: '99V99999999 Unit:%. Implied decimal with scale 1e-8'
      - id: expenses
        type: str
        size: 9
        encoding: ASCII
        doc: '9999999V99 Unit:Won(KRW). Implied decimal with scale 1e-2'
      - id: filler_10
        size: 10
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  etn_index_constituents_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: data_seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 To check number of orders'
      - id: date
        type: yyyymmdd_ascii_date
        doc: 'YYYMMDD:Last business day'
      - id: office_consignment_companys_registration_number
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: '''903'' : Korea Securities Depository, ''049'' : Korea Fund Partners,; ''905'' : Shinhan Fund Partners, ''907'' : Hana Fund Service'
      - id: number_of_composition_constituents
        type: str
        size: 4
        encoding: ASCII
        doc: 'Unit: Issue(including Cash)'
      - id: composition_constituents_code
        type: str_12_first_x20_nullable
        doc: 'ISIN Code; In case it''s foreign issue, it may be set as ''0'' or SPACE'
      - id: name_of_composition_constituents
        type: str
        size: 80
        encoding: ASCII
        pad-right: 0x20
        doc: 'Issue Name'
      - id: composition_rate
        type: str
        size: 7
        encoding: ASCII
        doc: 'Composition Rate within Index; 99999V99 Unit:%. Implied decimal with scale 1e-2'
      - id: filler_60
        size: 60
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  loan_transaction_available_quantity_message:
    seq:
      - id: issue_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Standard code'
      - id: business_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Business code identifying the disclosure type. 001 = Loan transaction available quantity public disclosure. Workbook field name: 업무코드'
      - id: available_lending_quantity
        type: str
        size: 10
        encoding: ASCII
        doc: 'Available stock-lending quantity (10 ASCII digits). Workbook field name: 대주가능수량'
      - id: filler_19
        size: 19
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  foreigner_investment_information_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: seq_number
        type: str
        size: 8
        encoding: ASCII
        doc: '1~99999999 for check'
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: issue_limit_ratio
        type: str
        size: 5
        encoding: ASCII
        doc: '9V9999 (Ex:15% → 01500 Delivery). Implied decimal with scale 1e-4'
      - id: individual_limit_ratio
        type: str
        size: 5
        encoding: ASCII
        doc: '9V9999 (Ex:15% → 01500 Delivery). Implied decimal with scale 1e-4'
      - id: number_of_listed_stock
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit: share'
      - id: available_quantity_for_order
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit: share'
      - id: limit_exhaustion_type
        type: u1
        enum: limit_exhaustion_type
        doc: '0:Normal 1:exhaustion type 2: newly designated to exhaustion issue 3:Lift of exhaustion issue'
      - id: filler_5
        size: 5
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  foreigner_available_quantity_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: available_order_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit: share (only positive number)'
      - id: available_quantity_data_type
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '01:order available quantity(real-time); 07: potential available order quantity'
      - id: filler_5
        size: 5
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  foreigner_preliminary_order_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: preliminary_order_data_type
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '01: designation of preliminary order; 02: lift of preliminary order'
      - id: preliminary_order_process_type
        type: u1
        enum: preliminary_order_process_type
        doc: '1: normal 2: cancellation'
      - id: preliminary_order_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: preliminary_order_opening_time
        type: hhmm_ascii_time
        doc: 'HHMM'
      - id: preliminary_order_closing_time
        type: hhmm_ascii_time
        doc: 'HHMM'
      - id: filler_3
        size: 3
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  foreigner_confirmed_data_retransmission_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: issue_limit_ratio
        type: str
        size: 5
        encoding: ASCII
        doc: '9V9999 (Ex:15% → 01500 Delivery). Implied decimal with scale 1e-4'
      - id: individual_limit_ratio
        type: str
        size: 5
        encoding: ASCII
        doc: '9V9999 (Ex:15% → 01500 Delivery). Implied decimal with scale 1e-4'
      - id: number_of_listed_stock
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit: share'
      - id: available_quantity_for_order
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit: share'
      - id: retransmitted_limit_exhaustion_type
        type: u1
        enum: retransmitted_limit_exhaustion_type
        doc: '0: normal 1:exceed limit 2: addition 3: delete'
      - id: filler_1
        size: 1
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  foreigner_limit_reduction_message:
    seq:
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: issue
        type: u1
        enum: issue
        doc: '1: Insert Unit Price 2: Cancellation Unit Price'
      - id: limit_reduction_quantity
        type: str
        size: 9
        encoding: ASCII
        doc: 'Unit: Share'
      - id: limit_reduction_price
        type: str
        size: 7
        encoding: ASCII
        doc: 'Unit: KRW'
      - id: operation_time
        type: hhmmsscc_ascii_time
        doc: 'HHMMSSMM'
      - id: filler_7
        size: 7
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  foreigner_trading_settlement_message:
    seq:
      - id: seq_number_text
        type: str
        size: 8
        encoding: ASCII
        pad-right: 0x20
        doc: '1~99999999 for check'
      - id: trading_settlement_type
        type: u1
        enum: trading_settlement_type
        doc: '2: KRX trading situation; 3: KRX settlement situation; 9: Kosdaq trading situation; 0: Kosdaq settlement situation; 5: Konex trading situation; 6: Konex settlement situation'
      - id: total_bid_quantity
        type: str
        size: 12
        encoding: ASCII
        doc: 'Unit: share'
      - id: total_bid_amount
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit : KRW'
      - id: total_ask_quantity
        type: str
        size: 12
        encoding: ASCII
        doc: 'Unit: share'
      - id: total_ask_amount
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit : KRW'
      - id: net_bid_quantity_sign
        type: u1
        enum: net_bid_quantity_sign
        doc: '+ positive "-" negative'
      - id: net_bid_quantity
        type: str
        size: 12
        encoding: ASCII
        doc: 'Unit: share'
      - id: net_bid_amount_sign
        type: u1
        enum: net_bid_amount_sign
        doc: '+ positive "-" negative'
      - id: net_bid_amount
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit: KRW'
      - id: filler_2
        size: 2
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  bond_idb_message:
    seq:
      - id: data_characteristics
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Data, LINK, RESE'
      - id: transmission_seq
        type: str
        size: 6
        encoding: ASCII
        doc: 'Transmission SEQ'
      - id: occurrence_records
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Always "00"'
      - id: bond_idb_sequence_number
        type: str
        size: 6
        encoding: ASCII
        doc: 'Sequence Number'
      - id: bond_idb_transmission_time
        type: yyyymmddhhmmss_ascii_timestamp
        doc: 'YYYYMMDDHHMMSS'
      - id: status_category
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'NH0: Negotiable Quotes, SI0: Market Information, HO0: Quotes, DT0: Settlement date information, CH0: Order filled, BG0: Open, ED0: Close'
      - id: bond_idb_payload
        type:
          switch-on: status_category
          cases:
            '"NH0"': bond_idb_negotiable_quotes_message
            '"SI0"': bond_idb_market_information_message
            '"HO0"': bond_idb_quotes_message
            '"DT0"': bond_idb_settlement_dates_message
            '"CH0"': bond_idb_order_filled_message
            '"BG0"': bond_idb_open_message
            '"ED0"': bond_idb_close_message
  bond_idb_negotiable_quotes_message:
    seq:
      - id: transmitting_institution_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '01:KIDB 02:KMB 91:INFOMAX 92:KOSCOM'
      - id: data_records
        type: str
        size: 6
        encoding: ASCII
        doc: 'This refers to settlement records when market information is EOD, otherwise not applicable'
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: order_number
        type: str
        size: 6
        encoding: ASCII
        doc: 'Order number for all'
      - id: order_executed_time
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'HHMMSSCCCC'
      - id: bond_idb_process_category
        type: u1
        enum: bond_idb_process_category
        doc: 'I:Normal U:Amended D:Cancel'
      - id: bond_idb_trading_category
        type: u1
        enum: bond_idb_trading_category
        doc: 'B:Bid O:Ask'
      - id: quotes_announced
        type: str
        size: 50
        encoding: ASCII
        pad-right: 0x20
        doc: 'Quotes Announced'
      - id: filler_255
        size: 255
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  bond_idb_market_information_message:
    seq:
      - id: transmitting_institution_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '01:KIDB 02:KMB 91:INFOMAX 92:KOSCOM'
      - id: data_records
        type: str
        size: 6
        encoding: ASCII
        doc: 'This refers to settlement records when market information is EOD, otherwise not applicable'
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: bond_idb_type
        type: u1
        enum: bond_idb_type
        doc: '1:Regularly 2:Announced through closing price'
      - id: clearing_category
        type: u1
        enum: clearing_category
        doc: '1:Today 2:Next Day 3:3rd Day 4:4th; 5:5th 6:6th 7:7th 8:8th 9:Other'
      - id: settlement_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: final_clearing_time
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'HHMMSSCCCC'
      - id: opening_price_yield
        type: str
        size: 5
        encoding: ASCII
        doc: '99V999. Implied decimal with scale 1e-3'
      - id: bond_idb_opening_price
        type: str
        size: 7
        encoding: ASCII
        doc: 'Opening Price'
      - id: high_price_yield
        type: str
        size: 5
        encoding: ASCII
        doc: '99V999. Implied decimal with scale 1e-3'
      - id: bond_idb_high_price
        type: str
        size: 7
        encoding: ASCII
        doc: 'High Price'
      - id: low_price_yield
        type: str
        size: 5
        encoding: ASCII
        doc: '99V999. Implied decimal with scale 1e-3'
      - id: bond_idb_low_price
        type: str
        size: 7
        encoding: ASCII
        doc: 'Low Price'
      - id: previous_day_close_yield
        type: str
        size: 5
        encoding: ASCII
        doc: '99V999. Implied decimal with scale 1e-3'
      - id: previous_day_close
        type: str
        size: 7
        encoding: ASCII
        doc: 'Previous Day Close'
      - id: final_traded_volume
        type: str
        size: 15
        encoding: ASCII
        doc: 'Final Traded Volume'
      - id: final_traded_yield
        type: str
        size: 5
        encoding: ASCII
        doc: '99V999. Implied decimal with scale 1e-3'
      - id: final_settlement_price
        type: str
        size: 7
        encoding: ASCII
        doc: 'Final Settlement Price'
      - id: final_trading_value
        type: str
        size: 18
        encoding: ASCII
        doc: 'Final Trading Value'
      - id: yield_change
        type: str
        size: 5
        encoding: ASCII
        doc: '99V999. Implied decimal with scale 1e-3'
      - id: change_from_previous_day
        type: str
        size: 7
        encoding: ASCII
        doc: 'Change from Previous Day'
      - id: average_yield
        type: str
        size: 5
        encoding: ASCII
        doc: '99V999. Implied decimal with scale 1e-3'
      - id: average_unit_price
        type: str
        size: 7
        encoding: ASCII
        doc: 'Average Unit Price'
      - id: accum_records
        type: str
        size: 4
        encoding: ASCII
        doc: 'Accum. Records'
      - id: accum_trading_volume
        type: str
        size: 15
        encoding: ASCII
        doc: 'Accum. Trading Volume'
      - id: accum_trading_value
        type: str
        size: 18
        encoding: ASCII
        doc: 'Accum. Trading Value'
      - id: filler_137
        size: 137
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  bond_idb_quotes_message:
    seq:
      - id: transmitting_institution_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '01:KIDB 02:KMB 91:INFOMAX 92:KOSCOM'
      - id: data_records
        type: str
        size: 6
        encoding: ASCII
        doc: 'This refers to settlement records when market information is EOD, otherwise not applicable'
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: isin
        type: str_12_first_x20_nullable
        doc: 'Standard Code(ISIN)'
      - id: clearing_category
        type: u1
        enum: clearing_category
        doc: '1:Today 2:Next Day 3:3rd Day 4:4th; 5:5th 6:6th 7:7th 8:8th 9:Other'
      - id: bid_quote_level
        type: bid_quote_level
        repeat: expr
        repeat-expr: 5
        doc: 'One of the best 5 bid quotes: quote, yield and outstanding amount'
      - id: ask_quote_level
        type: ask_quote_level
        repeat: expr
        repeat-expr: 5
        doc: 'One of the best 5 ask quotes: quote, yield and outstanding amount'
      - id: bid_total_outstanding
        type: str
        size: 15
        encoding: ASCII
        doc: 'Bid Total Outstanding'
      - id: ask_total_outstanding
        type: str
        size: 15
        encoding: ASCII
        doc: 'Ask Total Outstanding'
      - id: filler_10
        size: 10
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  bid_quote_level:
    seq:
      - id: bid_quotes
        type: str_7_nullable
        doc: 'SPACE'
      - id: bid_quotes_yield
        type: str
        size: 5
        encoding: ASCII
        doc: '99V999. Implied decimal with scale 1e-3'
      - id: bid_quotes_outstanding
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit:KRW'
  ask_quote_level:
    seq:
      - id: ask_quotes
        type: str_7_nullable
        doc: 'SPACE'
      - id: ask_quotes_yield
        type: str
        size: 5
        encoding: ASCII
        doc: '99V999. Implied decimal with scale 1e-3'
      - id: ask_quotes_outstanding
        type: str
        size: 15
        encoding: ASCII
        doc: 'Unit:KRW'
  bond_idb_settlement_dates_message:
    seq:
      - id: transmitting_institution_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '01:KIDB 02:KMB 91:INFOMAX 92:KOSCOM'
      - id: data_records
        type: str
        size: 6
        encoding: ASCII
        doc: 'This refers to settlement records when market information is EOD, otherwise not applicable'
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: number_of_settlement_date_category
        type: str
        size: 2
        encoding: ASCII
        doc: 'Numbers of settlement types to be transmitted'
      - id: settlement_date_entry
        type: settlement_date_entry
        repeat: expr
        repeat-expr: 8
        doc: 'Settlement date of one settlement type'
      - id: filler_249
        size: 249
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  settlement_date_entry:
    seq:
      - id: settlement_type
        type: u1
        enum: settlement_type
        doc: '1: Today, 2: Next day, 3: +3 day, 4: +4 day, 5: +5 day, 6: +6 day, 7: +7 day, 8: +8 day'
      - id: settlement_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
  bond_idb_order_filled_message:
    seq:
      - id: transmitting_institution_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '01:KIDB 02:KMB 91:INFOMAX 92:KOSCOM'
      - id: data_records
        type: str
        size: 6
        encoding: ASCII
        doc: 'This refers to settlement records when market information is EOD, otherwise not applicable'
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: order_number
        type: str
        size: 6
        encoding: ASCII
        doc: 'Order number for all'
      - id: bond_idb_order_time
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'hhmmsscccc'
      - id: bond_idb_process_category
        type: u1
        enum: bond_idb_process_category
        doc: 'I:Normal U:Amended D:Cancel'
      - id: buyer_category_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Exchange Standard firm category code'
      - id: seller_category_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'Exchange Standard firm category code'
      - id: issue_code
        type: str
        size: 12
        encoding: ASCII
        pad-right: 0x20
        doc: 'Standard code'
      - id: bond_idb_quantity
        type: str
        size: 15
        encoding: ASCII
        doc: 'Quantity'
      - id: bond_idb_yield
        type: str
        size: 5
        encoding: ASCII
        doc: '99V999. Implied decimal with scale 1e-3'
      - id: unit_pricecontract
        type: str
        size: 7
        encoding: ASCII
        doc: '9999999'
      - id: bond_idb_trading_price
        type: str
        size: 18
        encoding: ASCII
        doc: 'Trading price'
      - id: order_settlement_type
        type: u1
        enum: order_settlement_type
        doc: '1: Today, 2:Next day, 3: +3 day, … 8: +8 day, 9: other'
      - id: settlement_date
        type: yyyymmdd_ascii_date
        doc: 'YYYYMMDD'
      - id: yield_change_from_previous_day
        type: str
        size: 5
        encoding: ASCII
        doc: 'Yield change from the previous day, 99V999. Implied decimal with scale 1e-3'
      - id: unit_price_change_from_previous_day
        type: str
        size: 7
        encoding: ASCII
        doc: 'Unit price change from the previous day, 9999999'
      - id: filler_200
        size: 200
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  bond_idb_open_message:
    seq:
      - id: transmitting_institution_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '01:KIDB 02:KMB 91:INFOMAX 92:KOSCOM'
      - id: data_records
        type: str
        size: 6
        encoding: ASCII
        doc: 'This refers to settlement records when market information is EOD, otherwise not applicable'
      - id: filler_311
        size: 311
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  bond_idb_close_message:
    seq:
      - id: transmitting_institution_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: '01:KIDB 02:KMB 91:INFOMAX 92:KOSCOM'
      - id: data_records
        type: str
        size: 6
        encoding: ASCII
        doc: 'This refers to settlement records when market information is EOD, otherwise not applicable'
      - id: filler_311
        size: 311
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  lean_hog_message:
    seq:
      - id: lean_hog_data_type
        type: u1
        enum: lean_hog_data_type
        doc: 'D: Lean Hog Representative Price Index, L: Real-time spot price index, E: Real-time spot price closing index'
      - id: lean_hog_payload
        type:
          switch-on: lean_hog_data_type
          cases:
            'lean_hog_data_type::lean_hog_representative_price_index_message': lean_hog_representative_price_index_message
            'lean_hog_data_type::lean_hog_real_time_price_index_message': lean_hog_real_time_price_index_message
            'lean_hog_data_type::lean_hog_closing_price_index_message': lean_hog_closing_price_index_message
  lean_hog_representative_price_index_message:
    seq:
      - id: announcement_date_previous_day
        type: yyyymmdd_ascii_date
        doc: 'Announcement date Previous day'
      - id: announcement_date_2_days_before
        type: yyyymmdd_ascii_date
        doc: 'Announcement date 2 days before'
      - id: no_of_wholesale_market_counted
        type: str
        size: 2
        encoding: ASCII
        doc: 'No. of wholesale market counted'
      - id: sum_of_trading_volume
        type: str
        size: 5
        encoding: ASCII
        doc: 'Sum of trading volume'
      - id: total_weight_of_hogs_traded
        type: str
        size: 10
        encoding: ASCII
        doc: 'kg'
      - id: sum_of_trading_value
        type: str
        size: 15
        encoding: ASCII
        doc: 'KRW'
      - id: representative_price
        type: str
        size: 4
        encoding: ASCII
        doc: 'KRW/kg'
      - id: filler_42
        size: 42
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  lean_hog_real_time_price_index_message:
    seq:
      - id: announcement_time
        type: hhmm_ascii_time
        doc: 'Announcement time'
      - id: announcement_date_previous_day
        type: yyyymmdd_ascii_date
        doc: 'Announcement date Previous day'
      - id: announcement_date_today
        type: yyyymmdd_ascii_date
        doc: 'Announcement date - Today'
      - id: no_of_wholesale_market_counted
        type: str
        size: 2
        encoding: ASCII
        doc: 'No. of wholesale market counted'
      - id: no_of_hogs_traded
        type: str
        size: 5
        encoding: ASCII
        doc: 'No. of hogs traded'
      - id: total_weight_of_hogs_traded
        type: str
        size: 10
        encoding: ASCII
        doc: 'kg'
      - id: sum_of_trading_value
        type: str
        size: 15
        encoding: ASCII
        doc: 'KRW'
      - id: spot_value
        type: str
        size: 4
        encoding: ASCII
        doc: 'KRW/kg'
      - id: filler_38
        size: 38
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  lean_hog_closing_price_index_message:
    seq:
      - id: announcement_date_previous_day
        type: yyyymmdd_ascii_date
        doc: 'Announcement date Previous day'
      - id: announcement_date_today
        type: yyyymmdd_ascii_date
        doc: 'Announcement date - Today'
      - id: no_of_wholesale_market_counted
        type: str
        size: 2
        encoding: ASCII
        doc: 'No. of wholesale market counted'
      - id: no_of_hogs_traded
        type: str
        size: 5
        encoding: ASCII
        doc: 'No. of hogs traded'
      - id: total_weight_of_hogs_traded
        type: str
        size: 10
        encoding: ASCII
        doc: 'kg'
      - id: sum_of_trading_value
        type: str
        size: 15
        encoding: ASCII
        doc: 'KRW'
      - id: lean_hog_opening_price
        type: str
        size: 4
        encoding: ASCII
        doc: 'KRW/kg (the workbook prints KRW)'
      - id: highest_price
        type: str
        size: 4
        encoding: ASCII
        doc: 'KRW/kg'
      - id: lowest_price
        type: str
        size: 4
        encoding: ASCII
        doc: 'Lowest Price'
      - id: lean_hog_closing_price
        type: str
        size: 4
        encoding: ASCII
        doc: 'Closing Price'
      - id: filler_30
        size: 30
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  commodity_spot_market_message:
    seq:
      - id: transmission_date
        type: yyyymmdd_ascii_date
        doc: 'Transmission Date'
      - id: transmission_time
        type: hhmmss_ascii_time
        doc: 'Transmission Time'
      - id: base_currency_iso_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Currency Codes (ISO 4217); AUD: Australian Dollar; EUR: Euro; GBP: Pound Sterling; HKD: Hong Kong Dollar; JPY: Japanese Yen; KRW: Korean Won; SGD: Singapore Dollar; USD: US Dollar; CHF: Swiss Franc; CAD: Canadian Dollar; CNY: Yuan Renminbi; USC: US Cent'
      - id: smbs_ask_quote
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Ask Quote'
      - id: smbs_bid_quote
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Bid Quote'
      - id: smbs_closing_price_for_the_day
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Closing Price for the day (02:00 base)'
      - id: smbs_opening_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Opening Price'
      - id: smbs_low_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Low Price'
      - id: smbs_high_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_High Price'
      - id: smbs_clearing_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Clearing Price'
      - id: smbs_trading_time
        type: hhmmss_ascii_time
        doc: 'SMBS_Trading Time'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  commodity_spot_batch_message:
    seq:
      - id: batch_job_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'FBB1: Usd Hourly Status, FBB2: Usd Hourly Status 1530, FBC1: Usd Daily Price, FBC4: Usd Daily Price 1530, FBC2: Usd Daily Average, FBC5: Usd Daily Average 1530, FBD1: Cross Rate, FBE1: Swap Daily, FBF1: Forward Rate, FBF2: Forward Rate Swap Point, FBG1: Monthly Average Rate, CBA1: Foreign Currency Daily Price, CBA2: Foreign Currency Daily Average, 9999: Final record'
      - id: commodity_spot_batch_payload
        type:
          switch-on: batch_job_code
          cases:
            '"FBB1"': usd_hourly_status_message
            '"FBB2"': usd_hourly_status_1530_message
            '"FBC1"': usd_daily_price_message
            '"FBC4"': usd_daily_price_1530_message
            '"FBC2"': usd_daily_average_message
            '"FBC5"': usd_daily_average_1530_message
            '"FBD1"': cross_rate_message
            '"FBE1"': swap_daily_message
            '"FBF1"': forward_rate_message
            '"FBF2"': forward_rate_swap_point_message
            '"FBG1"': monthly_average_rate_message
            '"CBA1"': foreign_currency_daily_price_message
            '"CBA2"': foreign_currency_daily_average_message
            '"9999"': commodity_spot_batch_final_message
  usd_hourly_status_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: trading_time_range
        type: str
        size: 9
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading Time HHMM-HHMM'
      - id: smbs_low_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Low Price'
      - id: smbs_high_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_High Price'
      - id: volume_sp
        type: str
        size: 6
        encoding: ASCII
        doc: 'Volume (SP)'
      - id: filler_35
        size: 35
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_hourly_status_1530_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: trading_time_range
        type: str
        size: 9
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading Time HHMM-HHMM'
      - id: smbs_low_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Low Price'
      - id: smbs_high_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_High Price'
      - id: volume_sp
        type: str
        size: 6
        encoding: ASCII
        doc: 'Volume (SP)'
      - id: filler_35
        size: 35
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_daily_price_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: smbs_low_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Low Price'
      - id: smbs_high_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_High Price'
      - id: smbs_opening_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Opening Price'
      - id: close_rate
        type: str
        size: 6
        encoding: ASCII
        doc: 'Close Rate'
      - id: filler_28
        size: 28
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_daily_price_1530_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: smbs_low_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Low Price'
      - id: smbs_high_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_High Price'
      - id: smbs_opening_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Opening Price'
      - id: rate_at_1530
        type: str
        size: 6
        encoding: ASCII
        doc: 'Close Rate → 15:30 Rate'
      - id: filler_28
        size: 28
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_daily_average_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: volume_sp
        type: str
        size: 6
        encoding: ASCII
        doc: 'Volume (SP)'
      - id: average_rate
        type: str
        size: 7
        encoding: ASCII
        doc: 'Average Rate'
      - id: mar
        type: str
        size: 6
        encoding: ASCII
        doc: 'MAR : Market Average Rate'
      - id: filler_33
        size: 33
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_daily_average_1530_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: volume_sp
        type: str
        size: 6
        encoding: ASCII
        doc: 'Volume (SP)'
      - id: average_rate
        type: str
        size: 7
        encoding: ASCII
        doc: 'Average Rate'
      - id: mar
        type: str
        size: 6
        encoding: ASCII
        doc: 'MAR : Market Average Rate'
      - id: filler_33
        size: 33
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  cross_rate_message:
    seq:
      - id: announced_date
        type: yyyymmdd_ascii_date
        doc: 'Announced Date'
      - id: currency_iso_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Currency Codes (ISO 4217); AUD: Australian Dollar; EUR: Euro; GBP: Pound Sterling; HKD: Hong Kong Dollar; JPY: Japanese Yen; KRW: Korean Won; SGD: Singapore Dollar; USD: US Dollar; CHF: Swiss Franc; CAD: Canadian Dollar; CNY: Yuan Renminbi; USC: US Cent'
      - id: cross_rate
        type: str
        size: 10
        encoding: ASCII
        doc: 'Cross Rate'
      - id: exchange_rate
        type: str
        size: 7
        encoding: ASCII
        doc: 'Exchange Rate'
      - id: filler_42
        size: 42
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  swap_daily_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: swap_low_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_Low Rate'
      - id: swap_high_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_High Rate'
      - id: swap_open_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_Open Rate'
      - id: swap_close_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_Close Rate'
      - id: swap_average_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_Average Rate'
      - id: swap_volume
        type: str
        size: 6
        encoding: ASCII
        doc: 'Swap_Volume'
      - id: filler_21
        size: 21
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  forward_rate_message:
    seq:
      - id: announced_date
        type: yyyymmdd_ascii_date
        doc: 'Announced Date'
      - id: forward_rate
        type: forward_rate
        repeat: expr
        repeat-expr: 4
        doc: 'Forward exchange rate of one maturity'
      - id: filler_26
        size: 26
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  forward_rate:
    seq:
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: exchange_rate
        type: str
        size: 7
        encoding: ASCII
        doc: 'Exchange Rate'
  forward_rate_swap_point_message:
    seq:
      - id: announced_date
        type: yyyymmdd_ascii_date
        doc: 'Announced Date'
      - id: forward_rate
        type: forward_rate
        repeat: expr
        repeat-expr: 4
        doc: 'Forward exchange rate of one maturity'
      - id: filler_26
        size: 26
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  monthly_average_rate_message:
    seq:
      - id: announced_date
        type: yyyymmdd_ascii_date
        doc: 'Announced Date'
      - id: base_year_and_month
        type: str
        size: 7
        encoding: ASCII
        pad-right: 0x20
        doc: 'Base year and month (YYYY.MM)'
      - id: exchange_rate
        type: str
        size: 7
        encoding: ASCII
        doc: 'Exchange Rate'
      - id: filler_48
        size: 48
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  foreign_currency_daily_price_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: currency_iso_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Currency Codes (ISO 4217); AUD: Australian Dollar; EUR: Euro; GBP: Pound Sterling; HKD: Hong Kong Dollar; JPY: Japanese Yen; KRW: Korean Won; SGD: Singapore Dollar; USD: US Dollar; CHF: Swiss Franc; CAD: Canadian Dollar; CNY: Yuan Renminbi; USC: US Cent'
      - id: open_rate
        type: str
        size: 8
        encoding: ASCII
        doc: 'Open Rate'
      - id: high_rate
        type: str
        size: 8
        encoding: ASCII
        doc: 'High Rate'
      - id: low_rate
        type: str
        size: 8
        encoding: ASCII
        doc: 'Low Rate'
      - id: foreign_currency_close_rate
        type: str
        size: 8
        encoding: ASCII
        doc: 'Close Rate'
      - id: filler_27
        size: 27
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  foreign_currency_daily_average_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: currency_iso_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Currency Codes (ISO 4217); AUD: Australian Dollar; EUR: Euro; GBP: Pound Sterling; HKD: Hong Kong Dollar; JPY: Japanese Yen; KRW: Korean Won; SGD: Singapore Dollar; USD: US Dollar; CHF: Swiss Franc; CAD: Canadian Dollar; CNY: Yuan Renminbi; USC: US Cent'
      - id: foreign_currency_average_rate
        type: str
        size: 7
        encoding: ASCII
        doc: 'Average Rate'
      - id: on_volume
        type: str
        size: 7
        encoding: ASCII
        doc: 'O/N Volume'
      - id: total_volume
        type: str
        size: 7
        encoding: ASCII
        doc: 'Total Volume'
      - id: libor
        type: str
        size: 7
        encoding: ASCII
        doc: 'LIBOR'
      - id: sibor
        type: str
        size: 7
        encoding: ASCII
        doc: 'SIBOR'
      - id: filler_24
        size: 24
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  commodity_spot_batch_final_message:
    seq:
      - id: final_record_fill
        type: str
        size: 70
        encoding: ASCII
        pad-right: 0x20
        doc: 'Filled with 9'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  commodity_spot_real_time_message:
    seq:
      - id: real_time_job_code
        type: str
        size: 4
        encoding: ASCII
        pad-right: 0x20
        doc: 'FOC1: Usd Hourly Status Real Time, FOD1: Usd Order Status, FOE1: Usd Trade Status, FOF1: Swap Order Status, FOF2: Swap Order Status 0200, FOG1: Swap Trade Status, FOQ1: Usd Hourly Quote, COA1: Foreign Currency Order Status, UOD1: Usd Customer Rate, UOE1: Usd Interbank Clearing Rate, HOE1: Cnh Trade Status, FOT1: Usd Time Weighted Average, 9999: Final record'
      - id: commodity_spot_real_time_payload
        type:
          switch-on: real_time_job_code
          cases:
            '"FOC1"': usd_hourly_status_real_time_message
            '"FOD1"': usd_order_status_message
            '"FOE1"': usd_trade_status_message
            '"FOF1"': swap_order_status_message
            '"FOF2"': swap_order_status_0200_message
            '"FOG1"': swap_trade_status_message
            '"FOQ1"': usd_hourly_quote_message
            '"COA1"': foreign_currency_order_status_message
            '"UOD1"': usd_customer_rate_message
            '"UOE1"': usd_interbank_clearing_rate_message
            '"HOE1"': cnh_trade_status_message
            '"FOT1"': usd_time_weighted_average_message
            '"9999"': commodity_spot_real_time_final_message
  usd_hourly_status_real_time_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: trading_time_range
        type: str
        size: 9
        encoding: ASCII
        pad-right: 0x20
        doc: 'Trading Time HHMM-HHMM'
      - id: smbs_low_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Low Price'
      - id: smbs_high_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_High Price'
      - id: filler_41
        size: 41
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_order_status_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: bid_best
        type: str
        size: 6
        encoding: ASCII
        doc: 'Bid Best'
      - id: offer_best
        type: str
        size: 6
        encoding: ASCII
        doc: 'Offer Best'
      - id: bid_volume
        type: str
        size: 6
        encoding: ASCII
        doc: 'Bid Volume'
      - id: offer_volume
        type: str
        size: 6
        encoding: ASCII
        doc: 'Offer Volume'
      - id: previous_rate
        type: str
        size: 6
        encoding: ASCII
        doc: 'Previous Rate'
      - id: update_time
        type: hhmmss_ascii_time
        doc: 'HHMMSS'
      - id: filler_16
        size: 16
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_trade_status_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: smbs_low_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Low Price'
      - id: smbs_high_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_High Price'
      - id: smbs_opening_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Opening Price'
      - id: close_rate
        type: str
        size: 6
        encoding: ASCII
        doc: 'Close Rate'
      - id: execution_time
        type: hhmmss_ascii_time
        doc: 'HHMMSS'
      - id: filler_22
        size: 22
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  swap_order_status_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: swap_bid_best
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_Bid Best'
      - id: swap_offer_best
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_Offer Best'
      - id: swap_bid_volume
        type: str
        size: 6
        encoding: ASCII
        doc: 'Swap_Bid Volume'
      - id: swap_offer_volume
        type: str
        size: 6
        encoding: ASCII
        doc: 'Swap_Offer Volume'
      - id: swap_prev_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_Prev Rate'
      - id: filler_25
        size: 25
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  swap_order_status_0200_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: smbs_swap_best_offer_amt
        type: str
        size: 5
        encoding: ASCII
        doc: 'SMBS SWAP Offer Best [+|-]9999'
      - id: smbs_swap_best_bid_amt
        type: str
        size: 5
        encoding: ASCII
        doc: 'SMBS SWAP Bid Best [+|-]9999'
      - id: smbs_swap_best_offer_vol
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS SWAP Offer Volume 9999.9'
      - id: smbs_swap_best_bid_vol
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS SWAP Bid Volume 9999.9'
      - id: smbs_swap_previous_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'SMBS SWAP Previous Rate [+|-]9999'
      - id: order_time
        type: hhmmss_ascii_time
        doc: 'HHMMSS'
      - id: filler_19
        size: 19
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  swap_trade_status_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: swap_low_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_Low Rate'
      - id: swap_high_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_High Rate'
      - id: swap_open_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_Open Rate'
      - id: swap_close_rate
        type: str
        size: 5
        encoding: ASCII
        doc: 'Swap_Close Rate'
      - id: filler_32
        size: 32
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_hourly_quote_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: trading_time_short
        type: hhmm_ascii_time
        doc: 'Trading Time (HHMM)'
      - id: smbs_ask_quote
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Ask Quote'
      - id: smbs_bid_quote
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Bid Quote'
      - id: filler_46
        size: 46
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  foreign_currency_order_status_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: currency_iso_code
        type: str
        size: 3
        encoding: ASCII
        pad-right: 0x20
        doc: 'Currency Codes (ISO 4217); AUD: Australian Dollar; EUR: Euro; GBP: Pound Sterling; HKD: Hong Kong Dollar; JPY: Japanese Yen; KRW: Korean Won; SGD: Singapore Dollar; USD: US Dollar; CHF: Swiss Franc; CAD: Canadian Dollar; CNY: Yuan Renminbi; USC: US Cent'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: bid_rate
        type: str
        size: 8
        encoding: ASCII
        doc: 'Bid Rate'
      - id: offer_rate
        type: str
        size: 8
        encoding: ASCII
        doc: 'Offer Rate'
      - id: foreign_currency_bid_volume
        type: str
        size: 7
        encoding: ASCII
        doc: 'Bid Volume'
      - id: foreign_currency_offer_volume
        type: str
        size: 7
        encoding: ASCII
        doc: 'Offer Volume'
      - id: filler_27
        size: 27
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_customer_rate_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: name_of_bank
        type: str
        size: 10
        encoding: ASCII
        pad-right: 0x20
        doc: 'Name of Bank'
      - id: offer_best
        type: str
        size: 6
        encoding: ASCII
        doc: 'Offer Best'
      - id: bid_best
        type: str
        size: 6
        encoding: ASCII
        doc: 'Bid Best'
      - id: smbs_low_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Low Price'
      - id: smbs_high_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_High Price'
      - id: smbs_opening_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Opening Price'
      - id: mar
        type: str
        size: 6
        encoding: ASCII
        doc: 'MAR : Market Average Rate'
      - id: update_time
        type: hhmmss_ascii_time
        doc: 'HHMMSS'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_interbank_clearing_rate_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: trading_time_short
        type: hhmm_ascii_time
        doc: 'Trading Time (HHMM)'
      - id: smbs_clearing_price
        type: str
        size: 6
        encoding: ASCII
        doc: 'SMBS_Clearing Price'
      - id: filler_42
        size: 42
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  cnh_trade_status_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: maturity_type_code
        type: str
        size: 2
        encoding: ASCII
        pad-right: 0x20
        doc: 'Maturity Type Code; TD : Value Today; TC : Today Check; TM : Value Tom; SP : Value Spot; ON : OverNight; TN : Tomorrow Next; SN : Spot Next; #D : #Daily products; #W : #Weekly products; #M : #Monthly products; #Y : #Yearly products; #Q : #Quarterly products; OD : Odd Date'
      - id: maturity_date_settlement_date
        type: yyyymmdd_ascii_date
        doc: 'Maturity Date(Settlement Date)'
      - id: cnh_low_rate
        type: str
        size: 6
        encoding: ASCII
        doc: 'CNH_Low Rate'
      - id: cnh_high_rate
        type: str
        size: 6
        encoding: ASCII
        doc: 'CNH_High Rate'
      - id: cnh_open_rate
        type: str
        size: 6
        encoding: ASCII
        doc: 'CNH_Open Rate'
      - id: cnh_close_rate
        type: str
        size: 6
        encoding: ASCII
        doc: 'CNH_Close Rate'
      - id: trading_time_spot
        type: hhmmss_ascii_time
        doc: 'HHMMSS'
      - id: filler_22
        size: 22
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  usd_time_weighted_average_message:
    seq:
      - id: trading_date
        type: yyyymmdd_ascii_date
        doc: 'Trading Date'
      - id: smbs_quote_time
        type: hhmm_ascii_time
        doc: 'HHMM'
      - id: weighted_average
        type: str
        size: 7
        encoding: ASCII
        doc: '999.99'
      - id: filler_51
        size: 51
        doc: 'Reserved filler. ASCII spaces'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  commodity_spot_real_time_final_message:
    seq:
      - id: final_record_fill
        type: str
        size: 70
        encoding: ASCII
        pad-right: 0x20
        doc: 'Filled with 9'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  polling_data_message:
    seq:
      - id: current_time_1_minute_interval
        type: hhmm_ascii_time
        doc: 'HHMM'
      - id: end_keyword
        type: u1
        enum: end_keyword
        doc: 'End of text sentinel (0xFF)'
  str_12_first_x20_nullable:
    seq:
      - id: value
        size: 12
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_12_x30_nullable:
    seq:
      - id: value
        size: 12
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: text == "0           "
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
  str_9_x30_nullable:
    seq:
      - id: value
        size: 9
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: text == "000000000"
  str_6_x30_nullable:
    seq:
      - id: value
        size: 6
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: text == "0     "
  hhmmss_ascii_time:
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
  str_10_nullable:
    seq:
      - id: value
        size: 10
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: text == "0000000000"
  str_1_nullable:
    seq:
      - id: value
        size: 1
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32
  str_2_nullable:
    seq:
      - id: value
        size: 2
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
  str_8_nullable:
    seq:
      - id: value
        size: 8
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: text == "00000000"
  str_40_nullable:
    seq:
      - id: value
        size: 40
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
        value: text == "00000"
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
  yyyymmddhhmmss_ascii_timestamp:
    seq:
      - id: text
        type: str
        size: 14
        encoding: ASCII
    instances:
      year:
        value: text.substring(0, 4).to_i
      month:
        value: text.substring(4, 6).to_i
      day:
        value: text.substring(6, 8).to_i
      hour:
        value: text.substring(8, 10).to_i
      minute:
        value: text.substring(10, 12).to_i
      second:
        value: text.substring(12, 14).to_i
  str_7_nullable:
    seq:
      - id: value
        size: 7
    instances:
      text:
        value: value.to_s("ASCII")
      is_null:
        value: value[0] == 32

enums:
  quotation_category:
    0x30:
      id: 'weighted_average_price'
      doc: 'Weighted Average Price'
    0x31:
      id: 'quotation'
      doc: 'Quotation'
    0x32:
      id: 'no_trade'
      doc: 'No Trade'
  end_keyword:
    255:
      id: 'end_of_message'
      doc: 'End Of Message'
  type_field:
    0x31:
      id: 'trading_halt'
      doc: 'Trading Halt'
    0x32:
      id: 'lift_after_trading_halt'
      doc: 'Lift After Trading Halt'
  process_type:
    0x31:
      id: 'normal'
      doc: 'Normal'
    0x32:
      id: 'correction'
      doc: 'Correction'
    0x33:
      id: 'cancellation'
      doc: 'Cancellation'
  bidask_type:
    0x31:
      id: 'ask'
      doc: 'Ask'
    0x32:
      id: 'bid'
      doc: 'Bid'
  compared_to_previous_day_type:
    0x2b:
      id: 'up'
      doc: 'Up'
    0x20:
      id: 'steadiness'
      doc: 'Steadiness'
    0x2d:
      id: 'down'
      doc: 'Down'
  issue_type:
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'new_field'
      doc: 'New'
    0x32:
      id: 'addition'
      doc: 'Addition'
  small_or_medium_middle_standing_enterprise_category_article_94_of_the_income_tax_act:
    0x34:
      id: 'small_or_medium_sized_enterprise'
      doc: 'Small Or Medium Sized Enterprise'
    0x35:
      id: 'middle_standing_enterprise'
      doc: 'Middle Standing Enterprise'
    0x36:
      id: 'else_field'
      doc: 'Else'
    0x37:
      id: 'not_determined'
      doc: 'Not Determined'
  accounting_closing_type:
    0x30:
      id: 'common_stock_consolidation'
      doc: 'Common stock consolidation (1 to 4).'
    0x35:
      id: 'first_preferred_stock_consolidation'
      doc: 'First Preferred Stock Consolidation'
    0x36:
      id: 'second_preferred_stock_consolidation'
      doc: 'Second Preferred Stock Consolidation'
  trading_halt_yn:
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'halt'
      doc: 'Halt'
  off_type:
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'ex_rights'
      doc: 'Ex Rights'
    0x32:
      id: 'stock_split'
      doc: 'Stock Split'
    0x33:
      id: 'par_value_consolidation'
      doc: 'Par Value Consolidation'
    0x34:
      id: 'capital_reduction'
      doc: 'Capital Reduction'
    0x35:
      id: 'consolidation'
      doc: 'Consolidation'
    0x36:
      id: 'ex_dividends'
      doc: 'Ex Dividends'
  lift_category:
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'consolidation_of_new_and_old_stock'
      doc: 'Lift due to consolidation of new and old stock.'
    0x32:
      id: 'designation_or_registration_lift'
      doc: 'Designation Or Registration Lift'
  public_offering_type:
    0x30:
      id: 'non_public_offering'
      doc: 'Non Public Offering'
    0x31:
      id: 'public_offering'
      doc: 'Public Offering'
  section_type:
    0x34:
      id: 'registered_division'
      doc: 'Registered Division'
    0x35:
      id: 'designated_division'
      doc: 'Designated Division'
    0x36:
      id: 'delisting_division'
      doc: 'Delisting Division'
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'venture'
      doc: 'Venture'
    0x32:
      id: 'techno_park_normal'
      doc: 'Techno Park Normal'
    0x33:
      id: 'techno_park_venture'
      doc: 'Techno Park Venture'
  exchange_delisting_history:
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'kosdaq_delisting'
      doc: 'Kosdaq Delisting'
    0x32:
      id: 'kospi_delisting'
      doc: 'Kospi Delisting'
    0x33:
      id: 'konex_delisting'
      doc: 'Konex Delisting'
  unfaithful_disclosure:
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'one_time'
      doc: 'One Time'
    0x32:
      id: 'two_times'
      doc: 'Two Times'
    0x33:
      id: 'three_times'
      doc: 'Three Times'
    0x34:
      id: 'four_times'
      doc: 'Four Times'
    0x35:
      id: 'five_times'
      doc: 'Five Times'
  investment_warning_yn:
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'investment_warning'
      doc: 'Investment Warning'
  venture_category:
    0x30:
      id: 'normal_company'
      doc: 'Normal Company'
    0x31:
      id: 'venture_company'
      doc: 'Venture Company'
  clear_off_allowance:
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'clear_off'
      doc: 'Clear Off'
  announcement_market_category:
    0x4b:
      id: 'k_otc'
      doc: 'K Otc'
  process:
    0x31:
      id: 'normal'
      doc: 'Normal'
    0x32:
      id: 'revision'
      doc: 'Revision'
    0x33:
      id: 'deleted'
      doc: 'Deleted'
  korean_english_category:
    0x31:
      id: 'korean'
      doc: 'Korean'
  listing_status:
    0x4e:
      id: 'unused'
      doc: 'Unused'
  announcement_contents_listed_status:
    0x4e:
      id: 'unused'
      doc: 'Unused'
  process_category:
    0x31:
      id: 'normal'
      doc: 'Normal'
    0x32:
      id: 'amended'
      doc: 'Amended'
    0x33:
      id: 'cancel'
      doc: 'Cancel'
  trading_type_category:
    0x31:
      id: 'self_dealings'
      doc: 'Self Dealings'
    0x32:
      id: 'cross_trading'
      doc: 'Cross Trading'
    0x33:
      id: 'brokerage'
      doc: 'Brokerage'
    0x39:
      id: 'other'
      doc: 'Other'
  fx_category:
    0x31:
      id: 'krw'
      doc: 'Krw'
    0x32:
      id: 'usd'
      doc: 'Usd'
    0x33:
      id: 'yen'
      doc: 'Yen'
    0x34:
      id: 'euro'
      doc: 'Euro'
    0x35:
      id: 'cny'
      doc: 'Cny'
    0x36:
      id: 'gbp'
      doc: 'Gbp'
    0x37:
      id: 'hkd'
      doc: 'Hkd'
    0x38:
      id: 'aud'
      doc: 'Aud'
    0x39:
      id: 'sgd'
      doc: 'Sgd'
    0x30:
      id: 'miscellaneous'
      doc: 'Miscellaneous'
  trading_category:
    0x32:
      id: 'brokerage'
      doc: 'Brokerage'
    0x34:
      id: 'direct_participant'
      doc: 'Direct Participant'
  data_process_category:
    0x49:
      id: 'normal'
      doc: 'Normal'
    0x44:
      id: 'delete_field'
      doc: 'Delete'
    0x45:
      id: 'end'
      doc: 'End'
  replacement_type:
    0x30:
      id: 'ordinary_order'
      doc: 'Ordinary Order'
    0x31:
      id: 'replacement_order'
      doc: 'Replacement Order'
  change_category:
    0x31:
      id: 'newly_added'
      doc: 'Newly Added'
    0x32:
      id: 'update_current_announcement'
      doc: 'Update Current Announcement'
    0x33:
      id: 'deleted'
      doc: 'Deleted'
  market_data_type:
    0x31:
      id: 'profit_rate'
      doc: 'Profit Rate'
    0x32:
      id: 'price'
      doc: 'Price'
  contract_category:
    0x31:
      id: 'bid'
      doc: 'Bid'
    0x32:
      id: 'ask'
      doc: 'Ask'
    0x33:
      id: 'trading'
      doc: 'Trading'
  sign:
    0x2b:
      id: 'ascended'
      doc: 'Ascended'
    0x20:
      id: 'steadiness'
      doc: 'Steadiness'
    0x2d:
      id: 'declined'
      doc: 'Declined'
  disparate_ratio_sign:
    0x2b:
      id: 'above_zero'
      doc: 'Disparate ratio above 0.'
    0x2d:
      id: 'below_zero'
      doc: 'Disparate ratio below 0.'
    0x20:
      id: 'zero'
      doc: 'Disparate ratio of 0.'
  composition_issue_market_type:
    0x30:
      id: 'kospi'
      doc: 'Including cash, KSP200T00001 and FKSP200T0001.'
    0x31:
      id: 'kosdaq'
      doc: 'Kosdaq'
    0x32:
      id: 'others'
      doc: 'Others'
    0x33:
      id: 'bond'
      doc: 'Bond'
    0x34:
      id: 'futures'
      doc: 'Futures'
    0x35:
      id: 'spot'
      doc: 'Spot'
  otc_derivatives_type:
    0x30:
      id: 'funded'
      doc: 'Funded'
    0x31:
      id: 'unfunded'
      doc: 'Unfunded'
  sensitivity_delta_sign:
    0x2b:
      id: 'positive'
      doc: 'Positive'
    0x2d:
      id: 'negative'
      doc: 'Negative'
    0x20:
      id: 'no_sign'
      doc: 'No Sign'
  sensitivity_gamma_sign:
    0x2b:
      id: 'positive'
      doc: 'Positive'
    0x2d:
      id: 'negative'
      doc: 'Negative'
    0x20:
      id: 'no_sign'
      doc: 'No Sign'
  sensitivity_theta_sign:
    0x2b:
      id: 'positive'
      doc: 'Positive'
    0x2d:
      id: 'negative'
      doc: 'Negative'
    0x20:
      id: 'no_sign'
      doc: 'No Sign'
  sensitivity_vega_sign:
    0x2b:
      id: 'positive'
      doc: 'Positive'
    0x2d:
      id: 'negative'
      doc: 'Negative'
    0x20:
      id: 'no_sign'
      doc: 'No Sign'
  sensitivity_rho_sign:
    0x2b:
      id: 'positive'
      doc: 'Positive'
    0x2d:
      id: 'negative'
      doc: 'Negative'
    0x20:
      id: 'no_sign'
      doc: 'No Sign'
  limit_exhaustion_type:
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'exhaustion'
      doc: 'Exhaustion'
    0x32:
      id: 'newly_designated_to_exhaustion'
      doc: 'Newly Designated To Exhaustion'
    0x33:
      id: 'lift_of_exhaustion'
      doc: 'Lift Of Exhaustion'
  preliminary_order_process_type:
    0x31:
      id: 'normal'
      doc: 'Normal'
    0x32:
      id: 'cancellation'
      doc: 'Cancellation'
  retransmitted_limit_exhaustion_type:
    0x30:
      id: 'normal'
      doc: 'Normal'
    0x31:
      id: 'exceed_limit'
      doc: 'Exceed Limit'
    0x32:
      id: 'addition'
      doc: 'Addition'
    0x33:
      id: 'delete_field'
      doc: 'Delete'
  issue:
    0x31:
      id: 'insert_unit_price'
      doc: 'Insert Unit Price'
    0x32:
      id: 'cancellation_unit_price'
      doc: 'Cancellation Unit Price'
  trading_settlement_type:
    0x32:
      id: 'krx_trading_situation'
      doc: 'Krx Trading Situation'
    0x33:
      id: 'krx_settlement_situation'
      doc: 'Krx Settlement Situation'
    0x39:
      id: 'kosdaq_trading_situation'
      doc: 'Kosdaq Trading Situation'
    0x30:
      id: 'kosdaq_settlement_situation'
      doc: 'Kosdaq Settlement Situation'
    0x35:
      id: 'konex_trading_situation'
      doc: 'Konex Trading Situation'
    0x36:
      id: 'konex_settlement_situation'
      doc: 'Konex Settlement Situation'
  net_bid_quantity_sign:
    0x2b:
      id: 'positive'
      doc: 'Positive'
    0x2d:
      id: 'negative'
      doc: 'Negative'
  net_bid_amount_sign:
    0x2b:
      id: 'positive'
      doc: 'Positive'
    0x2d:
      id: 'negative'
      doc: 'Negative'
  bond_idb_process_category:
    0x49:
      id: 'normal'
      doc: 'Normal'
    0x55:
      id: 'amended'
      doc: 'Amended'
    0x44:
      id: 'cancel'
      doc: 'Cancel'
  bond_idb_trading_category:
    0x42:
      id: 'bid'
      doc: 'Bid'
    0x4f:
      id: 'ask'
      doc: 'Ask'
  bond_idb_type:
    0x31:
      id: 'regularly'
      doc: 'Regularly'
    0x32:
      id: 'announced_through_closing_price'
      doc: 'Announced Through Closing Price'
  clearing_category:
    0x31:
      id: 'today'
      doc: 'Today'
    0x32:
      id: 'next_day'
      doc: 'Next Day'
    0x33:
      id: 'third_day'
      doc: 'Third Day'
    0x34:
      id: 'fourth_day'
      doc: 'Fourth Day'
    0x35:
      id: 'fifth_day'
      doc: 'Fifth Day'
    0x36:
      id: 'sixth_day'
      doc: 'Sixth Day'
    0x37:
      id: 'seventh_day'
      doc: 'Seventh Day'
    0x38:
      id: 'eighth_day'
      doc: 'Eighth Day'
    0x39:
      id: 'other'
      doc: 'Other'
  settlement_type:
    0x31:
      id: 'today'
      doc: 'Today'
    0x32:
      id: 'next_day'
      doc: 'Next Day'
    0x33:
      id: 'plus_3_day'
      doc: 'Plus 3 Day'
    0x34:
      id: 'plus_4_day'
      doc: 'Plus 4 Day'
    0x35:
      id: 'plus_5_day'
      doc: 'Plus 5 Day'
    0x36:
      id: 'plus_6_day'
      doc: 'Plus 6 Day'
    0x37:
      id: 'plus_7_day'
      doc: 'Plus 7 Day'
    0x38:
      id: 'plus_8_day'
      doc: 'Plus 8 Day'
  order_settlement_type:
    0x31:
      id: 'today'
      doc: 'Today'
    0x32:
      id: 'next_day'
      doc: 'Next Day'
    0x33:
      id: 'plus_3_day'
      doc: 'Plus 3 Day'
    0x34:
      id: 'plus_4_day'
      doc: 'Plus 4 Day'
    0x35:
      id: 'plus_5_day'
      doc: 'Plus 5 Day'
    0x36:
      id: 'plus_6_day'
      doc: 'Plus 6 Day'
    0x37:
      id: 'plus_7_day'
      doc: 'Plus 7 Day'
    0x38:
      id: 'plus_8_day'
      doc: 'Plus 8 Day'
    0x39:
      id: 'other'
      doc: 'Other'
  lean_hog_data_type:
    0x44:
      id: 'lean_hog_representative_price_index_message'
      doc: 'Lean hog representative price index, at around 10:00.'
    0x4c:
      id: 'lean_hog_real_time_price_index_message'
      doc: 'Lean hog real-time price index, at one-minute intervals.'
    0x45:
      id: 'lean_hog_closing_price_index_message'
      doc: 'Lean hog closing price index, at around 18:00.'

