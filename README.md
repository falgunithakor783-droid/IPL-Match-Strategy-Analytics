🏏 IPL Match Strategy Analytics

An end-to-end data analytics project on IPL match and ball-by-ball data, built with Python, SQL and Power BI to study scoring patterns, match-phase strategy and death-over specialists.

Data covered: 17 seasons (2007/08–2024) · 1,095 matches · 260,920 deliveries

📌 Objectives
Compare team scoring across the Powerplay (overs 1–6), Middle Overs (7–15) and Death Overs (16–20).
Measure boundary contribution and scoring efficiency.
Identify the leading death-over batters and bowlers.
🛠️ Tools
Tool	Purpose
Python (Pandas, NumPy)	Data cleaning and preparation
Matplotlib, Seaborn	Exploratory analysis
MySQL, SQL	Storage and analytical queries
Power BI, DAX	Data modelling and dashboard
Git, GitHub	Version control

📊 Workflow
Collected IPL match and delivery datasets.
Cleaned data: handled missing values, standardised team names and assigned match phases.
Explored scoring and wicket patterns in Python.
Loaded the cleaned data into MySQL (import_to_mysql.py) and ran SQL analysis.
Built a three-page Power BI dashboard with a one-to-many model (matches → deliveries).

📈 Dashboard

1. Executive Overview

KPIs (matches, runs, wickets, dot ball %, average first-innings score, boundary contribution %), phase-wise run rate and wickets, and team-wise boundary runs and total runs. Filter: Season.

Executive Overview

2. Phase Strategy Analysis

Phase-wise run rate and wickets, team boundary contribution %, team scoring, and a team-by-phase run-rate heatmap. Filters: Season, Batting Team.

Phase Strategy Analysis

3. Death-Over Specialists

Death-over KPIs, top 10 batters, most economical and highest wicket-taking bowlers, team run rates and a batting performance table. Filters: Season, Batting Team.

Death-Over Specialists

💡 Key Insights

All seasons combined.

Death overs are the fastest phase: run rate is 9.96, against 7.86 in the Powerplay and 7.79 in the Middle Overs. Fours and sixes supply 59.1% of death-over runs.
Wickets fall fastest at the death: adjusted for phase length, the death overs average 957 wickets per over of the phase, against 526 in the Powerplay and 555 in the Middle Overs (totals: 4,784 in 5 overs, 3,157 in 6, 4,994 in 9).
Leading run-scorer (death): MS Dhoni, 3,292 runs at a strike rate of 176.42.
Best economy (death, min. 300 balls): Sunil Narine, 7.40, followed by Lasith Malinga, 7.86.
Most wickets (death): Dwayne Bravo, 115.
Highest team run rate (death): Gujarat Titans, 11.04, from a smaller sample than long-running teams.

📐 Metric Definitions
Run rate: total runs ÷ legal balls × 6 (wides and no-balls excluded from balls).
Wickets: retired hurt excluded. Bowler wickets count only bowler-credited dismissals.
Economy: byes, leg byes and penalty runs are not charged to the bowler.
Strike rate: batter runs ÷ balls faced × 100 (wides excluded).

▶️ How to Run
Clone the repository.
Install dependencies: pip install -r requirements.txt
Load the data into MySQL: python import_to_mysql.py
Open IPL_Match_Strategy_Analytics.pbix in Power BI Desktop.


📁 Repository Structure
text
IPL-Match-Strategy-Analytics/
├── data/
│   ├── raw/
│   └── processed/
├── notebooks/
├── sql/
├── visualizations/
│   └── dashboard_screenshots/
├── import_to_mysql.py
├── requirements.txt
├── IPL_Match_Strategy_Analytics.pbix
└── README.md


👨‍💻 Author

Falguni Thakor

Computer Engineering Student | Aspiring Data Analyst

GitHub: falgunithakor783-droid

LinkedIn: https://www.linkedin.com/in/thakor-falguni-b5b4b733a/

This project was developed as part of my practical learning journey in Data Analytics.