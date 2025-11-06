           EnvL0gger

A Bash-based environment inspection utility for Linux systems.

DESCRIPTION

EnvL0gger is a lightweight Bash tool designed to capture and log the 
full environment variable space of a Linux user or process context.

It creates a structured, timestamped report of all environment variables, 
grouped by category for analysis, forensics, or compliance monitoring.

EnvL0gger does not require root privileges but can be used with `sudo` 
for full scope visibility in privileged environments.

FEATURES

- Captures all environment variables from the current session.
- Adds ISO 8601 UTC timestamp at the top of the report.
- Categorizes variables into:
    - System Variables
    - Security-Sensitive Variables (redacted)
    - Runtime / Language Configs
    - Network / Proxy Settings
    - User-Defined Variables
- Saves output to a readable .txt file with timestamped filename.
- Fully portable (requires only coreutils and Bash).

USAGE

1. Make the script executable: chmod +x envl0gger.sh

2. Run the script: ./envl0gger.sh

3. The output will be saved to:
   envlog-YYYY-MM-DDTHH-MM-SSZ.txt

   Example:
   envlog-2025-11-06T15-04-37Z.txt

4. To inspect the log:
   cat envlog-2025-11-06T15-04-37Z.txt

SAMPLE OUTPUT STRUCTURE

# Environment Snapshot - 2025-11-06T15:04:37Z

## SYSTEM VARIABLES
HOME=/home/user
PATH=/usr/local/bin:/usr/bin:/bin
...

## SECURITY VARIABLES
AWS_SECRET_KEY=********
SSH_AUTH_SOCK=********
...

## LANGUAGE / RUNTIME VARIABLES
PYTHONPATH=/usr/lib/python3.10
...

## NETWORK / PROXY VARIABLES
http_proxy=http://proxy.local:8080
...

## USER-DEFINED VARIABLES
FOO=bar
DEBUG_MODE=true
...

# End of environment snapshot

REQUIREMENTS

- Bash (version 4+ recommended)
- Core GNU utilities: printenv, awk, sed, grep, date, sort, tee

INTENDED USE CASES

- Environment snapshotting for security assessments.
- Forensic analysis of compromised sessions.
- Debugging misconfigured variables in dev or production.
- Incident response baseline gathering.
- Continuous monitoring of environment drift (via cron or systemd).

LIMITATIONS

- Does not monitor live variable changes (snapshot only).
- Only captures the environment of the current user/session.
- Not designed to be a replacement for full forensic suites.

DISCLAIMER

This tool is provided for educational, auditing, and security 
operations purposes only. Unauthorized monitoring, data collection, 
or deployment of this tool in environments where you do not have 
explicit permission may violate local laws or organizational policy.

By using EnvL0gger, you agree that the author assumes no responsibility 
for any misuse or damage resulting from its use. Use at your own risk.