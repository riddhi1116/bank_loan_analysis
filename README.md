# Bank Loan Risk & Performance Analysis

## Project Overview

Banks need to monitor loan portfolio health in real time — tracking who's repaying, who's defaulting, and why. This project delivers a **full-stack loan analytics solution**: SQL-based KPI computation, borrower risk segmentation, and three interconnected Power BI dashboards covering $435.8M in loan data across 38,576 records.

**Key Finding:** Renters show the highest default rate at 14.57%, compared to 12.97% for mortgage holders — a critical insight for credit risk strategy and underwriting policy.

---

## Business Problem

Traditional loan reporting gives a static snapshot. Decision-makers need:
- Real-time KPI tracking with month-over-month comparisons
- Clear segmentation of good vs. bad loans
- Identification of which borrower profiles carry the highest default risk
- An interactive tool for self-serve analysis across dimensions like state, grade, and purpose

---

## Dataset

- **Source:** Kaggle — Bank Loan Dataset
- **Size:** 38,576 records | $435.8M total funded amount
- **Period:** Full year (January – December)

| Column | Description |
|---|---|
| id | Unique loan identifier |
| loan_status | Fully Paid / Current / Charged Off |
| loan_amount | Amount disbursed |
| total_payment | Amount received from borrower |
| int_rate | Interest rate |
| dti | Debt-to-Income ratio |
| home_ownership | RENT / MORTGAGE / OWN |
| purpose | Reason for loan |
| grade | Credit grade (A–G) |
| emp_length | Employment duration |
| address_state | Borrower's state |
| issue_date | Loan issue date |

---

## Methodology

### 1. KPI Development (SQL)
Computed 10+ KPIs including:
- Total loan applications, funded amount, and amount received
- MTD and PMTD metrics for Month-over-Month variance tracking
- Average interest rate and average DTI

### 2. Loan Performance Segmentation (SQL)
- Classified loans into **Good** (Fully Paid + Current) and **Bad** (Charged Off)
- Computed default rates by home ownership, DTI bucket, and credit grade

### 3. Risk Analysis (SQL)
- Identified renters as highest-risk segment (14.57% default rate)
- Segmented borrowers by DTI bucket to quantify default risk at each level
- Analyzed purpose, employment length, and state-level lending patterns

### 4. Dashboard Development (Power BI)
Built 3 interconnected dashboards with interactive filters (State, Grade, Good/Bad Loan):

**Dashboard 1 — Executive Summary**
- KPI cards: Total Applications, Funded Amount, Amount Received, Avg Interest Rate, Avg DTI
- MTD and MoM variance for each KPI
- Good vs Bad loan donut charts with application counts and amounts
- Loan status grid with full financial breakdown

**Dashboard 2 — Overview**
- Monthly trend line chart (loan applications by month)
- US state-level filled map (geographic distribution)
- Loan term donut chart (36 vs 60 months)
- Employment length bar chart
- Loan purpose bar chart
- Home ownership treemap

**Dashboard 3 — Details**
- Granular loan-level table with ID, purpose, home ownership, grade, funded amount, interest rate, installment, and received amount

---

## Results & Key Insights

| Metric | Value |
|---|---|
| Total Loan Applications | 38,576 |
| Total Funded Amount | $435.8M |
| Total Amount Received | $473.1M |
| Good Loan Rate | 86.2% |
| Bad Loan Rate | 13.8% |
| Avg Interest Rate | 12.0% |
| Avg DTI | 13.3% |

### Risk Findings

| Home Ownership | Default Rate |
|---|---|
| RENT | **14.57%** (highest) |
| OWN | 13.99% |
| MORTGAGE | 12.97% (lowest) |

| Loan Status | Avg DTI | Avg Interest Rate |
|---|---|---|
| Charged Off | 14.00% | 13.88% |
| Current | 14.72% | 15.10% |
| Fully Paid | 13.17% | 11.64% |

### Business Recommendations

1. **Tighten underwriting for renters** — 14.57% default rate warrants stricter DTI thresholds or additional collateral requirements for RENT applicants
2. **DTI-based risk pricing** — borrowers with DTI >20% should face higher interest rates to compensate for elevated default risk
3. **Debt consolidation monitoring** — largest loan purpose category (18K applications); concentration risk warrants closer monitoring
4. **December surge management** — loan applications peak in December (4.3K MTD); staffing and risk controls should scale accordingly

---

## Tech Stack

| Tool | Purpose |
|---|---|
| SQL (MS SQL Server) | KPI computation, segmentation, risk analysis |
| Power BI | 3-dashboard interactive reporting suite |
| Microsoft Excel | Data validation and exploratory checks |

---

## Dashboard Screenshots

> Screenshots of all 3 dashboards are available in the `/screenshots` folder.

---

## Project Structure

```
bank_loan_analysis/
│
├── loan_queries.sql          # All SQL queries — KPIs, segmentation, risk analysis
├── README.md                 # Project documentation
│
└── screenshots/
    ├── dashboard_summary.png
    ├── dashboard_overview.png
    └── dashboard_details.png
```

---

## How to Use

1. Load `financial_loan.csv` into your SQL environment as `bank_loan_data`
2. Run queries from `loan_queries.sql` section by section
3. Open `bank_loan_data_insights.pbix` in Power BI Desktop to explore dashboards

---

## Author

**Riddhi**
- LinkedIn: [linkedin.com/in/riddhi1109](https://www.linkedin.com/in/riddhi1109)
- Email: manavriddhi11@gmail.com
