#!/bin/bash

echo "📂 ファイル構成チェック"
echo "================================"
echo ""

# 必須ファイルのチェック
files_ok=true

echo "✓ チェック中..."
echo ""

if [ ! -d "app" ]; then
    echo "❌ app/ フォルダが見つかりません"
    files_ok=false
else
    echo "✅ app/ フォルダ: 存在"
fi

if [ ! -f "app/page.js" ]; then
    echo "❌ app/page.js が見つかりません"
    files_ok=false
else
    echo "✅ app/page.js: 存在"
fi

if [ ! -f "app/layout.js" ]; then
    echo "❌ app/layout.js が見つかりません"
    files_ok=false
else
    echo "✅ app/layout.js: 存在"
fi

if [ ! -f "package.json" ]; then
    echo "❌ package.json が見つかりません"
    files_ok=false
else
    echo "✅ package.json: 存在"
fi

if [ ! -f "next.config.js" ]; then
    echo "❌ next.config.js が見つかりません"
    files_ok=false
else
    echo "✅ next.config.js: 存在"
fi

echo ""
echo "================================"
echo ""

if [ "$files_ok" = false ]; then
    echo "❌ ファイル配置に問題があります"
    echo ""
    echo "正しい構成："
    echo ""
    echo "プロジェクトフォルダ/"
    echo "├── app/"
    echo "│   ├── layout.js"
    echo "│   └── page.js"
    echo "├── package.json"
    echo "├── next.config.js"
    echo "└── .gitignore"
    echo ""
    echo "現在の場所: $(pwd)"
    echo ""
    echo "ファイルを正しく配置してから、再度このスクリプトを実行してください。"
    exit 1
fi

echo "✅ ファイル構成は正しいです！"
echo ""
echo "📦 依存パッケージをインストール中..."
echo ""

npm install

echo ""
echo "🔨 ビルドテスト中..."
echo ""

npm run build

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ ビルド成功！Vercelへのデプロイ準備完了です"
    echo ""
    echo "次のコマンドでデプロイしてください："
    echo "  vercel --prod"
    echo ""
else
    echo ""
    echo "❌ ビルドエラーが発生しました"
    echo "上記のエラーメッセージを確認してください"
    echo ""
fi
