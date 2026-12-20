# Japan Social Data Analysis
![R](https://img.shields.io/badge/R-276DC3?style=flat&logo=r&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat&logo=github&logoColor=white)
![Status](https://img.shields.io/badge/Status-In%20Progress-orange?style=flat)
## 概要

Rを使って、日本の公的統計・社会データを分析するプロジェクトです。

データの取得・読み込みから、データクリーニング、統計解析、可視化、結果の考察まで、一連の分析過程を実践しながら学習していきます。

分析コードはGitHubで管理し、分析の背景や手法、実行結果の解説はnoteで公開しています。

## プロジェクトの目的

本プロジェクトでは、以下の内容を目標としています。

- Rを使った実践的なデータ分析能力の向上
- 公的統計データの取得・加工方法の習得
- データクリーニングから統計解析までの一連の流れの理解
- 記述統計や統計的手法の理解と適切な解釈
- ggplot2を用いたデータ可視化
- GitHubを活用した分析コードの管理と再現性の確保

## 分析テーマ

メインテーマは「日本の公的統計・社会データ」です。

最初の分析テーマとして、2015年と2020年の国勢調査データを用いた都道府県別人口の比較を行っています。

具体的には、以下の内容を分析します。

- 2015年・2020年の都道府県別人口
- 都道府県別の人口増減数
- 都道府県別の人口増減率
- 人口増加・減少の地域差
- 人口増減率の記述統計量
- 人口変化の可視化

今後は、出生率、所得、雇用、高齢化などの社会経済指標にも分析対象を広げていく予定です。

## 使用データ

### 国勢調査

| 年次 | 統計調査 | データ形式 |
|---|---|---|
| 2015年 | 平成27年国勢調査 | CSV |
| 2020年 | 令和2年国勢調査 | Excel |

データ取得先：

- [e-Stat 政府統計の総合窓口](https://www.e-stat.go.jp/)
- [総務省統計局 国勢調査](https://www.stat.go.jp/data/kokusei/2020/index.html)

2015年のデータ：
[統計データダウンロード](https://www.e-stat.go.jp/stat-search/file-download?statInfId=000032142402&fileKind=0)

※使用するデータの再配布条件や利用規約を確認してください。元データはGitHubに直接登録せず、取得先から各自でダウンロードする運用を基本とします。

## 使用環境・パッケージ

### 開発環境

- R
- RStudio
- Git
- GitHub

### 使用パッケージ

| パッケージ | 用途 |
|---|---|
| dplyr | データ加工・集計 |
| readr | CSVの読み込み・保存 |
| readxl | Excelファイルの読み込み |
| ggplot2 | グラフ作成 |

必要なパッケージは、Rで以下を実行してインストールできます。

```r
install.packages(c(
  "dplyr",
  "readr",
  "readxl",
  "ggplot2"
))
```

## フォルダ構成

```text
japan-social-data-/
│
├── R/
│   ├── 01_import.R
│   ├── 02_cleaning.R
│   └── 03_analysis.R
│
├── data/
│   ├── raw/
│   │   ├── population_2015.csv
│   │   └── b01_01.xlsx
│   │
│   └── processed/
│       ├── population_comparison.csv
│       └── population_analysis.csv
│
├── output/
│   └── figures/
│       ├── population_change_rate.png
│       └── population_change_number.png
│
├── README.md
├── .gitignore
└── japan-social-data-.Rproj
```

※実際のファイル名や保存状況に応じて、構成は更新していきます。

## 分析の進め方

分析は以下の順番で進めます。

### 01_import.R：データの読み込み

- 2015年の人口データをCSVから読み込む
- 2020年の人口データをExcelから読み込む
- 読み込み時の文字コードやデータ形式を確認する

### 02_cleaning.R：データクリーニング

- データの行数・列数・列名・データ型の確認
- 欠損値・重複データの確認
- 都道府県別の総人口を抽出
- 2015年と2020年のデータを統合
- 47都道府県のデータがそろっていることを確認
- 加工済みデータをCSV形式で保存

出力ファイル：

`data/processed/population_comparison.csv`

### 03_analysis.R：統計分析・可視化

- 人口増減数の計算
- 人口増減率の計算
- 記述統計量の算出
- 人口増加・減少した都道府県の分類
- 人口増減率のランキング
- 人口増減数・人口増減率のグラフ作成
- 分析結果をCSV形式で保存

出力ファイル：

- `data/processed/population_analysis.csv`
- `output/figures/population_change_rate.png`
- `output/figures/population_change_number.png`

## 実行方法

### 1. リポジトリを取得

GitHubから本リポジトリをクローンします。

```bash
git clone https://github.com/KaomojiAA/japan-social-data-.git
```

### 2. RStudioでプロジェクトを開く

`japan-social-data-.Rproj` を開きます。

### 3. 元データを配置

取得した2015年・2020年のデータを、以下のフォルダに配置します。

```text
data/raw/
```

### 4. スクリプトを順番に実行

以下の順番でRスクリプトを実行します。

1. `R/01_import.R`
2. `R/02_cleaning.R`
3. `R/03_analysis.R`

各スクリプトを実行することで、データの読み込みから分析結果の出力まで進められます。

## 分析上の注意点

- 分析対象は2015年・2020年の47都道府県の総人口です。
- 全国、市区町村、人口集中地区など、異なる集計単位のデータを混在させないようにします。
- 欠損値や重複データは、内容を確認せず機械的に削除しない方針です。
- 人口増減率は2015年の人口を基準として計算します。
- 都道府県別人口増減率の単純平均と、全国全体の人口増減率は異なる指標です。
- 人口の変化を記述的に比較するものであり、人口増減の原因を直接特定するものではありません。

## note連載記事

本プロジェクトの分析過程や解説は、noteで連載しています。

### 第1回：プロジェクト始動・環境構築

[R×統計学｜公的統計を使って日本社会をデータ分析してみる](https://note.com/crisp_beetle8875/n/n5ad171b7c7d2)

Rによるデータ分析プロジェクトの目的、開発環境の構築、GitHubの準備について解説しています。

### 第2回：データ構造の確認

[R×統計学｜公的統計データの構造を確認する](https://note.com/crisp_beetle8875/n/n0b95be0b1d11)

2015年・2020年の国勢調査データを読み込み、glimpse() や summary() などを使ってデータの構造を確認しています。

### 第3回：データクリーニング

[R×統計学 第三章｜公的統計データを分析できる形に整える](https://note.com/crisp_beetle8875/n/n2e6db479acc2)

欠損値・重複の確認、都道府県別人口の抽出、2015年と2020年のデータ統合について解説しています。

### 第4回：人口増減率の分析

[R×統計学 第四章｜都道府県別の人口増減率を分析する](https://note.com/crisp_beetle8875/n/n60d5a7366a2c)

人口増減数・人口増減率の計算、記述統計、ランキング、グラフによる可視化について解説しています。

## 今後の予定

今後は、以下のような分析に取り組む予定です。

- より発展的なデータ可視化
- 都道府県別の社会経済指標との比較
- 相関分析
- 仮説検定
- 単回帰分析・重回帰分析
- 回帰モデルの診断
- 地域特性の分析

最終的には、公的統計データを用いて日本の社会・地域が抱える課題を定量的に分析できるようになることを目指します。

## ライセンス

本リポジトリ内の分析コードの利用条件については、リポジトリに設定したライセンスを確認してください。

なお、e-Statなどから取得した統計データの利用条件は、それぞれの提供元の規約に従います。

## Author

Kaomoji

GitHub: https://github.com/KaomojiAA/japan-social-data-

note: https://note.com/crisp_beetle8875
