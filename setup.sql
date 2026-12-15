-- Run once in a new Supabase project. Anonymous non-personal prototype data only.
create table public.liwa_entries(id bigint generated always as identity primary key, kind text not null check(kind in ('interest','proposal')), payload jsonb not null);
alter table public.liwa_entries enable row level security;
revoke all on public.liwa_entries from anon, authenticated;
create function public.liwa_add(kind text,payload jsonb) returns boolean language plpgsql security definer set search_path='' as $$
begin
if kind not in ('interest','proposal') or payload is null or jsonb_typeof(payload) <> 'object' or length(payload::text)>1000 then raise exception 'Invalid entry'; end if;
if coalesce(payload->>'experience','') not in ('Heritage and date-farm workshop','Desert photography') or coalesce(payload->>'date','') !~ '^\d{4}-\d{2}-\d{2}$' then raise exception 'Invalid experience/date'; end if;
if kind='interest' then
if payload - array['experience','date','city','budget','bus'] <> '{}'::jsonb or coalesce(payload->>'city','') not in ('Abu Dhabi','Dubai','Al Ain','Liwa','Other') or not coalesce((payload->>'budget')::numeric between 1 and 10000,false) or not coalesce(jsonb_typeof(payload->'bus')='boolean',false) then raise exception 'Invalid interest'; end if;
else
if payload - array['experience','date','price','discount','cost','capacity'] <> '{}'::jsonb or not coalesce((payload->>'price')::numeric between 1 and 10000 and (payload->>'discount')::numeric between 0 and 50 and (payload->>'cost')::numeric between 1 and 1000000 and (payload->>'capacity')::integer between 1 and 500,false) then raise exception 'Invalid proposal'; end if;
end if;
insert into public.liwa_entries(kind,payload) values(kind,payload); return true;
end $$;
create function public.liwa_snapshot() returns jsonb language sql security definer set search_path='' as $$ select jsonb_build_object('interests',coalesce(jsonb_agg(payload order by id) filter(where kind='interest'),'[]'::jsonb),'proposals',coalesce(jsonb_agg(payload order by id) filter(where kind='proposal'),'[]'::jsonb)) from public.liwa_entries $$;
revoke all on function public.liwa_add(text,jsonb), public.liwa_snapshot() from public;
grant execute on function public.liwa_add(text,jsonb), public.liwa_snapshot() to anon, authenticated;
