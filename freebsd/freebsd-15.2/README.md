# Packer templates for FreeBSD 15.2-RELEASE

Templates to create Vagrant boxes for FreeBSD 15.2-RELEASE on ZFS root
file system.  (amd64 and arm64)

The default box version is `15.2.20261215`, based on the release date
of 15 December 2026.  VM and box names use `FreeBSD-15.2-RELEASE`.

The installer uses the `release_2` ports and `kmods_latest_2` kernel
module repositories for FreeBSD 15.2.
Package pins must match the configured branch and architecture.
The aarch64 variable file selects `ca_root_nss` version `3.134`, while
amd64 uses `3.132`, matching their respective `release_2` catalogues.

## Prerequisites

* [Packer][] v1.10+
* [Vagrant][] v2.4+
* [VirtualBox][] v7.0+
* [VMware][] Workstation v17.0+ / VMware Fusion v13.0+
* [ESXi][] (vSphere Hypervisor) v7.0+
* [QEMU][] version 4.2+ / [libvirt][] 6.0+
* [Hyper-V][] on Windows 10
* [Parallels][] Desktop 19+
* [UTM][] v4.0+ (macOS only)

For native QEMU aarch64 builds on an Apple Silicon Mac, install QEMU
with Homebrew:

    brew install qemu

To use the resulting box with Vagrant's QEMU provider on macOS, install
the [`vagrant-qemu`](https://github.com/ppggff/vagrant-qemu) plugin:

    vagrant plugin install vagrant-qemu

The aarch64 variable file expects `qemu-system-aarch64` on `PATH` and
the firmware files `edk2-aarch64-code.fd` and `edk2-arm-vars.fd` in
`/opt/homebrew/share/qemu`.  Override `qemu_efi_firmware_code` and
`qemu_efi_firmware_vars` if your installation uses different paths.
The libvirt daemon is only needed for Vagrant's libvirt provider on
Linux, not for native QEMU builds or Vagrant's QEMU provider on macOS.

[ESXi]: http://www.vmware.com/products/vsphere-hypervisor
  "Free VMware vSphere Hypervisor, Free Virtualization (ESXi)"
[Hyper-V]:
  https://docs.microsoft.com/en-us/virtualization/hyper-v-on-windows/about/
  "Introduction to Hyper-V on Windows 10 | Microsoft Docs"
[libvirt]: https://libvirt.org/ "libvirt: The virtualization API"
[Packer]: https://www.packer.io/ "Packer by HashiCorp"
[Parallels]: https://www.parallels.com/products/desktop/
  "Parallels Desktop18 for Mac"
[QEMU]: https://www.qemu.org/ "QEMU"
[Vagrant]: https://www.vagrantup.com/ "Vagrant"
[VirtualBox]: https://www.virtualbox.org/ "Oracle VM VirtualBox"
[VMware]: http://www.vmware.com/
  "VMware Virtualization for Desktop & Server, Application,
  Public & Hybrid Clouds"
[UTM]: https://mac.getutm.app/
  "UTM - Universal Virtual Machine Host for macOS"

## Provisioned software tools

* VirtualBox Guest Additions, [open-vm-tools][], or Hyper-V daemons
* sshd
* doas
* `vagrant` user and its insecure public key
* ntpd enabled

[open-vm-tools]: https://github.com/vmware/open-vm-tools
  "Official repository of VMware open-vm-tools project"

Note that `sudo` is not installed while `doas` is.

VMware desktop provisioning derives X.Org driver names from the selected
driver packages.  Without package overrides, it uses `vmware` for video
and `vmmouse` for input.  The aarch64 variable file selects `scfb` and
`libinput` packages instead.

## How to create a box

### VirtualBox

From the terminal, invoke the following command for VirtualBox provider:

	packer build -only=virtualbox-iso.default freebsd-15.2-minimal.pkr.hcl

You will find a vagrant box file named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64-virtualbox.box` in
the same directory after the command has succeeded.

Then you can add the box named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64` to your box list by
the following command:

	vagrant box add \
		FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64-virtualbox.box \
		--name FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64 \
		--provider virtualbox

VirtualBox build intends to create amd64 box.

### VMware

**VMware build is no longer tested.**

From the terminal, invoke the following command for VMware provider:

	packer build -only=vmware-iso.default freebsd-15.2-minimal.pkr.hcl

You will find a vagrant box file named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64-vmware.box` in the
same directory after the command has succeeded.

Then you can add the box named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64` to your box list by
the following command:

	vagrant box add \
		FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64-vmware.box \
		--name FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64 \
		--provider vmware_desktop

VMware build intends to create amd64 and aarch64 boxes.

### ESXi

**ESXi build is no longer tested.**

In order to build a VM image on ESXi, you need to provide the following
environment variables:

* `ESXI_REMOTE_HOST` - ESXi host name or IP address
* `ESXI_REMOTE_USERNAME` - ESXi login user name
* `ESXI_REMOTE_PASSWORD` - ESXi login password
* `ESXI_REMOTE_DATASTORE` - ESXi datastore name where a VM image will be
  created

You also have to enable SSH on ESXi host.

The following command will build a VM image on your ESXi:

	packer build -only=vmware-iso.esxi freebsd-15.2-minimal.pkr.hcl

(Note that created VM will be unregistered from your Inventory.)

When you create a box on ESXi host version prior to 6.7, you need to
enable VNC on the host and need to disable Packer's VNC over WebSocket
feature by adding `-var esxi_vnc_over_websocket=false` parameter:

	packer build -only=vmware-iso.esxi \
		-var esxi_vnc_over_websocket=false freebsd-15.2-minimal.pkr.hcl

### QEMU/libvirt

From the terminal, invoke the following command for Libvirt provider:

	packer build -only=qemu.default freebsd-15.2-minimal.pkr.hcl

You will find a vagrant box file named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64-libvirt.box` in the
same directory after the command has succeeded.

Then you can add the box named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64` to your box list by
the following command:

	vagrant box add \
		FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64-libvirt.box \
		--name FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64 \
		--provider libvirt

In the `output` directory you will also find a VM image that can be
directly imported to QEMU.

QEMU builds support amd64 guests on amd64 Linux hosts and aarch64
guests on Apple Silicon Macs.  The QEMU CPU model is `host`, so these
configurations require hardware virtualisation rather than
cross-architecture software emulation.

On an Apple Silicon Mac, use the aarch64 variable file:

    packer build -only=qemu.default \
      -var-file=vars-freebsd-15.2-aarch64.pkrvars.hcl \
      freebsd-15.2-minimal.pkr.hcl

This selects HVF acceleration, the `virt` machine, UEFI firmware,
the `ramfb` graphics device, VirtIO SCSI CD-ROM devices, and USB
keyboard and tablet input.  The explicit `cocoa` display selected by
the variable file takes precedence over `qemu_use_default_display`
unless `headless=true`.

The same settings apply to the dwm and Xfce variants, which use the
`scfb` X.Org driver on aarch64 instead of the amd64 VESA driver.  The
RAM framebuffer retains FreeBSD's EFI framebuffer and its memory-mapping
support.  Unlike the Alpine templates, these templates do not select
`virtio-gpu-pci`: FreeBSD's built-in VirtIO GPU driver cannot provide
the framebuffer mapping required by `scfb`.

FreeBSD's installer installs the EFI fallback loader, so no additional
GRUB installation commands are needed.  Before rebooting, the shared
installation script reads the EFI system partition device from
`/etc/fstab` and registers its `/efi/freebsd/loader.efi` as an active
`FreeBSD` firmware entry.  It uses FreeBSD's explicit
`device:/path` syntax to avoid mount-path translation errors inside
the installer's chroot.  This places the installed disk first in
UEFI's `BootOrder`, ahead of the attached installation CD-ROM, and
prints the verbose firmware entries for diagnosis.
The registration is skipped when `/dev/efi` is absent, leaving BIOS
builds unchanged.  A missing partition, missing loader or registration
failure stops the script before rebooting.

The resulting box is
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64-libvirt.box`.
The VM image is also available in
`output/FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64-qemu`.
The box uses the libvirt format, which Vagrant's QEMU provider accepts
directly on Apple Silicon Macs.  No box conversion is required.  Add
the box to Vagrant with:

    vagrant box add \
      FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64-libvirt.box \
      --name FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64 \
      --provider libvirt

In a separate directory for your Vagrant project, initialise and start
the guest with the QEMU provider:

    vagrant init FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64
    vagrant up --provider qemu

The `libvirt` provider name in `vagrant box add` identifies the box
format; `qemu` in `vagrant up` selects the provider that runs the VM.

Vagrant's QEMU provider starts headless by default.  For a local desktop,
add this provider block inside your project's `Vagrant.configure`
block before starting the VM:

    config.vm.provider "qemu" do |qe|
      qe.no_daemonize = true
      qe.other_default = %w(-parallel none -monitor none -vga none)
      qe.extra_qemu_args = [
        "-device", "ramfb",
        "-device", "qemu-xhci",
        "-device", "usb-kbd",
        "-device", "usb-tablet",
        "-display", "cocoa"
      ]
    end

Keep `ramfb` for desktop guests when changing runtime QEMU options;
using `virtio-gpu-pci` reintroduces the `scfb` mapping limitation.

### Hyper-V

From the terminal, invoke the following command for Hyper-V provider:

	packer build -only=hyperv-iso.default freebsd-15.2-minimal.pkr.hcl

You will find a vagrant box file named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64-hyperv.box` in
the same directory after the command has succeeded.

Then you can add the box named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64` to your box list by
the following command:

	vagrant box add \
		FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64-hyperv.box \
		--name FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-amd64 \
		--provider hyperv

Hyper-V build intends to create amd64 box.

### Parallels

From the terminal, invoke the following command for Parallels provider:

	packer build -only=parallels-iso.default \
		-var-file vars-freebsd-15.2-aarch64.pkrvars.hcl \
		freebsd-15.2-minimal.pkr.hcl

You will find a vagrant box file named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64-parallels.box` in the
same directory after the command has succeeded.

Then you can add the box named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64` to your box list
by the following command:

	vagrant box add \
		FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64-parallels.box \
		--name FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64 \
		--provider parallels

Parallels build intends to create aarch64 box on Apple Silicon Mac
host.

### UTM

From the terminal, invoke the following command for UTM provider:

	packer build -only=utm-iso.default \
		-var-file vars-freebsd-15.2-aarch64.pkrvars.hcl \
		freebsd-15.2-minimal.pkr.hcl

You will find a vagrant box file named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64-utm.box` in the
same directory after the command has succeeded.

Then you can add the box named
`FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64` to your box list
by the following command:

	vagrant box add \
		FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64-utm.box \
		--name FreeBSD-15.2-RELEASE-minimal-v15.2.20261215-aarch64 \
		--provider utm

UTM build intends to create aarch64 box on Apple Silicon Mac host.

## Default settings

These default settings are done by the file `Vagrantfile.FreeBSD-13.2+`
which will be included in the box.  Users can override this setting by
users' own `Vagrantfile`s.

### Synced Folder

Because VirtualBox share folder on FreeBSD guest was not supported
until Vagrant 2.2.5, VirtualBox Synced Folder is disabled by default.
You can enable it in your Vagrantfile with Vagrant 2.2.5 or later, or
use other types of synced folders:

* NFS on non-Windows hosts
* RSync on any hosts.

with Vagrant older versions.  SMB synced folder is not supported for
FreeBSD guest.

Because `doas` command is installed in this box instead of `sudo`,
rsync path is set to `doas rsync` for `/vagrant` sync'ed folder by
default.  You still need to add `rsync__rsync_path: "doas rsync"`
option to your sync'ed folder settings when you choose rsync type
sync'ed folder for other locations than `/vagrant`.

### SSH Shell

Because Bash is not the standard shell for FreeBSD, default shell for
non-interactive SSH connection of this box is set to `/bin/sh`.

### Substituting a user during SSH command execution

Because `doas` command is installed in this box instead of `sudo`,
command for SSH command execution in privileged mode is configured to
use `doas`.

## Variants

* `freebsd-15.2-minimal.pkr.hcl` - FreeBSD 15.2-RELEASE
* `freebsd-15.2-dwm.pkr.hcl` - FreeBSD 15.2-RELEASE + [X.Org][] +
  [dwm][] + [dmenu][] + [st][]
* `freebsd-15.2-xfce.pkr.hcl` - FreeBSD 15.2-RELEASE + [Xfce][] +
  [SLiM][]

While `freebsd-15.2-*.pkr.hcl` templates generate amd64 boxes by
default, using `vars-freebsd-15.2-aarch64.pkrvars.hcl` generates
aarch64 boxes:

	packer build -var-file=vars-freebsd-15.2-aarch64.pkrvars.hcl \
		freebsd-15.2-minimal.pkr.hcl

[dmenu]: http://tools.suckless.org/dmenu/ "dmenu | suckless.org tools"
[dwm]: http://dwm.suckless.org/
  "suckless.org dwm - dynamic window manager"
[SLiM]: https://sourceforge.net/projects/slim.berlios/
  "SLiM download | SourceForge.net"
[st]: http://st.suckless.org/ "suckless.org st - simple terminal"
[X.Org]: https://www.x.org/wiki/ "X.Org"
[Xfce]: http://www.xfce.org/ "Xfce Desktop Environment"

## Build parameters

The following parameters can be set at build time by supplying `-var`
or `-var-file` command line options to `packer`:

* `boot_wait` - Override `boot_wait` default setting, which is `10s`.
* `box_version` - Vagrant box version.  Defaults to `15.2.20261215`.
* `disk_size` - Disk size of the creating VM.  Defaults to `51200`
  which means 50GB.
* `esxi_hardware_version` - Virtual hardware version of ESXi box.
  Defaults to `19`.
* `esxi_remote_datastore` - ESXi datastore name where a VM image will
  be created.
* `esxi_remote_host` - ESXi host name or IP address.
* `esxi_remote_password` - ESXi login password.
* `esxi_remote_username` - ESXi login user name.
* `esxi_vnc_over_websocket` - Controls whether or not to use VNC over
  WebSocket feature for ESXi.  Defaults to `true`.  Set to `false` if
  your ESXi host version is prior to 6.7 which supports VNC server.
* `headless` - Launch the virtual machine in headless mode if set to
  `true`.  Defaults to `false`.
* `hyperv_netif` - Network interface for Hyper-V box.  Defaults to
  `hn0`.
* `hyperv_partition` - Disk name for Hyper-V box.  Defaults to `da0`.
* `hyperv_switch_name` - Network switch name for Packer Hyper-V builder.
  Defaults to `Default Switch`.
* `mem_size` - RAM size of the created VM.  Defaults to `1024` which
  means 1GB.
* `num_cpus` - Number of virtual CPUs.  Defaults to `2`.
* `parallels_netif` - Network interface for Parallels box.  Defaults to
  `vtnet0`.
* `parallels_partition` - Disk name for Parallels box.  Defaults to
  `ada0`.
* `qemuargs` - Additional QEMU argument groups.  Defaults to `[]`.
* `qemu_accelerator` - Accelerator for QEMU.  Defaults to `kvm`; the
  aarch64 variable file selects `hvf` for Apple Silicon Macs.
* `qemu_binary` - QEMU binary name.  Defaults to `qemu-system-x86_64`;
  the aarch64 variable file selects `qemu-system-aarch64`.
* `qemu_cdrom_interface` - CD-ROM interface.  Defaults to `null`,
  using the plugin default.  The aarch64 file selects `virtio-scsi`.
* `qemu_display` - Value for `-display` option for QEMU.  Defaults to
  an empty string; the aarch64 file selects `cocoa`.  An explicit
  display takes precedence over `qemu_use_default_display` unless
  `headless=true`.
* `qemu_efi_boot` - Enable UEFI boot.  Defaults to `false`; the
  aarch64 variable file sets this to `true`.
* `qemu_efi_firmware_code` - UEFI firmware code path.  Defaults to
  `null`; the aarch64 file selects
  `/opt/homebrew/share/qemu/edk2-aarch64-code.fd`.
* `qemu_efi_firmware_vars` - UEFI variable-store template path.
  Defaults to `null`; the aarch64 file selects
  `/opt/homebrew/share/qemu/edk2-arm-vars.fd`.
* `qemu_machine_type` - Machine type for QEMU.  Defaults to `pc`; the
  aarch64 variable file selects `virt`.
* `qemu_netif` - Network interface for QEMU box.  Defaults to `vtnet0`.
* `qemu_partition` - Disk name for QEMU box.  Defaults to `vtbd0`.
* `qemu_use_default_display` - Use QEMU's default display when no
  explicit display is configured.  Defaults to `true`; setting this
  to `false` selects the plugin's GTK fallback.  This does not suppress
  the aarch64 file's explicit `cocoa` display.
* `root_password` - Password for `root` user.  Defaults to `vagrant`.
* `ssh_timeout` - SSH timeout to connect this box being created.
  Defaults to `60m`.
* `vagrant_group` - Group name that `vagrant_username` belongs to.
  Defaults to `vagrant`.
* `vagrant_password` - Password for `vagrant_username`.  Defaults to
  `vagrant`.  This is also used for SSH password during build time.
* `vagrant_username` - User name used for runtime.  Vagrant box is set
  for this user.  Defaults to `vagrant`.
  This is also used for SSH user name during build time.
* `virtualbox_netif` - Network interface for VirtualBox box.  Defaults
  to `em0`.
* `virtualbox_partition` - Disk name for VirtualBox box.  Defaults to
  `ada0`.
* `vm_name` - VM name.  This also affects box file name and output
  directory name.  Defaults to `FreeBSD-15.2-RELEASE`.
* `vmware_disk_adapter_type` - Disk adapter type for VMware.  Defaults
  to `scsi`.
* `vmware_hardware_version` - Hardware version for VMware.  Defaults to
  `19`.
* `vmware_netif` - Network interface name for VMware box.  Defaults to
  `em0`.
* `vmware_network_adapter_type` - Network adapter type for VMware.
  Defaults to `e1000`.
* `vmware_partition` - Disk name for VMware box.  Defaults to `da0`.
* `utm_keep_registered` - Set this to true to keep the VM registered
  with UTM after build completion.  Defaults to `false`.
* `utm_partition` - Disk name for UTM box.  Defaults to `vtbd0`.

- - -

Copyright &copy; 2026 Upperstream.
