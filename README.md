# 냄새 이모지 찾기

떠다니는 숲 그림들 사이에서 냄새 얼굴을 10초 안에 찾는 게임입니다. 잘못 누르면 찾아야 할 얼굴이 하나씩 늘어납니다.

- 게임: `https://oneyumii2-crypto.github.io/smell-hunter/`
- 실시간 개인 랭킹: `https://oneyumii2-crypto.github.io/smell-hunter/#ranking`

## 랭킹 서버 연결 (Firebase Firestore)

1. Firebase 콘솔에서 프로젝트를 만들고 Firestore Database를 생성합니다.
2. Firestore → 규칙 탭에 `firestore.rules` 내용을 붙여 넣고 게시합니다.
3. 프로젝트 설정 → 내 앱 → 웹 앱을 추가하고, 나오는 `firebaseConfig` 값을 `config.js`의 `window.FIREBASE_CONFIG`에 넣습니다.

`config.js`가 비어 있으면 기록은 각 기기에만 저장됩니다.
