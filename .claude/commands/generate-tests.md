---
description: コードに対するテストを自動生成します
argument-hint: [file-path] [test-type]
allowed-tools: Read, Write, Glob, Bash(npm test:*)
---

# テスト生成

## 対象ファイル
@$1

## テストタイプ
$2（unit, integration, e2e のいずれか。省略時は unit）

## タスク
上記のファイルを分析し、テストを生成してください。

### テスト生成方針

#### 1. テストケースの洗い出し
- 正常系: 期待される入力での動作
- 異常系: エラーが発生するケース
- 境界値: 境界値での動作
- エッジケース: 特殊な条件での動作

#### 2. テスト構造
```typescript
describe('対象のモジュール名', () => {
  describe('関数名', () => {
    it('正常系: 期待される動作の説明', () => {
      // Arrange
      // Act
      // Assert
    });

    it('異常系: エラーケースの説明', () => {
      // テスト内容
    });
  });
});
```
