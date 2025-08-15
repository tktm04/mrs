# 会議室予約システム (MRS)

Spring 徹底入門第 2 版 Chapter14 のチュートリアルで作成した会議室予約システムです。

## 📋 概要

このプロジェクトは、Spring Boot 3.5.4 を使用した会議室予約システムです。以下の機能を提供します：

- 会議室の一覧表示
- 日付別の会議室予約状況確認
- 会議室の予約・キャンセル機能
- ユーザー認証・認可機能
- 重複予約チェック機能

## 🛠 技術スタック

- **Java**: 17
- **Spring Boot**: 3.5.4
- **Spring Data JPA**: 3.5.2
- **Spring Security**: 6.2.9
- **Hibernate**: 6.6.22.Final
- **PostgreSQL**: 15 (Docker)
- **Thymeleaf**: 3.2.1
- **Maven**: 3.9.6
- **Docker**: 最新版

## 📁 プロジェクト構成

```
mrs/
├── src/
│   ├── main/
│   │   ├── java/mrs/
│   │   │   ├── app/                    # アプリケーション層
│   │   │   │   ├── room/              # 会議室関連コントローラー
│   │   │   │   └── reservation/       # 予約関連コントローラー・フォーム
│   │   │   ├── domain/                # ドメイン層
│   │   │   │   ├── model/             # エンティティ
│   │   │   │   ├── repository/        # リポジトリ層
│   │   │   │   └── service/           # サービス層
│   │   │   └── MrsApplication.java    # メインクラス
│   │   └── resources/
│   │       ├── templates/             # Thymeleafテンプレート
│   │       ├── application.properties # アプリケーション設定
│   │       ├── schema.sql             # データベーススキーマ
│   │       └── data.sql               # 初期データ
│   └── test/                          # テストコード
├── docker-compose.yml                 # PostgreSQL設定
├── pom.xml                           # Maven設定
└── README.md                         # このファイル
```

## 🚀 セットアップ

### 前提条件

- Java 17 以上
- Docker Desktop
- Maven 3.6 以上

### 1. リポジトリのクローン

```bash
git clone <repository-url>
cd mrs
```

### 2. PostgreSQL の起動

```bash
docker-compose up -d
```

### 3. アプリケーションの起動

```bash
./mvnw spring-boot:run
```

### 4. アクセス

ブラウザで http://localhost:8080 にアクセス

## 👤 ログイン情報

| ユーザー ID   | パスワード | 役割  |
| ------------- | ---------- | ----- |
| taro-yamada   | password1  | USER  |
| jiro-kimura   | password1  | USER  |
| saburo-suzuki | password1  | USER  |
| admin-user    | password1  | ADMIN |

## 📊 データベース設計

### テーブル構成

- **meeting_room**: 会議室マスタ
- **usr**: ユーザーマスタ
- **reservable_room**: 予約可能会議室（日付別）
- **reservation**: 予約情報

### ER 図

```
meeting_room (1) ←→ (N) reservable_room (N) ←→ (N) reservation (N) ←→ (1) usr
```

## 🔧 主要機能

### 1. 会議室一覧表示

- 日付別の会議室一覧表示
- 前日・翌日へのナビゲーション

### 2. 予約機能

- 30 分単位での時間指定
- 営業時間（9:00-18:00）内での予約
- 重複予約チェック
- 開始時間 < 終了時間の検証

### 3. 予約キャンセル

- 自分の予約のみキャンセル可能
- 管理者は全予約をキャンセル可能

### 4. 認証・認可

- フォーム認証
- ロールベースアクセス制御
- メソッドレベルセキュリティ

## 🧪 テスト

```bash
# テスト実行
./mvnw test

# テストカバレッジ確認
./mvnw jacoco:report
```

## 📦 ビルド・デプロイ

### JAR ファイル作成

```bash
./mvnw clean package
```

### 実行可能 JAR の実行

```bash
java -jar target/mrs-0.0.1-SNAPSHOT.jar
```

## 🔍 開発時の注意点

### 1. データベース設定

- `application.properties`でデータベース接続設定
- `ddl-auto=validate`でスキーマ検証
- 初期データは`data.sql`で投入

### 2. セキュリティ設定

- 開発用に`NoOpPasswordEncoder`を使用
- 本番環境では`BCryptPasswordEncoder`に変更

### 3. ログ設定

- Hibernate SQL ログ出力
- デバッグログ有効化

## 📚 学習ポイント

このチュートリアルで学べる内容：

1. **Spring Boot 3.x**の基本構成
2. **Spring Data JPA**によるデータアクセス
3. **Spring Security**による認証・認可
4. **Thymeleaf**によるサーバーサイドレンダリング
5. **Bean Validation**による入力値検証
6. **カスタムバリデーション**の実装
7. **トランザクション管理**
8. **Docker Compose**による開発環境構築

## 🐛 トラブルシューティング

### よくある問題

1. **ポート 5432 が使用中**

   ```bash
   # 既存のPostgreSQLコンテナを停止
   docker stop $(docker ps -q --filter ancestor=postgres)
   ```

2. **データベース接続エラー**

   ```bash
   # PostgreSQLコンテナの再起動
   docker-compose down && docker-compose up -d
   ```

3. **JAR ファイル実行エラー**
   ```bash
   # Java 17以上がインストールされているか確認
   java -version
   ```

## 📄 ライセンス

このプロジェクトは学習目的で作成されています。

## 🙏 参考資料

- [Spring 徹底入門 第 2 版](https://www.shoeisha.co.jp/book/detail/9784798172471)
- [Spring Boot Reference Documentation](https://docs.spring.io/spring-boot/docs/current/reference/html/)
- [Spring Data JPA Reference Documentation](https://docs.spring.io/spring-data/jpa/docs/current/reference/html/)

## 📞 サポート

問題や質問がある場合は、GitHub の Issues でお知らせください。
