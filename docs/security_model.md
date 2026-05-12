# Security Model

## Client rules

- Flutter may use `SUPABASE_ANON_KEY`
- Flutter must never use `SERVICE_ROLE_KEY`
- the client must not bypass RLS assumptions
- tenant data should not be logged or dumped to console

## Supabase RLS plan

- all landlord-owned tables are protected by `landlord_id = auth.uid()`
- landlord profiles are owned by the signed-in auth user
- anonymous access is disabled
- tenant portal access remains locked until invite-scoped policies are added
- contractor access remains locked until assignment-scoped policies are added

## Storage privacy plan

- use private buckets for documents and ticket attachments
- expose files only through signed URLs
- never expose raw bucket paths publicly

## Secrets policy

Allowed in Flutter:

- public project URL
- anon key

Forbidden in Flutter:

- service role key
- database passwords
- private signing keys
- server-only API credentials

## Sensitive data handling

- avoid printing tenant identities, contact details, or internal notes
- keep assistant outputs framed as administrative drafts only
- move formal AI generation through audited server-side functions later
