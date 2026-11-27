# ============================================================
# 01_import.R
# 公的統計データの読み込みと構造確認
#
# 対象データ：
#   ・2015年 国勢調査（CSV）
#   ・2020年 国勢調査（Excel）
#
# このスクリプトでは、データの読み込みと基本的な構造確認を行います。
# 欠損値・重複の処理やデータの加工は、02_cleaning.Rで行います。
# ============================================================


# 1. パッケージの読み込み --------------------------------------

# 初回のみ、必要に応じて次の行のコメントを外して実行します
# install.packages(c("readr", "readxl", "dplyr", "tibble"))

library(readr)
library(readxl)
library(dplyr)
library(tibble)


# 2. ファイルの場所を指定 --------------------------------------

# RStudioでプロジェクト（.Rproj）を開いてから実行してください
project_dir <- getwd()

data_dir <- file.path(project_dir, "data", "raw")

file_2015 <- file.path(data_dir, "population_2015.csv")

# 2020年ファイルの実際のファイル名に合わせています
file_2020 <- file.path(data_dir, "population_2020.xlsx")


# 3. ファイルの存在を確認 --------------------------------------

if (!file.exists(file_2015)) {
  stop(
    "2015年のCSVファイルが見つかりません。\n",
    "確認した場所：", file_2015
  )
}

if (!file.exists(file_2020)) {
  stop(
    "2020年のExcelファイルが見つかりません。\n",
    "確認した場所：", file_2020
  )
}


# 4. 2015年データ（CSV）の文字コードを確認 --------------------

# 文字コードを推定します。
# Windowsで作成された日本語CSVではCP932（Windows-31J）が
# 使用されている場合があります。
encoding_result <- readr::guess_encoding(file_2015)

cat("\n===== 2015年CSVの文字コード推定結果 =====\n")
print(encoding_result)

# 推定結果の最上位候補を使用します。
# 推定できなかった場合はCP932を初期値にします。
if (nrow(encoding_result) > 0 &&
    !is.na(encoding_result$encoding[1]) &&
    encoding_result$encoding[1] != "unknown") {
  csv_encoding <- encoding_result$encoding[1]
} else {
  csv_encoding <- "CP932"
}

cat("\n使用する文字コード：", csv_encoding, "\n")


# 5. 2015年データを読み込む ------------------------------------

# skip = 9 は、先頭9行が説明文で10行目が列名という
# ファイル構成を想定しています。実際のCSVで列名の行が異なる場合は
# skipの数を調整してください。
#
# name_repair = "minimal" により、列名をRが自動変換する処理を抑えます。
# これにより、列名の make.names() に起因するエラーを避けやすくします。

population_2015 <- readr::read_csv(
  file = file_2015,
  skip = 9,
  locale = readr::locale(encoding = csv_encoding),
  show_col_types = FALSE,
  name_repair = "minimal"
)

cat("\n===== 2015年データの読み込み完了 =====\n")


# 6. 2020年データ（Excel）のシートを確認 ----------------------

excel_sheets_2020 <- readxl::excel_sheets(file_2020)

cat("\n===== 2020年Excelのシート一覧 =====\n")
print(excel_sheets_2020)

# b01_01というシートがあれば使用し、なければ先頭のシートを使用します。
if ("b01_01" %in% excel_sheets_2020) {
  sheet_2020 <- "b01_01"
} else {
  sheet_2020 <- excel_sheets_2020[1]
}

cat("\n読み込むシート：", sheet_2020, "\n")


# 7. 2020年データを読み込む ------------------------------------

# skip = 14 は、15行目が列名という構成を想定しています。
# Excelの実際の列名の行が異なる場合はskipの数を調整してください。

population_2020 <- readxl::read_excel(
  path = file_2020,
  sheet = sheet_2020,
  skip = 14,
  .name_repair = "minimal"
)

cat("\n===== 2020年データの読み込み完了 =====\n")


# 8. データの大きさを確認 --------------------------------------

cat("\n===== データの行数・列数 =====\n")

cat("\n2015年データ\n")
print(dim(population_2015))
nrow(population_2015)
ncol(population_2015)

cat("\n2020年データ\n")
print(dim(population_2020))
nrow(population_2020)
ncol(population_2020)

# 9. 列名を確認 ------------------------------------------------

cat("\n===== 2015年データの列名 =====\n")
print(names(population_2015))

cat("\n===== 2020年データの列名 =====\n")
print(names(population_2020))


# 10. データ型とデータ構造を確認 -------------------------------

cat("\n===== 2015年データの構造（glimpse） =====\n")
dplyr::glimpse(population_2015)
# 各変数の欠損値の数
colSums(is.na(population_2015))

cat("\n===== 2020年データの構造（glimpse） =====\n")
dplyr::glimpse(population_2020)
# 各変数の欠損値の数
colSums(is.na(population_2020))

# 11. 基本統計量を確認（summary） ------------------------------

cat("\n===== 2015年データの基本統計量（summary） =====\n")
print(summary(population_2015))

cat("\n===== 2020年データの基本統計量（summary） =====\n")
print(summary(population_2020))


# 12. データの先頭・末尾を確認 --------------------------------

cat("\n===== 2015年データの先頭6行 =====\n")
print(head(population_2015))

cat("\n===== 2020年データの先頭6行 =====\n")
print(head(population_2020))

cat("\n===== 2015年データの末尾6行 =====\n")
print(tail(population_2015))

cat("\n===== 2020年データの末尾6行 =====\n")
print(tail(population_2020))


# 13. 確認結果 ------------------------------------------------

cat("\n===== 読み込み・構造確認が完了しました =====\n")
cat("次の工程では02_cleaning.Rで、欠損値・重複・列の整理などを行います。\n")
