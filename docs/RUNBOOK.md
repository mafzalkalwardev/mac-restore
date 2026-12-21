# Runbook
## Requirements
macOS Bash and standard tools. Shut down Windows and quit Parallels. Use a separate encrypted drive.
## Setup
Extract the source release and open Terminal in the extracted folder.
## Develop
Run bash verify.sh --help. Use paths as arguments, never paste real paths into public issues.
## Test
Run bash test.sh. Code 0 means success. Code 1 means content differs. Code 2 means invalid input or an incomplete check. Stop on any nonzero status.
## Build
Run bash -n verify.sh and bash -n test.sh. No compilation required.
## Deploy
Download the [source release](https://github.com/mafzalkalwardev/mac-restore/releases). No web deployment.
## Environment
See .env.example for optional path names. No file is loaded automatically.
