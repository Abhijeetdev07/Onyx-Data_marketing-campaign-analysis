# Marketing Campaign Analysis

**Project type:** End-to-end Data Analytics\
**Domain:** Digital Marketing / Advertising Operations\
**Dataset source:** Onyx Data -- Marketing Campaign Analysis\
**Planned tools:** Python, MySQL, Power BI, Excel

------------------------------------------------------------------------

## 1. Project Overview

This project analyzes marketing campaign data to understand advertising
performance, customer engagement, conversions, and campaign expenditure.
The goal is to turn raw campaign data into useful business insights that
can help a marketing team evaluate campaign effectiveness and make
better decisions.

The project follows an end-to-end analytics workflow:

**Excel dataset → Python (data understanding, cleaning and EDA) → MySQL
(business analysis and KPI queries) → Power BI (interactive dashboards
and reporting).**

> **Dataset validation note:** The original Excel workbook has not yet
> been inspected as part of this project. The business brief, KPIs and
> questions below are proposed requirements. They must be checked
> against the actual workbook sheets, columns, definitions and data
> quality before analysis begins. Any metric that cannot be supported by
> the available data will be revised or excluded.

------------------------------------------------------------------------

## 2. Business Problem Statement

A company runs marketing campaigns across multiple channels and spends
money to reach potential customers, generate engagement and drive
conversions or sales.

However, the marketing team needs a clear view of how effectively these
campaigns are performing. Without consolidated analysis, it can be
difficult to identify the strongest campaigns and channels, understand
how advertising expenditure relates to results, spot underperforming
campaigns, and decide where future marketing effort or budget should be
focused.

The business therefore needs an analysis of its campaign data to measure
performance, compare channels and campaigns, examine expenditure and
outcomes, and communicate findings through clear reports and dashboards.

### Main business objective

Evaluate marketing campaign effectiveness by analyzing available
campaign, channel, engagement, conversion and financial data, then
provide evidence-based insights that support campaign monitoring and
better marketing decisions.

------------------------------------------------------------------------

## 3. Business Requirements Document (BRD)

### 3.1 Business objectives

-   Measure the performance of marketing campaigns.
-   Compare results across available marketing channels.
-   Understand impressions, clicks and customer engagement.
-   Evaluate conversions and conversion rates where the required fields
    exist.
-   Analyze campaign expenditure and revenue where available.
-   Identify high-performing and underperforming campaigns.
-   Highlight opportunities to improve campaign effectiveness and budget
    allocation.

### 3.2 Project scope

**In scope (subject to dataset availability):**

-   Review the Excel workbook, sheets and data structure.
-   Assess data quality and prepare analysis-ready data.
-   Analyze campaign and channel performance.
-   Calculate supported performance and financial KPIs.
-   Answer business questions using SQL.
-   Build Power BI dashboards based on validated questions and findings.
-   Summarize insights and practical recommendations.

**Out of scope:**

-   Running or changing live advertising campaigns.
-   Accessing advertising platform accounts or private client systems.
-   Claiming actual campaign-management, contract-approval or
    client-servicing experience.
-   Making causal claims about campaign success unless the data and
    analysis support them.
-   Calculating financial metrics such as ROI or ROAS without the
    required cost and revenue fields.

### 3.3 Stakeholders

-   **Marketing Manager:** Reviews campaign performance and makes
    marketing decisions.
-   **Campaign / Advertising Team:** Monitors campaign delivery and
    results.
-   **Finance Team:** May use expenditure and revenue analysis, if those
    fields are available.
-   **Data Analyst:** Prepares data, performs analysis, validates KPIs
    and communicates findings.

These are assumed project stakeholders for the case study, not confirmed
stakeholders from the dataset provider.

------------------------------------------------------------------------

## 4. Proposed KPIs and Definitions

The following KPIs will be calculated only if the workbook contains the
necessary fields and their definitions are clear.

  ------------------------------------------------------------------------
  KPI                     Meaning                  Proposed calculation
  ----------------------- ------------------------ -----------------------
  Impressions             Number of times an       Sum of impressions
                          advertisement was        
                          displayed                

  Clicks                  Number of recorded ad    Sum of clicks
                          clicks                   

  CTR                     Share of impressions     (Clicks / Impressions)
                          that resulted in clicks  × 100

  Conversions             Number of desired        Sum of conversions
                          actions attributed to    
                          campaigns                

  Conversion Rate         Share of clicks that     (Conversions / Clicks)
                          resulted in conversions  × 100

  Total Spend             Advertising expenditure  Sum of spend

  Revenue                 Revenue attributed to    Sum of revenue
                          campaigns                

  CPC                     Average cost per click   Spend / Clicks

  CPA                     Average cost per         Spend / Conversions
                          conversion/acquisition   

  ROAS                    Revenue generated per    Revenue / Spend
                          unit of advertising      
                          spend                    

  ROI                     Return relative to       (Revenue − Spend) /
                          investment, using an     Spend × 100
                          agreed definition        
  ------------------------------------------------------------------------

**Metric cautions:**

-   Confirm whether the dataset's `conversions` field represents
    purchases, leads or another action.
-   Confirm whether `revenue` is attributed revenue and whether it is
    recorded in a consistent currency.
-   ROAS is a revenue-to-ad-spend ratio. ROI is a different measure and
    may require additional costs beyond advertising spend.
-   Avoid dividing by zero. Report undefined rates as blank / not
    applicable rather than inventing a value.
-   Do not assume that a budget field is the same as actual spend.

------------------------------------------------------------------------

## 5. Business Questions

These are the initial questions that will guide the analysis. They will
be finalized after inspecting the workbook.

### A. Campaign performance

1.  Which campaigns generated the highest number of conversions?
2.  Which campaigns generated the highest revenue, if revenue is
    available?
3.  Which campaigns have the highest and lowest click-through rates?
4.  Which campaigns perform well across the available performance
    measures?
5.  Are there campaigns with high spend but relatively low conversions?

### B. Marketing channel performance

6.  Which channels generated the most impressions?
7.  Which channels generated the most clicks?
8.  Which channel has the highest conversion rate?
9.  Which channel has the lowest cost per click or cost per acquisition?
10. Which channel has the strongest ROAS, if spend and attributed
    revenue are available?

### C. Budget and financial analysis

11. What is the total advertising spend?
12. Which campaigns have the highest expenditure?
13. How does campaign spend compare with budget, if both are available?
14. Which campaigns generate the most revenue relative to advertising
    spend?
15. Are there campaigns where expenditure appears high compared with the
    results generated?

### D. Audience, device and geographic analysis

16. Which locations generate the most clicks or conversions?
17. Which devices show the strongest engagement or conversion
    performance?
18. Are there differences in performance across audience segments, if
    those fields exist?
19. Which audience or location segments contribute most to campaign
    results?

### E. Time-based analysis

20. How does campaign performance change over time?
21. Which dates or periods show the highest activity?
22. Are there visible trends or seasonal patterns in the available data?

Questions that cannot be answered with the actual workbook will be
removed or clearly identified as requiring additional data.

------------------------------------------------------------------------

## 6. Project Workflow

### Phase 1 --- Dataset Understanding and Python EDA

**Objective:** Understand the source data before making changes or
drawing conclusions.

Planned activities:

-   Load the original `.xlsx` workbook using Pandas.
-   List and inspect all worksheets.
-   Review row counts, column names and data types.
-   Understand what each row represents.
-   Check missing values, duplicates and inconsistent values.
-   Validate date, numeric and categorical fields.
-   Check unusual values and possible outliers.
-   Explore distributions and relationships using descriptive statistics
    and visualizations.
-   Document data-quality issues and cleaning decisions.
-   Export cleaned data for SQL analysis while preserving the original
    source file.

**Expected outputs:**

-   Dataset and worksheet inventory.
-   Data dictionary.
-   Data-quality assessment.
-   Reproducible Python notebook or scripts.
-   Cleaned analysis-ready files.
-   EDA findings.

### Phase 2 --- MySQL Data Loading and Business Analysis

**Objective:** Use SQL to answer the validated business questions.

Planned activities:

-   Design appropriate tables based on the actual workbook structure.
-   Load cleaned data into MySQL.
-   Validate row counts and key fields after loading.
-   Define table relationships where supported by identifiers.
-   Write queries using filtering, grouping, joins, aggregations and
    conditional logic.
-   Calculate validated KPIs.
-   Compare campaigns, channels, audiences and time periods.
-   Record query results and the business meaning of each result.

**Expected outputs:**

-   MySQL database and table structure.
-   Data-loading and validation scripts.
-   SQL business-question queries.
-   KPI results and documented insights.

### Phase 3 --- Power BI Dashboard and Reporting

**Objective:** Present the SQL analysis in an understandable and
interactive format.

Potential dashboard pages (final design depends on the data and SQL
findings):

1.  **Campaign Overview:** Overall performance KPIs and campaign
    summary.
2.  **Channel Performance:** Comparison of channels using supported
    metrics.
3.  **Budget & Financial Analysis:** Spend, budget, revenue, CPC, CPA
    and ROAS where available.
4.  **Campaign Effectiveness:** Campaign comparisons, trends and areas
    needing attention.

Potential visuals:

-   KPI cards.
-   Bar and column charts.
-   Trend charts.
-   Campaign and channel comparison charts.
-   Tables or matrices for detailed performance.
-   Slicers for date, campaign, channel, location or device where
    available.

Every visual should answer a business question. Avoid adding charts only
for decoration.

**Expected outputs:**

-   Power BI data model.
-   Measures and calculations.
-   Interactive dashboard pages.
-   Business-focused report and recommendations.

------------------------------------------------------------------------

## 7. Expected Business Outcomes

After completing the analysis, the project should help stakeholders:

-   Understand campaign performance in one place.
-   Compare the performance of available marketing channels.
-   Identify campaigns that perform strongly or need further review.
-   Understand the relationship between advertising spend and outcomes.
-   Monitor engagement and conversion trends.
-   Make more informed decisions about future campaign planning and
    budget allocation.

These are intended outcomes. Actual findings and recommendations will be
based on the analysis results, not assumed in advance.

------------------------------------------------------------------------

## 8. Relevance to Advertising Operations

This project is relevant to advertising and media analytics because it
focuses on campaign performance, advertising expenditure, delivery
metrics, engagement, conversions and reporting.

It can demonstrate analytical skills useful in an Advertising Operations
environment, including:

-   Campaign KPI monitoring.
-   Performance reporting.
-   Budget and expenditure analysis.
-   Channel and campaign comparisons.
-   Data validation and discrepancy investigation.
-   Communicating findings to business stakeholders.

**Project limitation:** A campaign-performance dataset alone does not
demonstrate the full advertising campaign lifecycle. Contract execution,
insertion orders, inventory management, creative approvals, invoicing,
legal review and client coordination should not be claimed unless they
are supported by additional data or separately built as a clearly
labelled simulation.

------------------------------------------------------------------------

## 9. Tools and Technologies

-   **Excel (.xlsx):** Original dataset source.
-   **Python:** Pandas, NumPy, Matplotlib and Seaborn for data
    preparation and EDA.
-   **MySQL:** Data storage, KPI calculations and business-question
    analysis.
-   **Power BI:** Data modeling, measures, interactive dashboards and
    reporting.
-   **Jupyter Notebook / VS Code:** Development and documentation
    environment.

The exact libraries and tools used will be documented after
implementation.

------------------------------------------------------------------------

## 10. Project Deliverables

1.  Original source workbook (kept unchanged).
2.  Dataset inventory and data dictionary.
3.  Python EDA and cleaning notebook.
4.  Cleaned dataset files.
5.  MySQL schema and data-loading scripts.
6.  SQL queries mapped to business questions.
7.  KPI definitions and validated results.
8.  Power BI dashboard (`.pbix`).
9.  Business insights and recommendations.
10. Final project documentation and README.

------------------------------------------------------------------------

## 11. Project Integrity and Assumptions

-   The original dataset will be inspected before finalizing the BRD.
-   Column names, row counts and dataset contents will be reported
    accurately.
-   All cleaning steps will be documented and reproducible.
-   KPI formulas will be checked against the available fields and
    business definitions.
-   No missing values, campaign results, revenue figures or business
    findings will be fabricated.
-   Simulated data, if added later, will be clearly labelled as
    simulated.
-   Correlation or observed differences will not automatically be
    described as causation.
-   The final dashboard will reflect validated analysis rather than
    predetermined conclusions.

------------------------------------------------------------------------

## 12. Final Project Goal

Build a complete, practical Data Analytics project that demonstrates the
ability to understand a business problem, inspect and prepare raw data,
perform exploratory analysis in Python, answer business questions using
SQL, and communicate evidence-based findings through Power BI.

**The central question this project aims to answer is:**

> How effectively are marketing campaigns performing, how is advertising
> expenditure related to their results, and what insights can help the
> business improve future campaign decisions?

------------------------------------------------------------------------

**Project status:** Business brief drafted; awaiting inspection of the
original Onyx Data Excel workbook before confirming the final scope,
data dictionary, KPIs and business questions.
