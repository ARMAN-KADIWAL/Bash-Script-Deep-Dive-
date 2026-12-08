# Bash Script Deep Dive

<p align="center">
  <img alt="Bash" src="https://img.shields.io/badge/Bash-Shell_Scripting-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white" />
  <img alt="Linux" src="https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black" />
  <img alt="Learning" src="https://img.shields.io/badge/Status-In_Progress-1F6FEB?style=for-the-badge" />
</p>

A practical Bash learning portfolio covering shell fundamentals, text processing, automation, process management, security, performance, script distribution and an advanced Docker automation track. The repository contains independent learning implementations and notes, not an official course handout.

## Lab index

| Lab | Topics | Folder |
|---|---|---|
| 01 — Getting Started with Bash Scripting | Shebang, permissions, system information, command substitution | [Lab 1](Lab%201/) |
| 03 — Conditional Statements | Conditions, validation, parity, exit codes | [Lab 3](Lab%203/) |
| 04 — Implementing Loops in Bash | For, while, until, break, continue, file processing | [Lab 4](Lab%204/) |
| 05 — Functions and Arrays in Bash | Functions, indexed and associative arrays | [Lab 5](Lab%205/) |
| 06 — Input & Output Redirection Mastery | Streams, pipes, tee, heredocs and file descriptors | [Lab 6](Lab%206/) |
| 07 — Modular Backup Script | Backup, restore, exclusions and retention | [Lab 7](Lab%207/) |
| 08 — File Handling in Bash | File operations, restore and overwrite refusal | [Lab 8](Lab%208/) |
| 09 — Automating Log File Management | Log rotation, compression and retention | [Lab 9](Lab%209/) |
| 10 — Mini File Maintenance Toolkit | Deduplication, organization, restore and CSV reporting | [Lab 10](Lab%2010/) |
| 11 — Mastering Text Processing with Bash | cut, grep, sort, uniq, tr, sed and pipelines | [Lab 11](Lab%2011/) |
| 12 — Field-Oriented Processing with awk | CSV fields, calculations, filters and formatted reports | [Lab 12](Lab%2012/) |
| 13 — Leveraging grep, sed, and awk Together | Log filtering, normalization and module summaries | [Lab 13](Lab%2013/) |
| 14 — String Manipulation in Bash | Input, string length, substrings and replacements | [Lab 14](Lab%2014/) |
| 15 — Automating System Maintenance Tasks | getopts, logging, maintenance audit and guarded cleanup | [Lab 15](Lab%2015/) |
| 16 — Managing Processes with Bash | Background workers, PID files, monitoring and restart checks | [Lab 16](Lab%2016/) |
| 17 — Case Study: Ops Mini Suite | Menu-driven admin tool, modular scripts and health reports | [Lab 17](Lab%2017/) |
| 18 — Error Handling Techniques in Bash | Strict mode, traps, requirements and retry logic | [Lab 18](Lab%2018/) |
| 19 — Debugging Bash Scripts Effectively | xtrace, trace logs, quoting and minimal reproductions | [Lab 19](Lab%2019/) |
| 20 — Best Practices for Robust Bash Scripts | CLI parsing, config validation, cleanup and atomic reports | [Lab 20](Lab%2020/) |
| 21 — Working with APIs using curl + jq | HTTP requests, headers, JSON validation, retries and timeouts | [Lab 21](Lab%2021/) |
| 22 — Parallel Execution & Background Jobs | Bounded jobs, xargs -P and a FIFO worker pool | [Lab 22](Lab%2022/) |
| 23 — Scheduling with Cron | Managed cron entries, heartbeats and health checks | [Lab 23](Lab%2023/) |
| 24 — Writing Secure & Maintainable Bash Scripts | Secure defaults, config checks, secrets handling and atomic writes | [Lab 24](Lab%2024/) |
| 25 — Performance Optimization in Bash | Benchmarks, built-ins and text-processing comparisons | [Lab 25](Lab%2025/) |
| 26 — Collaboration & Sharing Bash Scripts | Project layout, reusable libraries, tests, install and release | [Lab 26](Lab%2026/) |

**Coverage note:** Lab 02 is not included because its Bash lab material was not supplied. It has not been renumbered or filled with an assumed exercise.

## Advanced Docker + Bash track

These advanced labs build on the numbered Bash fundamentals and focus on Docker automation, local infrastructure, scheduled operations and deployment workflows. They use a separate A.1–A.10 folder series so the existing Lab 1–26 folders are not renumbered.

| Advanced lab | Topics | Folder |
|---|---|---|
| A.1 — Configure Linux Environment for Bash Scripting and Docker | SSH access, system packages, Docker and development workspace | [A.1](A.1/) |
| A.2 — Bash Scripts for Docker Container Management | Pull images, run Nginx and clean up a named container | [A.2](A.2/) |
| A.3 — Conditional Docker Container Status Management | Detect running, stopped and missing containers | [A.3](A.3/) |
| A.4 — Bash Loop Structures for Docker Image Management | List images and interactively select images for removal | [A.4](A.4/) |
| A.5 — Dynamic User Input for Docker Operations | Validate image references, pull images and optionally run containers | [A.5](A.5/) |
| A.6 — Modular Docker Operations with Bash Functions | Reusable pull, run, stop and status functions | [A.6](A.6/) |
| A.7 — Automate Docker Operations with Cron Jobs | Container backups, health checks, retention and marked cron entries | [A.7](A.7/) |
| A.8 — Orchestrating Local Infrastructure with Docker and Bash Scripts | Local deployment, SSH key setup and remote Docker commands | [A.8](A.8/) |
| A.9 — Master Bash Error Handling for Docker Operations | Strict mode, error traps and failure demonstrations | [A.9](A.9/) |
| A.10 — Continuous Deployment with Bash, Docker and a Local Registry | Build/push, health checks, deployment and rollback | [A.10](A.10/) |

Each advanced folder contains a lab README, runnable scripts and a mock-based test where useful. Most destructive or host-changing actions are explicit: package installation requires --apply, cron changes require install, and cleanup scripts target only the lab's named resources.
## Quick start

Use a Linux terminal with Bash and standard Linux utilities.

```bash
git clone https://github.com/ARMAN-KADIWAL/Bash-Script-Deep-Dive-.git
cd Bash-Script-Deep-Dive-
cd "Lab 14"
bash string_manipulation.sh abcdefgh
```

Individual lab folders contain a `README.md`, runnable scripts and any small sample data needed for the exercises. See [progress](docs/PROGRESS.md) for local validation details.

## Safety

Read scripts before running them. Maintenance, cron, process and installation examples can affect the host when explicitly applied. The maintenance and cron examples use opt-in actions; API examples require a valid endpoint and optional credentials supplied through environment variables. Never commit passwords, API tokens, private keys or machine-specific sensitive output.