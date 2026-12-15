# AeroTrain 航空英語實訓：Android App

學生課後練習用的 Android App。它是一個 [Capacitor 8](https://capacitorjs.com/docs/v8) 殼工程：把 `aerotrain-web` 的前端打包在本地，通過網絡連接學校部署的後端（AI 對話、語音識別、語音合成都在後端完成，密鑰不會進入 App）。

## 目錄

```
www/                 App 版前端（由 aerotrain-web 構建，已提交；WEB_VERSION 記錄對應的提交）
android/             原生工程（Android Studio 打開這個目錄）
capacitor.config.json  App 名稱與包名
scripts/build-web.sh   從 aerotrain-web 重新構建 www/ 並同步進原生工程
```

## 第一次運行

需要 Node.js 22 或以上、Android Studio Otter（2025.2.1）或以上。

```bash
npm install
npx cap sync android
npx cap open android      # 在 Android Studio 中運行到手機或模擬器
```

雲端打包：每次推送到 main，GitHub Actions 會打包一個調試版 APK，在 Actions 頁面的「aerotrain-debug-apk」下載，可直接裝到測試手機。

## 更新前端

網頁版有更新時，把 `aerotrain-web` 克隆到旁邊的目錄，然後：

```bash
WEB_DIR=../aerotrain-web npm run web
```

可選 `API_BASE=https://你的服務器` 設定默認服務器地址；不設時，學生第一次打開 App 會填寫老師提供的地址。

## 使用要求

- 後端必須用 **HTTPS** 地址。Android 默認禁止 App 訪問明文 http。
- App 的 WebView 沒有瀏覽器語音識別和朗讀，所以後端要在「老師設定」中接入語音識別和語音合成服務（例如 OpenAI 和 Azure）。
- 錄音權限已在 `AndroidManifest.xml` 中聲明（RECORD_AUDIO）。學生第一次點麥克風時，系統會彈出授權。

## 發布前要改的

- 包名 `com.aerotrain.english` 是佔位名。上架前請改成你擁有的域名倒寫，例如 `cn.edu.你的學校.aerotrain`，並在 `capacitor.config.json` 和 `android/app/build.gradle` 中保持一致。
- 圖標與啟動圖仍是 Capacitor 默認圖。
- 正式版需要簽名密鑰（keystore），不要提交到倉庫。
