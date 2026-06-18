-- ==========================================
-- Fact-Check Agent - Database Design
-- ==========================================



create database fact_check;
---- Documents Table – Stores Uploaded PDF Information---
-- ====================================================
CREATE TABLE documents (
    document_id INT IDENTITY(1,1) PRIMARY KEY,
    file_name VARCHAR(255) NOT NULL,
    upload_date DATETIME DEFAULT GETDATE(),
    status VARCHAR(50) DEFAULT 'Processing'
);
-- ===================================================
-- Claims Table - Stores Extracted Claims
CREATE TABLE claims (
    claim_id INT IDENTITY(1,1) PRIMARY KEY,
    document_id INT,
    claim_text VARCHAR(MAX) NOT NULL,
    claim_type VARCHAR(50),
    extracted_value VARCHAR(255),
    FOREIGN KEY (document_id)
    REFERENCES documents(document_id)
);
--- ===================================================
-- Verification Results Table - Stores Fact-Checking Outcomes
CREATE TABLE verification_results (
    verification_id INT IDENTITY(1,1) PRIMARY KEY,
    claim_id INT,
    status VARCHAR(50),
    source_url VARCHAR(MAX),
    corrected_fact VARCHAR(MAX),
    verified_date DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (claim_id)
    REFERENCES claims(claim_id)
);
-- ======================================================
-- Insert Values intpo documents ------------------------
INSERT INTO documents(file_name,status)
VALUES ('marketing_report.pdf','Completed');
--======================================================
--- Insert values into claims --------------------------
INSERT INTO claims
(document_id,claim_text,claim_type,extracted_value)
VALUES
(1,'OpenAI was founded in 2015','Date','2015');

---=====================================================
---Insert values  verification_results------------------
INSERT INTO verification_results
(claim_id,status,source_url,corrected_fact)
VALUES
(1,'Verified',
'https://openai.com',
'OpenAI was founded in 2015');
-----=====================================================
INSERT INTO verification_results
(claim_id,status,source_url,corrected_fact)
VALUES
(1,'Verified',
'https://openai.com',
'OpenAI was founded in 2015');
--- show tables--------------------------------------------
SELECT * FROM claims;
SELECT * FROM verification_results;
SELECT * FROM claims;

----------------------------------------------------------
---=======================================================
SELECT * FROM verification_results;

