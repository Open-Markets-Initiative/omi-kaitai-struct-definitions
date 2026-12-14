# ---------------------------------------------------------------------
# Kaitai struct definition for: Bitnomial BitnomialExchange Pricefeed Btp v4
#
# Protocol:
#   Organization: Bitnomial
#   Protocol: Pricefeed
#   Encoding: Bitnomial Transfer Protocol
#   Version: 4
#   Date: 12/11/2026
#   Specification: overview.html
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
  id: bitnomial_bitnomialexchange_pricefeed_btp_v4
  title: Bitnomial BitnomialExchange Pricefeed Btp v4
  license: MIT-0
  endian: le

doc: 'Bitnomial Bitnomial Exchange Pricefeed Btp v4'
doc-ref: https://bitnomial.com/exchange/docs/

seq:
  - id: btp_header
    type: btp_header_struct
    doc: 'Btp header, carried by every message: it describes how the body is encoded'
  - id: payload
    size: btp_header.body_length
    type:
      switch-on: btp_header.body_encoding
      cases:
        '"PF"': pricefeed_body
        '"LG"': login_body
        '"MS"': market_state_message
        '"DN"': disconnect_message

types:
  btp_header_struct:
    seq:
      - id: protocol_id
        type: str
        size: 2
        encoding: ASCII
        doc: 'ASCII string BT for Bitnomial Transfer Protocol'
      - id: version
        type: u2
        doc: 'Btp protocol version, set in the Login message and used by every later message of the connection'
      - id: sequence_id
        type: u4
        doc: 'Monotonically incremented message number per sender, sequentially identifying each message in a single direction of a connection, starting at 1 for disambiguation with NULL; a heartbeat always carries 0'
      - id: body_encoding
        type: str
        size: 2
        encoding: ASCII
        doc: 'ASCII string for body encoding, describing how to parse the body of the message'
      - id: body_length
        type: u2
        doc: 'Length, in bytes, of the following message body'
  pricefeed_body:
    seq:
      - id: pricefeed_message_type
        type: u1
        enum: pricefeed_message_type
        doc: 'Pricefeed message type, the character every Pricefeed message opens with'
      - id: pricefeed_message
        type:
          switch-on: pricefeed_message_type
          cases:
            'pricefeed_message_type::subscribe': subscribe
            'pricefeed_message_type::unsubscribe': unsubscribe
            'pricefeed_message_type::list_products_request': list_products_request
            'pricefeed_message_type::product_listing': product_listing
            'pricefeed_message_type::product_listing_end': product_listing_end
            'pricefeed_message_type::trade': trade
            'pricefeed_message_type::level': level
            'pricefeed_message_type::book': book
            'pricefeed_message_type::block_trade': block_trade
  subscribe:
    seq:
      - id: num_product_ids
        type: u4
        doc: 'Number of product IDs that follow'
      - id: product_ids
        type: u8
        repeat: expr
        repeat-expr: num_product_ids
        doc: 'Product IDs to subscribe to'
  unsubscribe:
    seq:
      - id: num_product_ids
        type: u4
        doc: 'Number of product IDs that follow'
      - id: product_ids
        type: u8
        repeat: expr
        repeat-expr: num_product_ids
        doc: 'Product IDs to subscribe to'
  list_products_request:
    seq:
      - id: list_products_id
        type: u8
        doc: 'Listing ID from customer, echoed on every reply message'
  product_listing:
    seq:
      - id: list_products_id
        type: u8
        doc: 'Listing ID from customer, echoed on every reply message'
      - id: product_id
        type: u8
        doc: 'Product ID'
  product_listing_end:
    seq:
      - id: list_products_id
        type: u8
        doc: 'Listing ID from customer, echoed on every reply message'
      - id: product_count
        type: u4
        doc: 'Number of product IDs that follow'
  trade:
    seq:
      - id: ack_id
        type: u8
        doc: 'Ack ID'
      - id: product_id
        type: u8
        doc: 'Product ID'
      - id: taker_side
        type: u1
        enum: taker_side
        doc: 'Taker side: `B` = bid, `A` = ask'
      - id: price
        type: s8
        doc: 'Price in ticks'
      - id: quantity
        type: u4
        doc: 'Quantity'
  level:
    seq:
      - id: ack_id
        type: u8
        doc: 'Ack ID'
      - id: product_id
        type: u8
        doc: 'Product ID'
      - id: side
        type: u1
        enum: side
        doc: 'Side: `B` = bid, `A` = ask'
      - id: price
        type: s8
        doc: 'Price in ticks'
      - id: quantity
        type: u4
        doc: 'Quantity'
  book:
    seq:
      - id: last_ack_id
        type: u8
        doc: 'Last ackId'
      - id: product_id
        type: u8
        doc: 'Product ID'
      - id: len_bid_levels
        type: u4
        doc: 'Number of bytes for bid levels'
      - id: bid_levels
        type: bid_levels_entries
        size: len_bid_levels
        doc: 'See Book Level: One price level of a book snapshot side'
      - id: len_ask_levels
        type: u4
        doc: 'Number of bytes for ask levels'
      - id: ask_levels
        type: ask_levels_entries
        size: len_ask_levels
        doc: 'See Book Level: One price level of a book snapshot side'
  bid_levels:
    seq:
      - id: price
        type: s8
        doc: 'Price in ticks'
      - id: quantity
        type: u4
        doc: 'Quantity'
  ask_levels:
    seq:
      - id: price
        type: s8
        doc: 'Price in ticks'
      - id: quantity
        type: u4
        doc: 'Quantity'
  block_trade:
    seq:
      - id: ack_id
        type: u8
        doc: 'Ack ID'
      - id: product_id
        type: u8
        doc: 'Product ID'
      - id: price
        type: s8
        doc: 'Price in ticks'
      - id: quantity
        type: u4
        doc: 'Quantity'
  login_body:
    seq:
      - id: login_message_type
        type: u1
        enum: login_message_type
        doc: 'Login message type, the character every Login message opens with'
      - id: login_message
        type:
          switch-on: login_message_type
          cases:
            'login_message_type::login_request': login_request
            'login_message_type::logout_request': logout_request
            'login_message_type::login_logout_reject': login_logout_reject
  login_request:
    seq:
      - id: connection_id
        type: u8
        doc: 'Connection ID'
      - id: auth_token
        size: 32
        doc: 'Shared secret'
      - id: heartbeat_interval
        type: u1
        doc: 'Heartbeat interval in seconds. If the heartbeat interval is less than or equal to 5 seconds, a default value of 30 seconds will be used instead'
  logout_request:
    seq:
      - id: persist_orders
        type: str
        size: 1
        encoding: ASCII
        doc: 'Cancel-on-disconnect is default (unused, reserved)'
  login_logout_reject:
    seq:
      - id: reject_reason
        type: u1
        enum: reject_reason
        doc: 'See Login/out Reject Reason'
  market_state_message:
    seq:
      - id: market_state
        type: u1
        enum: market_state
        doc: 'See Market State Code'
      - id: ack_id
        type: u8
        doc: 'Ack ID'
      - id: product_id
        type: u8
        doc: 'Product ID'
  disconnect_message:
    seq:
      - id: disconnect_reason
        type: u1
        enum: disconnect_reason
        doc: 'See Disconnect Reason'
      - id: expected_sequence_id
        type: u4_nullable
        doc: 'Sequence ID expected to see next, `NULL` if not a sequence ID fault. Nullable, No Value = 0'
      - id: actual_sequence_id
        type: u4_nullable
        doc: 'Sequence ID actually received, `NULL` if not a sequence ID fault. Nullable, No Value = 0'
  bid_levels_entries:
    seq:
      - id: entries
        type: bid_levels
        repeat: eos
  ask_levels_entries:
    seq:
      - id: entries
        type: ask_levels
        repeat: eos
  u4_nullable:
    seq:
      - id: value
        type: u4
    instances:
      is_null:
        value: value == 0

enums:
  pricefeed_message_type:
    0x53:
      id: 'subscribe'
      doc: 'Subscribe (BTP version 4 onward): adds the products to the session''s subscription set; the first Subscribe narrows the session from the all-products default to exactly the requested set. Each product newly added is answered with its current market state and a fresh book snapshot'
    0x55:
      id: 'unsubscribe'
      doc: 'Unsubscribe (BTP version 4 onward): removes the products from the session''s subscription set; never sends a snapshot'
    0x41:
      id: 'subscribe_all'
      doc: 'Subscribe All (BTP version 4 onward): returns the session to the all-products state'
    0x51:
      id: 'list_products_request'
      doc: 'List Products request (BTP version 4 onward): asks for the products currently available for subscription, answered with one Product Listing per product and a Product Listing End'
    0x50:
      id: 'product_listing'
      doc: 'Product Listing (BTP version 4 onward): one per available product in reply to a List Products request'
    0x45:
      id: 'product_listing_end'
      doc: 'Product Listing End (BTP version 4 onward): terminates the reply to a List Products request'
    0x54:
      id: 'trade'
      doc: 'Trade. Customers are not expected to mutate the book upon a trade: each is accompanied by the level updates that do, and trade updates from a match event are sent before them'
    0x4c:
      id: 'level'
      doc: 'Level update: the current quantity at the respective price level, a cleared level a zero quantity'
    0x42:
      id: 'book'
      doc: 'Book snapshot: only the top 10 levels on each side are generated, and Level updates are not sent for a level out of that scope'
    0x58:
      id: 'block_trade'
      doc: 'Block Trade: very similar to a Trade except that it does not have takerSide and does not interact with the book'
  taker_side:
    0x42:
      id: 'bid'
      doc: 'bid'
    0x41:
      id: 'ask'
      doc: 'ask'
  side:
    0x42:
      id: 'bid'
      doc: 'bid'
    0x41:
      id: 'ask'
      doc: 'ask'
  login_message_type:
    0x4c:
      id: 'login_request'
      doc: 'Login request. The Bitnomial trading system requires a Connection to be provisioned in order to login; ConnectionIDs are provided as a hex-encoded byte string that must be converted into a single uint64, and AuthTokens as hex-encoded byte strings'
    0x4b:
      id: 'logout_request'
      doc: 'Logout request'
    0x41:
      id: 'login_logout_ack'
      doc: 'Login/out reply: the login or logout is acknowledged'
    0x52:
      id: 'login_logout_reject'
      doc: 'Login/out reply: the login or logout is rejected'
  reject_reason:
    1:
      id: 'no_request_received'
      doc: 'No request received, didn''t receive a login within 1 s'
    2:
      id: 'unauthorized'
      doc: 'Unauthorized'
    3:
      id: 'already_logged_in'
      doc: 'Already logged in'
    4:
      id: 'bad_protocol_version'
      doc: 'Bad protocol version'
  market_state:
    0x4f:
      id: 'open'
      doc: 'Open: new orders and cancels can be submitted, matches are possible'
    0x48:
      id: 'halt'
      doc: 'Halt: the market is paused, the book is persisted, cancels are allowed but new orders and matches are not'
    0x43:
      id: 'close'
      doc: 'Close: the market has been closed, no new orders are allowed, and the book has been cleared'
  disconnect_reason:
    1:
      id: 'sequence_id_fault'
      doc: 'Sequence ID fault'
    2:
      id: 'heartbeat_fault'
      doc: 'Heartbeat fault'
    3:
      id: 'unused_reserved'
      doc: 'Unused (reserved)'
    4:
      id: 'messaging_rate_exceeded_reserved'
      doc: 'Messaging rate exceeded (reserved)'
    5:
      id: 'failed_to_parse_message'
      doc: 'Failed to parse message'

