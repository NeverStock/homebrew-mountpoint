# Generated from the MountPoint sources by scripts/make-tap.py.
class Mountpoint < Formula
  desc "Build the native MountPoint filesystem app and its macOS installers"
  homepage "https://github.com/NeverStock/homebrew-mountpoint"
  url "https://github.com/NeverStock/MountPoint/releases/download/v1.6.0/MountPoint-1.6.0-source.zip"
  version "1.6.0"
  sha256 "e3934e460b2677ea5346f28631a5f2ed2b1ea818a21d28b321dc517cf03b8e0f"
  license "GPL-2.0-or-later"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  resource "fuse-t" do
    url "https://github.com/macos-fuse-t/fuse-t/releases/download/1.2.9/fuse-t-macos-installer-1.2.9.pkg", using: :nounzip
    sha256 "a1b893740ded8ea034f1acc522ded1144f4a567a1f416daef8c1441cf2662f7f"
  end

  resource "zig-arm64" do
    url "https://files.pythonhosted.org/packages/e6/14/3587387c715175ed5bb103c94c0df554fabac5bc97de153e9eec2fa905aa/ziglang-0.13.0-py3-none-macosx_12_0_arm64.whl", using: :nounzip
    sha256 "5408ad3a6cb342fb4e4e2351a3725adfcae82eaadebe85fdbbdad9c0ac8b1e24"
  end

  resource "alpine-00" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/blkid-2.42.4-r3.apk", using: :nounzip
    sha256 "44ea5467d0153f32ce4dbf2ab39f14c1149a805302e15fd4dde195e0b6d9d9b4"
  end

  resource "alpine-01" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/btrfs-progs-7.3-r0.apk", using: :nounzip
    sha256 "65d37b35ad4d33902247838df47b7af11b066071ce7ab63aef65dd966f097b2d"
  end

  resource "alpine-02" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/busybox-static-1.38.0-r13.apk", using: :nounzip
    sha256 "7b67f19e3bda637873475a1e7073c6f5e380ec34e12065865c58b9e308afdbcb"
  end

  resource "alpine-03" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/e2fsprogs-1.47.4-r0.apk", using: :nounzip
    sha256 "42169877705b9cf21d81ac258da3fd95bf11c27a34fb74e3a60fd6f2715e3bf7"
  end

  resource "alpine-04" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/e2fsprogs-libs-1.47.4-r0.apk", using: :nounzip
    sha256 "7aa40ef1621ddafceba50b5f2a7c7936629fd302710816b355d8a0471e7098cd"
  end

  resource "alpine-05" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/eudev-libs-3.2.15-r1.apk", using: :nounzip
    sha256 "db268daadcd30475e68d51360d1a77be58148eecbcf40fd698cbc2eac385061c"
  end

  resource "alpine-06" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/inih-62-r0.apk", using: :nounzip
    sha256 "6d3e3c20d068c2c64f1be4e58c4f68aa7fe4ad10b509bbefa50a9f2ac4d35549"
  end

  resource "alpine-07" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/keyutils-libs-1.6.3-r4.apk", using: :nounzip
    sha256 "ceb657ada727dd6d90b7e8436b183ebc73f7b09dab5ac56ed07b7d95bcbfc0cb"
  end

  resource "alpine-08" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/krb5-libs-1.22.5-r0.apk", using: :nounzip
    sha256 "cd05d0c7b30814471f604e57a1beeec1a15a6021e078e670d30aef75550b340f"
  end

  resource "alpine-09" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/libblkid-2.42.4-r3.apk", using: :nounzip
    sha256 "6533b671a5eaa5c2ff6403c3ebaf4ee58edfda3ac2dff2273aa201103b89be14"
  end

  resource "alpine-10" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/libcom_err-1.47.4-r0.apk", using: :nounzip
    sha256 "423e33ca0772f9a0b889b3d566e5a4f197518580fe315b99e5d4ea4cd84ae266"
  end

  resource "alpine-11" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/libcrypto3-3.5.10-r0.apk", using: :nounzip
    sha256 "9f0041b9f4cebf0399316e305523bf36cc68db124c4ccfec9de989c7bf39b4ae"
  end

  resource "alpine-12" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/libeconf-0.8.8-r0.apk", using: :nounzip
    sha256 "9fc6f6a163a84104a09cea3bf2b482ccf011dd891ee181d5dba3d0288de50360"
  end

  resource "alpine-13" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/libintl-1.0-r0.apk", using: :nounzip
    sha256 "2494e90c936d5902c33e938841f7211c6fcf2f1557e81e5aab633ae4cea7ebb9"
  end

  resource "alpine-14" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/libssl3-3.5.10-r0.apk", using: :nounzip
    sha256 "599e7da3c161853553e3c8ab372b8517afdf3465dd1331684b61a34207e74570"
  end

  resource "alpine-15" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/libtirpc-1.3.5-r1.apk", using: :nounzip
    sha256 "40c8a37575fa6a72ac04e85ed9f9aaffb9a9807c86dd964a4af00857841b294b"
  end

  resource "alpine-16" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/libuuid-2.42.4-r3.apk", using: :nounzip
    sha256 "178ff521fb3bce904d3d4f3d6147dc5295379f9938fa82639c98a4605aa936dc"
  end

  resource "alpine-17" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/libverto-0.3.2-r2.apk", using: :nounzip
    sha256 "b4812fdff0d958bd44b3924a5eb6ac4c2da28f11d964e626de92b92fc1ff24cd"
  end

  resource "alpine-18" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/linux-virt-7.3.11-r0.apk", using: :nounzip
    sha256 "4562d3208109d16b778cc01842be2c3372d4b7a9d57c34b410e130fd27ac74ee"
  end

  resource "alpine-19" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/lzo-2.10-r5.apk", using: :nounzip
    sha256 "2bf5cc478a4f60e191a071c15e67e46c7a814772ced21317e09b904ece3139a6"
  end

  resource "alpine-20" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/musl-1.2.6-r7.apk", using: :nounzip
    sha256 "1940044c6e276d36caa76b930eed6b091509c0e016c8bad63ca7f39937bc25ec"
  end

  resource "alpine-21" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/userspace-rcu-0.15.3-r0.apk", using: :nounzip
    sha256 "c62054b0eea983bbbb61bad83fbaea463fa9092d47ea3706994a4c11ee9b3845"
  end

  resource "alpine-22" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/xfsprogs-7.3.0-r0.apk", using: :nounzip
    sha256 "5e3ec58eef833f46612a61283a4465f82304cc5dda393ba52748dc41bfdda216"
  end

  resource "alpine-23" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/zfs-2.4.5-r0.apk", using: :nounzip
    sha256 "2ed21269367ac65081dfe74731abfb7ae5a40334f709fe94ce8eb8dfa160535c"
  end

  resource "alpine-24" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/zfs-libs-2.4.5-r0.apk", using: :nounzip
    sha256 "33ace5e3ac803c9132901aa9f09c4cfec780cd230949ddc735db94eaa8342bb0"
  end

  resource "alpine-25" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/zfs-virt-7.3.11-r0.apk", using: :nounzip
    sha256 "811b3392da6e942c67ded1510e274e7840996d2f29550dd62d5d30592a060d22"
  end

  resource "alpine-26" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/zlib-1.4-r0.apk", using: :nounzip
    sha256 "dd5fd78f4a41e92bb11a06c8895dd1f751ed77b12b17a8e9df4a7920520f8bb0"
  end

  resource "alpine-27" do
    url "https://dl-cdn.alpinelinux.org/alpine/v3.25/main/aarch64/zstd-libs-1.6.0-r1.apk", using: :nounzip
    sha256 "550368c84713ae0b199e2acdeb2151310b97688f2c8cc89f71ffa8870dc03d30"
  end

  def install
    inputs = buildpath/"verified-inputs"
    inputs.mkpath
    resources.each do |r|
      filename = r.name == "fuse-t" ? "fuse-t.pkg" : File.basename(r.url)
      cp r.cached_download, inputs/filename
    end

    # Use Apple's toolchain and keep compiler caches inside the build tree.
    ENV["PATH"] = "/usr/bin:/bin:/usr/sbin:/sbin"
    ENV["CLANG_MODULE_CACHE_PATH"] = (buildpath/".modules").to_s
    ENV["SWIFT_MODULECACHE_PATH"] = (buildpath/".modules").to_s
    ENV["ZIG_GLOBAL_CACHE_DIR"] = (buildpath/".zig-global").to_s
    ENV["ZIG_LOCAL_CACHE_DIR"] = (buildpath/".zig-local").to_s
    system "/bin/bash", "scripts/build.sh", "--homebrew", inputs
    libexec.install Dir["out/artifacts/*.pkg"], "out/artifacts/SHA256SUMS"
    libexec.install "packaging/brew/mountpoint-setup", "out/package-identities"
    bin.write_exec_script libexec/"mountpoint-setup"
    system libexec/"mountpoint-setup", "verify"
  end

  def caveats
    <<~EOS
      Run mountpoint-setup install to open macOS Installer.
      Local build for Apple silicon. No Developer ID or notarization.
      Complete setup in /Applications/MountPoint.app. Review FSKit permissions.
      Before upgrading, select Prepare for update in the MountPoint menu.
      Before uninstalling this formula, run mountpoint-setup remove and
      finish the macOS removal process. Homebrew only manages the build.
    EOS
  end

  test do
    assert_equal "MountPoint #{version}", shell_output("#{bin}/mountpoint-setup --version").strip
    assert_match "packages verified", shell_output("#{bin}/mountpoint-setup verify")
  end
end
