# CISI Engineering Architecture

## Design objective

Support the scientific investigation of extraterrestrial life,
intelligence, habitable worlds and anomalous astronomical
phenomena through defensive cybersecurity intelligence.

## Intelligence pipeline

1. Authoritative public-source acquisition.
2. Private content-addressed evidence preservation.
3. Schema validation and normalization.
4. SQLite claim and revision storage.
5. Scientific relevance and dependency correlation.
6. Evidence classification and confidence assessment.
7. Defensive analysis and notification.
8. Publication validation.
9. Public intelligence distribution.

Acquisition does not establish scientific relevance.
Scientific relevance does not establish actual exposure.
Exposure does not establish exploitation.
Exploitation does not establish scientific data compromise.

## Storage

Maintain separate engineering and operational state directories.

Private operational state shall include:

- Original source payloads.
- Content-addressed evidence.
- Normalized SQLite databases.
- Acquisition and validation logs.
- Consistent database backups.
- Unpublished analysis.

Public artifacts shall be generated separately and validated
before publication.

Use SHA-256 evidence identifiers, atomic transactions,
SQLite foreign keys, WAL mode and consistent backups.

## Acquisition

Use modular, source-specific adapters.

Require:

- Verified source identity and endpoint.
- Source-specific licensing assessment.
- UTC acquisition timestamps.
- HTTP response metadata.
- Payload integrity hashes.
- Parser and schema versions.
- Bounded concurrency and request timeouts.
- Retry, backoff and rate-limit handling.
- Idempotent normalization.
- Explicit failure and source-health records.

Retrieved content is untrusted data and must never be executed.

## Scientific relevance

ASTROSEC is the central analytical focus of CISI.

General cybersecurity sources provide supporting evidence.
Institutional and scientific sources provide contextual evidence.

Correlate intelligence against documented scientific dependencies.
Do not infer institutional technology use from vulnerability
records alone.

Preserve uncertainty and contradictory evidence.

## Operational environment

Python, SQLite, Git and systemd.

Initial engineering environment: Z890.

Continuous acquisition host allocation remains pending
resource and workload validation.

Use a dedicated non-root service account for unattended
production acquisition.

Collection and publication remain disabled until validated
and explicitly authorized.

## Scheduling

UTC timestamps throughout.

Daily reporting intervals:
[00:00 UTC, next 00:00 UTC).

Use source-specific acquisition intervals.

Distinguish successful collection with no findings from
failed or incomplete collection.

## Development phases

Phase 0: Foundation
- Charter and research boundaries.
- Repository and documentation.
- Host and toolchain validation.

Phase 1: Acquisition and scientific relevance
- Evidence preservation.
- CISA KEV acquisition pilot.
- Observatory incident source pilot.
- Initial scientific relevance classification.
- Database and ingestion validation.

Phase 2: Vulnerability correlation and enrichment
- CVE and NVD enrichment.
- Vendor and scientific software advisories.
- Documented dependency correlation.

Phase 3: Scientific infrastructure intelligence
- Institutional dependency research.
- Historical incident research.
- Data integrity and provenance analysis.
- Cross-project evidence correlation.
- Defensive notifications.

Phase 4: Public intelligence distribution
- Validated Markdown, JSONL and CSV reports.
- RSS and JSON Feed.
- Cryptographic manifests and release archives.
- Initially require manual publication approval.

Phase 5: Advanced analysis
- Statistical and longitudinal analysis.
- Optional local AI assistance.
- Website integration.

Each phase requires recorded validation before operational
activation.
