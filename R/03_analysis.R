
# ============================================================
# 03_analysis.R
# 公的統計データの分析
# 対象：2015年・2020年の都道府県別人口データ
# 目的：人口増減数・人口増減率の計算と可視化
# ============================================================


# 1. パッケージの読み込み ------------------------------------

library(dplyr)
library(ggplot2)
library(readr)


# 2. データの読み込み ----------------------------------------

# クリーニング済みデータを読み込む
population_comparison <- read_csv(
  "data/processed/population_comparison.csv",
  show_col_types = FALSE
)

# データの基本情報を確認
cat("【データの行数・列数】\n")
print(dim(population_comparison))

cat("\n【データの構造】\n")
glimpse(population_comparison)

cat("\n【データの先頭】\n")
print(head(population_comparison))


# 3. データの確認 --------------------------------------------

# 必要な列が存在するか確認
required_columns <- c(
  "都道府県",
  "人口_2015",
  "人口_2020"
)

if (!all(required_columns %in% names(population_comparison))) {
  stop("必要な列が存在しません。02_cleaning.Rを確認してください。")
}

# 都道府県数を確認
if (nrow(population_comparison) != 47) {
  stop("データが47都道府県分になっていません。")
}

# 欠損値を確認
cat("\n【欠損値の数】\n")
print(colSums(is.na(population_comparison)))

# 人口データに欠損値がある場合は停止
if (any(is.na(population_comparison$人口_2015)) ||
    any(is.na(population_comparison$人口_2020))) {
  stop("人口データに欠損値があります。")
}

# 人口データが数値型か確認
if (!is.numeric(population_comparison$人口_2015) ||
    !is.numeric(population_comparison$人口_2020)) {
  stop("人口データが数値型ではありません。")
}


# 4. 人口増減数・人口増減率の計算 ----------------------------

population_analysis <- population_comparison %>%
  mutate(
    # 2015年から2020年までの人口増減数
    人口増減数 = 人口_2020 - 人口_2015,
    
    # 2015年を基準とした人口増減率（％）
    人口増減率 = 人口増減数 / 人口_2015 * 100
  )

# 計算結果を確認
cat("\n【人口増減数・人口増減率】\n")
print(
  population_analysis %>%
    select(都道府県, 人口_2015, 人口_2020,
           人口増減数, 人口増減率)
)


# 5. 記述統計量の算出 ----------------------------------------

cat("\n【人口増減数の記述統計量】\n")
print(summary(population_analysis$人口増減数))

cat("\n【人口増減率の記述統計量】\n")
print(summary(population_analysis$人口増減率))

# 平均値と標準偏差
cat("\n【人口増減率の平均値】\n")
print(mean(population_analysis$人口増減率))

cat("\n【人口増減率の標準偏差】\n")
print(sd(population_analysis$人口増減率))


# 6. 人口増加・人口減少の分類 --------------------------------

population_analysis <- population_analysis %>%
  mutate(
    人口変化 = case_when(
      人口増減数 > 0 ~ "人口増加",
      人口増減数 < 0 ~ "人口減少",
      TRUE ~ "変化なし"
    )
  )

# 人口増加・減少の都道府県数を集計
cat("\n【人口増加・減少の都道府県数】\n")

population_analysis %>%
  count(人口変化) %>%
  print()


# 7. 人口増減率のランキング ----------------------------------

# 人口増加率が高い都道府県
cat("\n【人口増減率 上位10都道府県】\n")

population_analysis %>%
  arrange(desc(人口増減率)) %>%
  select(都道府県, 人口増減率) %>%
  head(10) %>%
  print()

# 人口減少率が大きい都道府県
cat("\n【人口増減率 下位10都道府県】\n")

population_analysis %>%
  arrange(人口増減率) %>%
  select(都道府県, 人口増減率) %>%
  head(10) %>%
  print()


# 8. 人口増減率のグラフ作成 ----------------------------------

# 人口増減率を棒グラフで表示
plot_change_rate <- ggplot(
  population_analysis,
  aes(
    x = reorder(都道府県, 人口増減率),
    y = 人口増減率
  )
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "都道府県別の人口増減率（2015年～2020年）",
    x = "都道府県",
    y = "人口増減率（％）"
  ) +
  theme_minimal()

# グラフを表示
print(plot_change_rate)


# 9. 人口増減数のグラフ作成 ----------------------------------

plot_change_number <- ggplot(
  population_analysis,
  aes(
    x = reorder(都道府県, 人口増減数),
    y = 人口増減数
  )
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "都道府県別の人口増減数（2015年～2020年）",
    x = "都道府県",
    y = "人口増減数（人）"
  ) +
  theme_minimal()

# グラフを表示
print(plot_change_number)


# 10. グラフの保存 -------------------------------------------

# グラフの保存先フォルダを作成
if (!dir.exists("output/figures")) {
  dir.create("output/figures", recursive = TRUE)
}

# 人口増減率のグラフを保存
ggsave(
  "output/figures/population_change_rate.png",
  plot = plot_change_rate,
  width = 10,
  height = 8,
  dpi = 300
)

# 人口増減数のグラフを保存
ggsave(
  "output/figures/population_change_number.png",
  plot = plot_change_number,
  width = 10,
  height = 8,
  dpi = 300
)


# 11. 分析結果のCSV出力 --------------------------------------

# 分析結果をCSV形式で保存
write_csv(
  population_analysis,
  "data/processed/population_analysis.csv"
)


# 12. 分析結果の最終確認 --------------------------------------

cat("\n【分析結果の確認】\n")
print(
  population_analysis %>%
    select(都道府県, 人口_2015, 人口_2020,
           人口増減数, 人口増減率, 人口変化)
)

cat("\n分析が完了しました。\n")
cat("CSV：data/processed/population_analysis.csv\n")
cat("グラフ：output/figures/\n")

