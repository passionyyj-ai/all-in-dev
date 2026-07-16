# ALLIN 족구단 관리 시스템

- 현재 운영 버전: **V5.2.1**
- 운영 URL: `https://passionyyj-ai.github.io/all-in/`
- 관리자 URL: `https://passionyyj-ai.github.io/all-in/admin.html`
- 데이터베이스: Supabase
- 최종 정리일: 2026-07-16

## 폴더 역할

- `Source/`: 다음 버전을 개발·수정하는 원본
- `Deploy/`: GitHub Pages 운영 저장소 루트에 업로드할 파일
- `SQL/`: 최초 설치 및 버전별 DB 변경 이력
- `Docs/`: 릴리즈 노트, 배포·복원·DB 운영 문서
- `Backup/`: 버전별 원본 ZIP 백업
- `Releases/`: 버전별 배포 패키지와 관련 SQL
- `Scripts/`: Windows용 배포·백업 보조 스크립트

## 가장 중요한 운영 원칙

1. 기능 수정은 `Source/`에서만 진행합니다.
2. 테스트가 끝난 파일만 `Deploy/`에 복사합니다.
3. 운영 GitHub 저장소에는 `Deploy/`의 **내용물**을 루트에 업로드합니다.
4. DB 변경은 기존 SQL을 수정하지 않고 다음 번호의 새 SQL로 추가합니다.
5. 배포 전 `Backup/`과 `Releases/`에 버전 ZIP을 남깁니다.

자세한 순서는 `Docs/Deployment_Guide.md`를 참고하세요.
