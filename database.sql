-- COURTSIDE 系籃訓練管理資料庫（SQLite）
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS players (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  jersey_number INTEGER NOT NULL UNIQUE,
  position TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS training_sessions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  session_date TEXT NOT NULL,
  start_time TEXT,
  end_time TEXT,
  venue TEXT,
  notes TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS drills (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  category TEXT NOT NULL,
  duration_minutes INTEGER NOT NULL DEFAULT 0,
  description TEXT
);

CREATE TABLE IF NOT EXISTS attendance (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  session_id INTEGER,
  player_id INTEGER NOT NULL,
  status TEXT NOT NULL CHECK(status IN ('出席','請假','缺席')),
  note TEXT,
  recorded_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(session_id) REFERENCES training_sessions(id) ON DELETE SET NULL,
  FOREIGN KEY(player_id) REFERENCES players(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_sessions_date ON training_sessions(session_date);
CREATE INDEX IF NOT EXISTS idx_attendance_player ON attendance(player_id);

-- 範例資料；正式使用時可依實際球員與行程修改
INSERT OR IGNORE INTO players(name, jersey_number, position) VALUES
('林子翔',3,'後衛'),('陳冠宇',7,'得分後衛'),('黃柏翰',11,'小前鋒'),
('張家豪',15,'大前鋒'),('吳承恩',21,'中鋒'),('李昱廷',23,'得分後衛');

INSERT INTO drills(title,category,duration_minutes,description) VALUES
('動態熱身與基本運球','個人技巧',15,'慢跑、動態伸展、左右手運球與變向'),
('定點投籃與接球出手','投籃',25,'五個位置定點投籃並記錄命中數'),
('切入終結訓練','進攻',20,'左右手上籃、變向與對抗終結'),
('一對一防守與滑步','防守',20,'防守姿勢、側向滑步與回追補位'),
('擋拆與團隊輪轉','團隊戰術',25,'擋拆閱讀、防守溝通與弱邊輪轉'),
('折返跑與收操','體能',15,'短距離折返跑、伸展與補水');
