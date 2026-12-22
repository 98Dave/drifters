-- Initial MVP schema for a group-trip + Thailand-package travel agency.
-- Apply to a fresh Supabase project after reviewing the policies and business rules.

create extension if not exists pgcrypto;

create type public.user_role as enum ('customer', 'staff', 'admin');
create type public.booking_type as enum ('group_trip', 'thailand_package');
create type public.booking_status as enum ('pending_payment', 'pending_supplier', 'confirmed', 'completed', 'expired', 'cancelled', 'refund_pending', 'refunded');
create type public.payment_status as enum ('created', 'pending', 'paid', 'failed', 'partially_refunded', 'refunded');
create type public.enquiry_status as enum ('new', 'contacted', 'quotation_requested', 'quotation_sent', 'accepted', 'converted', 'closed');

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  phone text,
  role public.user_role not null default 'customer',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.trips (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title text not null,
  destination text not null,
  state_or_region text,
  summary text,
  description text,
  duration_days integer not null check (duration_days > 0),
  duration_nights integer not null check (duration_nights >= 0),
  hero_image_url text,
  inclusions jsonb not null default '[]'::jsonb,
  exclusions jsonb not null default '[]'::jsonb,
  itinerary jsonb not null default '[]'::jsonb,
  cancellation_policy text,
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.departures (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid not null references public.trips(id) on delete restrict,
  departure_date date not null,
  return_date date not null,
  meeting_point text,
  total_seats integer not null check (total_seats > 0),
  minimum_participants integer not null default 1 check (minimum_participants > 0),
  price_per_person numeric(12,2) not null check (price_per_person >= 0),
  advance_type text not null default 'fixed' check (advance_type in ('fixed','percentage')),
  advance_value numeric(12,2) not null check (advance_value >= 0),
  balance_due_date date,
  status text not null default 'open' check (status in ('draft','open','full','closed','cancelled')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (return_date >= departure_date),
  check (advance_type <> 'percentage' or advance_value <= 100)
);

create table public.suppliers (
  id uuid primary key default gen_random_uuid(),
  business_name text not null,
  contact_name text,
  email text,
  phone text,
  country text,
  notes text,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.thailand_packages (
  id uuid primary key default gen_random_uuid(),
  supplier_id uuid references public.suppliers(id) on delete set null,
  slug text not null unique,
  title text not null,
  destinations text[] not null default '{}',
  duration_days integer not null check (duration_days > 0),
  duration_nights integer not null check (duration_nights >= 0),
  summary text,
  itinerary jsonb not null default '[]'::jsonb,
  inclusions jsonb not null default '[]'::jsonb,
  exclusions jsonb not null default '[]'::jsonb,
  image_url text,
  displayed_starting_price numeric(12,2),
  price_note text not null default 'Indicative only; final price requires supplier confirmation',
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.enquiries (
  id uuid primary key default gen_random_uuid(),
  enquiry_type public.booking_type not null,
  trip_id uuid references public.trips(id) on delete set null,
  departure_id uuid references public.departures(id) on delete set null,
  thailand_package_id uuid references public.thailand_packages(id) on delete set null,
  customer_name text not null,
  email text,
  phone text not null,
  travel_start_date date,
  travel_end_date date,
  adults integer not null default 1 check (adults > 0),
  children integer not null default 0 check (children >= 0),
  message text,
  status public.enquiry_status not null default 'new',
  assigned_to uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.bookings (
  id uuid primary key default gen_random_uuid(),
  booking_reference text not null unique,
  booking_type public.booking_type not null,
  customer_id uuid references public.profiles(id) on delete set null,
  departure_id uuid references public.departures(id) on delete restrict,
  thailand_package_id uuid references public.thailand_packages(id) on delete restrict,
  supplier_id uuid references public.suppliers(id) on delete set null,
  customer_name text not null,
  customer_email text,
  customer_phone text not null,
  adults integer not null default 1 check (adults > 0),
  children integer not null default 0 check (children >= 0),
  seats_booked integer not null default 1 check (seats_booked > 0),
  currency char(3) not null default 'INR',
  total_amount numeric(12,2) not null check (total_amount >= 0),
  advance_due numeric(12,2) not null check (advance_due >= 0),
  amount_paid numeric(12,2) not null default 0 check (amount_paid >= 0),
  balance_due numeric(12,2) not null check (balance_due >= 0),
  booking_status public.booking_status not null default 'pending_payment',
  payment_status public.payment_status not null default 'created',
  quotation_valid_until timestamptz,
  balance_due_date date,
  supplier_confirmation_reference text,
  terms_accepted_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (amount_paid <= total_amount),
  check (balance_due = greatest(total_amount - amount_paid, 0)),
  check (
    (booking_type = 'group_trip' and departure_id is not null and thailand_package_id is null)
    or
    (booking_type = 'thailand_package' and thailand_package_id is not null)
  )
);

create table public.travellers (
  id uuid primary key default gen_random_uuid(),
  booking_id uuid not null references public.bookings(id) on delete cascade,
  full_name text not null,
  age integer check (age is null or age >= 0),
  traveller_type text not null default 'adult' check (traveller_type in ('adult','child','infant')),
  identity_document_note text,
  created_at timestamptz not null default now()
);

create table public.seat_holds (
  id uuid primary key default gen_random_uuid(),
  departure_id uuid not null references public.departures(id) on delete cascade,
  session_token text not null,
  seats integer not null check (seats > 0),
  expires_at timestamptz not null,
  converted_booking_id uuid references public.bookings(id) on delete set null,
  created_at timestamptz not null default now()
);
create index seat_holds_departure_expiry_idx on public.seat_holds(departure_id, expires_at);

create table public.payments (
  id uuid primary key default gen_random_uuid(),
  booking_id uuid not null references public.bookings(id) on delete restrict,
  amount numeric(12,2) not null check (amount > 0),
  currency char(3) not null default 'INR',
  payment_method text,
  gateway text,
  gateway_order_id text,
  gateway_payment_id text unique,
  gateway_event_id text unique,
  status public.payment_status not null default 'created',
  paid_at timestamptz,
  recorded_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.refunds (
  id uuid primary key default gen_random_uuid(),
  booking_id uuid not null references public.bookings(id) on delete restrict,
  payment_id uuid references public.payments(id) on delete set null,
  amount numeric(12,2) not null check (amount > 0),
  reason text,
  status text not null default 'requested' check (status in ('requested','approved','processing','completed','rejected')),
  gateway_refund_id text unique,
  approved_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.audit_logs (
  id uuid primary key default gen_random_uuid(),
  actor_id uuid references public.profiles(id) on delete set null,
  action text not null,
  entity_type text not null,
  entity_id uuid,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create trigger profiles_updated_at before update on public.profiles for each row execute function public.set_updated_at();
create trigger trips_updated_at before update on public.trips for each row execute function public.set_updated_at();
create trigger departures_updated_at before update on public.departures for each row execute function public.set_updated_at();
create trigger suppliers_updated_at before update on public.suppliers for each row execute function public.set_updated_at();
create trigger thailand_packages_updated_at before update on public.thailand_packages for each row execute function public.set_updated_at();
create trigger enquiries_updated_at before update on public.enquiries for each row execute function public.set_updated_at();
create trigger bookings_updated_at before update on public.bookings for each row execute function public.set_updated_at();
create trigger payments_updated_at before update on public.payments for each row execute function public.set_updated_at();
create trigger refunds_updated_at before update on public.refunds for each row execute function public.set_updated_at();

-- Enable RLS. Public website reads published catalogue data only.
alter table public.profiles enable row level security;
alter table public.trips enable row level security;
alter table public.departures enable row level security;
alter table public.suppliers enable row level security;
alter table public.thailand_packages enable row level security;
alter table public.enquiries enable row level security;
alter table public.bookings enable row level security;
alter table public.travellers enable row level security;
alter table public.seat_holds enable row level security;
alter table public.payments enable row level security;
alter table public.refunds enable row level security;
alter table public.audit_logs enable row level security;

create policy "Public can view published trips" on public.trips for select using (is_published = true);
create policy "Public can view open departures for published trips" on public.departures for select using (
  status = 'open' and exists (select 1 from public.trips t where t.id = trip_id and t.is_published = true)
);
create policy "Public can view published Thailand packages" on public.thailand_packages for select using (is_published = true);

-- No public write policies are intentionally provided. Create enquiries and bookings
-- through validated server-side routes using a server-only service role key.
-- Add authenticated customer and staff/admin policies after role-management is implemented.
