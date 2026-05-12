create extension if not exists pgcrypto;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create or replace function public.is_current_landlord(row_landlord_id uuid)
returns boolean
language sql
stable
as $$
  select auth.uid() = row_landlord_id;
$$;

create table if not exists public.landlord_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  email text not null,
  phone text,
  business_name text,
  preferred_language text not null default 'en',
  city text not null default 'Torino',
  country text not null default 'Italy',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.properties (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  name text not null,
  address_line1 text not null,
  address_line2 text,
  district text,
  city text not null default 'Torino',
  postal_code text,
  country text not null default 'Italy',
  property_type text not null,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.rental_units (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  property_id uuid not null references public.properties(id) on delete cascade,
  name text not null,
  floor text,
  internal_code text,
  unit_type text not null,
  size_sqm numeric,
  bedroom_count integer,
  bathroom_count integer,
  status text not null default 'vacant',
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.tenants (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  full_name text not null,
  email text,
  phone text,
  preferred_language text not null default 'en',
  nationality text,
  tenant_type text not null default 'other',
  status text not null default 'active',
  emergency_contact_name text,
  emergency_contact_phone text,
  has_tax_code boolean not null default false,
  has_id_document boolean not null default false,
  has_residence_permit boolean not null default false,
  residence_permit_expiry_date date,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.leases (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  property_id uuid not null references public.properties(id) on delete cascade,
  unit_id uuid not null references public.rental_units(id) on delete cascade,
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  lease_start_date date,
  lease_end_date date,
  monthly_rent_amount numeric,
  deposit_amount numeric,
  currency text not null default 'EUR',
  contract_type text,
  cedolare_secca boolean not null default false,
  registration_date date,
  registration_reference text,
  status text not null default 'active',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.maintenance_tickets (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  property_id uuid not null references public.properties(id) on delete cascade,
  unit_id uuid references public.rental_units(id) on delete set null,
  tenant_id uuid references public.tenants(id) on delete set null,
  title text not null,
  description text not null,
  category text not null,
  priority text not null,
  status text not null,
  source text not null default 'manual',
  reported_at timestamptz not null default now(),
  due_date timestamptz,
  resolved_at timestamptz,
  estimated_cost numeric,
  actual_cost numeric,
  contractor_name text,
  contractor_phone text,
  next_action text,
  risk_flags text[] not null default '{}',
  attachment_count integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.ticket_attachments (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  ticket_id uuid not null references public.maintenance_tickets(id) on delete cascade,
  file_name text not null,
  file_url text,
  storage_path text,
  mime_type text,
  attachment_type text not null default 'document',
  uploaded_by_type text not null default 'landlord',
  notes text,
  uploaded_at timestamptz not null default now()
);

create table if not exists public.ticket_comments (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  ticket_id uuid not null references public.maintenance_tickets(id) on delete cascade,
  body text not null,
  author_type text not null default 'landlord',
  author_name text,
  created_at timestamptz not null default now()
);

create table if not exists public.documents (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  property_id uuid references public.properties(id) on delete set null,
  unit_id uuid references public.rental_units(id) on delete set null,
  tenant_id uuid references public.tenants(id) on delete set null,
  title text not null,
  document_type text not null,
  status text not null default 'valid',
  expiry_date date,
  file_url text,
  storage_path text,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.cost_records (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  property_id uuid references public.properties(id) on delete set null,
  unit_id uuid references public.rental_units(id) on delete set null,
  ticket_id uuid references public.maintenance_tickets(id) on delete set null,
  title text not null,
  amount numeric not null,
  currency text not null default 'EUR',
  category text not null,
  paid_by text not null default 'landlord',
  payment_status text not null default 'unpaid',
  date date not null default current_date,
  vendor_name text,
  invoice_document_id uuid references public.documents(id) on delete set null,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.activity_log (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  entity_type text not null,
  entity_id uuid,
  action_type text not null,
  title text not null,
  description text,
  created_by_name text,
  created_at timestamptz not null default now()
);

create table if not exists public.ai_drafts (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  ticket_id uuid references public.maintenance_tickets(id) on delete set null,
  tenant_id uuid references public.tenants(id) on delete set null,
  property_id uuid references public.properties(id) on delete set null,
  unit_id uuid references public.rental_units(id) on delete set null,
  draft_type text not null,
  tone text not null,
  language text not null default 'en',
  title text not null,
  body text not null,
  reviewed_at timestamptz,
  created_at timestamptz not null default now()
);

create table if not exists public.contractors (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  name text not null,
  phone text,
  email text,
  category text,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.tenant_invites (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  tenant_id uuid references public.tenants(id) on delete cascade,
  unit_id uuid references public.rental_units(id) on delete cascade,
  email text,
  token_hash text not null,
  status text not null default 'pending',
  expires_at timestamptz not null,
  created_at timestamptz not null default now()
);

create table if not exists public.notifications (
  id uuid primary key default gen_random_uuid(),
  landlord_id uuid not null references public.landlord_profiles(id) on delete cascade,
  title text not null,
  body text,
  notification_type text not null,
  read_at timestamptz,
  created_at timestamptz not null default now()
);

create index if not exists idx_properties_landlord_id on public.properties (landlord_id);
create index if not exists idx_rental_units_landlord_id on public.rental_units (landlord_id);
create index if not exists idx_rental_units_property_id on public.rental_units (property_id);
create index if not exists idx_tenants_landlord_id on public.tenants (landlord_id);
create index if not exists idx_tenants_status on public.tenants (status);
create index if not exists idx_leases_landlord_id on public.leases (landlord_id);
create index if not exists idx_leases_property_id on public.leases (property_id);
create index if not exists idx_leases_unit_id on public.leases (unit_id);
create index if not exists idx_leases_tenant_id on public.leases (tenant_id);
create index if not exists idx_leases_status on public.leases (status);
create index if not exists idx_maintenance_tickets_landlord_id on public.maintenance_tickets (landlord_id);
create index if not exists idx_maintenance_tickets_property_id on public.maintenance_tickets (property_id);
create index if not exists idx_maintenance_tickets_unit_id on public.maintenance_tickets (unit_id);
create index if not exists idx_maintenance_tickets_tenant_id on public.maintenance_tickets (tenant_id);
create index if not exists idx_maintenance_tickets_status on public.maintenance_tickets (status);
create index if not exists idx_maintenance_tickets_due_date on public.maintenance_tickets (due_date);
create index if not exists idx_documents_landlord_id on public.documents (landlord_id);
create index if not exists idx_documents_property_id on public.documents (property_id);
create index if not exists idx_documents_unit_id on public.documents (unit_id);
create index if not exists idx_documents_tenant_id on public.documents (tenant_id);
create index if not exists idx_documents_status on public.documents (status);
create index if not exists idx_documents_expiry_date on public.documents (expiry_date);
create index if not exists idx_cost_records_landlord_id on public.cost_records (landlord_id);
create index if not exists idx_cost_records_property_id on public.cost_records (property_id);
create index if not exists idx_cost_records_unit_id on public.cost_records (unit_id);
create index if not exists idx_cost_records_ticket_id on public.cost_records (ticket_id);
create index if not exists idx_cost_records_date on public.cost_records (date);
create index if not exists idx_activity_log_landlord_id on public.activity_log (landlord_id);
create index if not exists idx_activity_log_created_at on public.activity_log (created_at desc);
create index if not exists idx_ai_drafts_landlord_id on public.ai_drafts (landlord_id);
create index if not exists idx_notifications_landlord_id on public.notifications (landlord_id);
create index if not exists idx_notifications_status on public.notifications (read_at);

drop trigger if exists trg_landlord_profiles_set_updated_at on public.landlord_profiles;
create trigger trg_landlord_profiles_set_updated_at before update on public.landlord_profiles for each row execute function public.set_updated_at();
drop trigger if exists trg_properties_set_updated_at on public.properties;
create trigger trg_properties_set_updated_at before update on public.properties for each row execute function public.set_updated_at();
drop trigger if exists trg_rental_units_set_updated_at on public.rental_units;
create trigger trg_rental_units_set_updated_at before update on public.rental_units for each row execute function public.set_updated_at();
drop trigger if exists trg_tenants_set_updated_at on public.tenants;
create trigger trg_tenants_set_updated_at before update on public.tenants for each row execute function public.set_updated_at();
drop trigger if exists trg_leases_set_updated_at on public.leases;
create trigger trg_leases_set_updated_at before update on public.leases for each row execute function public.set_updated_at();
drop trigger if exists trg_maintenance_tickets_set_updated_at on public.maintenance_tickets;
create trigger trg_maintenance_tickets_set_updated_at before update on public.maintenance_tickets for each row execute function public.set_updated_at();
drop trigger if exists trg_documents_set_updated_at on public.documents;
create trigger trg_documents_set_updated_at before update on public.documents for each row execute function public.set_updated_at();
drop trigger if exists trg_cost_records_set_updated_at on public.cost_records;
create trigger trg_cost_records_set_updated_at before update on public.cost_records for each row execute function public.set_updated_at();
drop trigger if exists trg_contractors_set_updated_at on public.contractors;
create trigger trg_contractors_set_updated_at before update on public.contractors for each row execute function public.set_updated_at();

alter table public.landlord_profiles enable row level security;
alter table public.properties enable row level security;
alter table public.rental_units enable row level security;
alter table public.tenants enable row level security;
alter table public.leases enable row level security;
alter table public.maintenance_tickets enable row level security;
alter table public.ticket_attachments enable row level security;
alter table public.ticket_comments enable row level security;
alter table public.documents enable row level security;
alter table public.cost_records enable row level security;
alter table public.activity_log enable row level security;
alter table public.ai_drafts enable row level security;
alter table public.contractors enable row level security;
alter table public.tenant_invites enable row level security;
alter table public.notifications enable row level security;

drop policy if exists landlord_profiles_select_own on public.landlord_profiles;
create policy landlord_profiles_select_own on public.landlord_profiles for select using (auth.uid() = id);
drop policy if exists landlord_profiles_insert_own on public.landlord_profiles;
create policy landlord_profiles_insert_own on public.landlord_profiles for insert with check (auth.uid() = id);
drop policy if exists landlord_profiles_update_own on public.landlord_profiles;
create policy landlord_profiles_update_own on public.landlord_profiles for update using (auth.uid() = id) with check (auth.uid() = id);

create policy properties_landlord_all on public.properties for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy rental_units_landlord_all on public.rental_units for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy tenants_landlord_all on public.tenants for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy leases_landlord_all on public.leases for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy maintenance_tickets_landlord_all on public.maintenance_tickets for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy ticket_attachments_landlord_all on public.ticket_attachments for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy ticket_comments_landlord_all on public.ticket_comments for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy documents_landlord_all on public.documents for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy cost_records_landlord_all on public.cost_records for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy activity_log_landlord_all on public.activity_log for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy ai_drafts_landlord_all on public.ai_drafts for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy contractors_landlord_all on public.contractors for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy tenant_invites_landlord_all on public.tenant_invites for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
create policy notifications_landlord_all on public.notifications for all using (public.is_current_landlord(landlord_id)) with check (public.is_current_landlord(landlord_id));
