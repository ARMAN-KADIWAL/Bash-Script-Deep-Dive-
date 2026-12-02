# Bash Script Deep Dive

<p align="center">
  <img alt="Bash" src="https://img.shields.io/badge/Bash-Shell_Scripting-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white" />
  <img alt="Linux" src="https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black" />
  <img alt="Learning" src="https://img.shields.io/badge/Status-In_Progress-1F6FEB?style=for-the-badge" />
</p>

A practical Bash learning portfolio, progressing from basic shell commands to automation and system administration. Independent learning implementations and original notes, not an official course handout.

## Lab index

| Lab | Topics | Verification |
|---|---|---|
| [01 — Getting Started with Bash Scripting](Lab%201/) | Shebang, permissions, system information, command substitution | 6 scripts passed syntax and local execution |
| [03 — Conditional Statements](Lab%203/) | Conditionals, input validation, parity, exit codes and safe temporary files | 1 script; 12/12 execution cases passed |
| [04 — Implementing Loops in Bash](Lab%204/) | For, while and until loops; break, continue, file processing and monitoring | 3 scripts; 4/4 execution cases passed |
| [05 — Functions and Arrays in Bash](Lab%205/) | Functions, indexed and associative arrays, return methods and unit-like tests | 2 scripts; 2/2 execution cases passed |
| [06 — Input & Output Redirection Mastery](Lab%206/) | Streams, pipes, tee, heredocs, here-strings and file descriptors | 2 scripts; 2/2 execution cases passed |
| [07 — Modular Backup Script](Lab%207/) | Backup, restore, exclusions and retention | Real local fixture tests passed |
| [08 — File Handling in Bash](Lab%208/) | File operations, trash restore and overwrite refusal | Real local fixture tests passed |
| [09 — Automating Log File Management](Lab%209/) | Gzip rotation and per-log retention | Real local fixture tests passed |
| [10 — Mini File Maintenance Toolkit](Lab%2010/) | Deduplication, organization, archive restore and CSV | Real local fixture tests passed |

**Coverage:** 9 supplied Bash labs (01, 03–10). Bash Lab 02 has not been supplied; no placeholder or renumbering.

## Quick start

Use a Linux terminal with Bash and standard Linux utilities.

```bash
git clone https://github.com/ARMAN-KADIWAL/Bash-Script-Deep-Dive-.git
cd 'Bash-Script-Deep-Dive-/Lab 1'
bash hello_bash.sh
bash first_script.sh
bash advanced_script.sh
```

See [progress](docs/PROGRESS.md) for validation scope. Run only on authorized systems and avoid committing credentials or machine-specific sensitive output.
