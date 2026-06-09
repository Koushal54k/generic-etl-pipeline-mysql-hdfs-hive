<div align="center">

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&height=220&color=0:0F2027,50:203A43,100:2C5364&text=GENERIC%20ETL%20PIPELINE&fontSize=45&fontColor=ffffff&animation=fadeIn&fontAlignY=40&desc=MySQL%20→%20Sqoop%20→%20HDFS%20→%20Hive&descAlignY=65"/>

# 🚀 Generic ETL Pipeline

### Automated Incremental Data Pipeline using MySQL, Sqoop, Hadoop HDFS & Apache Hive

![Shell Script](https://img.shields.io/badge/Shell_Scripting-121011?style=for-the-badge&logo=gnu-bash&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Hadoop](https://img.shields.io/badge/Hadoop-FFCC00?style=for-the-badge&logo=apachehadoop&logoColor=black)
![Hive](https://img.shields.io/badge/Hive-FDEE21?style=for-the-badge&logo=apachehive&logoColor=black)
![Sqoop](https://img.shields.io/badge/Sqoop-E25A1C?style=for-the-badge)

</div>

---

# 📌 Project Overview

This project is a **fully configurable ETL framework** that automates:

```text
MySQL
   │
   ▼
Apache Sqoop
   │
   ▼
HDFS
   │
   ▼
Hive External Table
   │
   ▼
Hive Managed Table (Partitioned ORC)
```

The entire pipeline is driven using a single configuration file.

No code changes are required when migrating another dataset.

---

# 🎯 Key Features

✅ Generic Configuration Driven Design

✅ Incremental Sqoop Import

✅ Audit Table Tracking

✅ Dynamic Hive Partitioning

✅ Hive External Table Creation

✅ Hive Managed Table Creation

✅ Logging & Monitoring

✅ Error Handling with Recovery

✅ Hadoop Service Validation

✅ Reusable Framework

---

# 🏗️ Architecture

```text
┌─────────────┐
│    MySQL    │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│    Sqoop    │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│    HDFS     │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ Hive Ext Tbl│
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ Hive Mng Tbl│
└─────────────┘
```

---

# ⚡ Incremental Load Logic

The pipeline loads:

```text
✓ Newly Inserted Records

✓ Updated Records

✗ Old Unchanged Records
```

Watermark tracking is maintained using:

```sql
last_incremental_value
last_hive_load_time
```

stored inside the Audit Table.

---

# 📂 Project Structure

```text
generic-etl-pipeline/
│
├── config.conf
├── utility.sh
├── main.sh
│
├── logs/
│   └── project_timestamp.log
│
└── README.md
```

---

# 🧠 Core Components

## Configuration Layer

```bash
config.conf
```

Contains:

- MySQL Configuration
- HDFS Configuration
- Hive Configuration
- Audit Configuration
- Incremental Load Configuration

---

## Utility Layer

```bash
utility.sh
```

Provides:

- Logging Functions
- Validation Functions
- Hadoop Service Checks
- Audit Updates
- Hive Operations
- Sqoop Operations

---

## Main Execution Layer

```bash
main.sh
```

Orchestrates the entire ETL workflow.

---

# 📊 Audit Framework

Tracks every execution.

```sql
jobid
jobname
tablename
last_value
last_incremental_value
last_hive_load_time
job_status
start_time
end_time
```

Benefits:

- Restartability
- Monitoring
- Incremental Loading
- Historical Tracking

---

# 🔥 Pipeline Workflow

```text
1. Validate Configurations

2. Verify Utilities

3. Verify MySQL Database

4. Verify MySQL Table

5. Verify Hadoop Services

6. Create HDFS Directory

7. Insert Audit Record

8. Fetch Watermarks

9. Run Incremental Sqoop Import

10. Verify Imported Data

11. Create Hive Database

12. Create Hive External Table

13. Create Hive Managed Table

14. Incremental Hive Load

15. Update Audit Metadata
```

---

# 🛠️ Technologies Used

| Technology | Purpose |
|------------|----------|
| Linux | Execution Environment |
| Shell Script | Automation |
| MySQL | Source System |
| Apache Sqoop | Data Ingestion |
| Hadoop HDFS | Data Storage |
| Apache Hive | Data Warehouse |
| SQL | Data Management |

---

# 📈 Real World Data Engineering Concepts

- ETL Pipeline Design
- Incremental Processing
- Audit Framework
- Data Lake Architecture
- Metadata Management
- Hive Partitioning
- ORC Optimization
- Hadoop Administration

---

# 🚀 How To Run

```bash
chmod +x main.sh
chmod +x utility.sh

./main.sh
```

---

# 👨‍💻 Author

### Koushal Mahesh Patil

🎓 Bachelor of Computer Applications

🛡️ CEH v13 Certified

📊 Big Data & Data Engineering Enthusiast

🔗 GitHub: https://github.com/Koushal54k

---

<div align="center">

### ⭐ If you found this project useful, give it a star ⭐

</div>
