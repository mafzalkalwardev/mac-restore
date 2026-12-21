# Mac Restore

## Problem
Mac owners need to check a Parallels backup before erasing their computer.
## Users
Intel Mac owners moving a Windows VM to external storage.
## Stories
As a Mac owner, I want to compare the two packages offline and know when to stop.
## Non-goals
No copying, activation, automatic erasure or guarantee that Windows boots.
## Success
A changed byte, missing file or unsafe input prevents a success report.
## Constraints
Use free built-in macOS commands with no installation or credentials.
## Acceptance criteria
- [x] Identical ordinary bundles compare successfully, including paths with spaces.
- [x] Changed, missing and extra files fail.
- [x] Reject identical directories, links, missing configuration and absent disk data.
- [x] Demonstrate the command with disposable fixtures.
