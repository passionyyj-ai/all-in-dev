# SQL 변경 이력 관리

SQL은 번호 순서대로 관리합니다. 새 기능에서 DB 구조가 바뀌면 기존 파일을 수정하지 말고 새 번호를 추가합니다.

## 현재 주요 SQL

- `001_Initial_Setup.sql`: 신규 Supabase 프로젝트 최초 설치
- `010_V5.1_Manager_Team.sql`: 관리자 직접 팀 지정 및 강제 균등배분
- `011_V5.2_Secondary_Positions.sql`: 회원 보조 포지션 컬럼 추가
- `012_V5.1_Function_Repair.sql`: V5.1 RPC 함수 복구
- `013_V5.2_Secondary_Positions_Repair.sql`: 보조 포지션 컬럼 및 캐시 복구

`Archive/`에는 SQL이 없거나 안내 문구만 있던 이전 버전 메모를 보관합니다.
