# KimonoSandbox 設計ドキュメント

## 1. コンセプト

| 項目 | 内容 |
|------|------|
| ターゲット | 日本文化を守りたいと願う人 |
| ゴール | 「着物＝大変」というイメージを減らす |
| キーバリュー | 心理的安全性、Markdown対応、称賛文化（LGTM） |

---

## 2. 機能一覧

| 機能 | 認証 | 備考 |
|------|------|------|
| ユーザー登録 | 不要 | |
| ログイン/ログアウト | - | |
| 着物ログ一覧・詳細表示 | 不要 | 誰でも閲覧可 |
| 着物ログ投稿 | 必要 | |
| 着物ログ編集・削除 | 必要 | **本人のみ** |
| LGTM（いいね） | 必要 | 1ユーザー1ログにつき1回 |

---

## 3. テーブル定義

### 共通事項
- 全テーブルに `id`, `created_at`, `updated_at` を持つ
- 外部キー制約あり、参照整合性を保証

### users

| カラム | 型 | NULL | 制約・備考 |
|--------|-----|------|------------|
| name | string | NO | 必須 |
| email | string | NO | 必須、一意、メール形式 |
| password_digest | string | NO | bcryptハッシュ、**平文保存禁止** |

### kimono_logs

| カラム | 型 | NULL | 制約・備考 |
|--------|-----|------|------------|
| user_id | integer | NO | FK: users.id、`dependent: :destroy` |
| title | string | NO | 必須 |
| content | text | NO | 必須、Markdown形式 |
| kimono_type | string | YES | 例: 小紋、紬、振袖、浴衣 |
| mobility | integer | YES | 1〜5の5段階（1:動きにくい〜5:動きやすい） |
| reactions | text | YES | 周囲の反応（自由記述） |

**削除時の挙動**: ユーザー削除時、紐づく着物ログも**物理削除**

### likes

| カラム | 型 | NULL | 制約・備考 |
|--------|-----|------|------------|
| user_id | integer | NO | FK: users.id |
| kimono_log_id | integer | NO | FK: kimono_logs.id |

**制約**: `(user_id, kimono_log_id)` で一意（重複いいね防止）
**削除時の挙動**: ユーザーまたは着物ログ削除時、紐づくLGTMも**物理削除**

---

## 4. ER図

```
users ||--o{ kimono_logs : "1人が複数投稿"
users ||--o{ likes : "1人が複数いいね"
kimono_logs ||--o{ likes : "1投稿に複数いいね"
```

---

## 5. バリデーションルール

| モデル | カラム | ルール |
|--------|--------|--------|
| User | name | 必須 |
| User | email | 必須、一意、メール形式 |
| User | password | 必須（has_secure_password） |
| KimonoLog | title | 必須 |
| KimonoLog | content | 必須 |
| KimonoLog | mobility | 1〜5の範囲（入力時のみ） |
| Like | user_id + kimono_log_id | 組み合わせで一意 |

---

## 6. 技術スタック

| 用途 | 技術 |
|------|------|
| フレームワーク | Rails 8.1 |
| DB | SQLite3 |
| 認証 | bcrypt (has_secure_password) |
| フロントエンド | Hotwire (Turbo + Stimulus) |
| Markdown | Redcarpet |
