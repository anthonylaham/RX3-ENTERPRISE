# 🚀 GUIDE DE PASSATION FINAL - RX3 ENTERPRISE

Bienvenue dans le futur de la gestion HoReCa multi-entités. Ce document récapitule l'architecture, les fonctionnalités et les procédures de maintenance de la plateforme **RX3 ENTERPRISE**.

---

## 🏗️ 1. Architecture Technique
La plateforme est conçue pour l'échelle (scale) et la haute disponibilité.

*   **Frontend** : Next.js 14+ (App Router), TypeScript, CSS Modules (Glassmorphism design).
*   **Backend & DB** : Supabase (PostgreSQL) avec **Row Level Security (RLS)** pour un isolement total des données (Multi-tenancy).
*   **Data Pipeline** : dbt Core pour la transformation des données et le calcul des KPIs financiers complexes.
*   **Intelligence Artificielle** : Moteurs custom (`src/lib/ai-engine.ts`) pour les prévisions de Cash Flow et l'optimisation géographique.
*   **Monitoring** : Système centralisé de logs et de **Self-Healing** (Auto-réparation).

---

## 🛡️ 2. Multi-Tenancy & Sécurité
Le schéma de base de données (`schema.sql`) implémente une hiérarchie stricte :
1.  **Group** (Le compte client principal).
2.  **Company** (Les entités légales).
3.  **Establishment** (Les restaurants/sites physiques).

**Sécurité :** Un utilisateur `company_admin` ne peut JAMAIS voir les données d'une autre entreprise du même groupe grâce aux politiques SQL RLS injectées au niveau moteur.

---

## 🧠 3. Modules Métier (Points Clés)

### 📊 Analytics & BI
*   **Data Warehouse** : Connecté aux modèles dbt (`fct_daily_financials`).
*   **Insights IA** : Analyse automatique de la saisonnalité et des corrélations fournisseurs.

### 🏦 Banque & Réconciliation IA
*   **Sync Auto** : Flux bancaires en temps réel.
*   **Moteur de Matching** : Algorithme de rapprochement avec score de confiance (`lib/reconciliation-engine.ts`).

### 📦 Stocks Globaux
*   **Multi-sites** : Vision consolidée des stocks.
*   **Flux** : Gestion des transferts inter-sites et commandes groupées.

### 🌍 Expansion IA
*   **Heatmap** : Visualisation des zones d'opportunités globales (Dubai, Singapore, Paris).
*   **Projection** : Calculateur de CA potentiel avant ouverture de site.

---

## 🤖 4. Système de "Self-Healing"
C'est le cœur de la résilience de la plateforme. 

*   **Logger Central (`src/lib/logger.ts`)** : Capture tous les événements.
*   **Alerte Critique** : Envoie une notification immédiate lors d'un crash.
*   **Auto-Réparation (`src/lib/self-healing.ts`)** : 
    *   **IA** : Hot-reboot du moteur matriciel.
    *   **Bank** : Rafraîchissement automatique des tokens API.
    *   **Stock** : Réconciliation forcée en cas de dérive d'inventaire.

---

## 🚀 5. Déploiement & Maintenance

### Pré-requis
1.  Variables d'environnement : `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`.
2.  Base de données : Exécuter `schema.sql` sur l'instance Supabase.

### Commandes
*   `npm run dev` : Lancer le développement local.
*   `npm run build` : Compiler pour la production (Vercel/Docker).
*   `dbt run` : Mettre à jour les cubes analytiques.

---

## 🔮 6. Roadmap Future
*   **App Mobile Native** : Version Lite pour les managers de terrain (React Native).
*   **IA Générative** : Agent conversationnel pour interroger ses chiffres en langage naturel ("RX3, quel est mon besoin de trésorerie pour Lyon lundi ?").
*   **Blockchain Payroll** : Paiement des extras et contrats intelligents (Smart Contracts) pour la franchise.

---

**RX3 ENTERPRISE** n'est pas qu'un logiciel, c'est un système immunitaire pour votre business. 

*Fait avec passion par Antigravity - Février 2026*
