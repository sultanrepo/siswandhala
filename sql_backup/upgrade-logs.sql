CREATE TABLE IF NOT EXISTS train_log (run_date DATE, train_no VARCHAR(10), name VARCHAR(120), dir CHAR(4),
  expected_arr DATETIME, expected_dep DATETIME, delay_min INT, close_at DATETIME, open_at DATETIME,
  raw MEDIUMTEXT, first_seen DATETIME, updated_at DATETIME, PRIMARY KEY (run_date, train_no)) CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS gate_log (id INT AUTO_INCREMENT PRIMARY KEY, at DATETIME, state VARCHAR(8), source VARCHAR(30),
  trains VARCHAR(500), train_count INT, data_age_sec INT, INDEX(at)) CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS observations (id INT AUTO_INCREMENT PRIMARY KEY, at DATETIME, actual VARCHAR(8), reason VARCHAR(20),
  predicted VARCHAR(8), trains VARCHAR(500), INDEX(at)) CHARSET=utf8mb4;
