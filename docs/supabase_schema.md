# Supabase Schema

The base schema is defined in:

- `supabase/migrations/20260512_000001_landlordos_foundation.sql`

## Covered tables

- `landlord_profiles`
- `properties`
- `rental_units`
- `tenants`
- `leases`
- `maintenance_tickets`
- `ticket_attachments`
- `ticket_comments`
- `documents`
- `cost_records`
- `activity_log`
- `ai_drafts`
- `contractors`
- `tenant_invites`
- `notifications`

## Core design rules

- every landlord-owned row has `landlord_id`
- every landlord-owned table has RLS enabled
- authenticated users only access their own rows
- status/date indexes are present for operational filters
- `updated_at` is maintained by trigger

## Future additions

- materialized dashboard views
- storage policies for private documents
- invite redemption flow
- contractor and tenant role-specific policies
