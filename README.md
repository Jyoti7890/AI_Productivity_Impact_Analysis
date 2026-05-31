##  End-to-End Data Analyst project using Python, SQL, and Power BI to analyze AI impact on business productivity.

> A business-focused analytics project that shows how AI adoption affects productivity, work quality, cost efficiency, and employee behavior across teams.

---

##  Executive Snapshot

This project studies 800 employee records to answer one clear business question:  
**Is AI giving real business value, or are companies just spending more without meaningful return?**

---

## 1.  Business Problem
Many organizations are investing in AI tools such as ChatGPT, Copilot, and Notion AI.  
However, senior leaders still struggle with practical questions:

- Are we truly improving productivity?
- Is output quality stable after AI adoption?
- Are employees saving time and using that time correctly?
- Which teams are getting strong ROI?
- Which teams are using AI too much with low return?
- Should we increase AI spending, optimize it, or reduce it?

Without proper analysis, decisions are based on opinions.  
This project turns raw employee data into clear business insights, so managers can make informed decisions.

---

## 2. Project Goal

### Primary Goals
- Measure productivity change before and after AI adoption.
- Measure quality change before and after AI adoption.
- Quantify time saved from AI usage.
- Compare cost vs return at team, role, and tool level.
- Detect over-dependence patterns early.

### Decision Goals
- Help leadership decide where to continue AI investment.
- Help operations teams create better AI usage policy.
- Help HR/L&D teams identify where training is needed.

---

##  3. Dashboard Preview

### Executive Overview
![Dashboard View 1](assets/dashboard1.png)

### Team and Role Comparison
![Dashboard View 2](assets/dashboard2.png)

### Cost, ROI, and Risk View
![Dashboard View 3](assets/dashboard3.png)

---

## 4. Visualizations (Top Graphs)

### Productivity Change Distribution
![Productivity Change Distribution](assets/visual1_productivity_distribution.png)

### AI Efficiency by Role
![AI Efficiency by Role](assets/visual2_ai_efficiency_by_role.png)

### AI Usage Level vs Weighted Productivity
![AI Usage Level vs Weighted Productivity](assets/visual3_usage_vs_productivity.png)

### Work Hours Distribution Before vs After AI
![Work Hours Distribution Before vs After AI](assets/visual4_distribution.png)

### Over-Dependence by Team
![Over-Dependence by Team](assets/visual5_overdependence_team.png)

---

## 5.  SQL Analysis (Queries + Image Section)

This section shows the SQL logic and screenshot proof of execution.  
Place your images inside `assets/sql/` using the same names below.

### Query 1: Role-wise Productivity Ranking

![Query 1 SQL](assets/query1_role_productivity_sql.png)

**Business Insight:** Shows which role gets the highest productivity benefit from AI.

### Query 2: Tool Cost Efficiency
 
![Query 2 SQL](assets/query2_tool_cost_efficiency_sql.png)

**Business Insight:** Helps identify high-impact tools that are also cost-efficient.

### Query 3: Net Workload Impact

![Query 3 SQL](assets/query3_workload_impact_sql.png)

**Business Insight:** Measures whether AI is reducing workload while improving output.

### Query 4: Usage Intensity vs Productivity
 
![Query 4 SQL](assets/query4_usage_vs_productivity_sql.png)

**Business Insight:** Shows that balanced AI usage often gives better productivity return than excessive usage.

### SQL Screenshot Checklist
- Add one image for each SQL query.
- Add one image for each SQL output table.
- Keep image names exactly as written for direct rendering in GitHub.

---

## 6. Methodology (Step-by-Step Pipeline)

This project follows a complete analytics pipeline from raw data to business recommendation.

### Step 1: Data Collection
Collected employee-level business performance data with:

- Team and role
- Experience years
- AI tool used
- AI usage hours per week
- Tasks completed before and after AI
- Work quality before and after AI
- Work hours before and after AI

### Step 2: Data Cleaning
Cleaned the raw data to make it trustworthy:

- Handled missing values using role-based logic.
- Standardized categories (team names, role names, tool names).
- Fixed text and numeric formatting issues.
- Checked for duplicates and removed inconsistencies.

### Step 3: Feature Engineering
Built new metrics that are easier for business users:

- `productivity_change_pct`  
  Percentage change in task output after AI adoption.
- `quality_change`  
  Improvement in average task quality score.
- `time_saved_hours`  
  Difference in weekly work hours before vs after AI.
- `weighted_productivity`  
  Combined signal for output and quality.
- `ai_efficiency`  
  Productivity gained per AI usage hour.
- `cost_per_productivity_point`  
  Cost paid for each point of productivity gain.
- `ai_over_dependence`  
  Flag for high AI usage with weak productivity gain.
- `ai_usage_level`  
  Grouped as low, medium, and high usage for strategic comparison.
- `experience_level`  
  Grouped as junior, mid, and senior for people-level insights.

### Step 4: Exploratory Data Analysis (EDA)
Performed layered analysis to understand data behavior:

- Univariate analysis: distribution of each key metric.
- Bivariate analysis: two-variable comparison (for example, role vs productivity).
- Multivariate analysis: deeper pattern checks across multiple factors.

### Step 5: SQL Analysis for Business Questions
Used SQL to answer practical leadership questions:

- Which role gets the highest productivity gain?
- Which tool gives better return for lower cost?
- What is the net impact on workload?
- Which teams are productive but risky due to over-dependence?
- How does experience influence AI benefit?

### Step 6: Dashboard & Storytelling
Built Power BI dashboard pages for managers:

- Productivity summary page
- Tool and cost analysis page
- Team and role comparison page
- Risk and dependency page

The dashboard helps non-technical stakeholders explore insights quickly.

---

## 7.  Dataset Information

### Files Used
- **Raw data:** `raw_data.csv`
- **Processed data:** `processed_data.csv`

### Size and Scope
- Rows: **800**
- Raw columns: **14**
- Processed columns: **23**
- Duplicate rows in final dataset: **0**

### Missing Data in Raw Source
- `ai_tool_used`: 124 missing values
- `experience_years`: 40 missing values
- `avg_task_quality_before`: 40 missing values
- `avg_task_quality_after`: 40 missing values

### Coverage
- Teams: `sales`, `engineering`, `finance`, `marketing`, `hr`, `support`
- Roles: `manager`, `executive`, `developer`, `analyst`, `designer`
- Tools: `chatgpt`, `github copilot`, `midjourney`, `notion ai`, `copilot`, `none`

This dataset supports before-vs-after analysis at employee, team, role, and tool level.

---

## 8.  Tools & Technologies

### Data and Analysis
- **Python**
- **Pandas**
- **NumPy**
- **Matplotlib**
- **Seaborn**

### Business Query Layer
- **SQL** (MySQL-style query syntax)

### Reporting and Dashboard
- **Power BI** (`AI_ADOPTION_DASHBOARD.pbix`)
- **Dashboard PDF** (`AI_ADOPTION_DASHBOARD_PDF.pdf`)

### Development Environment
- **Jupyter Notebook**
- Notebook: `AI_Productivity_Impact_&_Business_Efficiency_Analysis.ipynb`

---

## 9.  Data Processing

### 9.1 Cleaning Work Done
- Corrected inconsistent text labels.
- Trimmed and standardized category values.
- Fixed numeric ranges for realistic business behavior.
- Verified clean output dataset for analysis and dashboard use.

### 9.2 Missing Value Strategy
- Used business-aware imputation (role-based median or logic).
- Avoided blind replacement to protect insight quality.
- Retained data integrity so team-level comparisons stay fair.

### 9.3 Feature Engineering Strategy
- Converted raw columns into decision-ready KPIs.
- Added usage bands and experience bands for easier segmentation.
- Added efficiency and risk fields so leadership can balance gain and control.

### 9.4 Why This Processing Matters
- Better data quality means better business decisions.
- Clear engineered metrics make stakeholder communication easy.
- Clean structure supports SQL, visuals, and dashboard consistency.

---

## 10. Analysis Performed

### Descriptive Analysis
- Measured overall changes in productivity, quality, work hours, and tasks.

### Diagnostic Analysis
- Checked why some teams or roles gain more than others.
- Investigated why high AI usage does not always produce high productivity.

### Prescriptive Analysis
- Proposed what teams should continue, optimize, or restrict.
- Suggested policy actions for spending, training, and risk control.

### Segment-Level Analysis
- Team-wise performance
- Role-wise performance
- Tool-wise cost effectiveness
- Experience-wise impact
- AI usage intensity comparison

---

## 11.  Key Findings (Business-Focused)

### 11.1 Productivity and Quality
- Average productivity improved by **5.64%**.
- Average quality improved by **0.31 points**.
- Total weekly output improved from **43.66 tasks** to **45.89 tasks** on average.

### 11.2 Workload and Time Efficiency
- Average weekly work hours dropped from **43.38** to **39.81**.
- Employees saved around **3.58 hours** on average.
- This indicates AI can reduce manual load while keeping productivity stable.

### 11.3 Usage Pattern Insight
- **Medium AI usage** gave the best productivity gain (**6.10%**).
- **High AI usage** gave lower gain (**4.28%**), showing diminishing returns.
- Conclusion: balanced usage works better than excessive usage.

### 11.4 Team-Level Insight
- **Sales** showed strong productivity return with controlled cost.
- **Engineering** had the highest average cost but lower productivity return.
- Teams with higher over-dependence need governance support and better usage control.

### 11.5 Role-Level Insight
- **Analysts** showed the highest productivity gain.
- **Developers** showed the highest time saved.
- Improvement is visible across roles, but not equally distributed.

### 8.6 Risk Insight
- Overall over-dependence rate is around **4%**.
- Risk is not large at company level yet, but early policy intervention is recommended.

---

## 12.  Business Recommendations

### 12.1 AI Adoption Strategy
- Use a **balanced adoption model**.
- Encourage medium usage rather than maximum usage.
- Set team-specific policy instead of one global rule.

### 12.2 Cost and ROI Strategy
- Monitor `cost_per_productivity_point` monthly.
- Continue tools with strong gain and stable outcomes.
- Re-evaluate expensive tools with weak return.

### 12.3 People and Capability Strategy
- Train teams with low return instead of simply increasing tool access.
- Help employees convert saved time into high-value work.
- Build manager-level review practices for AI output quality.

### 12.4 Risk and Governance Strategy
- Track `ai_over_dependence` as an operational risk KPI.
- Create quarterly governance review with HR, operations, and business heads.
- Add clear guidelines on where AI support is useful and where human review is mandatory.

---


## 13. Report Section
- Dashboard PDF: [View Dashboard PDF](AI_ADOPTION_DASHBOARD_PDF.pdf)
- Power BI file: [Open PBIX](AI_ADOPTION_DASHBOARD.pbix)

---

### Quick KPI Summary

| KPI | Result | Business Meaning |
|---|---:|---|
| Employees analyzed | 800 | Good sample size for team-level insights |
| Avg productivity change | **+5.64%** | AI gives measurable performance lift |
| Median productivity change | **0.00%** | Benefit is not equal for everyone |
| Avg quality improvement | **+0.31 points** | Small but positive quality gain |
| Avg tasks before AI | **43.66** | Baseline output level |
| Avg tasks after AI | **45.89** | Higher weekly output after adoption |
| Avg weekly work hours before AI | **43.38** | Baseline workload level |
| Avg weekly work hours after AI | **39.81** | Lower workload with AI support |
| Avg time saved | **3.58 hours** | Real efficiency gain |
| Over-dependence rate | **4.00%** | Low overall risk, still needs monitoring |
| Best usage pattern | **Medium AI usage** | Balanced adoption gives better return than excessive usage |

## 14.  Conclusion
This project confirms that AI can improve business efficiency, but only with disciplined usage and smart governance.  
The company saw better output, better quality, and reduced workload overall. At the same time, the analysis clearly shows that **higher AI usage does not always mean higher business return**.  
The strongest strategy is balanced adoption, regular ROI tracking, and focused training for teams with weak performance.

In simple terms:  
**AI works best when it is managed as a business investment, not just a technology trend.**

---

## 15. Future Improvements
- Add time-series tracking for monthly or quarterly AI impact trends.
- Add employee sentiment and engagement scores.
- Build predictive models for future productivity gain, over-dependence risk, and cost optimization.
- Add department-specific policy simulation (what-if analysis).
- Automate dashboard refresh from SQL pipeline.
- Add benchmark comparison between AI users and non-AI users over time.

---


## 16.  Repository Structure
```text
Smart_AI_Productivity/
│
├── AI_Productivity_Impact_&_Business_Efficiency_Analysis.ipynb
├── raw_data.csv
├── processed_data.csv
├── SQL/
│   └── queries.sql
├── AI_ADOPTION_DASHBOARD.pbix
├── AI_ADOPTION_DASHBOARD_PDF.pdf
└── README.md
```

---

## 17. How to Reproduce This Project (Beginner Friendly)

### Step 1: Clone the repository
```bash
git clone https://github.com/your-username/your-repo-name.git
cd your-repo-name
```

### Step 2: Install Python libraries
```bash
pip install pandas numpy matplotlib seaborn jupyter
```

### Step 3: Run notebook
- Open Jupyter Notebook.
- Run `AI_Productivity_Impact_&_Business_Efficiency_Analysis.ipynb` step by step.
- Check generated insights and cleaned data output.

### Step 4: Run SQL analysis
- Open `SQL/queries.sql` in your SQL tool.
- Execute queries on your AI dataset table.

### Step 5: Open dashboard
- Open `AI_ADOPTION_DASHBOARD.pbix` in Power BI Desktop.
- Review page-wise insights and filters.

---

## 18.   What This Project Demonstrates

This project shows practical Data Analyst skills that recruiters usually look for:

- Business problem framing
- Data cleaning and transformation
- Feature engineering for KPI creation
- SQL analysis for decision-making
- Visual storytelling with dashboards
- Converting analysis into actionable business recommendations

---

## 19.  Limitations
- Dataset is a project dataset, not a live enterprise production feed.
- Results depend on recorded variables; external factors are not included.
- Some output placeholders in visuals/report links should be replaced with final files before portfolio submission.

---

## 20.  Author
- **Name:** Jyoti Gola
- **Role:** Data Analyst
- **GitHub:** [https://github.com/Jyoti7890](https://github.com/Jyoti7890)
- **LinkedIn:** [https://www.linkedin.com/in/jyoti-gola-67251026a/](https://www.linkedin.com/in/jyoti-gola-67251026a/)
- **Email:** jyotigola439@gmail.com

---

