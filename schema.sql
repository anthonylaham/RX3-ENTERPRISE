-- Enterprise ERP SaaS HOReCa - Database Schema

-- Enable UUID extension
CREATE EXTENSION
IF
  NOT EXISTS "uuid-ossp";

  -- 1. GROUPS (Multi-tenant Root)
  CREATE TABLE groups (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4()
    , name TEXT NOT NULL
    , country TEXT
    , base_currency TEXT DEFAULT 'EUR'
    , created_at TIMESTAMPTZ DEFAULT NOW()
    , updated_at TIMESTAMPTZ DEFAULT NOW()
  );

  -- 2. COMPANIES (Legal Entities)
  CREATE TABLE companies (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4()
    , group_id UUID REFERENCES groups(id)
    ON DELETE CASCADE
    , name TEXT NOT NULL
    , legal_id TEXT
    , -- SIREN/EIN
      vat_number TEXT
    , created_at TIMESTAMPTZ DEFAULT NOW()
  );

  -- 3. ESTABLISHMENTS (Physical Sites)
  CREATE TABLE establishments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4()
    , company_id UUID REFERENCES companies(id)
    ON DELETE CASCADE
    , name TEXT NOT NULL
    , commercial_name TEXT
    , address TEXT
    , timezone TEXT DEFAULT 'Europe/Paris'
    , created_at TIMESTAMPTZ DEFAULT NOW()
  );

  -- 4. FRANCHISE CONTRACTS
  CREATE TABLE franchise_contracts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4()
    , establishment_id UUID REFERENCES establishments(id)
    ON DELETE CASCADE
    , royalty_percentage DECIMAL(5, 2)
    , marketing_fee_percentage DECIMAL(5, 2)
    , start_date DATE
    , end_date DATE
    , status TEXT DEFAULT 'active'
    , -- active, trial, suspended
      compliance_score INTEGER DEFAULT 100
  );

  -- 5. BANK ACCOUNTS
  CREATE TABLE bank_accounts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4()
    , company_id UUID REFERENCES companies(id)
    ON DELETE CASCADE
    , bank_name TEXT
    , account_number TEXT
    , balance DECIMAL(15, 2)
    , currency TEXT DEFAULT 'EUR'
    , last_sync TIMESTAMPTZ
  );

  -- 6. TRANSACTIONS
  CREATE TABLE transactions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4()
    , establishment_id UUID REFERENCES establishments(id)
    ON DELETE CASCADE
    , bank_account_id UUID REFERENCES bank_accounts(id)
    , amount DECIMAL(15, 2) NOT NULL
    , type TEXT
    , -- income, expense
      category TEXT
    , -- Food, Payroll, Rent, etc.
      description TEXT
    , transaction_date DATE DEFAULT CURRENT_DATE
    , created_at TIMESTAMPTZ DEFAULT NOW()
    , is_reconciled BOOLEAN DEFAULT FALSE
  );

  -- 7. RBAC & MULTI-TENANCY
  CREATE TABLE user_roles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4()
    , user_id UUID REFERENCES auth.users(id)
    ON DELETE CASCADE
    , group_id UUID REFERENCES groups(id)
    ON DELETE CASCADE
    , company_id UUID REFERENCES companies(id)
    , -- Null if Group Admin
      role TEXT CHECK (
      role IN (
        'group_admin'
        , 'company_admin'
        , 'establishment_manager'
      )
    )
    , created_at TIMESTAMPTZ DEFAULT NOW()
    , UNIQUE(user_id, group_id)
  );

  -- 8. POLICIES & RLS
  ALTER TABLE groups
  ENABLE ROW LEVEL
  SECURITY;
  ALTER TABLE companies
  ENABLE ROW LEVEL
  SECURITY;
  ALTER TABLE establishments
  ENABLE ROW LEVEL
  SECURITY;
  ALTER TABLE transactions
  ENABLE ROW LEVEL
  SECURITY;

  -- Helper function to get user group
  CREATE OR REPLACE FUNCTION get_user_group()
  RETURNS UUID AS $ $
  SELECT
    group_id
  FROM
    user_roles
  WHERE
    user_id = auth.uid()
  LIMIT
    1;
  $ $
  LANGUAGE sql STABLE;

  CREATE POLICY group_access
  ON groups
  USING (id = get_user_group());
  CREATE POLICY company_access
  ON companies
  USING (group_id = get_user_group());
  CREATE POLICY establishment_access
  ON establishments
  USING (
    company_id IN (
      SELECT
        id
      FROM
        companies
      WHERE
        group_id = get_user_group()
    )
  );
  CREATE POLICY transaction_access
  ON transactions
  USING (
    establishment_id IN (
      SELECT
        id
      FROM
        establishments
      WHERE
        company_id IN (
          SELECT
            id
          FROM
            companies
          WHERE
            group_id = get_user_group()
        )
    )
  );

  -- 9. LOGGING & MONITORING
  CREATE TABLE system_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4()
    , level TEXT CHECK (level IN ('info', 'warning', 'error', 'critical'))
    , module TEXT
    , -- e.g., 'AI_ENGINE', 'POS_API', 'BANKING'
      message TEXT
    , details JSONB
    , user_id UUID DEFAULT auth.uid()
    , group_id UUID
    , created_at TIMESTAMPTZ DEFAULT NOW()
  );

  ALTER TABLE system_logs
  ENABLE ROW LEVEL
  SECURITY;
  CREATE POLICY log_access
  ON system_logs
  USING (group_id = get_user_group());