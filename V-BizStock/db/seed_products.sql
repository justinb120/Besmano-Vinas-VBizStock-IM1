
INSERT INTO category (category_name) VALUES
  ('Beverages'), ('Canned Goods'), ('Instant Noodles'), ('Snacks'),
  ('Personal Care'), ('Household'), ('Condiments')
ON CONFLICT DO NOTHING;

INSERT INTO product (category_id, product_name, sku, unit_price, cost_price, reorder_level, stock_quantity, status)
SELECT c.category_id, v.name, v.sku, v.price, v.cost, v.reorder, v.stock, v.status
FROM (VALUES
  ('Beverages',       'Nescafe 3-in-1 Original 30g',   'BEV-001',  8.00,   6.50, 40, 120, 'active'),
  ('Beverages',       'Coca-Cola 1.5L',                'BEV-002', 78.00,  66.00, 12,  24, 'active'),
  ('Beverages',       'Bottled Water 500ml',           'BEV-003', 15.00,  10.00, 30,  96, 'active'),
  ('Beverages',       'Milo Sachet 24g',               'BEV-004',  9.00,   7.20, 40,  18, 'active'),
  ('Canned Goods',    'Argentina Corned Beef 150g',    'CAN-001', 38.00,  31.00, 15,  42, 'active'),
  ('Canned Goods',    '555 Sardines in Tomato 155g',   'CAN-002', 24.00,  19.50, 20,  60, 'active'),
  ('Canned Goods',    'Ligo Sardines Green 155g',      'CAN-003', 25.00,  20.00, 20,   8, 'active'),
  ('Instant Noodles', 'Lucky Me Pancit Canton Original','NOO-001', 17.00,  13.50, 30, 150, 'active'),
  ('Instant Noodles', 'Lucky Me Beef Mami 55g',        'NOO-002', 14.00,  11.00, 30,  72, 'active'),
  ('Instant Noodles', 'Nissin Cup Noodles Seafood',    'NOO-003', 32.00,  26.00, 12,   0, 'inactive'),
  ('Snacks',          'Piattos Cheese 40g',            'SNK-001', 20.00,  16.00, 24,  48, 'active'),
  ('Snacks',          'Nova Multigrain Chips 78g',     'SNK-002', 28.00,  22.50, 20,  33, 'active'),
  ('Snacks',          'Skyflakes Crackers Pack',       'SNK-003', 11.00,   8.50, 40,  90, 'active'),
  ('Personal Care',   'Safeguard Soap 85g',            'PER-001', 36.00,  29.00, 20,  55, 'active'),
  ('Personal Care',   'Palmolive Shampoo Sachet 12ml', 'PER-002',  7.00,   5.00, 60, 200, 'active'),
  ('Household',       'Surf Powder Detergent 66g',     'HOU-001', 12.00,   9.00, 40,  15, 'active'),
  ('Household',       'Joy Dishwashing Liquid 250ml',  'HOU-002', 58.00,  47.00, 10,  26, 'active'),
  ('Condiments',      'Datu Puti Soy Sauce 385ml',     'CON-001', 24.00,  19.00, 15,  38, 'active'),
  ('Condiments',      'Silver Swan Vinegar 385ml',     'CON-002', 22.00,  17.50, 15,  36, 'active'),
  ('Condiments',      'Iodized Rock Salt 500g',        'CON-003', 14.00,  10.50, 20,  44, 'active')
) AS v(cat, name, sku, price, cost, reorder, stock, status)
JOIN category c ON c.category_name = v.cat
ON CONFLICT DO NOTHING;
