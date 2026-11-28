# 냄새 이모지 찾기

떠다니는 숲 그림들 사이에서 냄새 얼굴을 10초 안에 찾는 게임입니다. 잘못 누르면 찾아야 할 얼굴이 하나씩 늘어납니다.

- 게임: `https://oneyumii2-crypto.github.io/smell-hunter/`
- 실시간 개인 랭킹: `https://oneyumii2-crypto.github.io/smell-hunter/#ranking`

## 랭킹 서버 연결 (Supabase)

1. Supabase 대시보드 → SQL Editor에 `supabase.sql` 내용을 붙여 넣고 실행합니다.
2. Project Settings → API의 Project URL과 anon public 키를 `config.js`에 넣습니다. service_role 키는 넣지 마세요.

`config.js`의 키가 비어 있으면 기록은 각 기기에만 저장됩니다.
무료 플랜은 1주일 동안 사용이 없으면 프로젝트가 일시정지되니, 행사 전에 대시보드에서 상태를 확인하세요.
