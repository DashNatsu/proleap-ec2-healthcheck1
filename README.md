
# Linux EC2 Health Check Script

## Project Description

This project contains a Bash shell script that performs a Linux system health check on an Ubuntu EC2 instance. The script collects important system information and displays it in a readable format for monitoring and troubleshooting.

---

## Features

- Displays current date and time
- Displays hostname
- Displays current user
- Displays operating system information
- Displays kernel version
- Displays system uptime
- Displays CPU load
- Displays memory usage
- Displays disk usage
- Displays IP address
- Displays top 5 memory-consuming processes
- Displays running services
- Displays failed services
- Displays listening ports

- Displays system information
- Generates timestamped health reports
- Shows memory and CPU usage
- Monitors disk utilization
- Displays Disk Status (Normal, Warning, Critical)
---

## Prerequisites

Before running the script, make sure you have:

- Ubuntu Linux
- Bash Shell
- Git
- sudo privileges

---

## Installation

Clone the repository:

```bash
git clone https://github.com/DashNatsu/ubuntu-ec2-healthcheck-Dash-iam.git
```

Go to the project directory:

```bash
cd ubuntu-ec2-healthcheck-Dash-iam
```

---

## Execution Steps

Make the script executable:

```bash
chmod +x healthcheck.sh
```

Run the script:

```bash
./healthcheck.sh
```

To save the output to a report:

```bash
./healthcheck.sh > report.txt
```

View the report:

```bash
cat report.txt
```

or

```bash
nano report.txt
```

---

## Project Structure

```
ubuntu-ec2-healthcheck-Dash-iam/
│
├── healthcheck.sh
├── README.md
├── .gitignore
└── report.txt
```

---

## Git Workflow

Clone repository

```bash
git clone https://github.com/DashNatsu/ubuntu-ec2-healthcheck-Dash-iam.git
```

Check status

```bash
git status
```

Add files

```bash
git add .
```

Commit changes

```bash
git commit -m "Updated README and Health Check Script"
```

Push to GitHub

```bash
git push origin main
```

---

## Purpose of the Health Check Script

The purpose of this script is to automate the collection of Linux system health information. It helps administrators quickly check the overall status of an EC2 instance by displaying CPU, memory, disk, network, running services, failed services, and other important system details.

---

## Generated Report

The script can generate a report named **report.txt** containing:

- Date
- Hostname
- Current User
- Operating System
- Kernel Version
- Uptime
- CPU Load
- Memory Usage
- Disk Usage
- IP Address
- Top 5 Memory Processes
- Running Services
- Failed Services
- Listening Ports

---

## Author

**Student Name:** Baijayanti Dash

**Academy:** ProLEAP Academy

---

## License

This project is created for educational purposes as part of the ProLEAP Academy DevOps/Linux practical assignment.
