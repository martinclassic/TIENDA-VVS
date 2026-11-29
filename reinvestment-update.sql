-- MJ ICED: reinversión de ganancias.
-- Ejecutar una vez en Supabase > SQL Editor (después de supply-expenses.sql). Es seguro repetirlo.
-- Permite anotar, en la misma tabla de gastos, qué parte de tus ganancias vuelves a invertir.

alter table public.supply_expenses
  add column if not exists kind text not null default 'supply';

alter table public.supply_expenses drop constraint if exists supply_expenses_kind_check;
alter table public.supply_expenses
  add constraint supply_expenses_kind_check check (kind in ('supply','reinvest'));
