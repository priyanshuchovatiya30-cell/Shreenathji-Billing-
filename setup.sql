-- Shreenathji Simple Cloud Billing
-- Run once in Supabase Dashboard > SQL Editor > New query.
-- These tables are separate from the earlier V2 tables.
create extension if not exists pgcrypto;

create table if not exists public.simple_customers (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 phone text,
 customer_type text not null default 'Private',
 address text,
 created_at timestamptz not null default now()
);
create table if not exists public.simple_bills (
 id uuid primary key default gen_random_uuid(),
 bill_number text not null unique,
 bill_date date not null default current_date,
 customer_id uuid not null references public.simple_customers(id),
 work_type text not null,
 details text,
 amount numeric(14,2) not null check(amount >= 0),
 tax_amount numeric(14,2) not null default 0 check(tax_amount >= 0),
 due_date date,
 created_at timestamptz not null default now()
);
create table if not exists public.simple_payments (
 id uuid primary key default gen_random_uuid(),
 bill_id uuid not null references public.simple_bills(id),
 payment_date date not null default current_date,
 amount numeric(14,2) not null check(amount > 0),
 method text,
 note text,
 created_at timestamptz not null default now()
);
create table if not exists public.simple_expenses (
 id uuid primary key default gen_random_uuid(),
 expense_date date not null default current_date,
 category text not null,
 amount numeric(14,2) not null check(amount > 0),
 payee text,
 description text,
 created_at timestamptz not null default now()
);

alter table public.simple_customers enable row level security;
alter table public.simple_bills enable row level security;
alter table public.simple_payments enable row level security;
alter table public.simple_expenses enable row level security;

-- All signed-in users in this private project share the same business records.
-- Only give account access to people who should see the company's data.
do $$ declare t text; begin
 foreach t in array array['simple_customers','simple_bills','simple_payments','simple_expenses'] loop
  execute format('drop policy if exists "signed_in_full_access" on public.%I',t);
  execute format('create policy "signed_in_full_access" on public.%I for all to authenticated using (true) with check (true)',t);
 end loop;
end $$;

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.simple_customers, public.simple_bills,
 public.simple_payments, public.simple_expenses to authenticated;
