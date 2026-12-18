# Changelog

## [Unreleased][]

* Added
  * [Ubuntu 26.10](ubuntu/ubuntu-26.10/README.md): Add minimal, dwm,
    LXQt and Xfce templates for the non-LTS Stonking Stingray release
    (#326), with box version `2610.0.20261015`, amd64 and arm64 server
    media, architecture-specific ISO URLs and checksum manifests.
    Use package pins from the Stonking archives.  Include QEMU support
    for Apple Silicon and UTM packaging with dual-interface DHCP.
    Honour the Hyper-V switch setting in every variant and enable
    unattended Hyper-V guest-tool installation.  Require an explicit
    opt-in ESXi TLS certificate verification bypass.  Document
    builders, variables and standard VM, output and box names.
  * [Alpine 3.25](alpine/alpine-3.25/README.md): Add minimal, Docker,
    dwm and Xfce templates for Alpine Linux 3.25.1 (#335), with box
    version `325.1.20261215`, standard and virt media for x86_64, x86
    and aarch64, and package pins from the v3.25 repositories.  Retain
    all seven builders, including QEMU and UTM on Apple Silicon Macs.
  * [Debian 13](debian/debian-13/README.md): Add QEMU support for Apple
    Silicon Macs to the minimal, Docker, dwm and desktop variants.
    Make CPU, machine, UEFI firmware, CD-ROM and extra-device settings
    configurable while preserving amd64 defaults.  Select HVF, Cocoa,
    VirtIO graphics, USB input and a SCSI CD-ROM in all three arm64
    variable files.  Document macOS builds and use of libvirt-format
    boxes with Vagrant's QEMU provider.
  * [Ubuntu 26.04](ubuntu/ubuntu-26.04/README.md): Add QEMU support for
    Apple Silicon Macs to the minimal, dwm, LXQt and Xfce variants.
    Make the emulator, acceleration, CPU, machine, firmware and device
    settings configurable, preserving existing amd64 defaults.  Select
    HVF, UEFI, VirtIO graphics, USB input and a VirtIO SCSI CD-ROM in
    the arm64 variable file.  Document macOS builds and libvirt-format
    boxes for Vagrant's QEMU provider.
  * [Ubuntu 24.04](ubuntu/ubuntu-24.04/README.md):
    * Add QEMU support for Apple Silicon Macs to the minimal, dwm, LXQt
      and Xfce variants, with configurable emulator, acceleration, CPU,
      machine, firmware and device settings.  Use HVF, UEFI, VirtIO
      graphics and USB input in the arm64 variable file, preserving
      amd64 QEMU defaults.
      Document macOS builds and libvirt-format boxes for Vagrant's QEMU
      provider.
    * Add UTM support for Apple Silicon Macs to the minimal, dwm, LXQt
      and Xfce variants, with UEFI boot, dual-interface DHCP, QEMU guest-
      agent provisioning and arm64 Vagrant packaging.  Document
      prerequisites, build and import commands, output names and
      optional VM registration.
  * [Alpine 3.24](alpine/alpine-3.24/README.md): Add minimal, Docker,
    dwm and Xfce templates for Alpine Linux 3.24.4 (#319), with box
    version `324.4.20261105`, standard and virt media for x86_64, x86
    and aarch64, and package pins from the v3.24 repositories.
  * [FreeBSD](freebsd/README.md):
    * Add templates for [FreeBSD 14.5-RELEASE](freebsd/freebsd-14.5/README.md),
      with box version `14.5.20260908` and package pins from the
      `release_5` repository (#311), including UTM support. (#311)
    * Add templates for [FreeBSD 15.2-RELEASE](freebsd/freebsd-15.2/README.md)
      with box version `15.2.20261215`.  Use the `release_2` ports and
      `kmods_latest_2` kernel module repositories. (#322)
      Add QEMU support for Apple Silicon Macs to all three variants,
      with configurable UEFI firmware and devices, HVF acceleration, USB
      input and a RAM framebuffer with the `scfb` display driver for
      aarch64 desktops.  Document macOS prerequisites, build commands
      and use of libvirt-format boxes with Vagrant's QEMU provider.
      Register an active UEFI entry for the installed disk before the
      first reboot, placing it ahead of the installation CD-ROM in
      `BootOrder`.  Use an explicit EFI partition device and partition-
      relative loader path to avoid incorrect path translation inside
      the installer's chroot.  Check for the partition and loader, and
      print verbose firmware entries.  Leave BIOS installations
      unchanged.
  * [Tiny Core Linux](tinycorelinux/README.md): Add templates for [Tiny
    Core Linux v17.1](tinycorelinux/tinycorelinux-17/README.md) (#325).
* Changed
  * [Ubuntu 26.04](ubuntu/ubuntu-26.04/README.md): Upgrade all four
    variants to Ubuntu 26.04.1 LTS (#330), with box version
    `2604.1.20260827` and updated amd64 and arm64 server installation
    media and checksum manifests.  Update VM names, box filenames and
    release documentation.  Fix the shared Ubuntu QEMU guest-agent
    provisioner to defer startup when its host-provided VirtIO port is
    absent, allowing QEMU and UTM builds to finish without that channel.
  * [README.md](README.md): Rename the `Contributing` section to
    `Contributing with AI Agents`, broaden its scope to any agent work
    in the repo, and drop the commit attribution skill footnote.
  * [Alpine 3.21](alpine/alpine-3.21/README.md):
    * Upgrade all four variants to Alpine Linux 3.21.10 (#328), with
      box version `321.10.20261105` and updated standard and virt ISO
      references for x86_64, x86, and aarch64.  The `box_version` value
      is now led by `3`, which is the major version number of Alpine
      Linux releases.
    * Add support for [UTM][] builder.
  * [Alpine 3.22](alpine/alpine-3.22/README.md):
    * Upgrade templates to Alpine Linux 3.22.8 (#315), with box version
      `322.8.20261105` and updated standard and virt ISO references for
      all three architectures.  The `box_version` value is now led by `3`,
      which is the major version number of Alpine Linux releases.
    * Add UTM support for Apple Silicon Macs.
  * [Alpine 3.23](alpine/alpine-3.23/README.md):
    * Add configurable QEMU settings to all four variants and aarch64
      defaults for Apple Silicon Macs, with HVF acceleration, UEFI
      firmware, VirtIO devices and USB input.  Configure the EFI
      fallback loader and boot entry before rebooting.  Document macOS
      prerequisites, build commands and the new parameters, including
      direct use of the libvirt-format box with Vagrant's QEMU provider.
    * Upgrade all four variants to Alpine Linux 3.23.8 (#316), with box
      version `323.8.20261105` and updated standard and virt ISO
      references for x86_64, x86, and aarch64.  Refresh the Docker
      variant's py3-pip pin against the Alpine v3.23 repositories.
    * Refresh the util-linux, Docker, Docker Compose, py3-cryptography,
      and xrdp package pins against the Alpine v3.23 repositories.
    * Add UTM support to all four variants for Apple Silicon Macs, with
      dual-interface DHCP, NFS provisioning, disk cleanup, and arm64
      Vagrant packaging.
  * [Debian 12](debian/debian-12/README.md):
    * Add [UTM][] support to the minimal, Docker, dwm and desktop
      variants for Debian 12.15, with UEFI boot, VirtIO storage, dual-
      interface DHCP, QEMU guest-agent provisioning and Vagrant box
      exports.  Document macOS prerequisites, amd64 and arm64 build
      commands, output names and VM registration.
    * Upgrade all four variants to Debian 12.15 (#321), with box version
      `12.15.20260711` and updated amd64, arm64 and i386 installation
      media and checksums.  Refresh Docker, xrdp and VMware tools
      package pins against the Bookworm repositories, and enable the
      Bookworm security repository during provisioning.  Raise minimum
      Packer plugin versions and document the manual VMware plugin
      constraint needed for ESXi support.  Correct documented box
      filenames, installation-media examples, build parameter defaults
      and the legacy ESXi command.
  * [Debian 13](debian/debian-13/README.md):
    * Upgrade all four variants to Debian 13.8 (#333), with box version
      `13.8.20261121` and updated amd64 and arm64 mini, netinst and DVD
      installation media paths and checksums.  Retain available package
      pins and update release documentation and box filename examples.
    * Upgrade templates to Debian 13.7 (#320), with box version
      `13.7.20260912` and updated amd64 and arm64 installation media
      paths and checksums.  Refresh the `docker.io` and `xrdp` package
      pins to available trixie versions.
    * Add [UTM][] support to the minimal, Docker, dwm and desktop
      variants, with UEFI boot, dual-interface DHCP, QEMU guest-agent
      provisioning and Vagrant box exports.  Document UTM prerequisites,
      build commands and configuration.
  * [FreeBSD 15.1](freebsd/freebsd-15.1/README.md):
    * Upgrade templates to FreeBSD 15.1-RELEASE, with box version
      `15.1.20260616` and updated amd64 and aarch64 installation media
      references.
    * Use the shared VMware guest provisioner in all variants.  Derive
      X.Org drivers from the selected packages, remove redundant driver-
      name settings, and remove the unused specialised provisioner.
  * [NetBSD 9](netbsd/netbsd-9/README.md):
    * Upgrade all four variants and amd64, i386 and aarch64 installation
      media to NetBSD 9.5 (#327), with box version `9.5.20260831`.
      Rename `box_ver` to `box_version` and standardise VM, output and
      box names.  Upgrade Packer plugins, retaining VMware 1.2.0 (below
      2.0.0) for ESXi support, and raise the VMware virtual hardware
      default to 13.  Use archived binary packages and native VMware X11
      drivers.  Restrict Xfce to amd64, where its archived packages are
      available, and start its session with D-Bus without patching
      packaged files.  Allow more time for desktop distribution sets to
      extract before configuring passwords and services, and expose
      `extraction_wait` for slower hosts in all variants.
    * Document the end of support for NetBSD 9.x.
    * Document that VMware and ESXi builds are no longer tested.
    * Prefer IPv4 and use IPv4-only DHCP in installed QEMU guests by
      default, controlled by the new `qemu_ipv4_prefer` parameter.
      Pass the preference to the QEMU-specific installation script.
    * Changed VM naming convention to `NetBSD-9`-{variant}-{box_version}-{architecture}.
    * Enable nested virtualisation for VMware and ESXi through the
      VMware plugin's `vhv_enabled` setting rather than `vmx_data`.
  * [NetBSD 10](netbsd/netbsd-10/README.md):
    * Upgrade all four variants to NetBSD 10.2 (#323), with box version
      `10.2.20260915` and updated amd64, i386 and aarch64 installation
      media and checksum manifests.  Refresh package pins against the
      common `10.0_2026Q3` repository for all builders and architectures,
      including UTM.  Use the shared Xfce provisioner to start a private
      D-Bus session without patching packaged files.
    * Constrain the VMware plugin below 2.0.0 to retain ESXi support
      when initialising plugins.  Mark VMware and ESXi builds as no
      longer tested, and correct build selectors and documented defaults.
  * [NetBSD 11](netbsd/netbsd-11/README.md):
    * Add QEMU support for Apple Silicon Macs to all four variants,
      with configurable machine, CPU, UEFI firmware and extra devices.
      Select HVF, a RAM framebuffer, SCSI CD-ROM and USB input through the
      aarch64 variable file, without changing amd64/i386 defaults or
      other builders.  Configure the `wsfb` X.Org driver for aarch64
      QEMU desktops.  Document macOS prerequisites, build commands and
      use of libvirt-format boxes with Vagrant's QEMU provider.
      Mark sysinst's FAT boot partition as an EFI system partition and
      register the installed aarch64 loader before rebooting, ahead of
      the attached ISO, using NetBSD's native `efi` utility.
      Explicitly set `arm64` architecture metadata in aarch64 QEMU boxes.
    * Upgrade all four variants to NetBSD 11.1 (#329), with box version
      `11.1.20261102` and updated amd64, i386 and aarch64 installation
      media and checksum manifests.  Update VM and box names and the
      documented release defaults.  Refresh package pins against the
      common `11.0_2026Q3` repository on all three architectures.  Use
      the shared Xfce provisioner to install service scripts and start
      a private D-Bus session without patching packaged files.
    * Raise minimum Packer plugin versions for Hyper-V, Parallels,
      QEMU, Vagrant, and VirtualBox.
    * Update documented prerequisites to Packer 1.16+, Vagrant 2.4+,
      VirtualBox 7.2+, UTM 4.7.5, and Hyper-V on Windows 11+.
      Mark VMware and ESXi builds as no longer tested.
    * Add `extraction_wait` to all four variants to allow extra time for
      distribution-set extraction on slower machines.
  * [Ubuntu 24.04](ubuntu/ubuntu-24.04/README.md): Upgrade all four
    variants to Ubuntu 24.04.5 LTS (#331), with box version
    `2404.5.20260910` and updated amd64 and arm64 server installation
    media and checksum manifests.  Update release listings and box
    filename examples, and correct the documented LXQt template name.
* Fixed
  * [Debian 12](debian/debian-12/README.md): Use `bookworm` rather than
    `stable` for the Hyper-V installation repository in all four
    variants.  Update the shared Debian base provisioner to remove
    temporary `stable` main-repository entries across Debian mirrors,
    preserving release-codename main repositories for non-DVD installs.
    Remove codename main entries only for DVD installs, which rebuild
    them.  Include `deb.debian.org` in repository optimisation through
    `cdn.debian.net`.
  * NetBSD 10: Correct ESXi boot-command references and disk selection
    in all four variants, and synchronise documented variable names,
    defaults and Packer prerequisites.
  * NetBSD 11:
    * Constrain the VMware plugin to versions below 2.0.0 to retain the
      ESXi builder support required by the templates.
    * Add a wait after entering the aarch64 random seed in the installer
      and correct the documented legacy ESXi build command.
  * NetBSD 9: Correct the i386 and aarch64 variable file extensions to
    `.pkrvars.hcl`.

## [20261027][]

* Added
  * [OpenBSD](openbsd/README.md): Add templates for OpenBSD 8.0 (#324),
    with box version `8.0.20261020`, official installation media,
    updated package pins, and UTM support.  Skip QEMU guest-agent
    installation on i386, where the package is unavailable, and
    include the X11 base set required by the agent in minimal QEMU
    builds on other architectures.
  * [FreeBSD](freebsd/README.md): Add an agent skill that updates
    templates for new FreeBSD release
  * Add `vcs-commit-message-attribution` agent skill to include
    attribution in commit messages.
  * Add `document-standards` agent skill version 1.1.0 to define
    documentation writing standards.
* Changed
  * Move `vcs-commit-message-attribution` into `.agents/skills/`
    and document its use in `README.md` and `AGENTS.md`, including
    the email-address exception for Antigravity and Hermes Agent.
  * [Alpine 3.22](alpine/alpine-3.22/README.md): Render installer
    answers from a shared template, adding a second DHCP interface
    for UTM builds.  Increase the pre-password installer wait for
    existing builders.
  * [Alpine](alpine/README.md): Convert the agent instructions for
    handling Alpine templates into an agent skill
    `alpine-update-packages`.
  * [Alpine 3.20](alpine/alpine-3.20/README.md): Upgrade templates to
    Alpine Linux 3.20.10.  The `box_version` value is now led by `3`,
    which is the major version number of Alpine Linux releases.
  * [Debian](debian/README.md): Convert the agent instructions for
    Debian into an agent skill `debian-upgrade-release`.
  * [Debian 13](debian/debian-13/README.md): Upgrade templates to Debian
    13.5.
  * [FreeBSD 15.1](freebsd/freebsd-15.1/README.md): Upgrade templates to
    FreeBSD 15.1-RC3.
* Removed
  * [AGENTS.md](AGENTS.md): Remove the stale reference to
    `.agents/alpine.md` and its otherwise empty section.

## [20260604][]

* Added
  * Add an instruction to Cline to respect agent-independent prompt and
    skills.
  * [Alpine](alpine/README.md): Add `fetch_package_version.sh` shell
    script for collecting package version numbers.
  * [Alpine](alpine/README.md): Add templates for Alpine Linux 3.23.3.
  * [Devuan](devuan/README.md): Add templates for Devuan 6.1.
  * [FreeBSD](freebsd/README.md):
    * Add templates for FreeBSD 15.0-RELEASE.
    * Add templates for FreeBSD 15.1-RC2.  Now [UTM][] builder is
      supported.
    * Add an agent skill to update package versions referred to in
      templates for FreeBSD.
  * [OpenBSD](openbsd/README.md):
    * Add agent skill to create new version templates based on existing
      version templates.
    * Add templates for OpenBSD 7.9.  Now [UTM][] builder is supported.
  * [Ubuntu](ubuntu/README.md): Add templates for
    [Ubuntu 26.04](ubuntu/ubuntu-26.04/README.md).
* Changed
  * [AGENTS.md](AGENTS.md): Update the instruction for Alpine Linux.
  * [Alpine 3.19](alpine/alpine-3.19/README.md): Upgrade templates to
    Alpine Linux 3.19.9.
  * [Alpine 3.20](alpine/alpine-3.20/README.md): Upgrade templates to
    Alpine Linux 3.20.9.
  * [Alpine 3.21](alpine/alpine-3.21/README.md): Upgrade templates to
    Alpine Linux 3.21.6.
  * Alpine 3.22: Upgrade templates to Alpine Linux 3.22.3.
  * [Debian 13](debian/debian-13/README.md): Upgrade templates to Debian
    13.4.
  * NetBSD 11:
    * Upgrade templates to NetBSD 11.0_RC4.
    * Rename `box_ver` variable to `box_version` for consistency with
      other OS templates.
    * Merge standalone [UTM][] template into the main minimal template,
      making UTM builder available alongside other builders.
    * Update README document with new build parameters.
  * [OpenBSD](openbsd/README.md): Convert the agent skill to update
    package versions referred to in templates for OpenBSD into an agent
    skill.
  * [Ubuntu 24.04](ubuntu/ubuntu-24.04/README.md): Upgrade templates to
    Ubuntu 24.04.4.

## [20260310][]

* Added
  * [FreeBSD](freebsd/README.md): Add templates for FreeBSD 14.4-RELEASE.
  * [NetBSD](netbsd/README.md):
    * Add templates for NetBSD 11.0 RC2.
    * Add experimental template to create an image for [UTM][].
  * [OpenBSD](openbsd/README.md): Add templates for OpenBSD 7.8.
* Changed
  * [Arch Linux](archlinux/README.md): Upgrade templates to Arch Linux
    2026.03.01.
  * [Tiny Core Linux 16](tinycorelinux/tinycorelinux-16/README.md):
    Upgrade templates to Tiny Core Linux v16.2.

## [20250916][]

* Added
  * [Debian 13](debian/debian-13/README.md): Add templates for Debian 13.1.
  * [Tiny Core Linux](tinycorelinux/README.md): Add templates for
    [Tiny Core Linux][] v16.1.
* Changed
  * Move [markdownlint][] settings from `.vscode/settings.json` to
    `.markdownlint.json`
  * [Alpine 3.19](alpine/alpine-3.19/README.md): Upgrade templates to
    Alpine Linux 3.19.8
  * [Alpine 3.20](alpine/alpine-3.20/README.md): Upgrade templates to
    Alpine Linux 3.20.7.
  * [Alpine 3.21](alpine/alpine-3.21/README.md): Upgrade templates to
    Alpine Linux 3.21.4.
  * [Alpine 3.22](alpine/alpine-3.22/README.md): Upgrade templates to
    Alpine Linux 3.22.1.
  * [Debian 12](debian/debian-12/README.md): Upgrade templates to
    Debian 12.12.
  * [Ubuntu 24.04](ubuntu/ubuntu-24.04/README.md): Upgrade templates to
    Ubuntu 24.04.3.
* Fixed
  * [Debian](debian/README.md): Provisioner for VMware did not work for
    amd64 VM images.

## [20250611][]

* Added
  * [Alpine](alpine/README.md): Add templates for [Alpine Linux 3.22.0](alpine/alpine-3.22/README.md).
  * [FreeBSD](freebsd/README.md): Add templates for [FreeBSD 14.3-RELEASE](freebsd/freebsd-14.3/README.md).
  * [OpenBSD](openbsd/README.md): Add templates for [OpenBSD 7.7](openbsd/openbsd-7.7/README.md).
* Changed
  * Updated Alpine Linux package version update instructions in `.clinerules`
  * [Arch Linux](archlinux/README.md) Update templates to Arch Linux
    2025.06.01.
  * [Debian 12](debian/README.md): Upgrade templates to Debian 12.11.
  * FreeBSD 14.3: Updated Packer templates to use new VM name format:
    {OS name and version}-{variant name}-v{box version}-{architecture}.
* Fixed
  * [Ubuntu](ubuntu/README.md): Fixed links for Ubuntu 24.04 in
    README.md ([GH-279]).

## [20250410][]

* Added
  * Add `.clinerules` file for Cline to work properly.
  * [Alpine](alpine/README.md): Add templates for [Alpine Linux
    3.21.3](alpine/alpine-3.21/README.md).
* Changed
  * [Alpine 3.17](alpine/alpine-3.17/README.md): Upgrade templates to
    Alpine Linux 3.17.10.  VM name format has CPU architecture last.
  * [Alpine 3.18](alpine/alpine-3.18/README.md): Upgrade templates to
    Alpine Linux 3.18.12.  VM name format has CPU architecture last.
  * [Alpine 3.19](alpine/alpine-3.19/README.md): Upgrade templates to
    Alpine Linux 3.19.7.  VM name format has CPU architecture last.
  * [Alpine 3.20](alpine/alpine-3.20/README.md): Upgrade templates to
    Alpine Linux 3.20.6.  VM name format has CPU architecture last.
  * [Arch Linux](archlinux/README.md): Hyper-V box stops using
    `hv_fcopy_daemon.service` since it was removed from Hyper-V package
    recent update.
  * Arch Linux: Upgrade templates to Arch Linux 2025.04.01.
  * [Debian 12](debian/debian-12/README.md): Upgrade templates to
    Debian 12.10.

## [20250311][]

* Changed
  * [FreeBSD 13.5](freebsd/freebsd-13.5/README.md): Upgrade templates
    to FreeBSD 13.5-RELEASE.
  * [NetBSD](netbsd/README.md): Correct typos in comments.
  * [NetBSD 10](netbsd/netbsd-10/README.md): Rename directory name from
    `netbsd-10.0` to `netbsd-10`.
  * NetBSD 10: Upgrade templates to NetBSD 10.1
  * [Debian 12](debian/debian-12/REAADME.md): Upgrade templates to
    Debian 12.9.
  * [Ubuntu 24.04](ubuntu/ubuntu-24.04/README.md): Upgrade templates to
    Ubuntu 24.04.2.

## [20250212][]

* Added
  * [FreeBSD](freebsd/README.md): Add templates for FreeBSD 13.5-BETA1.
* Changed
  * [FreeBSD 13.4](freebsd/freebsd-13.4/README.md): Fix README.md to
    correct Vagrant box filename for on Parallels.

## [20241203][]

* Changed
  * Update notation of [`CHANGELOG.md`](CHANGELOG.md) file (this file).
  * [FreeBSD 14.2](freebsd/freebsd-14.2/README.md): Upgrade templates
    to FreeBSD 14.2-RELEASE.

## [20241124][]

* Changed
  * FreeBSD: Correct the provisioner script for VMware build, which did
    not install video driver and mouse driver for amd64 VMware guest.
  * FreeBSD 14.2: Upgrade templates to FreeBSD 14.2-RC1.

## [20241106][]

* Added
  * FreeBSD: Add templates for FreeBSD 14.2-BETA1.
* Changed
  * [Ubuntu 22.04](ubuntu/ubuntu-22.04/README.md): Upgrade templates to
    Ubuntu 22.04.5 including the following changes:
    * Change naming convention for VM name and box file name so that
      box name can be easily made CPU independent:
      * VM name: `Ubuntu-22.04-{cpu}-{variant}` to `Ubuntu-22.04-{variant}`.
      * Box filename: `Ubuntu-22.04-{cpu}-{variant}-{boxversion}-{provider}.box`
        to `Ubuntu-22.04-{variant}-{boxversion}-{cpu}-{provider}.box`.
    * ESXi: Add `esxi_hardware_version` variable so that the virtual
      hardware version for ESXi build can be different from the one for
      VMware build.  Default value is `19`.
    * QEMU: Use default display instead of GTK.
    * VMware: Virtual hardware version is now `13` as [Packer Plugin
      for VMware v1.1.0][]
      requires the virtual hardware version `13` or greater.

## [20241015][]

* Added
  * [OpenBSD](openbsd/README.md): Add templates for [OpenBSD 7.6](openbsd/openbsd-7.6/README.md).
* Changed
  * [OpenBSD 7.5](openbsd/openbsd-7.5/README.md): Rename Vagrantfile
    template from `Vagrantfile.OpenBSD-7.5` to `Vagrantfile.OpenBSD-7.5+`.

## [20240919][]

* Changed
  * [FreeBSD 13.4](freebsd/freebsd-13.4/README.md): Upgrade templates to
    FreeBSD 13.4-RELEASE with the following changes:
    * Change naming convention for VM name and box file name so that
      box name can be easily made architecture independent:
      * VM name: `FreeBSD-13.4-RELEASE-{arch}-{variant}-{boxversion}` to
        `FreeBSD-13.4-RELEASE-{variant}-{boxversion}`.
      * Box filename:
        `FreeBSD-13.4-RELEASE-{arch}-{variant}-{boxversion}-{provider}.box`
        to `FreeBSD-13.4-RELEASE-{variant}-{boxversion}-{arch}-{provider}.box`.
    * Add `ssh_timeout` to define SSH timeout, whose default value is
      `60m`.
    * Rename `iso_image` variable to `iso_name`.
    * Rename `path_to_iso` variable to `iso_path`.
    * ESXi
      * Add `esxi_hardware_version` variable so that the virtual
        hardware version for ESXi build can be different from the one
        for VMware build.  Default value is `19`.
    * VMware:
      * Virtual hardware version is now `13` as [Packer Plugin for
        VMware v1.1.0][]
        requires the virtual hardware version `13` or greater.
  * [Ubuntu 24.04](ubuntu/ubuntu-24.04/README.md): Upgrade templates to
    Ubuntu 24.04.1 including the following changes:
    * Change naming convention for VM name and box file name so that
      box name can be easily made CPU independent:
      * VM name: `Ubuntu-24.04-{cpu}-{variant}` to
        `Ubuntu-24.04-{variant}`.
      * Box filename:
        `Ubuntu-24.04-{cpu}-{variant}-{boxversion}-{provider}.box` to
        `Ubuntu-24.04-{variant}-{boxversion}-{cpu}-{provider}.box`.
    * ESXi:
      * Add `esxi_guest_os_type` and `esxi_hardware_version` variables
        so that these values can be different from those for VMware
        build.  Default values are `ubuntu-64` and `19` respectively.
    * VMware:
      * Virtual hardware version is now `13` as [Packer Plugin for
        VMware v1.1.0][]
        requires the virtual hardware version `13` or greater.
    * QEMU:
      * Use default display instead of GTK.

## [20240908][]

* Changed
  * [Debian 11](debian/debian-11/README.md): Upgrade templates to
    Debian 11.11 including the following changes:
    * ESXi:
      * Add `esxi_guest_os_type` and `esxi_hardware_version` variables
        so that these values can be different from those for VMware
        build.  Default values are `debian11-64` and `19` respectively.
    * QEMU:
      * Add `qemu_binary` variables so that QEMU binary name for
        creating x86 box can be set to `qemu-system-i386`.  Default
        value is of `qemu-system-x86_64`.
    * VirtualBox:
      * Guest OS Type is now `Debian11_64` or `Debian11` instead of
        `Debian_64` or `Debian` respectively.
    * VMware:
      * Virtual hardware version is now `13` as Packer Plugin for
        VMware v1.1.0 requires the virtual hardware version `13` or
        greater.
  * Debian 12: Upgrade templates to Debian 12.7 including the following
    changes:
    * QEMU:
      * Add `qemu_binary` variables so that QEMU binary name for
        creating x86 box can be set to `qemu-system-i386`.  Default
        value is of `qemu-system-x86_64`.
    * VirtualBox:
      * Guest OS Type is now `Debian12_64` or `Debian12` instead of
        `Debian_64` or `Debian` respectively.
    * VMware:
      * Virtual hardware version is now `13` as Packer Plugin for
        VMware v1.1.0 requires the virtual hardware version `13` or
        greater.
      * Add `biosdevnames=0` kernel parameter to VMware box.
  * FreeBSD 13.4: Upgrade templates to FreeBSD 13.4-RC2; use
    `release_4` branch for packages instead of `quarterly`.

## [20240818][]

* Added
  * FreeBSD 13.4: Templates for FreeBSD 13.4-BETA3.
* Changed
  * [Alpine 3.17](alpine/alpine-3.17/README.md): Upgrade templates to
    Alpine Linux 3.17.9.
  * [Alpine 3.18](alpine/alpine-3.18/README.md): Upgrade templates to
    Alpine Linux 3.18.8.

## [20240730][]

* Changed
  * [Alpine 3.19](alpine/alpine-3.19/README.md): Upgrade templates to
    Alpine Linux 3.19.3.

## [20240727][]

* Added
  * Add `CHANGELOG.md` file (this file) to record notable changes.
* Changed
  * [Alpine 3.20](alpine/alpine-3.20/README.md): Upgrade templates to
    Alpine Linux 3.20.2.

[GH-279]: https://github.com/upperstream/packer-templates/pull/279
[markdownlint]: https://github.com/DavidAnson/markdownlint
[Packer Plugin for VMware v1.1.0]: https://github.com/hashicorp/packer-plugin-vmware/releases/tag/v1.1.0
[Tiny Core Linux]: http://tinycorelinux.net/
[UTM]: https://mac.getutm.app/ "UTM | Virtual machines for Mac"

[Unreleased]:
  https://github.com/upperstream/packer-templates/compare/20261027...HEAD
[20261027]:
  https://github.com/upperstream/packer-templates/compare/20260604...20261027
[20260604]:
  https://github.com/upperstream/packer-templates/compare/20260310...20260604
[20260310]:
  https://github.com/upperstream/packer-templates/compare/20250916...20260310
[20250916]:
  https://github.com/upperstream/packer-templates/compare/20250611...20250916
[20250611]:
  https://github.com/upperstream/packer-templates/compare/20250410...20250611
[20250410]:
  https://github.com/upperstream/packer-templates/compare/20250311...20250410
[20250311]:
  https://github.com/upperstream/packer-templates/compare/20250212...20250311
[20250212]:
  https://github.com/upperstream/packer-templates/compare/20241203...20250212
[20241203]:
  https://github.com/upperstream/packer-templates/compare/20241124...20241203
[20241124]:
  https://github.com/upperstream/packer-templates/compare/20241106...20241124
[20241106]:
  https://github.com/upperstream/packer-templates/compare/20241015...20241106
[20241015]:
  https://github.com/upperstream/packer-templates/compare/20240919...20241015
[20240919]:
  https://github.com/upperstream/packer-templates/compare/20240908...20240919
[20240908]:
  https://github.com/upperstream/packer-templates/compare/20240818...20240908
[20240818]:
  https://github.com/upperstream/packer-templates/compare/20240730...20240818
[20240730]:
  https://github.com/upperstream/packer-templates/compare/20240727...20240730
[20240727]:
  https://github.com/upperstream/packer-templates/releases/tag/20240727
