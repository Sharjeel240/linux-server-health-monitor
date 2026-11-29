# Linux Server Health Monitoring System

A beginner-friendly Linux system administration project built using Bash scripting. This project monitors essential server resources such as CPU load, memory usage, and disk usage, and records health reports in log files.

## Project Overview

The Linux Server Health Monitoring System helps administrators check basic server health through a Bash script.

## Features

- Collects server hostname and uptime
- Monitors CPU load average
- Checks memory usage
- Checks disk usage
- Generates warnings for high memory and disk usage
- Stores monitoring results in log files
- Supports scheduled execution using Cron

## Technologies Used

- Ubuntu Linux
- Bash Scripting
- WSL2
- Git
- GitHub
- Cron

## Project Structure

    server-monitor/
    ├── logs/
    │   └── server.log
    ├── scripts/
    │   └── monitor.sh
    └── README.md

## Installation and Usage

### 1. Clone the repository

    git clone https://github.com/Sharjeel240/linux-server-health-monitor.git

### 2. Navigate into the project

    cd linux-server-health-monitor

### 3. Give execution permission

    chmod +x scripts/monitor.sh

### 4. Run the monitoring script

    ./scripts/monitor.sh

### 5. View monitoring logs

    cat logs/server.log

## Future Improvements

- Advanced CPU utilization monitoring
- Automated email alerts
- Process monitoring
- Automated log rotation
- AWS EC2 deployment
- Prometheus and Grafana integration

## Project Status

Version 1.0 – Basic Linux server monitoring implemented.
