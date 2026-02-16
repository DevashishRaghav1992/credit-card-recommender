-- Seed Data for Indian Credit Cards

-- Helper function to get card UUID by name (if running incrementally)
-- For this seed, we will use hardcoded UUIDs or rely on generation and just insert.
-- We will use a DO block to insert features and rules linked to the cards.

DO $$
DECLARE
  card_millennia UUID;
  card_sbi_cb UUID;
  card_axis_ace UUID;
  card_ama_icici UUID;
  card_regalia UUID;
  card_plat_travel UUID;
  card_flipkart_axis UUID;
  card_hsbc_cb UUID;
  card_sc_ultimate UUID;
  card_idfc_wealth UUID;
BEGIN

  -- 1. HDFC Millennia
  INSERT INTO public.credit_cards (name, bank, annual_fee, waive_off_amount, image_url)
  VALUES ('Millennia Credit Card', 'HDFC Bank', 1000, 100000, 'https://www.hdfcbank.com/content/api/contentstream-id/723fb80a-2dde-42a3-9793-7ae1be57c87f/01b47ff0-0c4a-4e2a-bdd4-70679c29373f/Footer/Resource/Learning%20Centre/Pay/How%20to%20get%20Millennia%20Credit%20Card/Millennia-Credit-Card-M.jpg')
  RETURNING id INTO card_millennia;

  INSERT INTO public.reward_rules (card_id, category, reward_type, reward_rate, max_cap, spend_unit, points_value_in_inr) VALUES
  (card_millennia, 'online_shopping', 'cashback', 5.0, 1000, 100, 1.0), -- Amazon, Flipkart etc.
  (card_millennia, 'wallet_load', 'cashback', 1.0, 1000, 100, 1.0),
  (card_millennia, 'all_other', 'cashback', 1.0, 1000, 100, 1.0);

  -- 2. SBI Cashback
  INSERT INTO public.credit_cards (name, bank, annual_fee, waive_off_amount, image_url)
  VALUES ('Cashback SBI Card', 'SBI Card', 999, 200000, 'https://www.sbicard.com/sbi-card-en/assets/media/images/personal/credit-cards/shopping/cashback-sbi-card/card-face.jpg')
  RETURNING id INTO card_sbi_cb;

  INSERT INTO public.reward_rules (card_id, category, reward_type, reward_rate, max_cap, spend_unit, points_value_in_inr) VALUES
  (card_sbi_cb, 'online_shopping', 'cashback', 5.0, 5000, 100, 1.0),
  (card_sbi_cb, 'all_other', 'cashback', 1.0, NULL, 100, 1.0);

  -- 3. Axis Ace
  INSERT INTO public.credit_cards (name, bank, annual_fee, waive_off_amount, image_url)
  VALUES ('ACE Credit Card', 'Axis Bank', 499, 200000, 'https://www.axisbank.com/images/default-source/revamp-new/cards/credit-cards/ace-credit-card.jpg')
  RETURNING id INTO card_axis_ace;

  INSERT INTO public.reward_rules (card_id, category, reward_type, reward_rate, max_cap, spend_unit, points_value_in_inr) VALUES
  (card_axis_ace, 'upi', 'cashback', 2.0, NULL, 100, 1.0), -- Via GPay
  (card_axis_ace, 'utilities', 'cashback', 5.0, NULL, 100, 1.0), -- Via GPay
  (card_axis_ace, 'all_other', 'cashback', 1.5, NULL, 100, 1.0); -- Reduced to 1.5% recently? Checking logic later.

  -- 4. Amazon Pay ICICI
  INSERT INTO public.credit_cards (name, bank, annual_fee, waive_off_amount, image_url)
  VALUES ('Amazon Pay ICICI Credit Card', 'ICICI Bank', 0, 0, 'https://www.icicibank.com/content/dam/icicibank/india/managed-assets/images/personal-banking/cards/credit-cards/amazon-pay/amazon-pay-credit-card-new.png')
  RETURNING id INTO card_ama_icici;

  INSERT INTO public.reward_rules (card_id, category, reward_type, reward_rate, max_cap, spend_unit, points_value_in_inr) VALUES
  (card_ama_icici, 'online_shopping', 'cashback', 5.0, NULL, 100, 1.0), -- For Prime members (simplified)
  (card_ama_icici, 'dining', 'cashback', 2.0, NULL, 100, 1.0),
  (card_ama_icici, 'dravel', 'cashback', 2.0, NULL, 100, 1.0),
  (card_ama_icici, 'all_other', 'cashback', 1.0, NULL, 100, 1.0);

  -- 5. HDFC Regalia Gold
  INSERT INTO public.credit_cards (name, bank, annual_fee, waive_off_amount, image_url)
  VALUES ('Regalia Gold Credit Card', 'HDFC Bank', 2500, 300000, 'https://www.hdfcbank.com/content/api/contentstream-id/723fb80a-2dde-42a3-9793-7ae1be57c87f/222d4f82-3e2e-4045-9276-8ba067e23a43/Personal/Pay/Cards/Credit%20Card/Regalia%20Gold%20Credit%20Card/Regalia-Gold-Credit-Card-187x118.png')
  RETURNING id INTO card_regalia;

  -- 4 Reward Points per 150. (2.66%)
  -- Marks and Spencer, Myntra, Reliance Digital, Nykaa - 5x (13.3%)
  INSERT INTO public.reward_rules (card_id, category, reward_type, reward_rate, max_cap, spend_unit, points_value_in_inr) VALUES
  (card_regalia, 'online_shopping', 'points', 20.0, NULL, 150, 0.20), -- Approx blend for select merchants
  (card_regalia, 'all_other', 'points', 4.0, NULL, 150, 0.20);

  -- 6. Amex Platinum Travel
  INSERT INTO public.credit_cards (name, bank, annual_fee, waive_off_amount, image_url)
  VALUES ('Platinum Travel Credit Card', 'American Express', 3500, 0, 'https://www.americanexpress.com/content/dam/amex/in/credit-cards/platinum-travel/platinum-travel-credit-card-480x304.png')
  RETURNING id INTO card_plat_travel;

  -- Milestone based mostly. Base: 1 pt per 50. (2%)
  INSERT INTO public.reward_rules (card_id, category, reward_type, reward_rate, max_cap, spend_unit, points_value_in_inr) VALUES
  (card_plat_travel, 'all_other', 'points', 1.0, NULL, 50, 0.50); -- Value varies

  -- 7. Flipkart Axis
  INSERT INTO public.credit_cards (name, bank, annual_fee, waive_off_amount, image_url)
  VALUES ('Flipkart Axis Bank Credit Card', 'Axis Bank', 500, 200000, 'https://www.axisbank.com/images/default-source/revamp-new/cards/credit-cards/flipkart-axis-bank-credit-card.jpg')
  RETURNING id INTO card_flipkart_axis;

  INSERT INTO public.reward_rules (card_id, category, reward_type, reward_rate, max_cap, spend_unit, points_value_in_inr) VALUES
  (card_flipkart_axis, 'online_shopping', 'cashback', 5.0, NULL, 100, 1.0), -- Flipkart
  (card_flipkart_axis, 'travel', 'cashback', 4.0, NULL, 100, 1.0), -- Cleartrip etc
  (card_flipkart_axis, 'all_other', 'cashback', 1.5, NULL, 100, 1.0);

  -- 8. HSBC Cashback
  INSERT INTO public.credit_cards (name, bank, annual_fee, waive_off_amount, image_url)
  VALUES ('HSBC Cashback Credit Card', 'HSBC', 999, 200000, 'https://www.hsbc.co.in/content/dam/hsbc/in/images/cards/hsbc-cashback-credit-card-400x250.jpg')
  RETURNING id INTO card_hsbc_cb;

  INSERT INTO public.reward_rules (card_id, category, reward_type, reward_rate, max_cap, spend_unit, points_value_in_inr) VALUES
  (card_hsbc_cb, 'dining', 'cashback', 10.0, 1000, 100, 1.0),
  (card_hsbc_cb, 'grocery', 'cashback', 10.0, 1000, 100, 1.0), -- Capped together usually 1k
  (card_hsbc_cb, 'food_delivery', 'cashback', 10.0, 1000, 100, 1.0),
  (card_hsbc_cb, 'all_other', 'cashback', 1.5, NULL, 100, 1.0);

  -- 9. SC Ultimate
  INSERT INTO public.credit_cards (name, bank, annual_fee, waive_off_amount, image_url)
  VALUES ('Ultimate Credit Card', 'Standard Chartered', 5000, 0, 'https://www.sc.com/in/content/images/in-ultimate-card-new.jpg')
  RETURNING id INTO card_sc_ultimate;

  -- 5 points per 150. 1 pt = 1 Re. (3.33%)
  INSERT INTO public.reward_rules (card_id, category, reward_type, reward_rate, max_cap, spend_unit, points_value_in_inr) VALUES
  (card_sc_ultimate, 'all_other', 'points', 5.0, NULL, 150, 1.0);

  -- 10. IDFC First Wealth
  INSERT INTO public.credit_cards (name, bank, annual_fee, waive_off_amount, image_url)
  VALUES ('FIRST Wealth Credit Card', 'IDFC FIRST Bank', 0, 0, 'https://www.idfcfirstbank.com/content/dam/idfcfirstbank/images/personal-banking/credit-cards/wealth-credit-card/wealth-card-image.png')
  RETURNING id INTO card_idfc_wealth;

  -- Dynamic... Base 1x = 1 pt per 100. 1 pt = 0.25. (0.25%)
  -- 10x > 30k spend. 6x online. 3x offline.
  -- Simplified high spender view:
  INSERT INTO public.reward_rules (card_id, category, reward_type, reward_rate, max_cap, spend_unit, points_value_in_inr) VALUES
  (card_idfc_wealth, 'online_shopping', 'points', 6.0, NULL, 100, 0.25),
  (card_idfc_wealth, 'all_other', 'points', 3.0, NULL, 100, 0.25);

END $$;
