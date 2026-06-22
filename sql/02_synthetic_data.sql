-- ============================================================================
-- REED & SMITH M&A LEGAL ONTOLOGY
-- Synthetic Data Population
-- ============================================================================

-- ============================================================================
-- SECTION 1: ENTITIES
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.ENTITY 
(ENTITY_TYPE, LEGAL_NAME, DBA_NAME, JURISDICTION, INCORPORATION_DATE, TAX_ID, LEI, STATUS, PARENT_ENTITY_ID, ADDRESS_LINE_1, CITY, STATE_PROVINCE, COUNTRY, POSTAL_CODE, INDUSTRY_SECTOR, SIC_CODE, NAICS_CODE, PUBLIC_PRIVATE, STOCK_TICKER, STOCK_EXCHANGE, CREATED_BY, NOTES)
VALUES
('CORPORATION', 'Apex Technologies Inc.', 'Apex Tech', 'Delaware', '2005-03-15', '82-1234567', '5493001KJTIIGC8Y1R12', 'ACTIVE', NULL, '400 Innovation Drive', 'San Jose', 'California', 'United States', '95134', 'Technology - Enterprise Software', '7372', '511210', 'PUBLIC', 'APEX', 'NASDAQ', 'SNOWMAN', 'Fortune 500 enterprise software company'),
('CORPORATION', 'Meridian Health Systems Corp.', 'Meridian Health', 'New York', '1998-07-22', '13-9876543', '549300OPFQ2GD8LMTZ52', 'ACTIVE', NULL, '1200 Park Avenue', 'New York', 'New York', 'United States', '10128', 'Healthcare - Hospital Systems', '8062', '622110', 'PUBLIC', 'MHS', 'NYSE', 'SNOWMAN', 'Regional hospital network, 45 facilities'),
('CORPORATION', 'NovaChem Industries LLC', 'NovaChem', 'Texas', '2010-11-03', '75-4567890', NULL, 'ACTIVE', NULL, '8800 Energy Corridor', 'Houston', 'Texas', 'United States', '77024', 'Chemicals - Specialty', '2819', '325180', 'PRIVATE', NULL, NULL, 'SNOWMAN', 'Specialty chemicals manufacturer'),
('LLC', 'Greenfield Capital Partners LLC', NULL, 'Delaware', '2012-06-01', '51-3344556', NULL, 'ACTIVE', NULL, '55 East 52nd Street', 'New York', 'New York', 'United States', '10055', 'Financial Services - Private Equity', '6726', '523910', 'PRIVATE', NULL, NULL, 'SNOWMAN', 'Mid-market PE firm, $4.2B AUM'),
('CORPORATION', 'Pacific Rim Logistics Corp.', 'PRL Corp', 'California', '2001-09-18', '94-2233445', '549300BZ91GH23KVWP88', 'ACTIVE', NULL, '1 Maritime Plaza', 'San Francisco', 'California', 'United States', '94111', 'Transportation - Freight & Logistics', '4731', '488510', 'PUBLIC', 'PRLC', 'NYSE', 'SNOWMAN', 'Global freight and logistics provider'),
('CORPORATION', 'DataVault Security Inc.', 'DataVault', 'Delaware', '2015-02-28', '82-6677889', NULL, 'ACTIVE', NULL, '2200 Cyber Way', 'Austin', 'Texas', 'United States', '78701', 'Technology - Cybersecurity', '7372', '511210', 'PRIVATE', NULL, NULL, 'SNOWMAN', 'Enterprise cybersecurity platform, Series D'),
('SPV', 'Project Atlas Acquisition Corp.', NULL, 'Delaware', '2025-01-10', '82-9911223', NULL, 'ACTIVE', 4, '55 East 52nd Street', 'New York', 'New York', 'United States', '10055', 'Financial Services - SPV', '6726', '523910', 'PRIVATE', NULL, NULL, 'SNOWMAN', 'SPV formed for Apex acquisition'),
('CORPORATION', 'Sterling & Whitmore LLP', NULL, 'New York', '1985-04-12', '13-1122334', NULL, 'ACTIVE', NULL, '767 Fifth Avenue', 'New York', 'New York', 'United States', '10153', 'Legal Services', '8111', '541110', 'PRIVATE', NULL, NULL, 'SNOWMAN', 'Target-side law firm'),
('CORPORATION', 'Goldman Sachs & Co. LLC', NULL, 'New York', '1869-01-01', '13-5108880', '784F5XWPLTWKTBV3E584', 'ACTIVE', NULL, '200 West Street', 'New York', 'New York', 'United States', '10282', 'Financial Services - Investment Banking', '6211', '523110', 'PUBLIC', 'GS', 'NYSE', 'SNOWMAN', 'Financial advisor to acquirer'),
('CORPORATION', 'Reed & Smith LLP', NULL, 'Pennsylvania', '1977-08-01', '23-5566778', NULL, 'ACTIVE', NULL, '225 Fifth Avenue', 'Pittsburgh', 'Pennsylvania', 'United States', '15222', 'Legal Services - M&A', '8111', '541110', 'PRIVATE', NULL, NULL, 'SNOWMAN', 'Our firm'),
('INDIVIDUAL', 'Marcus Chen', NULL, 'California', NULL, NULL, NULL, 'ACTIVE', 1, NULL, 'San Jose', 'California', 'United States', NULL, 'Technology', NULL, NULL, NULL, NULL, NULL, 'SNOWMAN', 'CEO of Apex Technologies'),
('INDIVIDUAL', 'Sarah Blackwell', NULL, 'New York', NULL, NULL, NULL, 'ACTIVE', 2, NULL, 'New York', 'New York', 'United States', NULL, 'Healthcare', NULL, NULL, NULL, NULL, NULL, 'SNOWMAN', 'CEO of Meridian Health'),
('CORPORATION', 'BioGenesis Therapeutics Inc.', 'BioGenesis', 'Massachusetts', '2013-04-20', '04-8899001', NULL, 'ACTIVE', NULL, '300 Longwood Avenue', 'Boston', 'Massachusetts', 'United States', '02115', 'Biotechnology - Drug Development', '2836', '325414', 'PUBLIC', 'BGEN', 'NASDAQ', 'SNOWMAN', 'Clinical-stage biotech, oncology pipeline'),
('CORPORATION', 'Horizon Cloud Services Ltd.', 'Horizon Cloud', 'United Kingdom', '2016-08-14', NULL, '213800ABCDEF123456', 'ACTIVE', NULL, '25 Old Broad Street', 'London', NULL, 'United Kingdom', 'EC2N 1HQ', 'Technology - Cloud Infrastructure', '7374', '518210', 'PRIVATE', NULL, NULL, 'SNOWMAN', 'UK-based cloud services provider, cross-border target'),
('LP', 'Greenfield Capital Fund IV LP', NULL, 'Delaware', '2023-03-01', '51-7788990', NULL, 'ACTIVE', 4, '55 East 52nd Street', 'New York', 'New York', 'United States', '10055', 'Financial Services - PE Fund', '6726', '523910', 'PRIVATE', NULL, NULL, 'SNOWMAN', 'Latest fund, $1.8B committed capital');

-- ============================================================================
-- SECTION 2: ENTITY RELATIONSHIPS
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.ENTITY_RELATIONSHIP 
(SOURCE_ENTITY_ID, TARGET_ENTITY_ID, RELATIONSHIP_TYPE, OWNERSHIP_PERCENTAGE, EFFECTIVE_DATE, TERMINATION_DATE, GOVERNING_LAW, NOTES)
VALUES
(4, 7, 'SUBSIDIARY_OF', 100.00, '2025-01-10', NULL, 'Delaware', 'SPV wholly owned by Greenfield Capital Partners'),
(4, 15, 'SUBSIDIARY_OF', 100.00, '2023-03-01', NULL, 'Delaware', 'Fund IV LP managed by Greenfield'),
(15, 7, 'SHAREHOLDER_OF', 100.00, '2025-01-10', NULL, 'Delaware', 'Fund IV capitalized the SPV'),
(11, 1, 'OFFICER_OF', NULL, '2018-06-01', NULL, 'Delaware', 'CEO appointment'),
(12, 2, 'OFFICER_OF', NULL, '2020-01-15', NULL, 'New York', 'CEO appointment'),
(1, 6, 'SHAREHOLDER_OF', 15.00, '2019-11-01', NULL, 'Delaware', 'Strategic investment in DataVault'),
(4, 3, 'SHAREHOLDER_OF', 72.00, '2018-05-20', NULL, 'Texas', 'Majority stake acquired in 2018 buyout'),
(2, 13, 'JOINT_VENTURE', 50.00, '2022-08-01', NULL, 'Massachusetts', 'Joint oncology research program');

-- ============================================================================
-- SECTION 3: CONTACTS
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.CONTACT 
(ENTITY_ID, FIRST_NAME, LAST_NAME, TITLE, ROLE_TYPE, EMAIL, PHONE, BAR_ADMISSIONS, PRACTICE_AREA, SPECIALIZATION, BILLING_RATE, IS_INTERNAL, STATUS)
SELECT 10, 'James', 'Morrison', 'Senior Partner', 'PARTNER', 'jmorrison@reedsmith.com', '+1-412-555-0101', PARSE_JSON('["Pennsylvania","New York","Delaware"]'), 'M&A', 'Cross-border acquisitions, PE transactions', 1250.00, TRUE, 'ACTIVE'
UNION ALL SELECT 10, 'Elena', 'Rodriguez', 'Partner', 'PARTNER', 'erodriguez@reedsmith.com', '+1-412-555-0102', PARSE_JSON('["New York","California","DC"]'), 'M&A', 'Healthcare M&A, regulatory compliance', 1100.00, TRUE, 'ACTIVE'
UNION ALL SELECT 10, 'David', 'Kim', 'Senior Associate', 'ASSOCIATE', 'dkim@reedsmith.com', '+1-412-555-0103', PARSE_JSON('["New York","Delaware"]'), 'M&A', 'Due diligence, transaction execution', 750.00, TRUE, 'ACTIVE'
UNION ALL SELECT 10, 'Rachel', 'Foster', 'Associate', 'ASSOCIATE', 'rfoster@reedsmith.com', '+1-412-555-0104', PARSE_JSON('["Pennsylvania","New Jersey"]'), 'Corporate', 'Securities filings, corporate governance', 625.00, TRUE, 'ACTIVE'
UNION ALL SELECT 10, 'Michael', 'Torres', 'Paralegal', 'PARALEGAL', 'mtorres@reedsmith.com', '+1-412-555-0105', NULL, 'M&A', 'Closing mechanics, document management', 350.00, TRUE, 'ACTIVE'
UNION ALL SELECT 1, 'Marcus', 'Chen', 'Chief Executive Officer', 'CLIENT_EXECUTIVE', 'mchen@apextech.com', '+1-408-555-0201', NULL, 'Technology', NULL, NULL, FALSE, 'ACTIVE'
UNION ALL SELECT 1, 'Lisa', 'Patel', 'General Counsel', 'CLIENT_EXECUTIVE', 'lpatel@apextech.com', '+1-408-555-0202', PARSE_JSON('["California","New York"]'), 'Corporate', 'In-house M&A counsel', NULL, FALSE, 'ACTIVE'
UNION ALL SELECT 4, 'Robert', 'Greenfield', 'Managing Partner', 'CLIENT_EXECUTIVE', 'rgreenfield@greenfieldcap.com', '+1-212-555-0301', NULL, 'Private Equity', NULL, NULL, FALSE, 'ACTIVE'
UNION ALL SELECT 4, 'Amanda', 'Wu', 'Principal', 'CLIENT_EXECUTIVE', 'awu@greenfieldcap.com', '+1-212-555-0302', NULL, 'Private Equity', 'Technology sector deals', NULL, FALSE, 'ACTIVE'
UNION ALL SELECT 2, 'Sarah', 'Blackwell', 'Chief Executive Officer', 'CLIENT_EXECUTIVE', 'sblackwell@meridianhealth.com', '+1-212-555-0401', NULL, 'Healthcare', NULL, NULL, FALSE, 'ACTIVE'
UNION ALL SELECT 8, 'Jonathan', 'Sterling', 'Senior Partner', 'ATTORNEY', 'jsterling@sterlingwhitmore.com', '+1-212-555-0501', PARSE_JSON('["New York","Delaware","Connecticut"]'), 'M&A', 'Target-side representation', NULL, FALSE, 'ACTIVE'
UNION ALL SELECT 2, 'William', 'Hargrove', 'Chairman of the Board', 'BOARD_MEMBER', 'whargrove@meridianhealth.com', '+1-212-555-0402', NULL, 'Healthcare', 'Hospital administration', NULL, FALSE, 'ACTIVE'
UNION ALL SELECT 5, 'Hiroshi', 'Tanaka', 'Chief Executive Officer', 'CLIENT_EXECUTIVE', 'htanaka@prlcorp.com', '+1-415-555-0601', NULL, 'Logistics', NULL, NULL, FALSE, 'ACTIVE'
UNION ALL SELECT 14, 'Oliver', 'Chambers', 'Chief Executive Officer', 'CLIENT_EXECUTIVE', 'ochambers@horizoncloud.co.uk', '+44-20-7555-0701', NULL, 'Cloud Technology', NULL, NULL, FALSE, 'ACTIVE';

-- ============================================================================
-- SECTION 4: DEALS
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.DEAL 
(DEAL_NAME, DEAL_CODE, DEAL_TYPE, DEAL_STATUS, ACQUIRER_ENTITY_ID, TARGET_ENTITY_ID, DEAL_VALUE, DEAL_CURRENCY, ENTERPRISE_VALUE, EQUITY_VALUE, CONSIDERATION_TYPE, ENGAGEMENT_DATE, LOI_DATE, SIGNING_DATE, EXPECTED_CLOSE_DATE, ACTUAL_CLOSE_DATE, TERMINATION_DATE, TERMINATION_REASON, BREAK_FEE, REVERSE_BREAK_FEE, LEAD_PARTNER, DEAL_TEAM, BILLING_MATTER_ID, CONFLICT_CHECK_STATUS, CROSS_BORDER, HOSTILE, INDUSTRY_SECTOR, NOTES)
SELECT 'Project Atlas - Greenfield/Apex Acquisition', 'RS-2025-001', 'ACQUISITION', 'DUE_DILIGENCE', 7, 1, 4200000000.00, 'USD', 4800000000.00, 4200000000.00, 'MIXED', '2025-01-15', '2025-02-28', NULL, '2025-09-30', NULL, NULL, NULL, 125000000.00, 85000000.00, 'James Morrison', PARSE_JSON('["James Morrison","David Kim","Rachel Foster","Michael Torres"]'), 'MAT-2025-0042', 'CLEARED', FALSE, FALSE, 'Technology - Enterprise Software', 'PE buyout of public tech company. Greenfield Fund IV acquiring via Project Atlas SPV.'
UNION ALL SELECT 'Meridian Health / BioGenesis JV', 'RS-2025-002', 'JOINT_VENTURE', 'DEFINITIVE_AGREEMENT', 2, 13, 350000000.00, 'USD', NULL, 175000000.00, 'CASH', '2024-11-01', '2025-01-10', '2025-04-15', '2025-07-31', NULL, NULL, NULL, 15000000.00, NULL, 'Elena Rodriguez', PARSE_JSON('["Elena Rodriguez","David Kim"]'), 'MAT-2025-0038', 'CLEARED', FALSE, FALSE, 'Healthcare - Biotechnology', 'Joint venture for oncology drug development. Meridian contributing clinical infrastructure, BioGenesis contributing IP.'
UNION ALL SELECT 'Pacific Rim / Horizon Cloud Cross-Border Acquisition', 'RS-2025-003', 'ACQUISITION', 'LOI_SIGNED', 5, 14, 890000000.00, 'USD', 1020000000.00, 890000000.00, 'STOCK', '2025-03-01', '2025-04-22', NULL, '2026-03-31', NULL, NULL, NULL, 45000000.00, 30000000.00, 'James Morrison', PARSE_JSON('["James Morrison","Elena Rodriguez","Rachel Foster"]'), 'MAT-2025-0051', 'CLEARED', TRUE, FALSE, 'Technology - Cloud/Logistics', 'Cross-border acquisition of UK cloud provider. CMA and FTC review expected.'
UNION ALL SELECT 'NovaChem Divestiture - Polymer Division', 'RS-2024-018', 'DIVESTITURE', 'CLOSED', 3, 3, 520000000.00, 'USD', 580000000.00, 520000000.00, 'CASH', '2024-06-15', '2024-08-01', '2024-10-30', '2025-01-15', '2025-01-22', NULL, NULL, 26000000.00, NULL, 'James Morrison', PARSE_JSON('["James Morrison","David Kim","Michael Torres"]'), 'MAT-2024-0112', 'CLEARED', FALSE, FALSE, 'Chemicals - Polymers', 'Sale of NovaChem polymer division to strategic buyer. Greenfield (majority owner) directing sale. Completed.'
UNION ALL SELECT 'Failed Apex / DataVault Tuck-in', 'RS-2024-015', 'ACQUISITION', 'TERMINATED', 1, 6, 180000000.00, 'USD', 200000000.00, 180000000.00, 'STOCK', '2024-04-01', '2024-05-15', NULL, '2024-09-30', NULL, '2024-07-20', 'Antitrust concerns - overlapping cybersecurity product lines. DOJ indicated likely challenge.', 9000000.00, NULL, 'Elena Rodriguez', PARSE_JSON('["Elena Rodriguez","Rachel Foster"]'), 'MAT-2024-0089', 'CLEARED', FALSE, FALSE, 'Technology - Cybersecurity', 'Terminated due to antitrust risk. DOJ informal feedback indicated likely second request.');

-- ============================================================================
-- SECTION 5: DEAL PARTIES
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.DEAL_PARTY 
(DEAL_ID, ENTITY_ID, PARTY_ROLE, ENGAGEMENT_LETTER_DATE, FEE_ARRANGEMENT, FEE_AMOUNT, NOTES)
VALUES
(1, 7, 'ACQUIRER', '2025-01-15', NULL, NULL, 'Project Atlas SPV - acquisition vehicle'),
(1, 4, 'ACQUIRER', '2025-01-15', NULL, NULL, 'Greenfield Capital - sponsor'),
(1, 1, 'TARGET', NULL, NULL, NULL, 'Apex Technologies - public target'),
(1, 10, 'LEGAL_COUNSEL_ACQUIRER', '2025-01-15', 'HOURLY', 3500000.00, 'Reed & Smith - acquirer counsel'),
(1, 8, 'LEGAL_COUNSEL_TARGET', '2025-01-20', 'HOURLY', NULL, 'Sterling & Whitmore - target counsel'),
(1, 9, 'FINANCIAL_ADVISOR', '2025-01-12', 'SUCCESS_FEE', 25000000.00, 'Goldman Sachs - buy-side advisor'),
(1, 15, 'LENDER', '2025-02-01', 'FIXED', NULL, 'Greenfield Fund IV - equity provider'),
(2, 2, 'ACQUIRER', '2024-11-01', NULL, NULL, 'Meridian Health - JV partner'),
(2, 13, 'TARGET', NULL, NULL, NULL, 'BioGenesis - JV partner / IP contributor'),
(2, 10, 'LEGAL_COUNSEL_ACQUIRER', '2024-11-01', 'HOURLY', 1200000.00, 'Reed & Smith - Meridian counsel'),
(3, 5, 'ACQUIRER', '2025-03-01', NULL, NULL, 'Pacific Rim Logistics - acquirer'),
(3, 14, 'TARGET', NULL, NULL, NULL, 'Horizon Cloud - UK target'),
(3, 10, 'LEGAL_COUNSEL_ACQUIRER', '2025-03-01', 'BLENDED', 2800000.00, 'Reed & Smith - acquirer counsel, cross-border'),
(4, 3, 'SELLER', '2024-06-15', NULL, NULL, 'NovaChem - divesting polymer division'),
(4, 10, 'LEGAL_COUNSEL_ACQUIRER', '2024-06-15', 'HOURLY', 1800000.00, 'Reed & Smith - seller counsel'),
(5, 1, 'ACQUIRER', '2024-04-01', NULL, NULL, 'Apex Technologies - would-be acquirer'),
(5, 6, 'TARGET', NULL, NULL, NULL, 'DataVault Security - target'),
(5, 10, 'LEGAL_COUNSEL_ACQUIRER', '2024-04-01', 'HOURLY', 450000.00, 'Reed & Smith - terminated early');

-- ============================================================================
-- SECTION 6: DEAL MILESTONES
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.DEAL_MILESTONE 
(DEAL_ID, MILESTONE_TYPE, MILESTONE_STATUS, TARGET_DATE, ACTUAL_DATE, RESPONSIBLE_PARTY, PREDECESSOR_MILESTONE_ID, BLOCKING, NOTES)
VALUES
(1, 'ENGAGEMENT', 'COMPLETED', '2025-01-15', '2025-01-15', 'James Morrison', NULL, FALSE, 'Engagement letter executed'),
(1, 'CONFLICT_CHECK', 'COMPLETED', '2025-01-17', '2025-01-16', 'Rachel Foster', 1, TRUE, 'No conflicts identified'),
(1, 'NDA_EXECUTION', 'COMPLETED', '2025-01-25', '2025-01-22', 'David Kim', 2, TRUE, 'Mutual NDA executed'),
(1, 'LOI_EXECUTION', 'COMPLETED', '2025-03-01', '2025-02-28', 'James Morrison', 3, TRUE, 'LOI signed - exclusivity period 90 days'),
(1, 'DD_KICKOFF', 'COMPLETED', '2025-03-05', '2025-03-03', 'David Kim', 4, FALSE, 'Data room access granted, 12 workstreams initiated'),
(1, 'DD_COMPLETION', 'IN_PROGRESS', '2025-06-15', NULL, 'David Kim', 5, TRUE, '8 of 12 workstreams complete'),
(1, 'BOARD_APPROVAL', 'PENDING', '2025-07-15', NULL, 'James Morrison', 6, TRUE, 'Apex board and Greenfield IC approval needed'),
(1, 'REGULATORY_CLEARANCE', 'PENDING', '2025-08-30', NULL, 'Rachel Foster', 7, TRUE, 'HSR filing required - deal exceeds threshold'),
(1, 'DEFINITIVE_SIGNING', 'PENDING', '2025-07-30', NULL, 'James Morrison', 7, TRUE, NULL),
(1, 'CLOSING', 'PENDING', '2025-09-30', NULL, 'Michael Torres', 8, FALSE, NULL),
(2, 'ENGAGEMENT', 'COMPLETED', '2024-11-01', '2024-11-01', 'Elena Rodriguez', NULL, FALSE, NULL),
(2, 'NDA_EXECUTION', 'COMPLETED', '2024-11-10', '2024-11-08', 'David Kim', 11, TRUE, NULL),
(2, 'DD_KICKOFF', 'COMPLETED', '2024-12-01', '2024-12-03', 'David Kim', 12, FALSE, NULL),
(2, 'DD_COMPLETION', 'COMPLETED', '2025-02-28', '2025-03-10', 'David Kim', 13, TRUE, 'Delayed 10 days - IP review complex'),
(2, 'DEFINITIVE_SIGNING', 'COMPLETED', '2025-04-15', '2025-04-15', 'Elena Rodriguez', 14, TRUE, 'JV agreement executed'),
(2, 'REGULATORY_CLEARANCE', 'IN_PROGRESS', '2025-06-30', NULL, 'Rachel Foster', 15, TRUE, 'FTC review of healthcare JV'),
(2, 'CLOSING', 'PENDING', '2025-07-31', NULL, 'Michael Torres', 16, FALSE, NULL),
(3, 'ENGAGEMENT', 'COMPLETED', '2025-03-01', '2025-03-01', 'James Morrison', NULL, FALSE, NULL),
(3, 'NDA_EXECUTION', 'COMPLETED', '2025-03-15', '2025-03-12', 'David Kim', 18, TRUE, NULL),
(3, 'LOI_EXECUTION', 'COMPLETED', '2025-04-25', '2025-04-22', 'James Morrison', 19, TRUE, 'Non-binding LOI with exclusivity'),
(3, 'DD_KICKOFF', 'PENDING', '2025-05-15', NULL, 'David Kim', 20, FALSE, 'Awaiting data room setup from target');

-- ============================================================================
-- SECTION 7: DUE DILIGENCE
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.DUE_DILIGENCE 
(DEAL_ID, DD_CATEGORY, DD_SUBCATEGORY, WORKSTREAM_LEAD, STATUS, PRIORITY, START_DATE, TARGET_COMPLETION, ACTUAL_COMPLETION, RISK_LEVEL, FINDINGS_SUMMARY, MATERIAL_ISSUES, REMEDIATION_REQUIRED, DATA_ROOM_FOLDER)
SELECT 1, 'LEGAL', 'Corporate Governance', 'David Kim', 'COMPLETE', 'HIGH', '2025-03-03', '2025-04-15', '2025-04-10', 'LOW', 'Corporate records in good order. Board minutes complete. No unusual related-party transactions.', PARSE_JSON('[]'), FALSE, '/01-Corporate'
UNION ALL SELECT 1, 'LEGAL', 'Material Contracts', 'David Kim', 'COMPLETE', 'CRITICAL', '2025-03-03', '2025-04-30', '2025-05-05', 'MEDIUM', '847 contracts reviewed. 23 contain change-of-control provisions requiring consent. 3 customer contracts represent 18% of revenue with termination rights.', PARSE_JSON('["3 key customer contracts with CoC termination rights","23 contracts requiring third-party consent"]'), TRUE, '/02-Contracts'
UNION ALL SELECT 1, 'FINANCIAL', 'Historical Financials', 'External - Deloitte', 'COMPLETE', 'HIGH', '2025-03-03', '2025-04-30', '2025-04-28', 'LOW', 'Financials materially accurate. Revenue recognition compliant with ASC 606. Working capital normalized.', PARSE_JSON('[]'), FALSE, '/03-Financial'
UNION ALL SELECT 1, 'TAX', 'Federal & State Tax', 'External - PwC', 'IN_PROGRESS', 'HIGH', '2025-03-10', '2025-05-30', NULL, 'MEDIUM', 'Preliminary review indicates $12M in potential state tax exposure from nexus issues. R&D credits appear supportable.', PARSE_JSON('["$12M potential state tax exposure - nexus analysis ongoing"]'), TRUE, '/04-Tax'
UNION ALL SELECT 1, 'IP', 'Patent Portfolio', 'David Kim', 'COMPLETE', 'CRITICAL', '2025-03-03', '2025-05-15', '2025-05-12', 'LOW', '342 patents reviewed. All assignments properly recorded. No pending IPR challenges. Freedom to operate confirmed for core products.', PARSE_JSON('[]'), FALSE, '/05-IP'
UNION ALL SELECT 1, 'IP', 'Open Source Compliance', 'David Kim', 'IN_PROGRESS', 'HIGH', '2025-03-15', '2025-06-01', NULL, 'HIGH', 'Scan identified 1,247 OSS components. 15 with copyleft licenses embedded in proprietary code. Remediation plan being developed.', PARSE_JSON('["15 copyleft license violations in proprietary codebase","Potential GPL contamination of 2 core products"]'), TRUE, '/05-IP/OpenSource'
UNION ALL SELECT 1, 'REGULATORY', 'Antitrust Analysis', 'Rachel Foster', 'IN_PROGRESS', 'CRITICAL', '2025-03-10', '2025-06-15', NULL, 'MEDIUM', 'Market share analysis shows combined entity at 28% in enterprise middleware. Below threshold but monitoring competitor objections.', PARSE_JSON('["28% combined market share in enterprise middleware segment"]'), FALSE, '/06-Regulatory'
UNION ALL SELECT 1, 'HR', 'Employment & Benefits', 'External - Mercer', 'COMPLETE', 'MEDIUM', '2025-03-15', '2025-05-01', '2025-04-29', 'LOW', '4,200 employees. Standard benefit plans. No material ERISA issues. Change-of-control severance for 12 executives totaling $45M.', PARSE_JSON('["$45M executive CoC severance obligations"]'), FALSE, '/07-HR'
UNION ALL SELECT 1, 'TECHNOLOGY', 'IT Infrastructure', 'External - Accenture', 'IN_PROGRESS', 'MEDIUM', '2025-04-01', '2025-06-01', NULL, 'LOW', 'Cloud-native architecture. AWS primary provider. SOC 2 Type II current. No material technical debt identified.', PARSE_JSON('[]'), FALSE, '/08-Technology'
UNION ALL SELECT 1, 'ENVIRONMENTAL', 'Environmental Compliance', 'Rachel Foster', 'COMPLETE', 'LOW', '2025-03-20', '2025-04-15', '2025-04-12', 'NONE', 'Software company - minimal environmental footprint. Office leases only. No Phase I required.', PARSE_JSON('[]'), FALSE, '/09-Environmental'
UNION ALL SELECT 2, 'LEGAL', 'IP Ownership & Licensing', 'David Kim', 'COMPLETE', 'CRITICAL', '2024-12-03', '2025-02-15', '2025-02-28', 'MEDIUM', 'BioGenesis IP portfolio reviewed. 18 patents central to JV scope. 3 have co-ownership issues with former university collaborators requiring consent.', PARSE_JSON('["3 patents with university co-ownership requiring consent","License-back provisions needed for 2 existing partnerships"]'), TRUE, '/01-IP'
UNION ALL SELECT 2, 'REGULATORY', 'FDA & Healthcare Compliance', 'Elena Rodriguez', 'COMPLETE', 'CRITICAL', '2024-12-03', '2025-02-28', '2025-03-10', 'MEDIUM', 'JV structure reviewed for Stark Law, Anti-Kickback, and FDA clinical trial regulations. Structure approved with modifications to governance provisions.', PARSE_JSON('["Governance modifications needed for Stark Law compliance"]'), TRUE, '/02-Regulatory';

-- ============================================================================
-- SECTION 8: RISK REGISTER
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.RISK_REGISTER 
(DEAL_ID, RISK_CATEGORY, RISK_DESCRIPTION, LIKELIHOOD, IMPACT, RISK_SCORE, MITIGATION_STRATEGY, MITIGATION_STATUS, OWNER, IDENTIFIED_DATE, RESOLUTION_DATE, DEAL_IMPACT, FINANCIAL_EXPOSURE, RELATED_DD_ID)
VALUES
(1, 'ANTITRUST', 'Combined market share of 28% in enterprise middleware may attract regulatory scrutiny. Competitor lobbying expected.', 'MEDIUM', 'HIGH', 7.5, 'Prepare white paper demonstrating competitive landscape breadth. Identify potential divestitures if required. Engage antitrust economists.', 'MITIGATING', 'Rachel Foster', '2025-03-15', NULL, 'PRICE_ADJUSTMENT', 200000000.00, 7),
(1, 'IP', 'Open source copyleft license contamination in 2 core products could require code rewrite or release of proprietary source.', 'HIGH', 'HIGH', 8.0, 'Engage code audit firm. Develop clean-room reimplementation plan for affected modules. Negotiate special indemnity from seller.', 'MITIGATING', 'David Kim', '2025-04-20', NULL, 'INDEMNITY', 75000000.00, 6),
(1, 'CONTRACTUAL', 'Three customer contracts (18% revenue) have change-of-control termination rights. Loss of any would materially impact deal value.', 'LOW', 'CRITICAL', 7.0, 'Begin customer outreach pre-signing. Negotiate consent fees. Structure earnout tied to customer retention. Include specific indemnity.', 'MITIGATING', 'James Morrison', '2025-04-10', NULL, 'ESCROW', 350000000.00, 2),
(1, 'TAX', 'Potential $12M state tax exposure from nexus issues in 4 states where Apex has remote employees.', 'MEDIUM', 'MEDIUM', 5.0, 'Engage state tax counsel. Quantify exposure. Seek specific tax indemnity with basket and cap structure.', 'IDENTIFIED', 'External - PwC', '2025-04-28', NULL, 'INDEMNITY', 12000000.00, 4),
(1, 'FINANCIAL', 'Executive change-of-control severance obligations total $45M, reducing effective equity value.', 'VERY_HIGH', 'MEDIUM', 6.5, 'Factor into purchase price. Negotiate retention agreements with key executives. Consider rollover equity for top 5.', 'MITIGATED', 'James Morrison', '2025-04-29', '2025-05-10', 'PRICE_ADJUSTMENT', 45000000.00, 8),
(2, 'REGULATORY', 'JV structure may trigger Stark Law issues if governance not properly structured to ensure clinical independence.', 'MEDIUM', 'HIGH', 7.0, 'Restructure governance to ensure independent medical decision-making. Add compliance officer role. Obtain healthcare regulatory opinion.', 'MITIGATED', 'Elena Rodriguez', '2025-01-15', '2025-03-20', 'REPRESENTATION', 50000000.00, 12),
(2, 'IP', 'University co-ownership of 3 key patents may delay or complicate JV formation if consent not obtained.', 'MEDIUM', 'MEDIUM', 5.5, 'Engage university tech transfer offices directly. Offer sublicense fees. Prepare alternative JV scope excluding contested patents.', 'MITIGATING', 'David Kim', '2025-02-01', NULL, 'PRICE_ADJUSTMENT', 25000000.00, 11),
(3, 'REGULATORY', 'CMA review likely given UK target and logistics market concentration. Potential Phase 2 investigation.', 'HIGH', 'HIGH', 8.5, 'Engage UK antitrust counsel. Prepare market definition arguments. Identify behavioral remedies acceptable to CMA.', 'IDENTIFIED', 'James Morrison', '2025-04-01', NULL, 'DEAL_BREAKER', 890000000.00, NULL),
(3, 'REGULATORY', 'CFIUS review possible given cloud infrastructure provider handling US government data through Pacific Rim contracts.', 'MEDIUM', 'HIGH', 7.0, 'Assess CFIUS mandatory filing requirement. Prepare national security mitigation agreement. Consider FOCI remediation structure.', 'IDENTIFIED', 'Rachel Foster', '2025-04-05', NULL, 'DEAL_BREAKER', 890000000.00, NULL);

-- ============================================================================
-- SECTION 9: DOCUMENTS
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.DOCUMENT 
(DEAL_ID, ENTITY_ID, DOCUMENT_TYPE, DOCUMENT_TITLE, DOCUMENT_STATUS, VERSION_NUMBER, EFFECTIVE_DATE, EXPIRATION_DATE, EXECUTION_DATE, GOVERNING_LAW, COUNTERPARTY_ENTITY_ID, AUTHOR, REVIEWER, APPROVER, CONFIDENTIALITY_LEVEL, STORAGE_PATH, FILE_FORMAT, KEY_TERMS)
SELECT 1, 1, 'NDA', 'Mutual Non-Disclosure Agreement - Project Atlas', 'EXECUTED', 3, '2025-01-22', '2027-01-22', '2025-01-22', 'Delaware', 7, 'David Kim', 'James Morrison', 'James Morrison', 'HIGHLY_CONFIDENTIAL', '/deals/RS-2025-001/executed/NDA_v3_executed.pdf', 'PDF', PARSE_JSON('{"term_years":2,"scope":"all_non_public_information","exceptions":["independently_developed","publicly_available"],"remedy":"injunctive_relief"}')
UNION ALL SELECT 1, 1, 'LOI', 'Letter of Intent - Project Atlas Acquisition', 'EXECUTED', 5, '2025-02-28', '2025-05-28', '2025-02-28', 'Delaware', 7, 'James Morrison', 'Elena Rodriguez', 'James Morrison', 'HIGHLY_CONFIDENTIAL', '/deals/RS-2025-001/executed/LOI_v5_executed.pdf', 'PDF', PARSE_JSON('{"exclusivity_days":90,"break_fee":125000000,"purchase_price":4200000000,"consideration":"mixed_cash_stock","due_diligence_period_days":120}')
UNION ALL SELECT 1, NULL, 'DISCLOSURE_SCHEDULE', 'Due Diligence Request List - Project Atlas', 'FINAL', 2, '2025-03-03', NULL, NULL, NULL, NULL, 'David Kim', NULL, NULL, 'CONFIDENTIAL', '/deals/RS-2025-001/dd/DDRL_v2.xlsx', 'XLSX', NULL
UNION ALL SELECT 1, NULL, 'PURCHASE_AGREEMENT', 'Stock Purchase Agreement - Project Atlas (DRAFT)', 'NEGOTIATION', 8, NULL, NULL, NULL, 'Delaware', NULL, 'James Morrison', 'David Kim', NULL, 'PRIVILEGED', '/deals/RS-2025-001/drafts/SPA_v8_redline.docx', 'DOCX', PARSE_JSON('{"structure":"stock_purchase","closing_conditions":12,"indemnity_cap_pct":15,"basket_pct":0.75,"survival_months":18,"escrow_pct":10}')
UNION ALL SELECT 2, 2, 'NDA', 'Mutual NDA - Meridian/BioGenesis', 'EXECUTED', 2, '2024-11-08', '2026-11-08', '2024-11-08', 'New York', 13, 'David Kim', 'Elena Rodriguez', 'Elena Rodriguez', 'CONFIDENTIAL', '/deals/RS-2025-002/executed/NDA_v2.pdf', 'PDF', NULL
UNION ALL SELECT 2, 2, 'DEFINITIVE_AGREEMENT', 'Joint Venture Agreement - Meridian/BioGenesis Oncology', 'EXECUTED', 12, '2025-04-15', NULL, '2025-04-15', 'Delaware', 13, 'Elena Rodriguez', 'James Morrison', 'Elena Rodriguez', 'HIGHLY_CONFIDENTIAL', '/deals/RS-2025-002/executed/JVA_v12_executed.pdf', 'PDF', PARSE_JSON('{"jv_entity_jurisdiction":"Delaware","capital_contributions":{"meridian":175000000,"biogenesis":"IP_contribution"},"governance":"equal_board","term_years":10,"exit_mechanisms":["buyout","IPO","dissolution"]}')
UNION ALL SELECT 2, NULL, 'SIDE_LETTER', 'IP License-Back Agreement', 'EXECUTED', 4, '2025-04-15', NULL, '2025-04-15', 'Delaware', 13, 'David Kim', 'Elena Rodriguez', 'Elena Rodriguez', 'HIGHLY_CONFIDENTIAL', '/deals/RS-2025-002/executed/IP_Licenseback_v4.pdf', 'PDF', NULL
UNION ALL SELECT 3, 5, 'NDA', 'Cross-Border NDA - Pacific Rim/Horizon Cloud', 'EXECUTED', 2, '2025-03-12', '2027-03-12', '2025-03-12', 'England and Wales', 14, 'Rachel Foster', 'James Morrison', 'James Morrison', 'HIGHLY_CONFIDENTIAL', '/deals/RS-2025-003/executed/NDA_v2.pdf', 'PDF', NULL
UNION ALL SELECT 3, 5, 'LOI', 'Non-Binding Indication of Interest - Horizon Cloud', 'EXECUTED', 3, '2025-04-22', '2025-10-22', '2025-04-22', 'England and Wales', 14, 'James Morrison', 'Elena Rodriguez', 'James Morrison', 'HIGHLY_CONFIDENTIAL', '/deals/RS-2025-003/executed/LOI_v3.pdf', 'PDF', PARSE_JSON('{"exclusivity_days":180,"indicative_value":890000000,"consideration":"all_stock","conditions":["cma_clearance","cfius_clearance","shareholder_approval"]}')
UNION ALL SELECT 4, 3, 'PURCHASE_AGREEMENT', 'Asset Purchase Agreement - NovaChem Polymer Division', 'EXECUTED', 15, '2024-10-30', NULL, '2024-10-30', 'Texas', 3, 'James Morrison', 'David Kim', 'James Morrison', 'CONFIDENTIAL', '/deals/RS-2024-018/executed/APA_v15.pdf', 'PDF', PARSE_JSON('{"structure":"asset_purchase","assets_included":["equipment","inventory","contracts","IP","real_property"],"excluded_liabilities":["environmental_pre_closing","litigation_pending"],"purchase_price":520000000}');

-- ============================================================================
-- SECTION 10: CLAUSE LIBRARY
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.CLAUSE_LIBRARY 
(CLAUSE_TYPE, CLAUSE_NAME, CLAUSE_TEXT, PARTY_FAVORABLE, JURISDICTION, INDUSTRY_SPECIFIC, LAST_USED_DATE, USE_COUNT, APPROVED_BY, NOTES, SHARIA_COMPLIANT, SHARIA_PROHIBITION_FLAGS)
VALUES
('MAC_MAD', 'Standard Material Adverse Change - Buyer Favorable', 'Material Adverse Change means any event, occurrence, development or change that, individually or in the aggregate, has had or would reasonably be expected to have a material adverse effect on the business, assets, financial condition or results of operations of the Company and its Subsidiaries, taken as a whole; provided, however, that none of the following shall constitute or be taken into account in determining whether a Material Adverse Change has occurred: (i) changes in general economic conditions; (ii) changes affecting the industry in which the Company operates generally...', 'BUYER_FAVORABLE', 'Delaware', NULL, '2025-04-01', 47, 'James Morrison', 'Narrow carve-outs favor buyer', FALSE, NULL),
('INDEMNIFICATION', 'Standard Indemnification with Basket and Cap', 'Seller shall indemnify, defend and hold harmless Buyer from and against any and all Losses arising out of or resulting from (a) any breach of any representation or warranty of Seller; (b) any breach of any covenant of Seller; provided that Seller shall not be required to indemnify until aggregate Losses exceed [___]% of the Purchase Price (the Basket), and Sellers aggregate liability shall not exceed [___]% of the Purchase Price (the Cap).', 'NEUTRAL', 'Delaware', NULL, '2025-05-10', 89, 'James Morrison', 'Placeholder percentages - customize per deal', FALSE, NULL),
('NON_COMPETE', 'Two-Year Non-Compete with Geographic Limitation', 'For a period of two (2) years following the Closing Date, Seller and its Affiliates shall not, directly or indirectly, engage in, own, manage, operate, or otherwise participate in any business that competes with the Business within the Territory, as defined herein.', 'BUYER_FAVORABLE', 'Delaware', NULL, '2025-03-15', 34, 'Elena Rodriguez', NULL, FALSE, NULL),
('EARNOUT', 'Revenue-Based Earnout with Milestone Payments', 'In addition to the Closing Consideration, Buyer shall pay to Seller up to [amount] in Earnout Payments based on achievement of Revenue Milestones during the Earnout Period. Revenue Milestone 1: If Revenue equals or exceeds $[x] during Year 1, Buyer pays $[y]...', 'SELLER_FAVORABLE', 'Delaware', 'Technology', '2025-02-28', 22, 'James Morrison', 'Common in tech acquisitions where growth trajectory uncertain', FALSE, NULL),
('REPRESENTATION', 'IP Ownership Representation - Comprehensive', 'Seller represents and warrants that (a) it exclusively owns all right, title and interest in and to all Owned IP, free of Encumbrances; (b) no Owned IP is subject to any pending or threatened proceeding challenging validity, enforceability or ownership; (c) no Person has been granted any license or right to use any Owned IP except as set forth on Disclosure Schedule [x].', 'BUYER_FAVORABLE', 'Delaware', 'Technology', '2025-05-01', 56, 'David Kim', NULL, FALSE, NULL),
('GOVERNING_LAW', 'Delaware Governing Law with Forum Selection', 'This Agreement shall be governed by the laws of the State of Delaware without regard to conflicts of law principles. Each party irrevocably submits to the exclusive jurisdiction of the Delaware Court of Chancery and any state appellate court therefrom.', 'NEUTRAL', 'Delaware', NULL, '2025-05-15', 112, 'James Morrison', 'Standard forum selection for M&A', FALSE, NULL),
('CONFIDENTIALITY', 'Mutual NDA - Standard Technology', 'Each party agrees to hold in confidence all Confidential Information disclosed by the other party and to use such information solely for the Purpose. Confidential Information excludes information that: (a) is or becomes publicly available through no fault of the receiving party; (b) was in the receiving partys possession prior to disclosure...', 'NEUTRAL', 'Delaware', 'Technology', '2025-05-20', 145, 'David Kim', 'Most frequently used clause', FALSE, NULL),
('CONDITION_PRECEDENT', 'Standard HSR Clearance Condition', 'The waiting period (and any extension thereof) applicable to the consummation of the Transactions under the Hart-Scott-Rodino Antitrust Improvements Act of 1976 shall have expired or been terminated.', 'NEUTRAL', 'Federal', NULL, '2025-04-01', 38, 'Rachel Foster', NULL, FALSE, NULL),
('GOVERNING_LAW', 'Dual Governing Law - Civil and Sharia', 'This Agreement shall be governed by the laws of [jurisdiction]. In the event of any conflict between the provisions of this Agreement and the principles of Islamic Sharia, the parties agree that the Sharia Supervisory Board shall determine the appropriate resolution, and the parties shall use commercially reasonable efforts to restructure the affected provision to achieve Sharia compliance while preserving the economic intent.', 'NEUTRAL', 'UAE / Multi-jurisdiction', NULL, '2025-03-01', 8, 'James Morrison', 'For GCC-domiciled counterparties or Islamic finance-backed deals', TRUE, 'RIBA,GHARAR'),
('REPRESENTATION', 'Sharia Compliance Representation', 'Seller represents and warrants that the Business does not derive, and during the Relevant Period has not derived, more than [5]% of its revenue from activities prohibited under Islamic Sharia principles, including but not limited to: (a) production or sale of alcohol; (b) pork-related products; (c) conventional interest-based financial services; (d) gambling; (e) adult entertainment; (f) tobacco; or (g) weapons manufacturing.', 'BUYER_FAVORABLE', 'Multi-jurisdiction', NULL, '2025-02-15', 5, 'James Morrison', 'Threshold percentage customizable per deal', TRUE, 'HARAM_ACTIVITY'),
('COVENANT', 'Post-Closing Sharia Compliance Covenant', 'For a period of [3] years following the Closing, the Acquired Business shall maintain compliance with Islamic finance principles as determined by the Sharia Supervisory Board. Buyer shall not introduce any business activity that would cause the Haram Revenue Percentage to exceed the Screening Threshold without prior approval of the Sharia Board.', 'BUYER_FAVORABLE', 'Multi-jurisdiction', NULL, '2025-01-20', 3, 'James Morrison', 'Common in PE deals with Islamic LPs', TRUE, 'HARAM_ACTIVITY,RIBA'),
('EARNOUT', 'Profit-Sharing Earnout (Mudarabah Structure)', 'In lieu of interest-bearing deferred consideration, Buyer shall pay Seller a share of Net Profits generated by the Business during the Earnout Period, calculated as [X]% of audited EBITDA exceeding the Base Amount. The parties acknowledge this structure is intended to comply with the prohibition on riba and constitutes a profit-and-loss sharing arrangement consistent with Mudarabah principles.', 'NEUTRAL', 'Multi-jurisdiction', NULL, '2025-03-10', 4, 'James Morrison', 'Sharia-compliant alternative to interest-bearing deferred payments', TRUE, 'RIBA'),
('CONDITION_PRECEDENT', 'Sharia Board Fatwa Condition', 'The obligation of Buyer to consummate the Transactions is subject to receipt of a fatwa (religious ruling) from the Sharia Supervisory Board confirming that the structure, documentation, and economics of the Transaction comply with Islamic Sharia principles and the applicable Screening Standard.', 'BUYER_FAVORABLE', 'Multi-jurisdiction', NULL, '2025-02-01', 6, 'James Morrison', 'Critical closing condition for Islamic finance-backed acquisitions', TRUE, 'RIBA,GHARAR,HARAM_ACTIVITY');

-- ============================================================================
-- SECTION 11: REGULATORY FILINGS
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.REGULATORY_FILING 
(DEAL_ID, REGULATORY_BODY, FILING_TYPE, FILING_STATUS, FILING_DATE, WAITING_PERIOD_EXPIRY, APPROVAL_DATE, CONDITIONS, THRESHOLD_MET, FILING_FEE, EXTERNAL_COUNSEL, ASSIGNED_ATTORNEY, DEADLINE, PRIORITY, NOTES)
SELECT 1, 'FTC', 'HSR', 'PREPARING', NULL, NULL, NULL, NULL, TRUE, 2460000.00, NULL, 'Rachel Foster', '2025-08-15', 'CRITICAL', 'Deal value exceeds $111.4M threshold. Filing size fee at highest tier. Preparing HSR form and 4(c)/4(d) documents.'
UNION ALL SELECT 2, 'FTC', 'HSR', 'FILED', '2025-04-30', '2025-05-30', NULL, NULL, TRUE, 590000.00, NULL, 'Rachel Foster', '2025-05-30', 'HIGH', 'Healthcare JV exceeds HSR threshold. Initial waiting period running.'
UNION ALL SELECT 2, 'STATE_AG', 'STATE_FILING', 'PREPARING', NULL, NULL, NULL, NULL, TRUE, 5000.00, NULL, 'Rachel Foster', '2025-06-30', 'MEDIUM', 'Certificate of Need filings in 3 states where Meridian operates hospitals.'
UNION ALL SELECT 3, 'CMA', 'EU_MERGER_NOTIFICATION', 'PREPARING', NULL, NULL, NULL, NULL, TRUE, 0.00, 'Freshfields Bruckhaus Deringer', 'James Morrison', '2025-09-01', 'CRITICAL', 'UK merger notification. Phase 1 review expected. Preparing market share analysis. Engaging Freshfields as local counsel.'
UNION ALL SELECT 3, 'DOJ', 'HSR', 'PREPARING', NULL, NULL, NULL, NULL, TRUE, 2460000.00, NULL, 'Rachel Foster', '2025-09-15', 'CRITICAL', 'US HSR filing for cross-border transaction. Logistics market overlap analysis underway.'
UNION ALL SELECT 3, 'FCC', 'SECTOR_SPECIFIC', 'PREPARING', NULL, NULL, NULL, NULL, NULL, 25000.00, NULL, 'Rachel Foster', '2025-10-01', 'HIGH', 'FCC Transfer of Control application for Horizon Cloud telecom licenses.'
UNION ALL SELECT 4, 'FTC', 'HSR', 'APPROVED', '2024-09-15', '2024-10-15', '2024-10-15', PARSE_JSON('[]'), TRUE, 590000.00, NULL, 'Rachel Foster', '2024-10-15', 'HIGH', 'HSR clearance obtained. Waiting period expired without second request.'
UNION ALL SELECT 4, 'STATE_AG', 'STATE_FILING', 'APPROVED', '2024-10-01', NULL, '2024-11-20', NULL, TRUE, 2500.00, NULL, 'Rachel Foster', '2024-11-30', 'MEDIUM', 'Texas environmental transfer notification approved.'
UNION ALL SELECT 5, 'DOJ', 'HSR', 'WITHDRAWN', '2024-06-01', '2024-07-01', NULL, NULL, TRUE, 590000.00, NULL, 'Rachel Foster', '2024-07-01', 'CRITICAL', 'Filed but withdrawn after DOJ indicated likely challenge. Cybersecurity product overlap in endpoint protection market.';

-- ============================================================================
-- SECTION 12: COMPLIANCE OBLIGATIONS
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.COMPLIANCE_OBLIGATION 
(DEAL_ID, ENTITY_ID, OBLIGATION_TYPE, REGULATION_NAME, JURISDICTION, DESCRIPTION, STATUS, DUE_DATE, COMPLETION_DATE, RESPONSIBLE_PARTY, RISK_LEVEL, REMEDIATION_PLAN, EVIDENCE_DOCUMENT_ID)
VALUES
(1, 1, 'ANTITRUST_CLEARANCE', 'Hart-Scott-Rodino Antitrust Improvements Act', 'United States - Federal', 'HSR filing required for acquisition exceeding $111.4M threshold. 30-day initial waiting period.', 'PENDING', '2025-08-15', NULL, 'Rachel Foster', 'HIGH', 'Prepare HSR form, compile 4(c)/4(d) documents, calculate filing fee tier.', NULL),
(1, 1, 'DATA_PRIVACY', 'CCPA / State Privacy Laws', 'United States - California', 'Apex processes personal data of CA residents. Must ensure privacy policy continuity and provide notice of change in data controller.', 'PENDING', '2025-09-30', NULL, 'External - Privacy Counsel', 'MEDIUM', 'Update privacy policy, send customer notices, review DPAs with vendors.', NULL),
(1, 1, 'SECURITIES', 'Securities Exchange Act - Section 13(d)', 'United States - Federal', 'Schedule 13D filing required within 10 business days of crossing 5% ownership threshold during accumulation.', 'NOT_APPLICABLE', NULL, NULL, 'Rachel Foster', 'LOW', NULL, NULL),
(1, 1, 'EMPLOYMENT', 'WARN Act', 'United States - Federal/State', 'If post-closing workforce reduction planned, 60-day advance notice to affected employees and state agencies required.', 'PENDING', '2025-08-01', NULL, 'External - Employment Counsel', 'MEDIUM', 'Identify any planned RIFs. Prepare WARN notices if applicable. Check state mini-WARN requirements.', NULL),
(2, 2, 'ANTITRUST_CLEARANCE', 'Hart-Scott-Rodino Antitrust Improvements Act', 'United States - Federal', 'JV formation exceeds HSR threshold given combined capital contributions.', 'IN_COMPLIANCE', '2025-05-30', '2025-04-30', 'Rachel Foster', 'HIGH', NULL, 5),
(2, 13, 'INDUSTRY_LICENSE', 'FDA Clinical Trial Regulations (21 CFR)', 'United States - Federal', 'JV must obtain separate IND for ongoing clinical trials or establish protocol amendment pathway.', 'PENDING', '2025-07-15', NULL, 'Elena Rodriguez', 'CRITICAL', 'File IND amendment or new IND application. Coordinate with FDA CDER division.', NULL),
(2, 2, 'DATA_PRIVACY', 'HIPAA', 'United States - Federal', 'Patient data sharing between JV partners requires BAA and HIPAA-compliant data governance structure.', 'IN_COMPLIANCE', '2025-04-15', '2025-04-01', 'Elena Rodriguez', 'HIGH', NULL, 7),
(3, 14, 'FOREIGN_INVESTMENT', 'National Security and Investment Act 2021', 'United Kingdom', 'UK NSI Act notification may be required for acquisition of cloud infrastructure provider.', 'PENDING', '2025-08-01', NULL, 'External - Freshfields', 'HIGH', 'Assess mandatory notification requirement. Prepare notification form if required.', NULL),
(3, 5, 'FOREIGN_INVESTMENT', 'CFIUS - FIRRMA', 'United States', 'CFIUS review may apply given target handles data for US government cloud contracts.', 'PENDING', '2025-08-15', NULL, 'Rachel Foster', 'CRITICAL', 'Determine if mandatory CFIUS filing required under FIRRMA pilot program. Prepare draft notice.', NULL),
(3, 14, 'EXPORT_CONTROL', 'EAR / ITAR Review', 'United States', 'Assess whether Horizon Cloud technology is subject to export controls that would be triggered by change in ownership.', 'PENDING', '2025-09-01', NULL, 'External - Trade Counsel', 'MEDIUM', 'Conduct export classification review. Determine if deemed export issues arise.', NULL),
(4, 3, 'ENVIRONMENTAL', 'CERCLA / RCRA', 'United States - Texas', 'Environmental liability transfer for polymer manufacturing facilities. Phase II ESA completed.', 'REMEDIATED', '2024-12-15', '2024-12-10', 'External - Enviro Counsel', 'MEDIUM', NULL, 10),
(4, 3, 'TAX', 'IRC Section 1060 Allocation', 'United States - Federal', 'Asset purchase price allocation must be agreed between buyer and seller per Section 1060 requirements.', 'REMEDIATED', '2025-01-15', '2025-01-10', 'External - PwC', 'LOW', NULL, NULL);

-- ============================================================================
-- SECTION 13: CLOSING CONDITIONS
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.CLOSING_CONDITION 
(DEAL_ID, CONDITION_TYPE, CATEGORY, DESCRIPTION, STATUS, SATISFACTION_DATE, WAIVER_DATE, WAIVED_BY, MATERIAL, NOTES)
VALUES
(1, 'MUTUAL', 'REGULATORY_APPROVAL', 'HSR waiting period expiration or early termination', 'OUTSTANDING', NULL, NULL, NULL, TRUE, 'Filing not yet submitted'),
(1, 'MUTUAL', 'REGULATORY_APPROVAL', 'No governmental order prohibiting the transaction', 'OUTSTANDING', NULL, NULL, NULL, TRUE, NULL),
(1, 'BUYER_ONLY', 'REPRESENTATION_ACCURACY', 'All seller representations true and correct in all material respects at closing', 'OUTSTANDING', NULL, NULL, NULL, TRUE, 'Bring-down standard: MAE qualifier'),
(1, 'BUYER_ONLY', 'COVENANT_COMPLIANCE', 'Seller compliance with pre-closing covenants (ordinary course)', 'OUTSTANDING', NULL, NULL, NULL, TRUE, NULL),
(1, 'BUYER_ONLY', 'FINANCING', 'Buyer has received committed debt financing on terms consistent with commitment letter', 'OUTSTANDING', NULL, NULL, NULL, TRUE, '$2.1B term loan commitment from syndicate'),
(1, 'BUYER_ONLY', 'THIRD_PARTY_CONSENT', 'Consent obtained from customers representing at least 85% of target ARR', 'OUTSTANDING', NULL, NULL, NULL, TRUE, 'Critical given CoC termination rights in key contracts'),
(1, 'SELLER_ONLY', 'REPRESENTATION_ACCURACY', 'All buyer representations true and correct at closing', 'OUTSTANDING', NULL, NULL, NULL, TRUE, NULL),
(1, 'SELLER_ONLY', 'OFFICER_CERTIFICATE', 'Officer certificate from authorized officer of buyer', 'OUTSTANDING', NULL, NULL, NULL, FALSE, NULL),
(1, 'MUTUAL', 'MAC', 'No Material Adverse Change shall have occurred between signing and closing', 'OUTSTANDING', NULL, NULL, NULL, TRUE, 'Standard MAC definition with market/industry carve-outs'),
(2, 'MUTUAL', 'REGULATORY_APPROVAL', 'HSR clearance for JV formation', 'OUTSTANDING', NULL, NULL, NULL, TRUE, 'HSR filed - waiting period running'),
(2, 'MUTUAL', 'THIRD_PARTY_CONSENT', 'University consent for patent co-ownership transfer to JV', 'OUTSTANDING', NULL, NULL, NULL, TRUE, '3 universities involved'),
(2, 'MUTUAL', 'REGULATORY_APPROVAL', 'FDA acknowledgment of IND transfer/amendment', 'OUTSTANDING', NULL, NULL, NULL, TRUE, 'Required for ongoing clinical trials'),
(4, 'MUTUAL', 'REGULATORY_APPROVAL', 'HSR waiting period expiration', 'SATISFIED', '2024-10-15', NULL, NULL, TRUE, 'Early termination granted'),
(4, 'BUYER_ONLY', 'THIRD_PARTY_CONSENT', 'Consent from key raw material suppliers for contract assignment', 'SATISFIED', '2024-12-20', NULL, NULL, TRUE, '5 of 5 consents obtained'),
(4, 'BUYER_ONLY', 'REPRESENTATION_ACCURACY', 'Seller representations accurate at closing', 'SATISFIED', '2025-01-22', NULL, NULL, TRUE, 'Bring-down certificate delivered'),
(4, 'MUTUAL', 'REGULATORY_APPROVAL', 'Texas environmental transfer approval', 'SATISFIED', '2024-11-20', NULL, NULL, FALSE, 'State approval received');

-- ============================================================================
-- SECTION 14: POST-MERGER INTEGRATION
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.POST_MERGER_INTEGRATION 
(DEAL_ID, WORKSTREAM, TASK_NAME, STATUS, PRIORITY, ASSIGNED_TO, TARGET_DATE, COMPLETION_DATE, DEPENDENCIES, LEGAL_ACTIONS_REQUIRED, THIRD_PARTY_CONSENTS_NEEDED, NOTES)
SELECT 4, 'CORPORATE_STRUCTURE', 'Form new subsidiary to hold polymer division assets', 'COMPLETED', 'CRITICAL', 'David Kim', '2025-01-30', '2025-01-25', NULL, 'File certificate of incorporation in Delaware. Register to do business in Texas.', NULL, 'NewCo formed: NovaChem Polymers LLC'
UNION ALL SELECT 4, 'CONTRACTS_ASSIGNMENT', 'Assign supplier contracts to buyer entity', 'COMPLETED', 'HIGH', 'David Kim', '2025-02-28', '2025-02-15', PARSE_JSON('[1]'), 'Execute assignment and assumption agreements for 47 supplier contracts.', PARSE_JSON('["Dow Chemical - raw materials","BASF - specialty inputs","3M - packaging"]'), NULL
UNION ALL SELECT 4, 'REAL_ESTATE', 'Transfer manufacturing facility leases', 'COMPLETED', 'HIGH', 'External - Real Estate', '2025-02-28', '2025-03-05', PARSE_JSON('[1]'), 'Execute lease assignments. Obtain landlord consents for 3 facilities.', PARSE_JSON('["Prologis - Houston facility","Duke Realty - Baytown plant"]'), 'Slight delay getting landlord signatures'
UNION ALL SELECT 4, 'HR_BENEFITS', 'Transfer employees and benefit plans', 'COMPLETED', 'CRITICAL', 'External - Benefits Counsel', '2025-02-15', '2025-02-10', NULL, 'Execute offer letters. Establish mirror benefit plans. File Form 5500 for terminated plans.', NULL, '312 employees transferred'
UNION ALL SELECT 4, 'REGULATORY_NOTIFICATIONS', 'Environmental permit transfers', 'COMPLETED', 'MEDIUM', 'Rachel Foster', '2025-03-30', '2025-03-28', PARSE_JSON('[1,3]'), 'File transfer applications with TCEQ for air, water, and waste permits.', NULL, 'All 7 permits successfully transferred'
UNION ALL SELECT 4, 'TAX_RESTRUCTURING', 'Complete Section 1060 allocation and file Form 8594', 'COMPLETED', 'HIGH', 'External - PwC', '2025-04-15', '2025-04-10', NULL, 'Agree allocation with buyer. File Form 8594 with tax returns.', NULL, NULL
UNION ALL SELECT 1, 'CORPORATE_STRUCTURE', 'Plan post-closing corporate restructuring of Apex', 'PENDING', 'HIGH', 'James Morrison', '2025-10-30', NULL, NULL, 'Merge Apex into Greenfield portfolio structure. Short-form merger of SPV into target.', NULL, 'Contingent on closing'
UNION ALL SELECT 1, 'IT_SYSTEMS', 'Plan technology integration and data migration', 'PENDING', 'MEDIUM', 'External - Accenture', '2025-12-31', NULL, PARSE_JSON('[7]'), NULL, NULL, 'TSA to cover 12-month transition period';

-- ============================================================================
-- SECTION 15: ACTIVITY LOG
-- ============================================================================

INSERT INTO MYDATABASE.REED_SMITH_ONTOLOGY.ACTIVITY_LOG 
(DEAL_ID, ENTITY_ID, DOCUMENT_ID, ACTIVITY_TYPE, ACTIVITY_DESCRIPTION, ACTIVITY_DATE, DURATION_MINUTES, PARTICIPANTS, BILLABLE, BILLING_AMOUNT, MATTER_CODE, PRIVILEGED, WORK_PRODUCT, CREATED_BY)
SELECT 1, NULL, NULL, 'MEETING', 'Initial client meeting with Greenfield Capital to discuss acquisition strategy for Project Atlas', '2025-01-15 09:00:00', 120, PARSE_JSON('[1,8,9]'), TRUE, 2500.00, 'MAT-2025-0042', TRUE, FALSE, 'James Morrison'
UNION ALL SELECT 1, NULL, NULL, 'RESEARCH', 'Antitrust market analysis - enterprise middleware segment market share calculation', '2025-03-18 10:00:00', 360, PARSE_JSON('[4]'), TRUE, 2250.00, 'MAT-2025-0042', FALSE, TRUE, 'Rachel Foster'
UNION ALL SELECT 1, NULL, 4, 'DRAFTING', 'Draft Stock Purchase Agreement v1 - initial markup from Reed & Smith precedent', '2025-04-01 08:00:00', 960, PARSE_JSON('[1,3]'), TRUE, 10500.00, 'MAT-2025-0042', TRUE, TRUE, 'James Morrison'
UNION ALL SELECT 1, NULL, 4, 'NEGOTIATION', 'SPA negotiation call with Sterling & Whitmore (target counsel) - indemnification provisions', '2025-04-28 14:00:00', 180, PARSE_JSON('[1,3,11]'), TRUE, 3750.00, 'MAT-2025-0042', TRUE, FALSE, 'James Morrison'
UNION ALL SELECT 1, NULL, NULL, 'REVIEW', 'Due diligence review - IP workstream open source audit findings', '2025-05-01 09:00:00', 240, PARSE_JSON('[3,7]'), TRUE, 3000.00, 'MAT-2025-0042', TRUE, TRUE, 'David Kim'
UNION ALL SELECT 1, NULL, NULL, 'COMMUNICATION', 'Client update call with Amanda Wu re: DD progress and timeline', '2025-05-15 16:00:00', 45, PARSE_JSON('[1,9]'), TRUE, 937.50, 'MAT-2025-0042', TRUE, FALSE, 'James Morrison'
UNION ALL SELECT 2, NULL, 6, 'DRAFTING', 'Draft JV Agreement - governance provisions and Stark Law compliance structure', '2025-03-01 09:00:00', 480, PARSE_JSON('[2,3]'), TRUE, 4800.00, 'MAT-2025-0038', TRUE, TRUE, 'Elena Rodriguez'
UNION ALL SELECT 2, NULL, NULL, 'MEETING', 'FDA pre-submission meeting prep with BioGenesis regulatory team', '2025-03-20 13:00:00', 120, PARSE_JSON('[2]'), TRUE, 2200.00, 'MAT-2025-0038', FALSE, TRUE, 'Elena Rodriguez'
UNION ALL SELECT 2, NULL, NULL, 'FILING', 'Prepare and file HSR notification for JV formation', '2025-04-28 08:00:00', 300, PARSE_JSON('[4]'), TRUE, 3125.00, 'MAT-2025-0038', FALSE, FALSE, 'Rachel Foster'
UNION ALL SELECT 3, NULL, NULL, 'MEETING', 'Kick-off meeting with Pacific Rim management - deal structure and timeline discussion', '2025-03-05 10:00:00', 90, PARSE_JSON('[1,13]'), TRUE, 1875.00, 'MAT-2025-0051', TRUE, FALSE, 'James Morrison'
UNION ALL SELECT 3, NULL, NULL, 'RESEARCH', 'CMA Phase 1 precedent research - logistics/technology sector mergers', '2025-04-10 08:00:00', 420, PARSE_JSON('[4]'), TRUE, 4375.00, 'MAT-2025-0051', FALSE, TRUE, 'Rachel Foster'
UNION ALL SELECT 3, NULL, 9, 'NEGOTIATION', 'LOI negotiation with Horizon Cloud counsel - exclusivity and conditionality terms', '2025-04-18 15:00:00', 150, PARSE_JSON('[1,2]'), TRUE, 3125.00, 'MAT-2025-0051', TRUE, FALSE, 'James Morrison'
UNION ALL SELECT 4, NULL, 10, 'CLOSING_ACTION', 'Execute closing deliverables - APA signature pages, officer certificates, legal opinions', '2025-01-22 08:00:00', 600, PARSE_JSON('[1,3,5]'), TRUE, 7500.00, 'MAT-2024-0112', FALSE, FALSE, 'James Morrison'
UNION ALL SELECT 5, NULL, NULL, 'COMMUNICATION', 'Call with DOJ staff attorney re: competitive concerns in endpoint protection market', '2024-07-10 11:00:00', 60, PARSE_JSON('[2,4]'), TRUE, 1375.00, 'MAT-2024-0089', TRUE, FALSE, 'Elena Rodriguez'
UNION ALL SELECT 5, NULL, NULL, 'MEETING', 'Emergency client meeting - advise Apex to terminate deal based on DOJ feedback', '2024-07-18 14:00:00', 90, PARSE_JSON('[2,6,7]'), TRUE, 1650.00, 'MAT-2024-0089', TRUE, FALSE, 'Elena Rodriguez';
