-- Draft foundation schema; not deployed.
PRAGMA foreign_keys=ON;
CREATE TABLE sources(id TEXT PRIMARY KEY, url TEXT NOT NULL);
CREATE TABLE acquisitions(id INTEGER PRIMARY KEY, source_id TEXT NOT NULL REFERENCES sources(id), retrieved_utc TEXT NOT NULL, http_status INTEGER, sha256 TEXT, parser_version TEXT, outcome TEXT NOT NULL);
CREATE TABLE claims(id INTEGER PRIMARY KEY, source_id TEXT NOT NULL REFERENCES sources(id), subject_id TEXT NOT NULL, revision_hash TEXT NOT NULL, acquisition_id INTEGER NOT NULL REFERENCES acquisitions(id), event_utc TEXT, disclosed_utc TEXT, updated_utc TEXT, evidence_url TEXT NOT NULL, claim_json TEXT NOT NULL, UNIQUE(source_id,subject_id,revision_hash));
