-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- Users table (managed by Supabase Auth, but we can extend it)
create table public.profiles (
  id uuid references auth.users not null primary key,
  email text,
  full_name text,
  monthly_income integer,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Credit Cards table
create table public.credit_cards (
  id uuid default uuid_generate_v4() primary key,
  name text not null,
  bank text not null,
  image_url text, -- Logo or card art
  annual_fee integer default 0,
  joining_fee integer default 0,
  waive_off_amount integer, -- Spend amount to waive annual fee
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Reward Rules table
-- Defines how much reward a user gets for a specific category
create table public.reward_rules (
  id uuid default uuid_generate_v4() primary key,
  card_id uuid references public.credit_cards(id) on delete cascade not null,
  category text not null check (category in ('dining', 'fuel', 'travel', 'online_shopping', 'upi', 'utilities', 'grocery', 'movies', 'all_other')),
  reward_type text not null check (reward_type in ('cashback', 'points', 'miles')),
  reward_rate numeric not null, -- e.g., 5.0 for 5%, or 2.0 for 2 points
  min_spend integer default 0, -- Minimum transaction amount to valid
  max_cap integer, -- Monthly cap on rewards for this category (NULL = unlimited)
  spend_unit integer default 100, -- e.g., 100 or 150
  points_value_in_inr numeric default 1.0, -- Conversion rate if reward_type is points/miles. 1 Point = ? INR
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- User Preferences (e.g., preferred categories)
create table public.user_preferences (
  user_id uuid references public.profiles(id) on delete cascade primary key,
  preferred_categories text[], -- Array of categories
  notification_enabled boolean default true
);

-- RLS Policies (Row Level Security) - Basic Setup
alter table public.profiles enable row level security;
alter table public.credit_cards enable row level security;
alter table public.reward_rules enable row level security;

-- Allow read access to all for cards and rules
create policy "Public cards are reviewable by everyone" on public.credit_cards for select using (true);
create policy "Public rules are reviewable by everyone" on public.reward_rules for select using (true);

-- Allow users to manage their own profile
create policy "Users can update own profile" on public.profiles for update using (auth.uid() = id);
create policy "Users can view own profile" on public.profiles for select using (auth.uid() = id);
