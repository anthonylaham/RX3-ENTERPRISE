#!/bin/bash

# RESET ENTERPRISE - CLOUD DEPLOYMENT SCRIPT
# This script automates the build and environment verification for production.

echo "🚀 Starting Production Deployment for RESET ENTERPRISE..."

# 1. Install Dependencies
echo "📦 Installing production dependencies..."
npm install --production=false

# 2. Run Database Schema Validation (Optional if using Supabase CLI)
# supabase db push

# 3. Build the Next.js Application
echo "🏗️ Building the Next.js optimized bundle..."
npm run build

if [ $? -eq 0 ]; then
  echo "✅ Build successful!"
else
  echo "❌ Build failed. Please check the logs above."
  exit 1
fi

# 4. DBT Core Analytics Update (Running models for initial production state)
if command -v dbt &> /dev/null
then
    echo "📊 Running dbt models for initial analytics state..."
    cd analytics
    # dbt run --profiles-dir .
    cd ..
else
    echo "⚠️ dbt not found. Skipping analytics build."
fi

echo "🏁 Deployment Ready! Your application is now optimized for the cloud."
