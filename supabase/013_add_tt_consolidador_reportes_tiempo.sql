-- Alta del consolidador de reportes de tiempo para el portal Customers.
-- Ejecutar despues de 001_clients_portal_schema.sql y sus migraciones posteriores.

alter table public.profiles
  add column if not exists portal_modules text[] not null default array['customers']::text[];

alter table public.clients
  add column if not exists portal_module text not null default 'customers';

alter table public.applications
  add column if not exists portal_module text not null default 'customers';

insert into public.applications (
  name,
  slug,
  url,
  description,
  icon,
  category,
  area_tags,
  access_tier,
  availability_status,
  badge_label,
  sort_order,
  is_active,
  portal_module
)
values (
  'TT Consolidador de Reportes de Tiempo',
  'tt-consolidador-reportes-tiempo',
  '/clientes/aplicaciones/tt-consolidador-reportes-tiempo',
  'Consolida reportes de tiempo y prepara la información para su revisión y exportación.',
  'file-excel',
  'Operacion',
  array['Time Tracking', 'Reportes', 'Consolidacion'],
  'new',
  'available',
  'Nueva',
  6,
  true,
  'customers'
)
on conflict (slug) do update
set name = excluded.name,
    url = excluded.url,
    description = excluded.description,
    icon = excluded.icon,
    category = excluded.category,
    area_tags = excluded.area_tags,
    access_tier = excluded.access_tier,
    availability_status = excluded.availability_status,
    badge_label = excluded.badge_label,
    sort_order = excluded.sort_order,
    is_active = excluded.is_active,
    portal_module = excluded.portal_module;
