PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  sku TEXT NOT NULL UNIQUE,
  category TEXT NOT NULL,
  price INTEGER NOT NULL,
  cost_price INTEGER NOT NULL,
  stock_qty INTEGER NOT NULL DEFAULT 0,
  min_qty INTEGER NOT NULL DEFAULT 1,
  max_daily_qty INTEGER NOT NULL DEFAULT 10,
  supplier_name TEXT NOT NULL,
  supplier_phone TEXT NOT NULL,
  supplier_email TEXT NOT NULL,
  emoji TEXT NOT NULL,
  description TEXT NOT NULL,
  active INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS orders (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  order_ref TEXT NOT NULL UNIQUE,
  customer_name TEXT NOT NULL,
  customer_email TEXT NOT NULL,
  customer_phone TEXT NOT NULL,
  customer_notes TEXT,
  delivery_type TEXT NOT NULL CHECK (delivery_type IN ('delivery', 'pickup')),
  delivery_charge INTEGER NOT NULL DEFAULT 0,
  subtotal_amount INTEGER NOT NULL,
  total_amount INTEGER NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('pending', 'verified', 'accepted', 'paid', 'shipped', 'delivered', 'rejected')),
  payment_provider TEXT,
  payment_link_id TEXT,
  payment_link_url TEXT,
  payment_reference TEXT,
  payment_status TEXT,
  paid_at TEXT,
  ai_risk_score REAL DEFAULT 0,
  ai_recommendation TEXT DEFAULT 'manual_review',
  ai_notes TEXT DEFAULT '',
  shipping_partner TEXT,
  shipping_tracking_id TEXT,
  shipping_eta TEXT,
  shipped_at TEXT,
  delivered_at TEXT,
  rejection_reason TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS order_items (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  order_id INTEGER NOT NULL,
  product_id INTEGER NOT NULL,
  product_name TEXT NOT NULL,
  sku TEXT NOT NULL,
  unit_price INTEGER NOT NULL,
  quantity INTEGER NOT NULL,
  line_total INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE IF NOT EXISTS purchase_orders (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  po_ref TEXT NOT NULL UNIQUE,
  supplier_name TEXT NOT NULL,
  supplier_phone TEXT NOT NULL,
  supplier_email TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('draft', 'sent', 'received')),
  items_json TEXT NOT NULL,
  total_cost INTEGER NOT NULL,
  expected_date TEXT,
  received_at TEXT,
  notes TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS daily_summaries (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  summary_date TEXT NOT NULL UNIQUE,
  total_orders INTEGER NOT NULL,
  total_sales INTEGER NOT NULL,
  verified_orders INTEGER NOT NULL,
  paid_orders INTEGER NOT NULL,
  delivered_orders INTEGER NOT NULL,
  ai_insights_json TEXT NOT NULL,
  low_stock_json TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_products_category ON products(category);
CREATE INDEX IF NOT EXISTS idx_orders_status ON orders(status);
CREATE INDEX IF NOT EXISTS idx_orders_created_at ON orders(created_at);
CREATE INDEX IF NOT EXISTS idx_order_items_order_id ON order_items(order_id);
