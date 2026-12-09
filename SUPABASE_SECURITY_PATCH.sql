-- Apply after supabase-setup.sql in each environment.
-- Keep listing coordinates at neighbourhood-level precision.

create or replace function public.round_listing_location()
returns trigger language plpgsql set search_path = public as $$
begin
  if new.lat is not null then new.lat := round(new.lat::numeric, 2)::double precision; end if;
  if new.lng is not null then new.lng := round(new.lng::numeric, 2)::double precision; end if;
  return new;
end;
$$;

drop trigger if exists listings_round_location on public.listings;
create trigger listings_round_location
before insert or update of lat, lng on public.listings
for each row execute function public.round_listing_location();

update public.listings
set lat = case when lat is null then null else round(lat::numeric, 2)::double precision end,
    lng = case when lng is null then null else round(lng::numeric, 2)::double precision end;

-- Explicit table grants required by PostgREST in addition to the RLS policies.
grant select, delete on public.listings to authenticated;
grant select on public.profiles to authenticated;
grant select, insert, delete on public.blocks to authenticated;
grant select, insert on public.messages to authenticated;
grant select, insert on public.verification_requests to authenticated;
grant select on public.admins to authenticated;
grant insert on public.reports to authenticated;

revoke all on function public.is_blocked(text, text) from public, anon;
grant execute on function public.is_blocked(text, text) to authenticated;

