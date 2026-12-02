# Lab 01 — Getting Started with Bash Scripting

## Purpose

Practice Bash installation checks, script creation, permissions, execution, system information and command substitution.

| Script | Purpose |
|---|---|
| [hello_bash.sh](hello_bash.sh) | Initial Hello Bash example |
| [first_script.sh](first_script.sh) | Enhanced example with date and user |
| [test_no_shebang.sh](test_no_shebang.sh) | Demonstrate Bash fallback without shebang |
| [advanced_script.sh](advanced_script.sh) | Variables and command substitution |
| [personal_information.sh](personal_information.sh) | Practice exercise: user, directories and uptime |
| [file_information.sh](file_information.sh) | Practice exercise: files, disk and memory |

## Run

```bash
echo "$SHELL"
bash --version
ls -l hello_bash.sh
chmod +x hello_bash.sh
./hello_bash.sh
bash hello_bash.sh
bash first_script.sh
bash -c './test_no_shebang.sh'
bash advanced_script.sh
bash personal_information.sh
bash file_information.sh
```

The initial and enhanced versions are saved separately so the original learning progression is preserved. The two additional exercises are independently implemented.

## Verification

All six scripts passed `bash -n` and execution through Bash in an isolated Linux environment. The initial script also returned the exact string `Hello, Bash!` via explicit interpreter invocation.

Date, username, directories, uptime, storage and memory output depend on the host. `$SHELL` generally identifies the configured login shell, not necessarily the current interpreter. Executing a script without a shebang relies on shell fallback and is not portable to every launcher. Use an explicit shebang for normal scripts.

The original cloud lab environment has not been independently verified. No host-specific command output or screenshots are committed.
