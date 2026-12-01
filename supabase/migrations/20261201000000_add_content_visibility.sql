begin;

alter table public.contents add column if not exists visibility boolean not null default true;
alter table public.sections add column if not exists visibility boolean not null default true;
alter table public.section_items add column if not exists visibility boolean not null default true;
alter table public.publications add column if not exists visibility boolean not null default true;

alter policy "public read" on public.contents using (visibility);
alter policy "public read" on public.sections using (visibility);
alter policy "public read" on public.section_items using (
  visibility and exists (
    select 1 from public.sections where sections.id = section_items.section_id and sections.visibility
  )
);
alter policy "public read" on public.publications using (visibility);

commit;
