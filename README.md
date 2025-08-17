# LaTeX 職務経歴書テンプレート

プロフェッショナルな職務経歴書を作成するためのLaTeXテンプレートです。改ページ対応の表組み機能と統一されたレイアウトデザインを特徴としています。

## 主な特徴

- 📄 **モジュラー構造**: セクションごとに分割されたファイル構成
- 📏 **統一された表デザイン**: 全ての表で一貫した横幅とスタイル
- 📖 **改ページ対応**: 長い内容でも自動的にページ分割される表機能
- 🎨 **プロフェッショナルなデザイン**: 清潔で読みやすいレイアウト
- ⚡ **簡単ビルド**: Makefileによるワンコマンドビルド

## 必要環境

- **LaTeX**: LuaLaTeX (TeX Live 2020以降推奨)
- **必要パッケージ**:
  - `ltjsarticle` (日本語文書クラス)
  - `geometry`, `enumitem`, `array`, `tabularx`, `longtable`
  - `xcolor`, `titlesec`, `colortbl`, `booktabs`

## ファイル構成

```
resume/
├── README.md           # このファイル
├── Makefile           # ビルド自動化
├── resume.tex         # メインファイル
├── .gitignore         # Git除外設定
├── sections/          # セクション別ファイル
│   ├── summary.tex    # 職務要約
│   ├── experience.tex # 職歴
│   ├── education.tex  # 学歴
│   ├── skills.tex     # 技術スキル
│   └── certifications.tex # 資格・認定
└── output/            # 生成されるPDFファイル
    └── resume.pdf
```

## 使用方法

### 1. 基本的なビルド

```bash
# PDFを生成
make

# PDFを生成して開く
make view

# 一時ファイルを削除
make clean

# 強制リビルド
make rebuild
```

### 2. 個人情報の設定

`resume.tex` の以下の部分を編集してください：

```latex
% ヘッダー部分
\resumeheader
  {あなたの名前}
  {〒123-4567　住所}
  {電話: 090-1234-5678　メール: your@email.com}
  {GitHub: github.com/yourusername}
```

### 3. セクションの編集

各セクションは `sections/` ディレクトリ内の個別ファイルで管理されています：

- **職務要約**: `sections/summary.tex`
- **職歴**: `sections/experience.tex`
- **学歴**: `sections/education.tex`
- **技術スキル**: `sections/skills.tex`
- **資格・認定**: `sections/certifications.tex`

## テーブルコマンド

### 基本テーブル（推奨）
```latex
\unifiedexperiencetable
{期間}
{会社名}
{職種}
{主な技術}
{職務内容}
{主要プロジェクト}
```

### 改ページ対応テーブル
内容が長い場合は以下を使用：
```latex
\breakableexperiencetable
{期間}
{会社名}
{職種}
{主な技術}
{職務内容}
{主要プロジェクト}
```

### その他のテーブル
- `\educationtable{学校名}{期間}{学部・学科}{詳細}`
- `\certificationtable{資格名}{取得日}{詳細}`

## カスタマイズ

### 色の変更
`resume.tex` の色定義部分を編集：
```latex
\definecolor{headerbg}{RGB}{240,240,240}
\definecolor{lightgray}{RGB}{250,250,250}
\definecolor{projectbg}{RGB}{245,245,250}
```

### マージンの調整
```latex
\usepackage[margin=15mm]{geometry}  % マージンを15mmに設定
```

### フォントサイズの変更
```latex
\documentclass[12pt,a4paper]{ltjsarticle}  % 12ptフォント
```

## 利用可能なMakeコマンド

- `make` / `make all` - 職務経歴書PDFを生成
- `make clean` - 一時ファイルを削除
- `make rebuild` - クリーンビルド
- `make view` - PDFをブラウザで開く（macOS）
- `make tree` - プロジェクトファイル構造を表示
- `make help` - ヘルプを表示

## トラブルシューティング

### コンパイルエラーが発生する場合
1. LuaLaTeXがインストールされていることを確認
2. 必要なパッケージがインストールされていることを確認
3. `make clean` でクリーンビルドを試行

### 日本語が表示されない場合
- LuaLaTeXを使用していることを確認
- 日本語フォントが適切にインストールされていることを確認

## ライセンス

このテンプレートはMITライセンスの下で公開されています。個人・商用問わず自由にご利用ください。

## 貢献

バグ報告や機能改善の提案は、GitHubのIssuesまたはPull Requestでお願いします。

---

🤖 このテンプレートは[Claude Code](https://claude.ai/code)を使用して開発されました。