-- ALLIN V5.2 보조 포지션 컬럼 복구
-- Supabase > SQL Editor > New query 에서 전체 실행

begin;

alter table public.members
  add column if not exists secondary_positions text[];

update public.members
set secondary_positions = '{}'::text[]
where secondary_positions is null;

alter table public.members
  alter column secondary_positions set default '{}'::text[],
  alter column secondary_positions set not null;

-- 허용되지 않은 값과 주 포지션 중복을 정리
update public.members m
set secondary_positions = coalesce((
  select array_agg(distinct p)
  from unnest(m.secondary_positions) as p
  where p in ('공격','토스','좌수비','우수비')
    and p <> m.position
), '{}'::text[]);

alter table public.members
  drop constraint if exists members_secondary_positions_valid;

alter table public.members
  add constraint members_secondary_positions_valid check (
    secondary_positions <@ array['공격','토스','좌수비','우수비']::text[]
    and not (position = any(secondary_positions))
  );

comment on column public.members.secondary_positions
  is '주 포지션 외 수행 가능한 복수 보조 포지션';

commit;

-- PostgREST 스키마 캐시 갱신
notify pgrst, 'reload schema';

-- 정상 생성 확인: 결과가 1행이어야 함
select
  column_name,
  data_type,
  is_nullable,
  column_default
from information_schema.columns
where table_schema = 'public'
  and table_name = 'members'
  and column_name = 'secondary_positions';
