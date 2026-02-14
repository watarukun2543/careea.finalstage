# ファイル配置の正しい手順

## ⚠️ 重要：このエラーの原因

```
Error: > Couldn't find any `pages` or `app` directory
```

このエラーは、Vercelが `app` フォルダを見つけられない時に発生します。

**最も多い原因：**
ダウンロードしたファイルを**二重フォルダ**にしてしまっている

❌ 間違った配置：
```
career-subsidy-manager/          ← Vercelがこの階層を見ている
└── career-subsidy-manager/      ← もう1階層深い（間違い）
    ├── app/
    │   ├── layout.js
    │   └── page.js
    ├── package.json
    └── next.config.js
```

✅ 正しい配置：
```
career-subsidy-manager/          ← Vercelがこの階層を見る
├── app/                         ← ここにappフォルダがある
│   ├── layout.js
│   └── page.js
├── package.json
├── next.config.js
└── .gitignore
```

---

## 📋 正しいファイル配置手順

### ステップ1: 新しいフォルダを作成

```bash
# デスクトップなどに新しいフォルダを作成
mkdir career-subsidy-manager
cd career-subsidy-manager
```

### ステップ2: appフォルダを作成

```bash
mkdir app
```

### ステップ3: ダウンロードしたファイルを配置

以下のようにファイルを移動：

```
career-subsidy-manager/
├── app/
│   ├── layout.js          ← ここに配置
│   └── page.js            ← ここに配置
├── package.json           ← ルートに配置
├── next.config.js         ← ルートに配置
├── .gitignore             ← ルートに配置
├── vercel.json            ← ルートに配置
└── check-and-build.sh     ← ルートに配置（確認用）
```

### ステップ4: 配置確認

**Mac/Linuxの場合：**
```bash
cd career-subsidy-manager
./check-and-build.sh
```

**Windowsの場合：**
```cmd
cd career-subsidy-manager
check-and-build.bat
```

このスクリプトが：
1. ファイル配置をチェック
2. npm install を実行
3. ビルドテストを実行

### ステップ5: ビルドテスト成功後、デプロイ

```bash
vercel --prod
```

---

## 🔍 現在のVercelプロジェクトを確認

すでにVercelにデプロイしている場合：

### 方法1: Root Directoryを確認

1. Vercelダッシュボード → プロジェクト選択
2. Settings → General
3. **Root Directory** を確認
4. 値が設定されている場合は **空欄に戻す**
5. Save して Redeploy

### 方法2: 完全に作り直す

1. Vercelダッシュボードで既存プロジェクトを削除
2. 正しくファイルを配置し直す
3. `vercel` コマンドで新規デプロイ

---

## 💡 Vercel CLIで確実にデプロイする方法

```bash
# 1. 正しくファイルを配置したフォルダに移動
cd career-subsidy-manager

# 2. 配置確認（重要！）
ls -la
# 以下が表示されるはず：
# app/
# package.json
# next.config.js

# 3. Vercel CLIでデプロイ
vercel

# 質問が出たら：
# ? Set up and deploy? → Y
# ? Which scope? → あなたのアカウント
# ? Link to existing project? → N（新規の場合）
# ? What's your project's name? → career-subsidy-manager
# ? In which directory is your code located? → ./  （重要：ルート）

# 4. 本番デプロイ
vercel --prod
```

---

## 🆘 それでもエラーが出る場合

### チェックリスト

- [ ] `app` フォルダがプロジェクトルートに直接ある
- [ ] `app/page.js` と `app/layout.js` が存在する
- [ ] `package.json` がルートにある
- [ ] フォルダが二重になっていない
- [ ] ローカルで `npm run build` が成功する

### デバッグコマンド

```bash
# 現在地を確認
pwd

# ファイル一覧を確認
ls -la

# appフォルダの中身を確認
ls -la app/

# package.jsonの内容を確認
cat package.json

# ローカルビルドテスト
npm install
npm run build
```

すべて成功したら：

```bash
vercel --prod
```

---

## 📧 サポート

このガイドに従ってもエラーが解決しない場合は、以下の情報を提供してください：

1. `ls -la` の出力結果
2. `ls -la app/` の出力結果
3. `npm run build` の完全なエラーメッセージ
4. Vercelのビルドログ全文

これらがあれば正確に問題を特定できます。
