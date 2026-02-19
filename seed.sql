-- SEED DATA FOR RESET ENTERPRISE
-- Run this in Supabase SQL Editor to populate initial data

-- Insert a Group
INSERT INTO
  groups (id, name, country, base_currency)
VALUES
  (
    uuid_generate_v4()
    , 'RESET GLOBAL HOLDING'
    , 'France'
    , 'EUR'
  ) RETURNING id;

-- Use the returned CID to insert a Company (Assuming id from above)
-- For the sake of this script, let's use a fixed temporary ID if needed or just use subqueries
INSERT INTO
  companies (group_id, name, legal_id, vat_number)
SELECT
  id
  , 'RESET OPERATIONAL SAS'
  , '123456789'
  , 'FR123456789'
FROM
  groups
LIMIT
  1;

-- Insert Establishments
INSERT INTO
  establishments (company_id, name, commercial_name, address, timezone)
SELECT
  id
  , 'Paris 08'
  , 'L''Escale Paris 08'
  , '8 Rue du Faubourg Saint-Honoré, 75008 Paris'
  , 'Europe/Paris'
FROM
  companies
LIMIT
  1;

INSERT INTO
  establishments (company_id, name, commercial_name, address, timezone)
SELECT
  id
  , 'Lyon 02'
  , 'Bistrot Lyon Bellecour'
  , 'Pl. Bellecour, 69002 Lyon'
  , 'Europe/Paris'
FROM
  companies
LIMIT
  1;

-- Insert Bank Accounts
INSERT INTO
  bank_accounts (company_id, bank_name, account_number, balance)
SELECT
  id
  , 'BNP Paribas'
  , 'FR76 3000 4000 0001 2345 6789 012'
  , 1240500.00
FROM
  companies
LIMIT
  1;

-- Insert Sample Transactions
INSERT INTO
  transactions (
    establishment_id
    , amount
    , type
    , category
    , description
    , transaction_date
  )
SELECT
  id
  , 12500.00
  , 'income'
  , 'Revenus'
  , 'Ventes POS Journée 13/02'
  , CURRENT_DATE
FROM
  establishments
WHERE
  name = 'Paris 08';

INSERT INTO
  transactions (
    establishment_id
    , amount
    , type
    , category
    , description
    , transaction_date
  )
SELECT
  id
  , -4200.00
  , 'expense'
  , 'Achats Food'
  , 'Commande Metro #A882'
  , CURRENT_DATE
FROM
  establishments
WHERE
  name = 'Paris 08';