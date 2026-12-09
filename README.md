# Oracle PL/SQL Development & Performance Engineering

A practical Oracle database development repository focused on PL/SQL programming, SQL performance tuning, database troubleshooting, and enterprise development practices.

This repository serves as a hands-on workspace for building, testing, and documenting Oracle database solutions using Oracle SQL Developer for VS Code and SQLcl.

## Objectives

- Develop reusable PL/SQL procedures, functions, and packages.
- Apply effective exception handling and error logging strategies.
- Understand Oracle execution plans and SQL performance metrics.
- Investigate SQL efficiency, logical reads, and execution statistics.
- Practise database development, troubleshooting, and deployment workflows.
- Maintain SQL scripts using Git and GitHub.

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
oracle/
└── projects/
    ├── Practice/
    │   ├── hello_world.sql
    │   ├── employee_pkg.pks.sql
    │   ├── employee_pkg.pkb.sql
    │   ├── debug_employee.sql
    │   ├── 01_execution_plan.sql
    │   ├── 02_sql_performance.sql
    │   ├── 03_sql_efficiency.sql
    │   ├── 04_application_sql_report.sql
    │   ├── 05_high_frequency_sql.sql
    │   ├── 07_error_handling.sql
    │   ├── 08_error_backtrace.sql
    │   └── 09_error_log_setup.sql
    ├── packages/
    ├── procedures/
    ├── functions/
    ├── triggers/
    ├── views/
    ├── tables/
    ├── scripts/
    ├── performance/
    └── deployments/
```

## Current Practice Areas

### 1. PL/SQL Development
- Anonymous PL/SQL blocks
- Stored procedures and functions
- Package specifications and package bodies
- Parameter handling and variable declarations

### 2. SQL Performance Tuning
- Execution plan analysis using `DBMS_XPLAN`
- SQL execution statistics using `V$SQL`
- Buffer gets and disk reads
- SQL execution frequency and elapsed time
- Application SQL analysis

### 3. Exception Handling and Diagnostics
- Oracle predefined exceptions
- `SQLCODE` and `SQLERRM`
- `DBMS_UTILITY.FORMAT_ERROR_STACK`
- `DBMS_UTILITY.FORMAT_ERROR_BACKTRACE`
- Reusable error logging framework

### 4. Database Engineering Practices
- Modular PL/SQL development
- SQL script organization
- Version control with Git
- Deployment script management

## Connecting to Oracle

The development environment uses Oracle SQL Developer for VS Code and SQLcl.

Database credentials and wallet files are maintained locally and must never be committed to this repository.

Example SQLcl connection:

```bash
sql ADMIN@mydb_high
```

The connection alias is configured through the local Oracle wallet and `TNS_ADMIN` environment variable.

## Git Workflow

The repository uses Git for version control.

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

- Oracle wallet files and certificates
- Database credentials
- Environment configuration files
- Private keys
- Temporary logs and trace files

Never commit database passwords, wallet files, or access tokens.

## Future Areas of Development

- Advanced PL/SQL optimization
- Bulk processing with `BULK COLLECT` and `FORALL`
- Dynamic SQL and SQL injection prevention
- Partitioning and indexing strategies
- Analytical SQL and window functions
- Advanced execution plan interpretation
- Automated database deployment
- Database monitoring and troubleshooting

---

**Purpose:** Continuous practical development in Oracle PL/SQL, SQL performance engineering, and enterprise database solutions.