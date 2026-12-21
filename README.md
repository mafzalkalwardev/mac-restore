<p align="center"><img src="docs/media/logo.svg" width="98" alt="Two drives with a check mark"></p>

# Mac Restore

Compare a Parallels Windows backup before erasing your Intel Mac.

## What it does

Mac Restore checks a local Windows virtual machine against a copy you have already made. It compares regular files byte by byte using tools included with macOS. Leave both packages closed throughout the check. Keep a separate backup of shared Mac folders and test a restore before erasing anything.

## What it can do

- Check for configuration and disk data in both packages.
- Detect extra, missing or changed files.
- Reject symbolic links, special files and same-directory comparisons.

## Who made it

[Muhammad Afzal Kalwar](https://github.com/mafzalkalwardev) maintains this offline recovery checklist for Mac owners.

## Workflow
```mermaid
flowchart LR
  A[Shut down VM] --> B[Copy to external disk]
  B --> C{Valid packages?}
  C -->|No| D[Stop and investigate]
  C -->|Yes| E{Contents match?}
  E -->|No| D
  E -->|Yes| F[Test restore on a copy]
```

## How to run

Download the [release](https://github.com/mafzalkalwardev/mac-restore/releases) and open Terminal in the extracted directory.

```bash
bash verify.sh --help
bash test.sh
```

The tests use disposable examples. A real check requires two absolute paths ending in .pvm. Exit 0 means matching file contents, 1 means a difference and 2 means invalid input or an incomplete check. Stop on any error. Allow time to read both disks in full.

**Limits** — Requires a nonempty config.pvs and at least one nonempty .hds file in each bundle. Matching files cannot prove disk integrity, independent storage, permissions, extended attributes, activation or bootability. External disks referenced by a VM need separate backups.

## 1. Before erasing the Mac

1. Verify access to your password manager, GitHub, Apple, Microsoft and [Parallels](https://my.parallels.com/) from another device. Save recovery codes privately. Check the registered product version and upgrade entitlement. An old perpetual license may require a paid upgrade.
2. If Windows starts, check Settings → Update & Security → Activation for Windows 10. Record the edition and activation status privately. Link a digital license to your Microsoft account if appropriate. Keep purchase receipts and any product key in a password manager. Activation after hardware changes is not guaranteed.
3. Shut down Windows fully via Start → Power → Shut down. Quit Parallels. If the old app won't launch, preserve the entire bundle as-is before trying repairs. Preserve any VM encryption password and BitLocker recovery key separately.
4. Connect a separate encrypted APFS drive with enough free space. In Finder use Go → Go to Folder → ~/Parallels. Copy the whole Windows 10.pvm package to the drive, including snapshots. Copy any separate virtual disks too. Shared Mac folders are outside the VM. Back up each Mac account separately.
5. Verify the copy before erasing. Replace Backup with the drive name in Terminal and run from this guide's folder.

        /bin/bash verify.sh "$HOME/Parallels/Windows 10.pvm" "/Volumes/Backup/Windows 10.pvm"

6. If verification fails, stop. Check that you can unlock the backup independently. Ideally test a duplicate on a compatible Intel Mac before wiping. Disconnect the backup drive before erasing.

## 2. After macOS setup

1. Install macOS updates, connect power and Wi-Fi, and sign into the intended Mac account.
2. Check [Parallels host compatibility](https://kb.parallels.com/114381). Get a supported [Parallels Desktop installer](https://www.parallels.com/products/desktop/download/) for Intel and your macOS version. Open the DMG, run the installer, approve required permissions and sign in to activate. Avoid reinstalling version 14 on Sequoia.
3. Choose the restore or clean-install path below.

### Restore an existing VM

1. Copy the saved .pvm back to ~/Parallels, keeping the external original unchanged. Run verify.sh with the external package first and the restored package second before opening it.
2. Choose File → Open in Parallels and select the local .pvm. If asked, select Moved for the same VM replacing the original, or Copied for an independent clone.
3. Allow conversion on the local copy only. Install or update Parallels Tools from Actions, restart Windows, then check activation, files, networking and applications. Keep the backup until verified.

### Install fresh

1. Check the Windows release and hardware requirements for the selected Parallels version. Use File → New and the Microsoft download option or an official [Windows x64 ISO](https://www.microsoft.com/software-download/windows11). Confirm CPU, TPM, Secure Boot and license eligibility before proceeding.
2. Choose the licensed edition. Start with 2 virtual CPUs, 4 GB RAM and at least 64 GB expandable storage for Windows 11 if supported. Keep space free on macOS for disk growth.
3. Finish setup, install Parallels Tools, run Windows Update and verify Settings → System → Activation. A clean install does not recover old apps or files.

## 3. Keep secrets private

The test workflow uses synthetic data only. GitHub Actions secrets cannot be read back as a password vault. Never commit keys, VM packages, account exports or recovery codes, even temporarily. Keep licenses in a password manager accessible after a wipe.

## Project discovery

### What is Mac Restore?
A local Bash command and a recovery checklist for Parallels Desktop on macOS. The [source repository](https://github.com/mafzalkalwardev/mac-restore) includes tests and a [runbook](docs/RUNBOOK.md). No online service receives the contents of your backup.

### What can it check?
It compares names, directories and regular file contents. It never starts Windows or erases your Mac.

### Who is it for?
People moving a Windows VM to separate storage before a Mac reset.

## License
[MIT](LICENSE.md) covers this project. Windows and Parallels have separate licenses.

## Creator
[Muhammad Afzal Kalwar · @mafzalkalwardev](https://github.com/mafzalkalwardev) · Rust and Python automation engineer · Founder, INDUS Web Agency
