# Reed & Smith M&A Legal Ontology

## Overview

A comprehensive data ontology designed for **Reed & Smith**, a Mergers & Acquisitions legal firm. This ontology models the full M&A lifecycle—from client engagement through post-merger integration—within Snowflake.

**Schema:** `MYDATABASE.REED_SMITH_ONTOLOGY`  
**Tables:** 15  
**Domains:** 6  

---

## Architecture

![Domain Architecture](docs/diagrams/domain-architecture.svg)

The ontology is organized around the **DEAL** table as the central hub, with six interconnected domains radiating outward:

| Domain | Tables | Purpose |
|--------|--------|---------|
| Entities & Parties | 4 | Corporate structures, people, roles |
| Deal Lifecycle | 4 | Phases, gates, milestones, PMI |
| Due Diligence & Risk | 2 | Workstreams, findings, risk scoring |
| Documents | 2 | Agreements, filings, clause reuse |
| Compliance & Regulatory | 2 | Antitrust, CFIUS, sector approvals |
| Activity & Billing | 1 | Time tracking, privilege flags |

---

## Entity-Relationship Diagram

![ER Diagram](docs/diagrams/entity-relationship.svg)

---

## Deal Lifecycle

![Deal Lifecycle](docs/diagrams/deal-lifecycle.svg)

---

## Table Reference

### 1. ENTITY

The foundation of all party information. Represents corporations, LLCs, individuals, trusts, SPVs, and government bodies.

| Column | Type | Description |
|--------|------|-------------|
| ENTITY_ID | NUMBER (PK) | Auto-increment primary key |
| ENTITY_TYPE | VARCHAR(50) | CORPORATION, LLC, LP, INDIVIDUAL, TRUST, GOVERNMENT_BODY, SPV |
| LEGAL_NAME | VARCHAR(500) | Official registered name |
| DBA_NAME | VARCHAR(500) | Doing-business-as name |
| JURISDICTION | VARCHAR(100) | State/country of incorporation |
| INCORPORATION_DATE | DATE | Date of formation |
| TAX_ID | VARCHAR(50) | EIN / TIN |
| LEI | VARCHAR(20) | Legal Entity Identifier (ISO 17442) |
| STATUS | VARCHAR(30) | ACTIVE, DISSOLVED, MERGED, ACQUIRED, SUSPENDED |
| PARENT_ENTITY_ID | NUMBER (FK) | Self-referencing for corporate hierarchy |
| INDUSTRY_SECTOR | VARCHAR(200) | Primary industry classification |
| SIC_CODE | VARCHAR(10) | Standard Industrial Classification |
| NAICS_CODE | VARCHAR(10) | North American Industry Classification |
| PUBLIC_PRIVATE | VARCHAR(20) | PUBLIC, PRIVATE, GOVERNMENT, NON_PROFIT |
| STOCK_TICKER | VARCHAR(10) | Exchange ticker symbol |
| STOCK_EXCHANGE | VARCHAR(50) | Exchange name (NYSE, NASDAQ, etc.) |
| ADDRESS_LINE_1/2, CITY, STATE_PROVINCE, COUNTRY, POSTAL_CODE | VARCHAR | Physical address |

**Key Relationships:**
- Self-referencing (PARENT_ENTITY_ID) enables full corporate hierarchy traversal
- Referenced by DEAL (acquirer/target), DEAL_PARTY, CONTACT, DOCUMENT, ENTITY_RELATIONSHIP

---

### 2. ENTITY_RELATIONSHIP

Maps inter-entity connections: subsidiaries, affiliates, shareholders, officers, directors, and beneficial owners.

| Column | Type | Description |
|--------|------|-------------|
| RELATIONSHIP_ID | NUMBER (PK) | Auto-increment primary key |
| SOURCE_ENTITY_ID | NUMBER (FK) | Parent/source entity |
| TARGET_ENTITY_ID | NUMBER (FK) | Child/target entity |
| RELATIONSHIP_TYPE | VARCHAR(50) | SUBSIDIARY_OF, AFFILIATE_OF, JOINT_VENTURE, SHAREHOLDER_OF, OFFICER_OF, DIRECTOR_OF, BENEFICIAL_OWNER, ADVISOR_TO |
| OWNERSHIP_PERCENTAGE | NUMBER(5,2) | Equity ownership stake |
| EFFECTIVE_DATE | DATE | When relationship began |
| TERMINATION_DATE | DATE | When relationship ended (NULL = active) |
| GOVERNING_LAW | VARCHAR(100) | Applicable legal jurisdiction |

---

### 3. CONTACT

People associated with entities—both internal (Reed & Smith attorneys, paralegals) and external (client executives, board members, regulators).

| Column | Type | Description |
|--------|------|-------------|
| CONTACT_ID | NUMBER (PK) | Auto-increment primary key |
| ENTITY_ID | NUMBER (FK) | Associated entity |
| FIRST_NAME / LAST_NAME | VARCHAR | Name fields |
| TITLE | VARCHAR(200) | Professional title |
| ROLE_TYPE | VARCHAR(50) | ATTORNEY, PARTNER, ASSOCIATE, PARALEGAL, CLIENT_EXECUTIVE, BOARD_MEMBER, OFFICER, ADVISOR, REGULATOR |
| BAR_ADMISSIONS | VARIANT | JSON array of jurisdictions |
| PRACTICE_AREA | VARCHAR(200) | Legal specialty |
| BILLING_RATE | NUMBER(10,2) | Hourly rate |
| IS_INTERNAL | BOOLEAN | True for Reed & Smith personnel |

---

### 4. DEAL

The central hub of the ontology. Represents a single M&A transaction from inception to completion.

| Column | Type | Description |
|--------|------|-------------|
| DEAL_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_NAME | VARCHAR(500) | Human-readable deal name |
| DEAL_CODE | VARCHAR(50) | Internal reference code |
| DEAL_TYPE | VARCHAR(50) | MERGER, ACQUISITION, DIVESTITURE, JOINT_VENTURE, LEVERAGED_BUYOUT, MANAGEMENT_BUYOUT, REVERSE_MERGER, ASSET_PURCHASE, STOCK_PURCHASE, TENDER_OFFER, SPAC |
| DEAL_STATUS | VARCHAR(50) | PROSPECTIVE, ENGAGED, LOI_SIGNED, DUE_DILIGENCE, DEFINITIVE_AGREEMENT, REGULATORY_REVIEW, CLOSING, CLOSED, TERMINATED, ABANDONED |
| ACQUIRER_ENTITY_ID | NUMBER (FK) | Buying entity |
| TARGET_ENTITY_ID | NUMBER (FK) | Target entity |
| DEAL_VALUE | NUMBER(20,2) | Transaction value |
| DEAL_CURRENCY | VARCHAR(3) | ISO currency code |
| ENTERPRISE_VALUE | NUMBER(20,2) | EV calculation |
| EQUITY_VALUE | NUMBER(20,2) | Equity component |
| CONSIDERATION_TYPE | VARCHAR(50) | CASH, STOCK, MIXED, EARNOUT |
| ENGAGEMENT_DATE | DATE | Client engagement start |
| LOI_DATE | DATE | Letter of Intent date |
| SIGNING_DATE | DATE | Definitive agreement signed |
| EXPECTED_CLOSE_DATE | DATE | Projected closing |
| ACTUAL_CLOSE_DATE | DATE | Actual closing |
| TERMINATION_DATE | DATE | If deal terminated |
| BREAK_FEE | NUMBER(18,2) | Target termination fee |
| REVERSE_BREAK_FEE | NUMBER(18,2) | Buyer termination fee |
| LEAD_PARTNER | VARCHAR(200) | Responsible partner |
| DEAL_TEAM | VARIANT | JSON array of team members |
| BILLING_MATTER_ID | VARCHAR(50) | Linked billing matter |
| CONFLICT_CHECK_STATUS | VARCHAR(30) | PENDING, CLEARED, WAIVED, CONFLICT_FOUND |
| CROSS_BORDER | BOOLEAN | Multi-jurisdiction transaction |
| HOSTILE | BOOLEAN | Hostile/unsolicited bid |

---

### 5. DEAL_PARTY

Junction table linking entities to deals with specific roles (acquirer counsel, target counsel, financial advisors, lenders).

| Column | Type | Description |
|--------|------|-------------|
| DEAL_PARTY_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_ID | NUMBER (FK) | Associated deal |
| ENTITY_ID | NUMBER (FK) | Party entity |
| PARTY_ROLE | VARCHAR(50) | ACQUIRER, TARGET, SELLER, FINANCIAL_ADVISOR, LEGAL_COUNSEL_ACQUIRER, LEGAL_COUNSEL_TARGET, LENDER, UNDERWRITER, ESCROW_AGENT, GUARANTOR, INDEMNITOR |
| ENGAGEMENT_LETTER_DATE | DATE | Formal engagement date |
| FEE_ARRANGEMENT | VARCHAR(50) | HOURLY, FIXED, SUCCESS_FEE, RETAINER, BLENDED |
| FEE_AMOUNT | NUMBER(18,2) | Agreed fee/estimate |

---

### 6. DEAL_MILESTONE

Tracks key gates and checkpoints throughout the deal lifecycle, with predecessor dependencies.

| Column | Type | Description |
|--------|------|-------------|
| MILESTONE_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_ID | NUMBER (FK) | Associated deal |
| MILESTONE_TYPE | VARCHAR(100) | ENGAGEMENT, CONFLICT_CHECK, NDA_EXECUTION, LOI_EXECUTION, DD_KICKOFF, DD_COMPLETION, BOARD_APPROVAL, SHAREHOLDER_VOTE, REGULATORY_CLEARANCE, FINANCING_COMMITMENT, DEFINITIVE_SIGNING, PRE_CLOSING, CLOSING, POST_CLOSING_ADJUSTMENT, EARNOUT_PERIOD, INTEGRATION_COMPLETE |
| MILESTONE_STATUS | VARCHAR(30) | PENDING, IN_PROGRESS, COMPLETED, WAIVED, FAILED |
| TARGET_DATE / ACTUAL_DATE | DATE | Planned vs. actual |
| PREDECESSOR_MILESTONE_ID | NUMBER (FK) | Dependency chain |
| BLOCKING | BOOLEAN | Whether this blocks downstream milestones |

---

### 7. DUE_DILIGENCE

Individual DD workstreams per deal, tracking category, status, risk findings, and remediation needs.

| Column | Type | Description |
|--------|------|-------------|
| DD_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_ID | NUMBER (FK) | Associated deal |
| DD_CATEGORY | VARCHAR(50) | LEGAL, FINANCIAL, TAX, ENVIRONMENTAL, IP, HR, REGULATORY, TECHNOLOGY, INSURANCE, REAL_ESTATE, ANTITRUST, COMPLIANCE |
| DD_SUBCATEGORY | VARCHAR(100) | Granular workstream |
| STATUS | VARCHAR(30) | NOT_STARTED, IN_PROGRESS, REVIEW, COMPLETE, BLOCKED |
| PRIORITY | VARCHAR(20) | CRITICAL, HIGH, MEDIUM, LOW |
| RISK_LEVEL | VARCHAR(20) | CRITICAL, HIGH, MEDIUM, LOW, NONE |
| FINDINGS_SUMMARY | VARCHAR(5000) | Executive summary of findings |
| MATERIAL_ISSUES | VARIANT | JSON array of material findings |
| REMEDIATION_REQUIRED | BOOLEAN | Whether action items exist |
| DATA_ROOM_FOLDER | VARCHAR(500) | VDR reference path |

---

### 8. RISK_REGISTER

Quantified risk tracking with likelihood/impact scoring and mitigation strategies per deal.

| Column | Type | Description |
|--------|------|-------------|
| RISK_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_ID | NUMBER (FK) | Associated deal |
| RISK_CATEGORY | VARCHAR(100) | ANTITRUST, REGULATORY, LITIGATION, ENVIRONMENTAL, TAX, LABOR, IP, CONTRACTUAL, FINANCIAL, REPUTATIONAL, CYBERSECURITY, DATA_PRIVACY, SANCTIONS |
| LIKELIHOOD | VARCHAR(20) | VERY_HIGH, HIGH, MEDIUM, LOW, VERY_LOW |
| IMPACT | VARCHAR(20) | CRITICAL, HIGH, MEDIUM, LOW, NEGLIGIBLE |
| RISK_SCORE | NUMBER(5,2) | Calculated composite score |
| MITIGATION_STRATEGY | VARCHAR(5000) | Planned risk response |
| MITIGATION_STATUS | VARCHAR(30) | IDENTIFIED, MITIGATING, MITIGATED, ACCEPTED, TRANSFERRED |
| DEAL_IMPACT | VARCHAR(50) | DEAL_BREAKER, PRICE_ADJUSTMENT, INDEMNITY, ESCROW, REPRESENTATION, INSURANCE, ACCEPT |
| FINANCIAL_EXPOSURE | NUMBER(18,2) | Dollar value at risk |
| RELATED_DD_ID | NUMBER (FK) | Links to originating DD workstream |

---

### 9. DOCUMENT

All deal-related documents with versioning, confidentiality classification, and full-text extraction support.

| Column | Type | Description |
|--------|------|-------------|
| DOCUMENT_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_ID | NUMBER (FK) | Associated deal (optional) |
| ENTITY_ID | NUMBER (FK) | Associated entity (optional) |
| DOCUMENT_TYPE | VARCHAR(100) | NDA, LOI, TERM_SHEET, DEFINITIVE_AGREEMENT, PURCHASE_AGREEMENT, MERGER_AGREEMENT, DISCLOSURE_SCHEDULE, SIDE_LETTER, ESCROW_AGREEMENT, TRANSITION_SERVICES, NON_COMPETE, EMPLOYMENT_AGREEMENT, BOARD_RESOLUTION, SHAREHOLDER_CONSENT, REGULATORY_FILING, OPINION_LETTER, CLOSING_CERTIFICATE, BRINGDOWN_CERTIFICATE |
| DOCUMENT_STATUS | VARCHAR(30) | DRAFT, INTERNAL_REVIEW, EXTERNAL_REVIEW, NEGOTIATION, FINAL, EXECUTED, SUPERSEDED, TERMINATED |
| VERSION_NUMBER | NUMBER | Sequential version |
| CONFIDENTIALITY_LEVEL | VARCHAR(30) | PUBLIC, INTERNAL, CONFIDENTIAL, HIGHLY_CONFIDENTIAL, PRIVILEGED |
| COUNTERPARTY_ENTITY_ID | NUMBER (FK) | Other signing party |
| OCR_TEXT | VARCHAR | Full text extraction for AI/search |
| KEY_TERMS | VARIANT | Structured extraction of key terms |

---

### 10. CLAUSE_LIBRARY

Reusable clause templates categorized by type, favorability, and jurisdiction for efficient agreement drafting.

| Column | Type | Description |
|--------|------|-------------|
| CLAUSE_ID | NUMBER (PK) | Auto-increment primary key |
| CLAUSE_TYPE | VARCHAR(100) | INDEMNIFICATION, REPRESENTATION, WARRANTY, COVENANT, CONDITION_PRECEDENT, TERMINATION, MAC_MAD, NON_COMPETE, NON_SOLICIT, CONFIDENTIALITY, ARBITRATION, GOVERNING_LAW, SURVIVAL, BASKET, CAP, ESCROW, EARNOUT, MATERIAL_ADVERSE_CHANGE |
| CLAUSE_NAME | VARCHAR(500) | Descriptive name |
| CLAUSE_TEXT | VARCHAR | Full clause language |
| PARTY_FAVORABLE | VARCHAR(30) | BUYER_FAVORABLE, SELLER_FAVORABLE, NEUTRAL, MARKET |
| JURISDICTION | VARCHAR(100) | Applicable jurisdiction |
| INDUSTRY_SPECIFIC | VARCHAR(200) | Sector applicability |
| USE_COUNT | NUMBER | Reuse frequency tracking |

---

### 11. REGULATORY_FILING

Tracks all government submissions required for deal completion.

| Column | Type | Description |
|--------|------|-------------|
| FILING_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_ID | NUMBER (FK) | Associated deal |
| REGULATORY_BODY | VARCHAR(200) | SEC, FTC, DOJ, CFIUS, EU_COMMISSION, CMA, ACCC, STATE_AG, FINRA, OCC, FDIC, FCC, FAA |
| FILING_TYPE | VARCHAR(100) | HSR, FORM_S4, FORM_8K, PROXY_STATEMENT, SCHEDULE_13D, SCHEDULE_TO, CFIUS_NOTICE, CFIUS_DECLARATION, EU_MERGER_NOTIFICATION, STATE_FILING, SECTOR_SPECIFIC |
| FILING_STATUS | VARCHAR(50) | PREPARING, FILED, WAITING_PERIOD, SECOND_REQUEST, APPROVED, CONDITIONALLY_APPROVED, DENIED, WITHDRAWN, EXPIRED |
| WAITING_PERIOD_EXPIRY | DATE | End of statutory waiting period |
| CONDITIONS | VARIANT | JSON array of imposed conditions |
| FILING_FEE | NUMBER(18,2) | Government filing fee |

---

### 12. COMPLIANCE_OBLIGATION

Ongoing regulatory and legal obligations tied to deals or entities.

| Column | Type | Description |
|--------|------|-------------|
| OBLIGATION_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_ID | NUMBER (FK) | Associated deal (optional) |
| ENTITY_ID | NUMBER (FK) | Associated entity (optional) |
| OBLIGATION_TYPE | VARCHAR(100) | ANTITRUST_CLEARANCE, FOREIGN_INVESTMENT, INDUSTRY_LICENSE, DATA_PRIVACY, ENVIRONMENTAL, EMPLOYMENT, TAX, SECURITIES, SANCTIONS, AML_KYC, EXPORT_CONTROL |
| REGULATION_NAME | VARCHAR(500) | Specific regulation citation |
| STATUS | VARCHAR(30) | PENDING, IN_COMPLIANCE, NON_COMPLIANT, WAIVED, REMEDIATED, NOT_APPLICABLE |
| RISK_LEVEL | VARCHAR(20) | CRITICAL, HIGH, MEDIUM, LOW |
| EVIDENCE_DOCUMENT_ID | NUMBER (FK) | Supporting documentation |

---

### 13. CLOSING_CONDITION

Conditions precedent that must be satisfied (or waived) before a deal can close.

| Column | Type | Description |
|--------|------|-------------|
| CONDITION_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_ID | NUMBER (FK) | Associated deal |
| CONDITION_TYPE | VARCHAR(50) | MUTUAL, BUYER_ONLY, SELLER_ONLY |
| CATEGORY | VARCHAR(100) | REGULATORY_APPROVAL, THIRD_PARTY_CONSENT, FINANCING, MAC, LITIGATION, REPRESENTATION_ACCURACY, COVENANT_COMPLIANCE, OFFICER_CERTIFICATE, LEGAL_OPINION, TAX_OPINION |
| STATUS | VARCHAR(30) | OUTSTANDING, SATISFIED, WAIVED, FAILED |
| MATERIAL | BOOLEAN | Whether condition is material to closing |

---

### 14. POST_MERGER_INTEGRATION

Legal workstreams required after closing to complete the corporate combination.

| Column | Type | Description |
|--------|------|-------------|
| PMI_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_ID | NUMBER (FK) | Associated deal |
| WORKSTREAM | VARCHAR(100) | CORPORATE_STRUCTURE, GOVERNANCE, HR_BENEFITS, IT_SYSTEMS, CONTRACTS_ASSIGNMENT, IP_TRANSFER, REAL_ESTATE, TAX_RESTRUCTURING, BRAND_IDENTITY, REGULATORY_NOTIFICATIONS, CUSTOMER_COMMUNICATIONS, VENDOR_MANAGEMENT |
| TASK_NAME | VARCHAR(500) | Specific integration task |
| STATUS | VARCHAR(30) | PENDING, IN_PROGRESS, COMPLETED, DEFERRED, CANCELLED |
| DEPENDENCIES | VARIANT | JSON array of prerequisite task IDs |
| LEGAL_ACTIONS_REQUIRED | VARCHAR(5000) | Required legal filings/actions |
| THIRD_PARTY_CONSENTS_NEEDED | VARIANT | Consents to be obtained |

---

### 15. ACTIVITY_LOG

Time and activity tracking with attorney-client privilege and work product flags for proper legal hold management.

| Column | Type | Description |
|--------|------|-------------|
| ACTIVITY_ID | NUMBER (PK) | Auto-increment primary key |
| DEAL_ID | NUMBER (FK) | Associated deal (optional) |
| ENTITY_ID | NUMBER (FK) | Associated entity (optional) |
| DOCUMENT_ID | NUMBER (FK) | Related document (optional) |
| ACTIVITY_TYPE | VARCHAR(50) | COMMUNICATION, MEETING, FILING, REVIEW, APPROVAL, NEGOTIATION, CLOSING_ACTION, BILLING, RESEARCH, DRAFTING |
| DURATION_MINUTES | NUMBER | Time spent |
| PARTICIPANTS | VARIANT | JSON array of contact IDs |
| BILLABLE | BOOLEAN | Whether activity is billable |
| BILLING_AMOUNT | NUMBER(10,2) | Calculated billing |
| PRIVILEGED | BOOLEAN | Attorney-client privileged |
| WORK_PRODUCT | BOOLEAN | Work product doctrine applies |
| MATTER_CODE | VARCHAR(50) | Billing matter reference |

---

## Enumerated Types Reference

### Deal Types
| Code | Description |
|------|-------------|
| MERGER | Statutory merger of two entities |
| ACQUISITION | Purchase of controlling interest |
| DIVESTITURE | Sale of business unit or subsidiary |
| JOINT_VENTURE | Formation of JV entity |
| LEVERAGED_BUYOUT | Debt-financed acquisition |
| MANAGEMENT_BUYOUT | Acquisition by management team |
| REVERSE_MERGER | Target survives, acquirer dissolves |
| ASSET_PURCHASE | Purchase of specific assets |
| STOCK_PURCHASE | Purchase of equity interests |
| TENDER_OFFER | Direct offer to shareholders |
| SPAC | Special Purpose Acquisition Company |

### Deal Statuses (Lifecycle)
```
PROSPECTIVE → ENGAGED → LOI_SIGNED → DUE_DILIGENCE → DEFINITIVE_AGREEMENT → REGULATORY_REVIEW → CLOSING → CLOSED
                                                                                                              ↘ TERMINATED / ABANDONED
```

### Risk Categories
| Category | Examples |
|----------|----------|
| ANTITRUST | Market concentration, overlap analysis |
| REGULATORY | Industry-specific license requirements |
| LITIGATION | Pending/threatened lawsuits |
| ENVIRONMENTAL | Contamination, remediation costs |
| TAX | Tax exposure, structuring issues |
| LABOR | Employment claims, benefit obligations |
| IP | Patent validity, infringement claims |
| CYBERSECURITY | Data breach history, security posture |
| SANCTIONS | OFAC, international restrictions |

### Regulatory Bodies
| Code | Full Name |
|------|-----------|
| SEC | U.S. Securities and Exchange Commission |
| FTC | Federal Trade Commission |
| DOJ | Department of Justice (Antitrust Division) |
| CFIUS | Committee on Foreign Investment in the U.S. |
| EU_COMMISSION | European Commission (DG COMP) |
| CMA | UK Competition and Markets Authority |
| ACCC | Australian Competition and Consumer Commission |
| STATE_AG | State Attorney General |

---

## Usage Examples

### Find all active deals with their acquirers and targets
```sql
SELECT 
    d.DEAL_NAME,
    d.DEAL_TYPE,
    d.DEAL_STATUS,
    a.LEGAL_NAME AS ACQUIRER,
    t.LEGAL_NAME AS TARGET,
    d.DEAL_VALUE,
    d.EXPECTED_CLOSE_DATE
FROM MYDATABASE.REED_SMITH_ONTOLOGY.DEAL d
JOIN MYDATABASE.REED_SMITH_ONTOLOGY.ENTITY a ON d.ACQUIRER_ENTITY_ID = a.ENTITY_ID
JOIN MYDATABASE.REED_SMITH_ONTOLOGY.ENTITY t ON d.TARGET_ENTITY_ID = t.ENTITY_ID
WHERE d.DEAL_STATUS NOT IN ('CLOSED', 'TERMINATED', 'ABANDONED')
ORDER BY d.EXPECTED_CLOSE_DATE;
```

### Outstanding closing conditions for a deal
```sql
SELECT 
    cc.CATEGORY,
    cc.CONDITION_TYPE,
    cc.DESCRIPTION,
    cc.STATUS,
    cc.MATERIAL
FROM MYDATABASE.REED_SMITH_ONTOLOGY.CLOSING_CONDITION cc
WHERE cc.DEAL_ID = :deal_id
  AND cc.STATUS = 'OUTSTANDING'
ORDER BY cc.MATERIAL DESC, cc.CATEGORY;
```

### High-risk findings from due diligence
```sql
SELECT 
    dd.DD_CATEGORY,
    rr.RISK_CATEGORY,
    rr.RISK_DESCRIPTION,
    rr.LIKELIHOOD,
    rr.IMPACT,
    rr.FINANCIAL_EXPOSURE,
    rr.DEAL_IMPACT
FROM MYDATABASE.REED_SMITH_ONTOLOGY.RISK_REGISTER rr
JOIN MYDATABASE.REED_SMITH_ONTOLOGY.DUE_DILIGENCE dd ON rr.RELATED_DD_ID = dd.DD_ID
WHERE rr.DEAL_ID = :deal_id
  AND rr.IMPACT IN ('CRITICAL', 'HIGH')
ORDER BY rr.RISK_SCORE DESC;
```

### Corporate hierarchy traversal
```sql
WITH RECURSIVE HIERARCHY AS (
    SELECT ENTITY_ID, LEGAL_NAME, PARENT_ENTITY_ID, 1 AS DEPTH
    FROM MYDATABASE.REED_SMITH_ONTOLOGY.ENTITY
    WHERE ENTITY_ID = :root_entity_id
    
    UNION ALL
    
    SELECT e.ENTITY_ID, e.LEGAL_NAME, e.PARENT_ENTITY_ID, h.DEPTH + 1
    FROM MYDATABASE.REED_SMITH_ONTOLOGY.ENTITY e
    JOIN HIERARCHY h ON e.PARENT_ENTITY_ID = h.ENTITY_ID
)
SELECT * FROM HIERARCHY ORDER BY DEPTH;
```

---

## Design Principles

1. **Deal-Centric**: All tables relate back to DEAL as the primary business object
2. **Temporal Tracking**: Created/updated timestamps on all tables for audit trails
3. **Flexible Typing**: VARIANT columns for semi-structured data (teams, conditions, participants)
4. **Privilege-Aware**: Activity log includes attorney-client privilege and work product flags
5. **Multi-Jurisdiction**: Built for cross-border transactions with jurisdiction tracking throughout
6. **Enumerated Taxonomies**: All type columns have documented valid values via COMMENT metadata
7. **Self-Referencing**: Entity hierarchy supports unlimited depth corporate structures
8. **Risk Quantification**: Financial exposure and scoring enables deal pricing impact analysis

---

## Snowflake Location

```
Database: MYDATABASE
Schema:   REED_SMITH_ONTOLOGY
Tables:   15
```

All tables are accessible via:
```sql
SELECT * FROM MYDATABASE.REED_SMITH_ONTOLOGY.<TABLE_NAME>;
```
