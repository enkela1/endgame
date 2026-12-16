-- Endgame: run this once in Supabase -> SQL Editor -> New query -> Run.
-- It makes one table that nobody can read directly. The app reads and writes
-- only through the two functions below, and only for a clock whose code it knows.

create table if not exists public.clocks (
  code       text primary key,
  data       jsonb not null default '{}'::jsonb,
  version    integer not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.clocks enable row level security;
revoke all on table public.clocks from anon, authenticated;

create or replace function public.get_clock(p_code text)
returns json
language sql
security definer
set search_path = public
as $$
  select json_build_object('data', data, 'version', version)
  from public.clocks
  where code = p_code;
$$;

create or replace function public.save_clock(p_code text, p_data jsonb, p_version integer)
returns json
language plpgsql
security definer
set search_path = public
as $$
declare
  v integer;
begin
  if p_code is null or length(p_code) < 16 or length(p_code) > 64 then
    raise exception 'bad code';
  end if;
  if pg_column_size(p_data) > 500000 then
    raise exception 'too much data';
  end if;

  if p_version = 0 then
    insert into public.clocks (code, data, version)
    values (p_code, p_data, 1)
    on conflict (code) do nothing;
    if found then
      return json_build_object('ok', true, 'version', 1);
    end if;
  else
    update public.clocks
       set data = p_data, version = version + 1, updated_at = now()
     where code = p_code and version = p_version
    returning version into v;
    if v is not null then
      return json_build_object('ok', true, 'version', v);
    end if;
  end if;

  -- Someone else saved first: the app reloads and tries again.
  return json_build_object('ok', false);
end;
$$;

revoke all on function public.get_clock(text) from public;
revoke all on function public.save_clock(text, jsonb, integer) from public;
grant execute on function public.get_clock(text) to anon, authenticated;
grant execute on function public.save_clock(text, jsonb, integer) to anon, authenticated;
