# CISI Retrospective Cybersecurity Assessment

**Report ID:** CISI-2026-09-07-2026-12-10-001  
**Version:** 1.0  
**Issued:** 2026-12-10  
**Review period:** 2026-09-07 through 2026-12-10  
**Classification:** Public-source defensive research  
**Status:** Human-authorized, one-time retrospective assessment

## 1. Executive summary

This assessment reviews publicly reported cybersecurity incidents and vulnerabilities with a defensible connection to astronomy, space science, scientific data systems, mission-support software, or research-computing infrastructure. It is a bounded retrospective, not a comprehensive global threat report, forensic investigation, or assertion that every relevant incident has been discovered.

The strongest incident findings are:

1. **JAXA Earth-observation data distribution system:** JAXA confirmed unauthorized access on 18 November 2026, exploitation of a command-injection flaw, installation of a backdoor, network reconnaissance, and theft of account names and encrypted passwords belonging to approximately 2,000 users. JAXA reported no evidence that the attacker accessed the stored Earth-observation data. The affected public-facing system was shut down while the agency investigated and worked on recovery.
2. **International Meteor Organization (IMO):** The organization disclosed a cyberattack that took much of its website offline and disrupted services used by the international meteor-observation community. Public reporting did not establish the intrusion method, attacker, or whether data were accessed or altered.
3. **Geneva Observatory / European Astronomical Society (EAS):** The EAS reported that a cyberattack targeting Geneva Observatory compromised servers hosting the Society's website, temporarily making it inaccessible. Public information reviewed does not establish compromise of scientific instruments, mission systems, or observational datasets.
4. **Polish Space Agency (POLSA) / CloudFerro:** POLSA disclosed that an unauthorized party accessed CloudFerro internal systems and copied data from the National Satellite Information System (NSIS) user-account registry and billing module. POLSA stated that the NSIS login system was not compromised and the service continued operating without interruption.

The strongest technical vulnerability findings are:

- NASA AMMOS AIT-Core and AIT-GUI advisories affecting spacecraft command/telemetry and telemetry-history software.
- CFITSIO vulnerabilities affecting the processing of crafted FITS files, including a buffer-overflow issue with potential code-execution impact.
- GPUStack authentication bypass (CVE-2026-102895), reported as exploited in the wild and added to CISA's KEV catalog in November.
- OpenSSH password-authentication bypass (CVE-2026-123158), limited to Linux deployments using musl libc without PAM.
- Confluent Kafka Python client TLS-certificate-validation weakness (CVE-2026-15911), limited to a specific HashiCorp Vault KMS / client-side field-level encryption configuration.

CISA discontinued its weekly Vulnerability Bulletin after 28 September 2026 and directed users toward KEV, cybersecurity advisories, CVE records, and vendor/provider notices. This is relevant to the design of CISI's source-acquisition strategy.

## 2. Scope and method

The requested retrospective begins on 7 September 2026 and ends on 10 December 2026. Research was restricted to public information and prioritized official institutional notices, vendor advisories, vulnerability records, and reputable original reporting where a primary incident notice was unavailable.

The assessment distinguishes:

- **Confirmed incident:** An affected organization or authoritative source confirms an incident.
- **Documented vulnerability:** A vendor, maintainer, or authoritative security source documents a vulnerability and affected versions.
- **Potential scientific relevance:** A technology or service has a plausible research-infrastructure connection, but deployment by a particular scientific institution has not been established.
- **Unknown:** Public evidence is insufficient to establish data compromise, exploitation, institutional exposure, or scientific impact.

This report does not claim that a vulnerability was present in any CISI collaborator's environment unless that deployment is independently verified. It does not claim that an incident affecting a website or data-distribution service also compromised spacecraft command systems or scientific observations.

## 3. Confirmed incidents affecting scientific or space-sector organizations

### 3.1 JAXA — Earth-observation data distribution system

**Incident date:** 2026-11-18  
**Public disclosure:** 2026-11-24  
**Status:** Confirmed by JAXA

JAXA reported unauthorized access to a public-facing information system operated by its Earth Observation Research Center and Satellite Applications and Operations Center. The system distributed publicly available precipitation and meteorological data derived from Earth-observation satellites.

JAXA's incident summary states:

- A web application contained a command-injection vulnerability.
- The attacker exploited the vulnerability to install a backdoor.
- The attacker conducted system reconnaissance and attempted to steal information.
- An unauthorized account was created on an authentication server.
- Attempts to log in to network switches failed.
- Approximately 2,000 users' account names and encrypted passwords were stolen.
- JAXA found no evidence that the attacker accessed the stored Earth-observation datasets.

JAXA disconnected and shut down the affected services and stated that recovery required backdoor removal, vulnerability remediation, and broader review of the web application for similar weaknesses. The agency did not establish a recovery timetable in the notice reviewed.

**CISI assessment:** Confirmed compromise of scientific data-distribution infrastructure, with credential exposure and service interruption. The reported evidence does not establish compromise or alteration of scientific observation data, spacecraft operations, or satellite command systems.

**Research relevance:** High — archive availability, identity management, web-application security, data-distribution dependencies, and scientific-service continuity.

Source: [JAXA official incident disclosure, 24 November 2026](https://www.jaxa.jp/press/2026/11/20261124-2_j.html).

### 3.2 International Meteor Organization — website and observation services

**Public disclosure:** 2026-09-14 to 2026-09-16  
**Status:** Cyberattack confirmed by the organization; technical details undisclosed

The International Meteor Organization (IMO), which coordinates and publishes amateur and professional meteor observations, reported that a cyberattack dealt a critical blow to aging infrastructure and took much of its website offline. The organization prioritized restoring its fireball-reporting capability while transitioning services to replacement infrastructure.

Public reporting did not establish:

- The initial access method or exploited vulnerability.
- The identity of the attacker.
- Whether information was accessed, copied, encrypted, or altered.
- Whether the incident affected the integrity of historical observation records.

The attack's confirmed impact was primarily service availability and the disruption of a scientific community's reporting and information infrastructure.

**CISI assessment:** Confirmed availability impact to a scientific observation organization. Data confidentiality and integrity impact remain unknown.

**Research relevance:** High — meteor/fireball observation reporting, historical observational records, community infrastructure resilience, and recovery of aging systems.

Sources: [The Register, 14 September 2026](https://www.theregister.com/2026/09/14/cyberattack-sends-international-meteor-organization-crashing-back-to-earth/); [The Record, 16 September 2026](https://therecord.media/international-meteor-organization-cyberattack); [Ars Technica, 16 September 2026](https://arstechnica.com/security/2026/09/nonprofit-that-tracks-meteors-taken-down-by-critical-blow-from-a-cyberattack/).

### 3.3 Geneva Observatory / European Astronomical Society

**Public disclosure:** 2026-11-29  
**Status:** Incident reported by the European Astronomical Society

The European Astronomical Society's 29 November newsletter stated that a cyberattack targeting Geneva Observatory compromised servers hosting the Society's website, rendering it temporarily inaccessible. The Society said work on a replacement website was underway.

The public statement establishes impact to EAS website hosting infrastructure. It does not establish that the Observatory's scientific computing, telescope operations, research datasets, or the Integral Science Data Centre were compromised.

**CISI assessment:** Confirmed institutional and website-hosting impact; scientific-system and data impact unknown.

**Research relevance:** Moderate to high — astronomical-institution infrastructure and the dependency of scientific organizations on shared hosting and institutional IT services.

Source: [European Astronomical Society e-Newsletter, 29 November 2026](https://eas.unige.ch/e-newsletter.jsp).

### 3.4 POLSA / CloudFerro — National Satellite Information System supplier breach

**Incident date:** 2026-10-02  
**Disclosure date:** 2026-10-29  
**Status:** Confirmed by the Polish Space Agency

POLSA disclosed that an unauthorized person accessed internal systems of CloudFerro, the provider of the NSIS Cloud service, and copied information from the NSIS user-account registry and service billing module. The attacker reportedly removed the data from the provider's infrastructure, left a ransom demand, and threatened publication.

POLSA's notice states that the NSIS login system was not compromised and that the NSIS service continued without interruption. The disclosed categories of affected information included account email addresses, account identifiers and status, registration and last-login dates, interface language, consent information, and certain optional profile and location information. The notice also describes hashes of email addresses and usernames. The published notice did not report compromise of satellite observation data.

**CISI assessment:** Confirmed third-party supplier compromise affecting information associated with a national satellite-information service. Public evidence indicates account/administrative data exposure rather than disruption or compromise of the NSIS satellite-data service.

**Research relevance:** High — cloud-provider dependencies, supplier access controls, identity data, and continuity of satellite-information services.

Source: [POLSA / NSIS official notice, 29 October 2026](https://nsisplatforma.polsa.gov.pl/aktualnosci/komunikat_pak).

## 4. Vulnerabilities affecting mission-support and scientific software

### 4.1 NASA AMMOS Instrument Toolkit (AIT)

Two in-window GitHub Security Advisories are particularly relevant to mission-support software.

**AIT-Core — GHSA-ccw5-g774-3683**  
Published 2026-09-16; affected versions through 3.1.1; patched version 3.1.2.

The advisory documents missing authentication on the AIT-Core ZeroMQ command/telemetry bus. Where a vulnerable service is reachable over the network, the advisory describes potential unauthorized publication to command topics and access to telemetry traffic. The issue therefore has potential consequences for command authenticity, telemetry confidentiality, and telemetry integrity.

**AIT-GUI — GHSA-x8ww-97rj-cx44**  
Published 2026-09-21; affected versions through 2.5.2; patched version 2.5.3.

The advisory documents unauthenticated InfluxQL injection in the telemetry playback query endpoint. The vulnerability could allow an attacker able to reach the endpoint to manipulate queries against the telemetry historian, including destructive query operations.

The AIT-Core GitHub repository was archived by its owner on 3 November 2026 and is now read-only. This is a maintenance and supply-chain consideration for organizations that continue to deploy the toolkit; repository archival does not itself establish that a deployed system is vulnerable or unsupported by every downstream maintainer.

**CISI assessment:** High technical relevance to spacecraft ground software and telemetry systems. These are documented software vulnerabilities, not evidence that a NASA mission or any operational spacecraft was compromised.

**Research relevance:** Very high — command authenticity, telemetry integrity, mission-support software maintenance, and the security of ground-segment software.

Sources: [AIT-Core advisory GHSA-ccw5-g774-3683](https://github.com/NASA-AMMOS/AIT-Core/security/advisories/GHSA-ccw5-g774-3683); [AIT-GUI advisory GHSA-x8ww-97rj-cx44](https://github.com/NASA-AMMOS/AIT-GUI/security/advisories/GHSA-x8ww-97rj-cx44); [AIT-Core repository status](https://github.com/NASA-AMMOS/AIT-Core).

### 4.2 CFITSIO — vulnerabilities in FITS-file processing

**Ubuntu advisory:** USN-9302-1, published 2026-12-01.

CFITSIO is a C/Fortran library for reading and writing FITS astronomical data. Ubuntu's advisory identifies two issues:

- **CVE-2026-111125:** Improper handling of certain compressed image tiles can cause an out-of-bounds heap read, potentially resulting in denial of service or information disclosure.
- **CVE-2026-115504:** Insufficient validation of certain string lengths can cause a buffer overflow, potentially permitting arbitrary code execution.

Ubuntu lists package fixes for Ubuntu 22.04, 24.04, and 26.04 through the package versions identified in USN-9302-1; the advisory notes that these fixes are available through Ubuntu Pro ESM Apps and that community fixes may become available later.

**CISI assessment:** Direct scientific-software relevance. FITS is a standard astronomical data format, and parsers that process externally obtained or otherwise untrusted files are part of the scientific data-ingestion attack surface.

**Defensive action:** Inventory CFITSIO packages and linked libraries on research hosts and in Python environments; establish the actual package source and version; apply the appropriate vendor fix when available; and treat untrusted FITS inputs as hostile data.

No claim is made here that a CISI collaborator's host currently contains a vulnerable CFITSIO build.

Source: [Ubuntu USN-9302-1](https://ubuntu.com/security/notices/USN-9302-1); [CVE-2026-111125](https://ubuntu.com/security/CVE-2026-111125); [CVE-2026-115504](https://ubuntu.com/security/CVE-2026-115504).

### 4.3 GPUStack — authentication bypass

**CVE:** CVE-2026-102895  
**KEV update:** 2026-11-09  
**Affected:** GPUStack versions before 2.2.0  
**Fixed:** GPUStack 2.2.0

The GitHub-reviewed advisory documents an authentication bypass in which an attacker can cause the service to treat a request as originating from a trusted loopback source under affected configurations. The advisory reports exploitation in the wild and links to the CISA KEV record.

GPUStack is an AI/GPU workload management platform. No evidence reviewed establishes that the affected product was deployed by a particular observatory or scientific institution.

**CISI assessment:** Potential relevance to research-computing and GPU-inference infrastructure, not a confirmed astronomy-sector incident or verified scientific-institution exposure.

Source: [GPUStack advisory GHSA-gj9m-f8ph-pmhr](https://github.com/gpustack/gpustack/security/advisories/GHSA-gj9m-f8ph-pmhr).

### 4.4 OpenSSH — narrow password-authentication bypass condition

**CVE:** CVE-2026-123158  
**Published:** 2026-11-05  
**Fixed upstream:** OpenSSH 10.6p2

The vulnerability affects Linux OpenSSH deployments using the musl C library without PAM. Under affected account configurations, specially sized passwords can be misinterpreted and authentication can be bypassed. Ubuntu's security tracker identifies the issue as being in CISA's KEV catalog and lists Ubuntu 26.04, 24.04, and 22.04 as not affected.

**CISI assessment:** Relevant to secure remote administration of research infrastructure, but the platform/configuration prerequisites are essential. This is not a blanket vulnerability in every OpenSSH deployment or every Linux distribution.

Source: [Ubuntu CVE-2026-123158](https://ubuntu.com/security/CVE-2026-123158); [Red Hat CVE record](https://access.redhat.com/security/cve/cve-2026-123158).

### 4.5 Confluent Kafka Python client — Vault KMS TLS validation

**CVE:** CVE-2026-15911  
**Vendor advisory updated:** 2026-10-01  
**Affected:** confluent-kafka Python client versions through 2.14.2, when used with Schema Registry client-side field-level encryption and the HashiCorp Vault KMS provider over HTTPS  
**Fixed:** 2.15.0 and later

The issue concerns improper TLS certificate validation in the specified Vault KMS integration. It does not affect every Kafka consumer or every use of the Confluent Python client.

**CISI assessment:** Potential relevance to scientific streaming and broker-based data pipelines, conditional on use of the affected encryption integration. No evidence reviewed establishes that the vulnerable configuration was deployed by a particular observatory or collaborator.

Source: [Confluent security advisory CONFSA-2026-22](https://support.confluent.io/hc/en-us/articles/54133146724244-CONFSA-2026-22-CVE-2026-15911-Confluent-Kafka-Python-Client-Vulnerability-TLS-Certificate-verification-disabled-by-default-in-HashiCorp-Vault-KMS-Integration); [NVD CVE-2026-15911](https://nvd.nist.gov/vuln/detail/CVE-2026-15911).

## 5. Changes to vulnerability-intelligence sources

On 16 September 2026, CISA announced that it would discontinue the weekly Vulnerability Bulletin after 28 September 2026 as part of a shift from severity-score-centered summaries toward risk-based prioritization. CISA directed subscribers to its Known Exploited Vulnerabilities catalog, cybersecurity alerts and advisories, and CVE records, and encouraged consultation of vendor and provider advisories.

**CISI implication:** Do not build acquisition or reporting workflows around the discontinued weekly bulletin. Prefer primary advisories and machine-readable vulnerability records; correlate exploitation evidence, affected versions, exposure prerequisites, and documented scientific dependencies rather than treating CVSS severity alone as proof of operational risk.

Source: [CISA notice, 16 September 2026](https://content.govdelivery.com/accounts/USDHSCISA/bulletins/42b055b).

## 6. Cross-project findings and evidence gaps

The reviewed incidents demonstrate several recurring failure modes relevant to the CISI mission:

- Public-facing web applications can become a route into scientific data-distribution environments.
- A service provider can expose user and administrative data even where the scientific service itself remains available.
- Small scientific organizations can experience serious continuity impacts when aging or shared infrastructure is compromised.
- Mission-support software vulnerabilities can affect the authenticity and confidentiality of command and telemetry pathways if deployed in reachable configurations.
- Scientific file parsers are part of the security boundary: externally sourced FITS data must be treated as untrusted input.
- Streaming and GPU-management dependencies need conditional, configuration-aware vulnerability correlation.

This review did not establish a confirmed cybersecurity incident specifically affecting Rubin Observatory/LSST, the Fink alert broker, NOIRLab, ALMA, or SKAO during the reporting period. This is a bounded public-source research result, not proof that no incidents occurred.

No confirmed scientific observation-data alteration was identified in the incidents summarized here. JAXA explicitly reported no evidence of access to the stored observation datasets; POLSA reported that satellite data were unaffected. For IMO and Geneva Observatory, the public information reviewed is insufficient to determine data-integrity impact.

## 7. Recommended defensive priorities

1. **FITS ingestion:** Inventory CFITSIO and dependent packages on research systems; record package provenance and version; establish patch status; isolate parsing of untrusted FITS inputs where practical.
2. **Mission-support software:** Record AIT-Core, AIT-GUI, and AIT-DSN as high-relevance advisories in the research taxonomy. Verify actual deployment before making exposure claims.
3. **Scientific streaming:** Review broker authentication, TLS validation, credential scope, topic ACLs, and service exposure for relevant collectors. Treat Vault/KMS integrations as conditional dependencies, not universal Kafka exposure.
4. **Cloud and supplier dependencies:** Maintain a documented inventory of providers supporting scientific archives, catalogs, APIs, and data-processing services. Record the distinction between provider compromise and compromise of the scientific service itself.
5. **Data provenance and recovery:** Preserve source payload hashes, acquisition timestamps, parser versions, validation results, and immutable or independently verifiable backups. Distinguish availability loss from data corruption.
6. **Risk prioritization:** Use CISA KEV and authoritative vendor advisories as inputs, but require product/version/configuration evidence before assigning exposure to a particular system.
7. **Cross-project correlation:** Share public evidence and relevant dependency findings with Rubin/Fink and Radio Astronomy projects without merging their engineering environments or assuming unverified deployments.

## 8. Explicit exclusions and corrections

This report deliberately excludes claims that could not be supported to the required standard in this review. In particular:

- It does not claim JAXA spacecraft command systems or stored observation datasets were compromised.
- It does not infer that the Geneva Observatory incident affected scientific instruments, telescope operations, or mission data.
- It does not infer that the IMO attack involved ransomware, data theft, or data manipulation.
- It does not infer that the CloudFerro incident disrupted the NSIS service or compromised satellite observations.
- It does not claim that GPUStack, AIT, CFITSIO, or the affected Kafka integration were deployed by any specific observatory.
- The CFITSIO Ubuntu notice USN-9302-1 covers CVE-2026-111125 and CVE-2026-115504; this report does not repeat an additional CVE identifier absent from that notice.

The report records the information available at issue time. Subsequent corrections or material updates should be added as a new version or a dated addendum, not silently substituted.

## 9. Sources and retrieval record

Primary and authoritative sources are linked inline in the relevant sections. Secondary reporting is used only where an incident organization's original notice or technical detail was not independently available in a stable public source.

**Research cutoff:** 2026-12-10.  
**Acquisition mode:** Manual public-source review.  
**Automated collection:** Not performed for this report.  
**CISI source registry:** No source was enabled or modified by this assessment.  
**Operational effect:** None. No systems were scanned, probed, or changed.

---

*Prepared for Border Cyber Group — Critical Infrastructure Security Intelligence (CISI). Defensive research only. This document is an analytical summary of public reporting, not a forensic finding, vulnerability scan, or assurance statement.*
