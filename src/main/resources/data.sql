-- 会議室
INSERT INTO meeting_room (room_name) VALUES ('新木場');
INSERT INTO meeting_room (room_name) VALUES ('辰巳');
INSERT INTO meeting_room (room_name) VALUES ('豊洲');
INSERT INTO meeting_room (room_name) VALUES ('月島');
INSERT INTO meeting_room (room_name) VALUES ('新富町');
INSERT INTO meeting_room (room_name) VALUES ('銀座一丁目');
INSERT INTO meeting_room (room_name) VALUES ('有楽町');

-- 会議室の予約可能日
-- 新木場
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE, 1);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE + INTERVAL '1 day', 1);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE - INTERVAL '1 day', 1);

-- 辰巳
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE, 2);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE + INTERVAL '1 day', 2);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE - INTERVAL '1 day', 2);

-- 豊洲
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE, 3);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE + INTERVAL '1 day', 3);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE - INTERVAL '1 day', 3);

-- 月島
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE, 4);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE + INTERVAL '1 day', 4);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE - INTERVAL '1 day', 4);

-- 新富町
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE, 5);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE + INTERVAL '1 day', 5);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE - INTERVAL '1 day', 5);

-- 銀座一丁目
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE, 6);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE + INTERVAL '1 day', 6);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE - INTERVAL '1 day', 6);

-- 有楽町
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE, 7);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE + INTERVAL '1 day', 7);
INSERT INTO reservable_room (reserved_date, room_id) VALUES (CURRENT_DATE - INTERVAL '1 day', 7);

-- ユーザー（平文パスワード）
INSERT INTO usr (user_id, first_name, last_name, password, role_name) VALUES ('taro-yamada', '太郎', '山田', 'password1', 'USER');
INSERT INTO usr (user_id, first_name, last_name, password, role_name) VALUES ('jiro-kimura', '次郎', '木村', 'password1', 'USER');
INSERT INTO usr (user_id, first_name, last_name, password, role_name) VALUES ('saburo-suzuki', '三郎', '鈴木', 'password1', 'USER');
INSERT INTO usr (user_id, first_name, last_name, password, role_name) VALUES ('admin-user', '管理者', '田中', 'password1', 'ADMIN');

-- 予約
INSERT INTO reservation (start_time, end_time, reserved_date, room_id, user_id) VALUES ('10:00', '11:00', CURRENT_DATE, 1, 'taro-yamada');