# Rebuild an Intel Mac with Parallels and Windows

This guide is public. It contains no VM, passwords, licenses, or backup data. Cloning it alone cannot restore Windows.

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

No Actions workflow is needed. GitHub Actions secrets cannot be read back as a password vault. Never commit keys, VM packages, account exports or recovery codes, even temporarily. Keep licenses in a password manager accessible after a wipe.

## Optional local paths

Copy .env.example to .env and edit the two paths to match your Mac and external drive. Use only your own trusted shell assignments. No keys are required. From the project folder run:

```bash
source ./.env
/bin/bash verify.sh "$VM_PATH" "$BACKUP_PATH"
```

Keep .env private. Never upload it via the browser.
