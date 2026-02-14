@echo off
echo 📂 ファイル構成チェック
echo ================================
echo.

set files_ok=true

echo ✓ チェック中...
echo.

if not exist "app" (
    echo ❌ app\ フォルダが見つかりません
    set files_ok=false
) else (
    echo ✅ app\ フォルダ: 存在
)

if not exist "app\page.js" (
    echo ❌ app\page.js が見つかりません
    set files_ok=false
) else (
    echo ✅ app\page.js: 存在
)

if not exist "app\layout.js" (
    echo ❌ app\layout.js が見つかりません
    set files_ok=false
) else (
    echo ✅ app\layout.js: 存在
)

if not exist "package.json" (
    echo ❌ package.json が見つかりません
    set files_ok=false
) else (
    echo ✅ package.json: 存在
)

if not exist "next.config.js" (
    echo ❌ next.config.js が見つかりません
    set files_ok=false
) else (
    echo ✅ next.config.js: 存在
)

echo.
echo ================================
echo.

if "%files_ok%"=="false" (
    echo ❌ ファイル配置に問題があります
    echo.
    echo 正しい構成：
    echo.
    echo プロジェクトフォルダ\
    echo ├── app\
    echo │   ├── layout.js
    echo │   └── page.js
    echo ├── package.json
    echo ├── next.config.js
    echo └── .gitignore
    echo.
    echo 現在の場所: %CD%
    echo.
    echo ファイルを正しく配置してから、再度このスクリプトを実行してください。
    pause
    exit /b 1
)

echo ✅ ファイル構成は正しいです！
echo.
echo 📦 依存パッケージをインストール中...
echo.

call npm install

echo.
echo 🔨 ビルドテスト中...
echo.

call npm run build

if %errorlevel% equ 0 (
    echo.
    echo ✅ ビルド成功！Vercelへのデプロイ準備完了です
    echo.
    echo 次のコマンドでデプロイしてください：
    echo   vercel --prod
    echo.
) else (
    echo.
    echo ❌ ビルドエラーが発生しました
    echo 上記のエラーメッセージを確認してください
    echo.
)

pause
