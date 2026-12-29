# MountPoint 1.6.0 for Homebrew

[MountPoint source](https://github.com/NeverStock/MountPoint) | [Homebrew](https://brew.sh/) | [Command Line Tools](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools)

MountPoint connects NTFS, ext2/3/4, Btrfs, XFS and ZFS volumes to Finder. MountPoint requires **Apple silicon and macOS 26 or newer**. NTFS uses FUSE-T and FSKit. Other formats run in a small Linux VM on demand and have experimental write support. Test with backed-up media. Start in manual mode.

MountPoint also shows unavailable volumes and can format eligible drives as exFAT, FAT32, Mac OS Extended (Journaled), NTFS or ext4. **Formatting erases the entire drive.** Read the [formatting instructions](https://github.com/NeverStock/MountPoint/blob/v1.6.0/docs/1.4.0.md#format-a-drive) and back up your files first.

For a read-only NTFS drive, [check the journal](https://github.com/NeverStock/MountPoint/blob/v1.6.0/docs/1.5.0.md#check-and-recover-an-ntfs-journal) to test recovery in memory. Back up important files before you approve any changes to the drive.

## Install

Use a regular account on a test Mac with the standard Apple silicon Homebrew installation in `/opt/homebrew`. Install Apple's Command Line Tools using `xcode-select --install` if needed. Use a recent Homebrew version. You need internet access and several GB of temporary space. Neither an Apple Developer subscription nor a pre-existing macFUSE installation is required.

Review the [formula](Formula/mountpoint.rb) and [release](https://github.com/NeverStock/MountPoint/releases/tag/v1.6.0) first. Homebrew downloads [MountPoint-1.6.0-source.zip](https://github.com/NeverStock/MountPoint/releases/download/v1.6.0/MountPoint-1.6.0-source.zip) from GitHub Releases and verifies its SHA-256 against the value in the formula before building. The tap contains only the formula, this guide and the license.

```sh
brew tap NeverStock/mountpoint
brew install NeverStock/mountpoint/mountpoint
brew test NeverStock/mountpoint/mountpoint
mountpoint-setup install
```

If Homebrew requires trust, review the downloaded tap and approve just this formula with `brew trust --formula NeverStock/mountpoint/mountpoint`. Retry the install line. Never run Homebrew as root.

Homebrew downloads the pinned dependencies and compiles MountPoint locally. The last command verifies both packages and opens Apple's Installer. Review the terms and approve installation while signed into the intended account. The software installs the application, the drive access helper for this account and the compatible FUSE-T app if missing. Installer completion is a separate step. No Developer ID signature or Apple notarization is provided for the locally built packages. Keep system protection enabled.

1. Open MountPoint in Applications. Enable **fuse-t** in File System Extensions and click **Check again**.
2. If prompted, confirm the prefilled folder `s` inside `6DY7Z4SVDZ.org.fuset.fskit-srv`. Leave other folders untouched.
3. Choose manual approval or register the drive service. Background activity requires separate approval. The service may require Full Disk Access, which is a broad privilege. The main app does not need this permission.
4. Back up any test volume before writing. Close all files and eject the volume in Finder before disconnecting.

## Verify, update or remove

Click the version number in MountPoint to check GitHub for updates. Eject your drive before choosing **Update with Homebrew**. The app builds and tests the formula, then asks before quitting and opening macOS Installer.

Starting with 1.6.0, you can also choose **Update** to [build directly in MountPoint](https://github.com/NeverStock/MountPoint/blob/v1.6.0/docs/1.6.0.md). Direct builds keep their paired installers in `~/Library/Application Support/MountPoint/Updates`. If you install a direct build, use its matching removal package when uninstalling.

- `mountpoint-setup verify` checks the locally generated packages. `mountpoint-setup path` prints the installer and matching uninstaller paths. Save both together outside the Cellar before changing versions.
- To upgrade manually with Homebrew, eject drives and choose **Prepare for update** in the MountPoint menu. Then use `brew update`, `brew upgrade NeverStock/mountpoint/mountpoint` and `mountpoint-setup install`. Reopen MountPoint to check approvals. Older development copies in ~/Applications require a separate migration.
- To remove a Homebrew build, eject drives, choose **Prepare for removal**, run `mountpoint-setup remove` and finish the macOS removal process. Only then run `brew uninstall NeverStock/mountpoint/mountpoint`. Optionally run `brew untap NeverStock/mountpoint`. Homebrew manages the build and packages. Only the matching removal package removes the system app and helper. The shared FUSE-T component and user settings remain.

## Licensing

MountPoint is licensed under [GPL-2.0-or-later](LICENSE). See THIRD_PARTY.md in the source archive and review the [FUSE-T terms](https://github.com/macos-fuse-t/fuse-t/blob/main/License.txt). Commercial use of FUSE-T requires separate authorization. Review redistribution and corresponding-source requirements before sharing built packages.
