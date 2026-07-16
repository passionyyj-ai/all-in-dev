# GitHub Pages 배포 가이드

## 운영 저장소에 배포

현재 운영 URL을 유지하려면 `Deploy` 폴더 자체가 아니라 **Deploy 안의 파일 전체**를 기존 `all-in` 저장소 루트에 올립니다.

필수 루트 파일 예:

- `index.html`
- `admin.html`
- `admin.js`
- `styles.css`
- `sw.js`
- `manifest.webmanifest`
- `.nojekyll`

## 개발 저장소 권장

1. 새 비공개 또는 공개 저장소 `all-in-dev` 생성
2. 이 ZIP을 압축 해제한 전체 구조를 `all-in-dev`에 업로드
3. 수정은 `Source`에서 수행
4. 테스트 후 `Scripts/01_Prepare_Deploy.bat` 실행
5. 생성·갱신된 `Deploy` 내용만 운영 저장소 `all-in`에 반영

## 캐시 확인

PWA 변경 후에는 서비스 워커 캐시 버전을 올리고, 휴대폰 앱을 완전히 종료한 뒤 다시 실행합니다.
