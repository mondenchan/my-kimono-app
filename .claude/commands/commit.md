---
description: AIによる自動コミットメッセージ生成とコミット実行
argument-hint: [commit-type]
allowed-tools: Bash(git add:*), Bash(git status:*), Bash(git commit:*), Bash(git diff:*)
---

# 自動コミット

## 現在のGit状態
!`git status`

## 変更内容
!`git diff --staged`

## タスク
上記の変更内容を分析し、以下の形式でコミットを作成してください。

### コミットメッセージ形式
- タイプ: $ARGUMENTS（feat, fix, docs, style, refactor, test, choreのいずれか）
- 形式: `<タイプ>: <簡潔な説明>`
- 本文: 変更の詳細（必要な場合）

### 指示
1. 変更内容を理解する
2. 適切なコミットメッセージを作成する
3. `git commit -m "メッセージ"` を実行する

コミットタイプが指定されていない場合は、変更内容から適切なタイプを判断してください。
