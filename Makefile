# 職務経歴書ビルド用Makefile

# 変数定義
LATEX = /usr/local/texlive/2025/bin/universal-darwin/lualatex
TARGET = resume
OUTPUT_DIR = output
SOURCES = $(TARGET).tex sections/*.tex

# デフォルトターゲット
all: $(OUTPUT_DIR)/$(TARGET).pdf

# PDFファイル生成
$(OUTPUT_DIR)/$(TARGET).pdf: $(SOURCES)
	@mkdir -p $(OUTPUT_DIR)
	$(LATEX) -output-directory=$(OUTPUT_DIR) $(TARGET).tex
	$(LATEX) -output-directory=$(OUTPUT_DIR) $(TARGET).tex

# クリーンアップ
clean:
	@rm -rf $(OUTPUT_DIR)
	@rm -f *.aux *.log *.toc *.out *.fdb_latexmk *.fls *.synctex.gz

# 強制リビルド
rebuild: clean all

# PDFをブラウザで開く（macOS）
view: $(OUTPUT_DIR)/$(TARGET).pdf
	@open $(OUTPUT_DIR)/$(TARGET).pdf

# ディレクトリ構造表示
tree:
	@echo "プロジェクト構造:"
	@find . -type f -name "*.tex" -o -name "Makefile" | sort

# ヘルプ
help:
	@echo "利用可能なコマンド:"
	@echo "  make         - 職務経歴書PDFを生成"
	@echo "  make clean   - 一時ファイルを削除"
	@echo "  make rebuild - クリーンビルド"
	@echo "  make view    - PDFをブラウザで開く"
	@echo "  make tree    - ファイル構造を表示"
	@echo "  make help    - このヘルプを表示"

.PHONY: all clean rebuild view tree help