# 3분할 PT 코치 v3 — Android APK 빌드 키트

현재 작업 환경에는 Android SDK/Gradle이 없어 바로 컴파일된 `.apk` 바이너리를 생성할 수 없습니다.
대신 **안드로이드 스튜디오 없이 3분 만에 `.apk`를 받을 수 있는 GitHub Actions 자동 빌드**와 **PC 로컬 빌드 스크립트**를 모두 포함했습니다.

## 방법 1: GitHub Actions로 무설치 APK 받기 (가장 쉬움 · 무료)
1. GitHub에서 새 저장소(비공개/공개 무관)를 만듭니다.
2. 이 압축을 푼 **전체 파일**(`.github/workflows/build-android-apk.yml`, `www/`, `package.json`, `capacitor.config.json`)을 저장소에 업로드(push)합니다.
3. GitHub 저장소 상단 **Actions** 탭 → **Build Android APK** 실행이 끝나면(약 2~4분) 하단 **Artifacts**에서 **`pt-coach-3split-v3-debug-apk`**(`app-debug.apk`)를 내려받습니다.
4. 내려받은 `.apk`를 스마트폰에 복사해 실행하면 설치됩니다. ("출처를 알 수 없는 앱 설치 허용" 필요)

## 방법 2: PC에서 직접 APK 빌드 (Node.js 20 + Java 17 + Android Studio/SDK 필요)
1. `build-apk-windows.bat` 더블클릭 → `npm install` + `npx cap add android` + `gradlew.bat assembleDebug` 자동 실행.
2. 완료 후 생성 위치: `android/app/build/outputs/apk/debug/app-debug.apk`
3. Android Studio로 아이콘·서명까지 세밀하게 수정하려면 `npx cap open android` 실행.

## 보안·규칙 확인
- `www/` 안의 웹앱은 외부 CDN **0건**, 개인정보 **0건**, 러닝·트레일 탭 없음.
- 모든 운동 기록은 기기 내부(`IndexedDB + localStorage`)에 저장되며 JSON 백업·복원으로 기기 이동 가능.
