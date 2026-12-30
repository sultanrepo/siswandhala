CREATE TABLE IF NOT EXISTS visits (
  sid CHAR(32) PRIMARY KEY, visitor CHAR(32) NOT NULL, started DATETIME NOT NULL, last_seen DATETIME NOT NULL,
  seconds INT NOT NULL DEFAULT 0, device VARCHAR(10), lang VARCHAR(5), source VARCHAR(60), installed TINYINT DEFAULT 0,
  INDEX(started), INDEX(last_seen), INDEX(visitor)) CHARSET=utf8mb4;
