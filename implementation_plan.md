# Enterprise ERP SaaS HOReCa - Implementation Plan

## 1. Project Overview
A production-ready Enterprise ERP for the HOReCa sector, managing multi-tenant hierarchies (Group > Company > Site), franchise systems, connected banking, and AI-driven financial forecasting.

## 2. Tech Stack
- **Frontend**: Next.js 14+ (App Router), TypeScript.
- **Backend / Database**: Supabase (PostgreSQL, Auth, Row Level Security).
- **Styling**: Vanilla CSS (CSS Modules) + Lucide Icons.
- **Data Warehouse**: dbt Core for financial modeling.
- **API**: Next.js API Routes (Secure).

## 3. Database Schema (Supabase)
### Multi-Level Hierarchy
- `groups`: Global entity.
- `companies`: Legal entities.
- `establishments`: Physical locations.

### Modules
- `franchise_contracts`: Royalties and compliance.
- `bank_accounts`: Linked accounts.
- `transactions`: Central financial data.
- `inventory`: Multi-site stock levels.
- `suppliers`: Group-wide contracts.

## 4. Development Status

### Phase 1: Foundation & Financial Core (✅ COMPLETED)
- [x] Initialisation Next.js & TypeScript.
- [x] Schéma Supabase & dbt Core (Staging/Marts).
- [x] Middleware dbt & Supabase SSR.
- [x] Dashboard CEO (KPIs Consolidés).
- [x] Multi-Établissements Monitoring.

### Phase 2: Banking & Operations (✅ COMPLETED)
- [x] Module Banque Connectée (Sync UI).
- [x] Module Stocks Globaux (Multi-sites).
- [x] Module Masse Salariale (RH & Staffing IA).
- [x] Module Fournisseurs Enterprise (Prix Groupe).

### Phase 3: Franchise & API (✅ COMPLETED)
- [x] Module Franchise (Royalty Modeling dbt).
- [x] API POS Sécurisée (Sync API Key).
- [x] Documentation API pour développeurs.

### Phase 4: AI & Expansion (✅ COMPLETED)
- [x] Moteur d'IA Predictive (Dossier lib/ai-engine).
- [x] Dashboard IA Prédictive (KPIs & Insights).
- [x] Sécurité Enterprise & RBAC (Schéma RLS Supabase).
- [x] Optimisation expansion géographique.
- [x] Automates de réconciliation bancaire avancés.

## 5. Deployment & Production (🚀 LIVE READY)
- [x] Script de déploiement automatisé (`deploy.sh`).
- [x] Guide de configuration Production (`DEPLOYMENT.md`).
- [x] Validation des variables d'environnement.

## 5. Design System
- **Dark Mode**: Obsidian Deep.
- **Accent**: Emerald & Sapphire.
- **Components**: Glassmorphism cards, interactive tables.

## 6. Current API Endpoint
- **POS Sync**: `/api/v1/pos/sync` (Header: `x-api-key`)
