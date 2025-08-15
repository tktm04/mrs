-- テーブルを削除（依存関係を考慮した順序、CASCADEで制約も削除）
DROP TABLE IF EXISTS reservation CASCADE;
DROP TABLE IF EXISTS reservable_room CASCADE;
DROP TABLE IF EXISTS usr CASCADE;
DROP TABLE IF EXISTS meeting_room CASCADE;

-- 会議室テーブル
CREATE TABLE IF NOT EXISTS meeting_room (
    room_id SERIAL NOT NULL,
    room_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (room_id)
);

-- 予約可能会議室テーブル
CREATE TABLE IF NOT EXISTS reservable_room (
    reserved_date DATE NOT NULL,
    room_id INT4 NOT NULL,
    PRIMARY KEY (reserved_date, room_id)
);

-- 予約テーブル
CREATE TABLE IF NOT EXISTS reservation (
    reservation_id SERIAL NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    reserved_date DATE NOT NULL,
    room_id INT4 NOT NULL,
    user_id VARCHAR(255) NOT NULL,
    PRIMARY KEY (reservation_id)
);

-- ユーザーテーブル
CREATE TABLE IF NOT EXISTS usr (
    user_id VARCHAR(255) NOT NULL,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (user_id)
);

-- 外部キー制約の追加
ALTER TABLE reservable_room ADD CONSTRAINT FK_reservable_room_meeting_room 
    FOREIGN KEY (room_id) REFERENCES meeting_room(room_id);

ALTER TABLE reservation ADD CONSTRAINT FK_reservation_reservable_room 
    FOREIGN KEY (reserved_date, room_id) REFERENCES reservable_room(reserved_date, room_id);

ALTER TABLE reservation ADD CONSTRAINT FK_reservation_user 
    FOREIGN KEY (user_id) REFERENCES usr(user_id);