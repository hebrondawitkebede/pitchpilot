CREATE TABLE IF NOT EXISTS runs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  ts TEXT NOT NULL,
  context TEXT,
  problem INTEGER, customer INTEGER, evidence INTEGER, solution INTEGER, model INTEGER,
  avg REAL, verdict TEXT, weakest TEXT
);
