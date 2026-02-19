# RX3 Enterprise POS API Documentation

## Overview
The RX3 Enterprise POS API allows external Point of Sale systems to synchronize transaction data in real-time with the central ERP.

## Base URL
`https://your-app-url.com/api/v1`

## Security
All requests MUST include an API Key in the headers.

**Header Name:** `x-api-key`
**Secret:** (Defined in your `.env.local` as `POS_API_SECRET`)

---

## 1. Sync Transactions
Ingests multiple transactions for a specific establishment.

**Endpoint:** `POST /pos/sync`

### Request Body (JSON)
```json
{
  "establishment_id": "UUID-OF-THE-SITE",
  "transactions": [
    {
      "amount": 45.50,
      "type": "income",
      "category": "Food",
      "description": "Invoice #4402",
      "date": "2026-02-13"
    },
    {
      "amount": 12.00,
      "type": "income",
      "category": "Boissons",
      "description": "Invoice #4403",
      "date": "2026-02-13"
    }
  ]
}
```

### Response (200 OK)
```json
{
  "success": true,
  "count": 2,
  "message": "2 transactions synced successfully"
}
```

---

## 2. Health Check
Checks API status.

**Endpoint:** `GET /pos/sync`

### Response (200 OK)
```json
{
  "status": "online",
  "api": "RX3_POS_CONNECTED_V1",
  "endpoint": "/api/v1/pos/sync"
}
```

---

## 3. Monitoring & Error Tracking
All syncing activities and errors are logged in the **Enterprise System Logs**. 
If a sync fails, the error details (payload, reason) are captured to allow Group Admins to debug and re-run syncing if necessary.
