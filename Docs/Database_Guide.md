# Supabase 운영 가이드

- SQL Editor는 선택한 Supabase 프로젝트에 종속됩니다.
- ALLIN SQL 실행 전 상단 프로젝트가 ALLIN용 프로젝트인지 반드시 확인합니다.
- 새 프로젝트 최초 설치는 `SQL/001_Initial_Setup.sql`을 사용합니다.
- 기존 운영 DB 업그레이드는 필요한 버전 SQL만 순서대로 실행합니다.
- `secondary_positions` 오류가 나면 `013_V5.2_Secondary_Positions_Repair.sql`을 실행합니다.
- RPC 함수를 찾을 수 없다는 오류가 나면 `012_V5.1_Function_Repair.sql`을 실행합니다.
- 스키마 변경 후 `notify pgrst, 'reload schema';`로 API 캐시를 갱신합니다.
