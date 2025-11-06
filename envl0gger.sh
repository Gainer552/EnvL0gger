#!/usr/bin/env bash
# Logs all environment variables with timestamp and categories.

OUTFILE="envlog-$(date -u +"%Y-%m-%dT%H-%M-%SZ").txt"
TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

{
    echo "# Environment Snapshot - $TIMESTAMP"
    echo

    # Capture full environment
    printenv | sort > /tmp/.envdump$$

    # Category headers
    echo "## SYSTEM VARIABLES"
    awk -F= '
        $1 ~ /^(HOME|PATH|PWD|OLDPWD|USER|LOGNAME|SHELL|TERM|MAIL|LANG|LC_|TZ|HOSTNAME|DISPLAY|XDG_|DESKTOP_SESSION|PWD|COLORTERM)$/ {
            print $0
        }' /tmp/.envdump$$
    echo

    echo "## SECURITY VARIABLES"
    awk -F= '
        $1 ~ /(PASS|SECRET|TOKEN|KEY|CRED|AUTH|COOKIE)/ {
            split($0,a,"="); printf "%s=********\n",a[1]
        }' /tmp/.envdump$$
    echo

    echo "## LANGUAGE / RUNTIME VARIABLES"
    awk -F= '
        $1 ~ /(PYTHON|JAVA|NODE|PERL|RUBY|GO_|GEM_|CARGO_|LD_LIBRARY_PATH|LD_PRELOAD|VIRTUAL_ENV)/ {
            print $0
        }' /tmp/.envdump$$
    echo

    echo "## NETWORK / PROXY VARIABLES"
    awk -F= '
        $1 ~ /(http_proxy|https_proxy|ftp_proxy|no_proxy|HTTP_PROXY|HTTPS_PROXY|NO_PROXY|FTP_PROXY|SSH_|REMOTE_|DISPLAY|XAUTHORITY)/ {
            print $0
        }' /tmp/.envdump$$
    echo

    echo "## USER-DEFINED VARIABLES"
    awk -F= '
        !($1 ~ /^(HOME|PATH|PWD|OLDPWD|USER|LOGNAME|SHELL|TERM|MAIL|LANG|LC_|TZ|HOSTNAME|DISPLAY|XDG_|DESKTOP_SESSION|COLORTERM)$/) &&
        !($1 ~ /(PASS|SECRET|TOKEN|KEY|CRED|AUTH|COOKIE)/) &&
        !($1 ~ /(PYTHON|JAVA|NODE|PERL|RUBY|GO_|GEM_|CARGO_|LD_LIBRARY_PATH|LD_PRELOAD|VIRTUAL_ENV)/) &&
        !($1 ~ /(http_proxy|https_proxy|ftp_proxy|no_proxy|HTTP_PROXY|HTTPS_PROXY|NO_PROXY|FTP_PROXY|SSH_|REMOTE_|XAUTHORITY)/) {
            print $0
        }' /tmp/.envdump$$
    echo

    echo "# End of environment snapshot"
    echo
} | tee "$OUTFILE"

rm -f /tmp/.envdump$$
echo "[+] Full environment logged to: $OUTFILE"
