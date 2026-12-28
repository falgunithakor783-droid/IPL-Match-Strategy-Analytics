# IPL Match Strategy Analytics

An end-to-end data analytics project exploring IPL match-level and ball-by-ball data using Python, Pandas, NumPy, Matplotlib, Seaborn, and MySQL.

This project focuses on uncovering strategic insights into team performance, batting phases, bowling effectiveness, and match outcomes across different IPL seasons.

## Project Overview

The goal of this project is to analyze historical IPL data and answer key strategic questions:

1. **Powerplay Performance:** Which teams score effectively during the first six overs, and how many wickets do they lose?
2. **Middle-over Performance:** How do teams maintain scoring rates, and how frequently do they play dot balls?
3. **Death-over Performance:** Which teams score effectively in the final five overs, and which bowlers perform well during this phase?
4. **Chasing vs Defending:** How does match-winning performance vary when teams chase or defend a target?
5. **Venue Analysis:** How do team performances and match outcomes vary across different venues?

## Tools & Technologies

### Python & Data Analysis
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook

### Database & SQL
- MySQL
- MySQL Workbench
- SQLAlchemy

### Development Tools
- VS Code
- Git
- GitHub

## Project Structure

```text
IPL-Match-Strategy-Analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│       ├── matches_clean.csv
│       └── deliveries_clean.csv
│
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   └── 03_strategy_analysis.ipynb
│
├── sql/
│   └── ipl_strategy_queries.sql
│
├── reports/
│   └── sql_python_validation.md
│
├── visualizations/
│
├── import_to_mysql.py
├── requirements.txt
├── .gitignore
└── README.md
```

## Dataset Overview

The project uses two IPL datasets:

| Dataset | Records |
|---|---:|
| Matches | 1,095 |
| Deliveries | 260,920 |

- **Matches Dataset:** Contains match-level information such as teams, venues, seasons, toss decisions, and match winners.
- **Deliveries Dataset:** Contains ball-by-ball information such as runs, wickets, batting teams, bowling teams, and player details.

The raw datasets are excluded from the GitHub repository to keep it lightweight.

## Python Analysis & Visualizations

### 1. Powerplay Analysis

Analyzes team-wise scoring performance and wickets lost during the first six overs.

![Powerplay Run Rate](visualizations/powerplay_run_rate.png)

### 2. Middle-over Analysis

Examines scoring rates, average runs, and dot-ball percentages during the middle overs.

![Middle Over Run Rate](visualizations/middle_over_run_rate.png)

### 3. Death-over Analysis

Evaluates batting performance, boundary percentages, and bowling effectiveness during the final five overs.

![Death Over Run Rate](visualizations/death_over_run_rate.png)

### 4. Chasing vs Defending

Compares match-winning performance between teams batting first and teams batting second.

![Chasing vs Defending](visualizations/chasing_vs_defending.png)

## SQL Analytics (MySQL)

Completed SQL-based analysis using MySQL on the cleaned IPL datasets.

### Database Setup

- Database Name: `ipl_strategy`
- Matches Table: 1,095 records
- Deliveries Table: 260,920 records

### SQL Concepts Used

- SELECT, WHERE, GROUP BY, ORDER BY
- Aggregate Functions: COUNT, SUM, AVG
- CASE WHEN
- INNER JOIN
- Common Table Expressions (CTEs)
- Window Functions (LAG)
- NULLIF
- Analytical calculations and data aggregation

### Key SQL Analyses

A total of 15 analytical SQL queries were developed:

1. Total matches per season
2. Team-wise winning performance
3. Venue-wise team wins using JOIN
4. Toss decision vs match result
5. Phase-wise run analysis
6. Phase-wise wicket analysis
7. Team-wise death-over performance
8. Team-wise Powerplay performance
9. Top 10 death-over wicket-taking bowlers
10. Team-wise season performance
11. Year-over-year team wins comparison using LAG()
12. Toss winner vs match winner analysis
13. Team-wise dot-ball percentage
14. Venue-wise toss decision analysis
15. Team-wise batting phase strategy

All SQL queries are available in:

`sql/ipl_strategy_queries.sql`

## Data Validation

The SQL database was validated against the original Python datasets.

| Dataset | Python Records | SQL Records |
|---|---:|---:|
| Matches | 1,095 | 1,095 |
| Deliveries | 260,920 | 260,920 |

Phase-wise run analysis was also compared between Python and SQL using the same over-phase definitions.

Detailed validation notes are available in:

`reports/sql_python_validation.md`

## How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/IPL-Match-Strategy-Analytics.git
```

### 2. Open the Project Folder

```bash
cd IPL-Match-Strategy-Analytics
```

### 3. Install Required Libraries

```bash
pip install -r requirements.txt
```

### 4. Add the Raw Datasets

Place the original IPL CSV datasets inside:

`data/raw/`

### 5. Run the Python Notebooks

Execute the notebooks in the following order:

1. `01_data_understanding.ipynb`
2. `02_data_cleaning.ipynb`
3. `03_strategy_analysis.ipynb`

### 6. MySQL Setup

Create the MySQL database:

```sql
CREATE DATABASE ipl_strategy;
```

Import the cleaned CSV datasets into MySQL tables named:

- `matches`
- `deliveries`

Then execute the queries from:

`sql/ipl_strategy_queries.sql`

**Note:** Configure your own MySQL credentials locally. Never upload database passwords or other secrets to GitHub.

## Future Improvements

- Build an interactive Power BI dashboard.
- Add advanced team and player performance comparisons.
- Explore deeper match-strategy insights.
- Develop more advanced statistical analysis.

## Author

Computer Engineering Undergraduate

Interested in Data Analytics, Data Science, Artificial Intelligence, and Machine Learning.

