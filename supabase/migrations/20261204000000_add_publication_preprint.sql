alter table public.publications add column if not exists preprint boolean not null default false;
