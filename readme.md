# Server Stats Monitor

A professional, containerized solution for analyzing and reporting basic server performance statistics on any Linux system.  
This project is a solution to the [Server Performance Stats](https://roadmap.sh/projects/server-stats) project proposed by roadmap.sh.

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Architecture](#architecture)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Quick Start](#quick-start)
  - [Manual Usage](#manual-usage)
- [Usage](#usage)
- [Project Structure](#project-structure)
- [Customization](#customization)
- [Security](#security)
- [Contributing](#contributing)
- [License](#license)
- [Acknowledgements](#acknowledgements)

---

## Overview

This project provides a robust Bash script (`server-stats.sh`) and a Dockerized environment to analyze and display key server performance metrics.  
It is designed for DevOps engineers, system administrators, and anyone interested in monitoring Linux server health in a simple, portable way.

---

## Features

- **CPU Usage:** Total CPU usage and number of CPU cores.
- **Memory Usage:** Total, used, free, and available memory, with percentage and visual bar.
- **Disk Usage:** Filesystem usage, total/used/free space, and usage percentage.
- **Top Processes:** Top 5 processes by CPU and memory usage.
- **System Information:** Hostname, OS version, kernel, uptime, date/time.
- **Load Average:** 1m, 5m, 15m load averages.
- **Swap Usage:** Total, used, and free swap memory.
- **Logged-in Users:** Number and details of currently logged-in users.
- **Failed Login Attempts:** Count and details (if available).
- **Network Stats:** IP addresses and established connections.
- **Colorful, readable output** for easy interpretation.
- **Containerized** for easy deployment and testing.

---

## Architecture

- **Bash Script:** `scripts/server-stats.sh` — the main logic for stats collection and reporting.
- **Dockerfile:** Builds a minimal Ubuntu-based image, installs dependencies, and sets up SSH and the stats script.
- **docker-compose.yml:** Orchestrates the container, exposes SSH, and sets resource limits for testing.
- **Makefile:** Provides convenient commands for building, running, testing, and cleaning up the environment.

---

## Getting Started

### Prerequisites

- [Docker](https://docs.docker.com/get-docker/) (with Compose plugin)
- [Make](https://www.gnu.org/software/make/) (optional, for convenience)
- Linux or macOS host (for running the script directly)

### Quick Start

1. **Clone the repository:**
   ```sh
   git clone https://github.com/yourusername/server-stats-monitor.git
   cd server-stats-monitor
   ```

2. **Build and start the container:**
   ```sh
   make build
   make up
   ```

3. **SSH into the container:**
   ```sh
   make ssh
   # or as root
   make ssh-root
   ```

4. **Run the stats script inside the container:**
   ```sh
   make test
   ```

5. **Stop and clean up:**
   ```sh
   make down
   make clean
   ```

### Manual Usage

To run the script directly on any Linux server:
```sh
chmod +x scripts/server-stats.sh
./scripts/server-stats.sh
```

---

## Usage

- The script outputs a detailed, color-coded report of system stats.
- Use the Makefile for all common operations (`build`, `up`, `down`, `test`, `logs`, `status`, `clean`, `rebuild`).
- SSH credentials (for the container):
  - User: `devops` / Password: `devops123`
  - Root: `root` / Password: `root123`
  - Port: `2222`

---

## Project Structure

```
.
├── Dockerfile
├── Makefile
├── docker-compose.yml
├── scripts/
│   └── server-stats.sh
└── readme.md
```

---

## Customization

- **Add/Remove Stats:** Edit `scripts/server-stats.sh` to add or remove sections as needed.
- **Resource Limits:** Adjust CPU/memory limits in `docker-compose.yml` for testing.
- **User/SSH Config:** Change user/passwords in the Dockerfile as required.

---

## Security

- Default passwords are for local/demo use only. Change them for production.
- The container runs SSH with password authentication enabled for demonstration; disable or secure for real deployments.

---

## Contributing

Contributions are welcome! Please open issues or submit pull requests for improvements, bug fixes, or new features.

---

## Acknowledgements

- [roadmap.sh](https://roadmap.sh/projects/server-stats) for the project idea and requirements.
- Docker, Ubuntu, and the open-source community.

---
