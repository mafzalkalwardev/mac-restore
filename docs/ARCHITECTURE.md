# Architecture
Bash passes two explicit paths to verify.sh. It checks bundle structure and rejects links and special files. A temporary, NUL-delimited manifest lets it check names safely in both directions. cmp compares regular file contents. No server, database, network or credential is involved. test.sh creates disposable mock bundles.
