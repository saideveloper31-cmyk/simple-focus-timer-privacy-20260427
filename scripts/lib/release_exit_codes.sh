#!/bin/bash

# リリース系スクリプト共通の終了コード定義。
# 0: 成功
# 1: 実行時エラー（外部コマンド失敗、要件未充足など）
# 2: 引数・入力エラー

EXIT_RUNTIME_ERROR=1
EXIT_INVALID_ARGUMENT=2
