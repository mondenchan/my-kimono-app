# CLAUDE.md - KimonoSandbox 開発ルール

@~/.claude/personal.local.md

## 1. コマンド

```bash
# サーバー起動
bin/rails s -b 0.0.0.0

# DB操作
bin/rails db:migrate
bin/rails db:reset        # 開発環境のみ

# 品質チェック
bin/rubocop -A            # 自動修正
bin/brakeman              # セキュリティ
```

## 2. 命名規則

| 対象 | 規則 | 例 |
|------|------|-----|
| テーブル名 | snake_case（複数形） | `kimono_logs` |
| カラム名 | snake_case | `user_id`, `kimono_type` |
| モデル名 | PascalCase（単数形） | `KimonoLog` |
| コントローラー | PascalCase（複数形） | `KimonoLogsController` |
| ビューファイル | snake_case | `_form.html.erb` |

## 3. 禁止事項

- [ ] **物理削除のみ**: 論理削除（deleted_at）は使用しない
- [ ] **N+1禁止**: 一覧取得時は必ず `includes` を使用
- [ ] **マジックナンバー禁止**: mobility以外の数値はEnum化すること
- [ ] **平文パスワード禁止**: 必ず `has_secure_password` を使用

## 4. 必須パターン

### 認証チェック
```ruby
before_action :require_login, except: [:index, :show]
```

### 認可チェック（本人確認）
```ruby
before_action :authorize_user, only: [:edit, :update, :destroy]

def authorize_user
  redirect_to root_path unless @kimono_log.user == current_user
end
```

### N+1対策
```ruby
KimonoLog.includes(:user, :likes).order(created_at: :desc)
```

## 5. Markdown設定（変更禁止）

| オプション | 値 | 理由 |
|------------|-----|------|
| filter_html | true | XSS対策 |
| hard_wrap | true | 改行を反映 |
| fenced_code_blocks | true | ```対応 |

## 6. UI文言（日本語統一）

| 場面 | 文言 |
|------|------|
| ログイン成功 | ログインしました |
| ログアウト | ログアウトしました |
| 投稿成功 | 着物ログを投稿しました |
| 更新成功 | 着物ログを更新しました |
| 削除成功 | 着物ログを削除しました |
| 認証エラー | ログインが必要です |
| 認可エラー | 権限がありません |
| LGTM | LGTMしました / LGTMを取り消しました |

## 7. ディレクトリ構成（主要ファイル）

```
app/
├── controllers/
│   ├── application_controller.rb  # current_user, require_login
│   ├── kimono_logs_controller.rb  # メインCRUD
│   ├── likes_controller.rb        # LGTM（Turbo Stream対応）
│   ├── sessions_controller.rb     # ログイン/ログアウト
│   └── users_controller.rb        # 新規登録
├── helpers/
│   └── application_helper.rb      # markdown()
├── models/
│   ├── user.rb           # has_secure_password
│   ├── kimono_log.rb     # likes_count, liked_by?
│   └── like.rb           # uniqueness validation
└── views/
    └── likes/
        ├── _button.html.erb           # LGTMボタン
        ├── create.turbo_stream.erb    # 非同期更新
        └── destroy.turbo_stream.erb
```
