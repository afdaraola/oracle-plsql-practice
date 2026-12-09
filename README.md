# Oracle PL/SQL Development & Performance Engineering

A practical Oracle database engineering repository focused on advanced PL/SQL development, SQL performance tuning, database diagnostics, and enterprise database architecture.

This repository serves as a hands-on learning and professional development portfolio using Oracle Autonomous Database, Oracle SQL Developer for VS Code, SQLcl, and GitHub.

## Objectives

- Strengthen advanced Oracle SQL and PL/SQL development skills.
- Develop practical SQL performance tuning and optimization expertise.
- Understand execution plans, optimizer behavior, statistics, and indexing.
- Apply effective PL/SQL performance techniques and bulk processing.
- Build database troubleshooting and diagnostic capabilities.
- Explore enterprise database architecture, high availability, and disaster recovery.
- Prepare for Oracle Database performance tuning and professional certification.
- Document practical exercises, performance findings, and engineering case studies.

## Development Environment

| Component | Technology |
|---|---|
| Database | Oracle Autonomous Database |
| SQL Development | Oracle SQL Developer for VS Code |
| Command-line Tool | Oracle SQLcl |
| Programming Language | Oracle SQL / PL/SQL |
| Runtime | Java 21 |
| Version Control | Git |
| Repository Hosting | GitHub |
| Operating System | macOS |

## Repository Structure

```text
oracle-plsql-practice/
│
├── Practice/
│   ├── PL_SQL/
│   ├── SQL_TUNING/
│   ├── ERROR_HANDLING/
│   └── PERFORMANCE_DIAGNOSTICS/
│
├── Performance_Engineering/
│   ├── execution_plans/
│   ├── optimizer_statistics/
│   ├── indexing/
│   ├── sql_rewrites/
│   └── plsql_optimization/
│
├── Database_Architecture/
│   ├── database_design/
│   ├── high_availability/
│   ├── disaster_recovery/
│   ├── security/
│   └── cloud_architecture/
│
├── Case_Studies/
│
└── README.md
```

## Current Practice Areas

### 1. PL/SQL Development
- Anonymous PL/SQL blocks.
- Stored procedures and functions.
- Package specifications and package bodies.
- Parameter handling and variable declarations.
- Modular and reusable PL/SQL development.

### 2. SQL Performance Tuning
- Execution plan analysis using `DBMS_XPLAN`.
- SQL execution statistics using `V$SQL`.
- Buffer gets, disk reads, and elapsed time.
- SQL execution frequency and efficiency.
- Application SQL performance analysis.

### 3. Exception Handling and Diagnostics
- Oracle predefined exceptions.
- `SQLCODE` and `SQLERRM`.
- `DBMS_UTILITY.FORMAT_ERROR_STACK`.
- `DBMS_UTILITY.FORMAT_ERROR_BACKTRACE`.
- Autonomous transaction-based error logging.
- Reusable error logging framework.

### 4. Performance Engineering
- Optimizer statistics and cardinality estimates.
- Index selection and access paths.
- Join methods and execution plans.
- SQL rewrites and query optimization.
- PL/SQL bulk processing and performance optimization.

### 5. Database Architecture
- Database design and data modeling.
- High availability and disaster recovery.
- Database security and access management.
- Cloud database architecture.
- Enterprise database engineering practices.

## Performance Engineering Approach

Practical tuning exercises will follow a consistent methodology:

1. Establish a performance baseline.
2. Identify the SQL or PL/SQL bottleneck.
3. Examine the execution plan and runtime statistics.
4. Understand the underlying Oracle behavior.
5. Apply an appropriate optimization.
6. Measure performance improvements.
7. Document findings, trade-offs, and lessons learned.

## Connecting to Oracle

The development environment uses Oracle SQL Developer for VS Code and SQLcl.

Database credentials and wallet files are maintained locally and must never be committed to this repository.

Example SQLcl connection:

```bash
sql ADMIN@mydb_high
```

The connection alias is configured through the local Oracle wallet and `TNS_ADMIN` environment variable.

## Git Workflow

```bash
# Check working tree
git status

# Stage changes
git add .

# Commit changes
git commit -m "Describe your changes"

# Push to GitHub
git push
```

## Security

The repository intentionally excludes sensitive files, including:

- Oracle wallet files and certificates.
- Database credentials.
- Environment configuration files.
- Private keys.
- Temporary logs and trace files.

Never commit database passwords, wallet files, or access tokens.

## Learning and Certification Roadmap

- Advanced Oracle SQL performance tuning.
- Optimizer statistics and execution plan interpretation.
- Indexing and partitioning strategies.
- PL/SQL optimization and bulk processing.
- Oracle performance diagnostics and monitoring.
- Database architecture, high availability, and disaster recovery.
- Oracle Database performance tuning certification preparation.

---

**Purpose:** Build and demonstrate practical expertise in Oracle PL/SQL development, SQL performance engineering, and enterprise database architecture.