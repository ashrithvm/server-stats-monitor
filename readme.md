# Server Stats Monitor

A Linux server performance monitoring script with Docker-based testing environment.

## Overview

This project provides a comprehensive bash script (`server-stats.sh`) for analyzing Linux server performance statistics. The repository includes a complete Docker-based testing environment that emulates a Linux server with SSH access.

## Features

### Server Statistics Script
- **CPU Usage**: Total CPU utilization percentage
- **Memory Usage**: Total, used, and free memory with percentage and visual bar
- **Disk Usage**: Filesystem usage with detailed breakdown
- **Process Monitoring**: Top 5 processes by CPU and memory usage
- **System Information**: OS version, kernel, hostname, uptime
- **Load Average**: 1, 5, and 15-minute load averages
- **User Activity**: Currently logged-in users
- **Security**: Failed login attempts tracking
- **Network**: IP addresses and active connections

## Prerequisites

- Docker (version 20.10+)
- Docker Compose (version 2.0+)
- Make (optional but recommended)
- SSH client

## Quick Start

### Using Makefile (Recommended)

