# Packer templates for Ubuntu 26.10

Templates to create Vagrant boxes for Ubuntu 26.10 (amd64 and
arm64).  The box version is `2610.0.20261015`, based on the
[Ubuntu 26.10 release][] of 15 October 2026.  Ubuntu 26.10
is a non-LTS (interim) release, codenamed Stonking Stingray.

[Ubuntu 26.10 release]:
  https://canonical.com/blog/canonical-releases-ubuntu-26-10-stonking-stingray

## Prerequisites

* [Packer][] v1.10+
* [Vagrant][] v2.4+
* [VirtualBox][] v7.2+
* [VMware][] Workstation v17.0+ / VMware Fusion v13.0+
* [ESXi][] (vSphere Hypervisor) v7.0+
* [QEMU][] version 4.2+ / [libvirt][] 6.0+ on Linux, or Homebrew QEMU
  on an Apple Silicon Mac
* [Hyper-V][] on Windows 10
* [Parallels][] Desktop 18+
* [UTM][] 4.5, 4.6 or 4.7 on macOS, with `utmctl` on `PATH` and
  permission for Packer to automate UTM

[ESXi]: http://www.vmware.com/products/vsphere-hypervisor
  "Free VMware vSphere Hypervisor, Free Virtualization (ESXi)"
[Hyper-V]:
  https://docs.microsoft.com/en-us/virtualization/hyper-v-on-windows/about/
  "Introduction to Hyper-V on Windows 10 | Microsoft Docs"
[libvirt]: https://libvirt.org/ "libvirt: The virtualization API"
[Packer]: https://www.packer.io/ "Packer by HashiCorp"
[Parallels]: https://www.parallels.com/products/desktop/
  "Run Windows on Mac - Parallels Desktop 18 Virtual Machine for Mac"
[QEMU]: https://www.qemu.org/ "QEMU"
[UTM]: https://mac.getutm.app/ "UTM virtual machines for macOS"
[Vagrant]: https://www.vagrantup.com/ "Vagrant"
[VirtualBox]: https://www.virtualbox.org/ "Oracle VM VirtualBox"
[VMware]: http://www.vmware.com/
  "VMware Virtualization for Desktop & Server, Application, Public
  & Hybrid Clouds"

## Provisioned software tools

* VirtualBox Guest Additions, [open-vm-tools][], or Parallels Tools
* sshd
* sudo
* `vagrant` user and its insecure public key

[open-vm-tools]: https://github.com/vmware/open-vm-tools
    "Official repository of VMware open-vm-tools project"

## How to create a box

Run commands from this directory.  Initialise plugins for the selected
variant before building:

    packer init ubuntu-26.10-minimal.pkr.hcl

The VMware plugin is constrained to 1.x because 2.x removes the
legacy ESXi builder fields used by these templates.

### VirtualBox

From the terminal, invoke the following command for VirtualBox provider:

    packer build -only=virtualbox-iso.default ubuntu-26.10-minimal.pkr.hcl

You will find a vagrant box file named
`Ubuntu-26.10-minimal-v2610.0.20261015-amd64-virtualbox.box` in the
same directory after the command has succeeded.

Then you can add the box named `Ubuntu-26.10-minimal-v2610.0.20261015`
to your box list by the following command:

    vagrant box add Ubuntu-26.10-minimal-v2610.0.20261015-amd64-virtualbox.box \
      --name Ubuntu-26.10-minimal-v2610.0.20261015 --provider virtualbox

VirtualBox build intends to create amd64 box on amd64 host.

### VMware

**VMware build is not tested.**

From the terminal, invoke the following command for VMware provider:

    packer build -only=vmware-iso.default ubuntu-26.10-minimal.pkr.hcl

You will find a vagrant box file named
`Ubuntu-26.10-minimal-v2610.0.20261015-amd64-vmware.box` in the same
directory after the command has succeeded.

Then you can add the box named `Ubuntu-26.10-minimal-v2610.0.20261015`
to your box list by the following command:

    vagrant box add Ubuntu-26.10-minimal-v2610.0.20261015-amd64-vmware.box \
      --name Ubuntu-26.10-minimal-v2610.0.20261015 --provider vmware_desktop

VMware build intends to create amd64 box on amd64 host using VMware
Workstation, or create arm64 box on Apple Silicon Mac host using
VMware Fusion.

### ESXi

**ESXi build is not tested.**

In order to build a VM image on ESXi, you need to provide the following
environment variables:

* `ESXI_REMOTE_HOST` - ESXi host name or IP address
* `ESXI_REMOTE_USERNAME` - ESXi login user name
* `ESXI_REMOTE_PASSWORD` - ESXi login password
* `ESXI_REMOTE_DATASTORE` - ESXi datastore name where a VM image will
  be created

You also have to enable SSH and VNC on ESXi host.

The following command will build a VM image on your ESXi:

    packer build -only=vmware-iso.esxi ubuntu-26.10-minimal.pkr.hcl

TLS certificate verification is enabled by default for ESXi HTTPS and
secure WebSocket connections.  If your ESXi host uses a
self-signed certificate that is not trusted locally, explicitly opt in
to skipping verification:

    packer build -only=vmware-iso.esxi \
      -var esxi_insecure_connection=true ubuntu-26.10-minimal.pkr.hcl

This bypass weakens TLS security and does not affect SSH.  Prefer a
trusted certificate and leave `esxi_insecure_connection=false`.

When you create a box on ESXi host version prior to 6.7, you need to
enable VNC on the host and need to disable Packer's VNC over WebSocket
feature by adding `-var esxi_vnc_over_websocket=false` parameter:

    packer build -only=vmware-iso.esxi -var esxi_vnc_over_websocket=false ubuntu-26.10-minimal.pkr.hcl

### QEMU

#### Linux with KVM/libvirt

From the terminal, invoke the following command for Libvirt provider:

    packer build -only=qemu.default ubuntu-26.10-minimal.pkr.hcl

You will find a vagrant box file named
`Ubuntu-26.10-minimal-v2610.0.20261015-amd64-libvirt.box` in the same
directory after the command has succeeded.

Then you can add the box named `Ubuntu-26.10-minimal-v2610.0.20261015`
to your box list by the following command:

    vagrant box add Ubuntu-26.10-minimal-v2610.0.20261015-amd64-libvirt.box \
      --name Ubuntu-26.10-minimal-v2610.0.20261015 --provider libvirt

In the `output` directory you will also find a VM image that can be
directly imported to QEMU.

The guest agent starts during provisioning only if QEMU provides its
VirtIO channel.  Otherwise, udev starts it when the runtime host
provides the channel; see
[QEMU guest agent](../README.md#qemu-guest-agent).

The default QEMU settings create an amd64 box on an amd64 Linux host
with KVM acceleration.

#### Apple Silicon with HVF

Install QEMU on macOS using Homebrew:

    brew install qemu

Use the arm64 variable file to select the AArch64 emulator, HVF
hardware acceleration, the `virt` machine, the host CPU and UEFI
firmware.  It also configures a Cocoa display, VirtIO graphics, USB
keyboard and tablet input, and a VirtIO SCSI CD-ROM:

    packer init ubuntu-26.10-minimal.pkr.hcl
    packer build -only=qemu.default \
      -var-file=vars-ubuntu-26.10-arm64.pkrvars.hcl \
      ubuntu-26.10-minimal.pkr.hcl

For desktop variants, replace `minimal` in the template filename with
`dwm`, `lxqt` or `xfce`.

The firmware defaults are
`/opt/homebrew/share/qemu/edk2-aarch64-code.fd` and
`/opt/homebrew/share/qemu/edk2-arm-vars.fd`.  Override
`qemu_efi_firmware_code` and `qemu_efi_firmware_vars` if your QEMU
installation uses different paths.  Packer copies the variable-store
template into the output directory rather than modifying the original.
Use `-var headless=true` to build without the Cocoa window.
If keystrokes arrive before the GRUB menu on a slower host, increase
the boot delay with `-var boot_wait=30s`.

The resulting box is named
`Ubuntu-26.10-minimal-v2610.0.20261015-arm64-libvirt.box`.  The
`libvirt` suffix describes the box format, not a requirement to run a
libvirt daemon on macOS.  The `vagrant-qemu` provider accepts this
format directly:

    vagrant plugin install vagrant-qemu
    box=Ubuntu-26.10-minimal-v2610.0.20261015
    vagrant box add "$box-arm64-libvirt.box" --name "$box" --provider libvirt
    vagrant init "$box"
    vagrant up --provider qemu

The retained QCOW2 disk is also available at
`output/Ubuntu-26.10-minimal-v2610.0.20261015-arm64-qemu/Ubuntu-26.10-minimal-v2610.0.20261015-arm64`.

The Vagrant QEMU provider defaults to headless operation; for a
graphical desktop, set its `other_default` arguments to
`["-parallel", "none", "-monitor", "none", "-display", "cocoa", "-vga", "none"]`
and include `virtio-gpu-pci`, `qemu-xhci`, `usb-kbd` and `usb-tablet`
devices in its `extra_qemu_args`.  These runtime settings are separate
from Packer's `qemuargs`.

### Hyper-V

From the terminal, invoke the following command for Hyper-V provider:

    packer build -only=hyperv-iso.default ubuntu-26.10-minimal.pkr.hcl

You will find a vagrant box file named
`Ubuntu-26.10-minimal-v2610.0.20261015-amd64-hyperv.box` in the same
directory after the command has succeeded.

Then you can add the box named `Ubuntu-26.10-minimal-v2610.0.20261015`
to your box list by the following command:

    vagrant box add Ubuntu-26.10-minimal-v2610.0.20261015-amd64-hyperv.box \
      --name Ubuntu-26.10-minimal-v2610.0.20261015 --provider hyperv

Hyper-V build intends to create amd64 box on Windows host.

### Parallels

From the terminal, invoke the following command for Parallels provider:

    packer build -only=parallels-iso.default \
      -var-file vars-ubuntu-26.10-arm64.pkrvars.hcl ubuntu-26.10-minimal.pkr.hcl

You will find a vagrant box file named
`Ubuntu-26.10-minimal-v2610.0.20261015-arm64-parallels.box`
in the same directory after the command has succeeded.

Then you can add the box named `Ubuntu-26.10-minimal-v2610.0.20261015`
to your box list by the following command:

    vagrant box add Ubuntu-26.10-minimal-v2610.0.20261015-arm64-parallels.box \
      --name Ubuntu-26.10-minimal-v2610.0.20261015 --provider parallels

Parallels build intends to create arm64 box on Apple Silicon Mac host.

### UTM

On an Apple Silicon Mac, run:

    packer build -only=utm-iso.default \
      -var-file=vars-ubuntu-26.10-arm64.pkrvars.hcl \
      ubuntu-26.10-minimal.pkr.hcl

The result is
`Ubuntu-26.10-minimal-v2610.0.20261015-arm64-utm.box`.  Import it with
Vagrant's UTM provider:

    vagrant plugin install vagrant-utm
    vagrant box add Ubuntu-26.10-minimal-v2610.0.20261015-arm64-utm.box \
      --name Ubuntu-26.10-minimal-v2610.0.20261015 --provider utm
    vagrant init Ubuntu-26.10-minimal-v2610.0.20261015
    vagrant up --provider utm

UTM uses UEFI and DHCP on both `eth0` and `eth1`, including the
interface used for SSH forwarding.  Set `utm_keep_registered=true`
to retain the built VM in UTM; the default removes its registration.

## Variants

* `ubuntu-26.10-minimal.pkr.hcl` - Ubuntu Server 26.10
* `ubuntu-26.10-dwm.pkr.hcl` - Ubuntu 26.10 + [X.org][],
  [dwm][], [suckless][] tools and [ARandR][].
* `ubuntu-26.10-lxqt.pkr.hcl` - Ubuntu 26.10 + [LXQt][]
* `ubuntu-26.10-xfce.pkr.hcl` - Ubuntu 26.10 + [Xfce][]

[ARandR]: https://christian.amsuess.com/tools/arandr/
    "ARandR: Another XRandR GUI"
[dwm]: https://dwm.suckless.org/ "dwm - dynamic window manager"
[LXQt]: https://lxqt-project.org/ "LXQt - The Lightweight Qt Desktop
    Environment"
[suckless]: http://suckless.org/ "suckless.org software that sucks less"
[X.org]: https://www.x.org/wiki/ "X.Org"
[Xfce]: https://xfce.org/ "Xfce Desktop Environment"

### Package versions

Exact package pins are checked against the Stonking release, updates
and security archives for both amd64 and arm64:

* QEMU guest agent: `1:11.0.3+ds-2ubuntu2.1`
* VMware desktop tools: `2:13.0.10-1ubuntu6`
* dwm: `6.8-1`
* stterm: `0.9.3-2`
* suckless-tools: `49-1`
* ARandR: `0.1.11-2build1`
* X.Org: `1:7.7+26ubuntu2`

LXQt and Xfce use unpinned Ubuntu packages.  VirtualBox builds are
amd64-only because Ubuntu does not supply its guest packages for
arm64.

## Installer ISO images

The `ubuntu-26.10-*.pkr.hcl` templates use
`ubuntu-26.10-live-server-amd64.iso` to create amd64 boxes by
default.  Using `vars-ubuntu-26.10-arm64.pkrvars.hcl` creates arm64
boxes with `ubuntu-26.10-live-server-arm64.iso`:

    packer build -var-file=vars-ubuntu-26.10-arm64.pkrvars.hcl ubuntu-26.10-minimal.pkr.hcl

The non-LTS server ISO filenames contain `26.10`, not `26.10.1`.
The official download and checksum locations are:

* amd64: <https://releases.ubuntu.com/26.10/>
* arm64: <https://cdimages.ubuntu.com/ubuntu/releases/26.10/release/>

The templates try an explicit `iso_url`, then `iso/<iso_name>`, then
the official URL for the selected architecture.  Each architecture
uses the `SHA256SUMS` manifest in its own download directory.

## Build parameters

The following parameters can be set at build time by supplying `-var`
or `-var-file` command line options to `packer`:

* `archive_mirror` - URL to download packages from.  Default value is
  `http://archive.ubuntu.com/ubuntu`.
* `boot_command_prefix` - Additional installer keystrokes.  Defaults
  to empty; the arm64 variable file supplies its GRUB cursor offset.
* `box_version` - Vagrant box version.  Defaults to `2610.0.20261015`.
* `cpu` - Guest architecture.  Defaults to `amd64`; the arm64 variable
  file selects `arm64`.
* `iso_checksum` - SHA256 checksum or `file:` checksum manifest URL.
* `iso_name` - Installer filename.  Defaults to
  `ubuntu-26.10-live-server-amd64.iso`.
* `iso_url` - Optional installer URL or local path, tried first.
* `os_version` - Ubuntu release used in ISO URLs.  Defaults to `26.10`.
* `release` - Media directory on the arm64 download server.  Defaults
  to `release`.
* `boot_wait` - Override `boot_wait` default setting, which is `10s`.
* `disk_size` - Disk size of the created box.  Defaults to `51200`,
  which means 50GB.
* `esxi_boot_mode` - Boot mode for ESXi box.  Defaults to `efi`.
* `esxi_guest_os_type` - Guest OS type of ESXi box.  Defaults to
  `ubuntu-64`.  Change to `other5xlinux-64` or `other5xlinux` if you
  want to use USB 3.1 controller with this box.
* `esxi_hardware_version` - Virtual hardware version of ESXi box.
  Defaults to `19`.
* `esxi_insecure_connection` - Boolean opt-in to skip ESXi TLS
  certificate verification.  Defaults to `false`; enable only when
  accepting the risk of an untrusted certificate.
* `esxi_remote_datastore` - ESXi datastore name to create this box in.
* `esxi_remote_host` - Remote host name of the ESXi server to create
  this box on.
* `esxi_remote_password` - SSH password for the ESXi server to create
  this box.
* `esxi_remote_username` - SSH username for the ESXi server to create
  this box.
* `esxi_vhv_enabled` - Instruct whether nested virtualisation is
  enabled for ESXi box.  Defaults to `false`.
* `esxi_vnc_over_websocket` - Controls whether or not to use VNC over
  WebSocket feature for ESXi.  Defaults to `true`.  Set to `false` if
  your ESXi host version is prior to 6.7 which supports VNC server.
* `headless` - Launch the virtual machine in headless mode if set to
  `true`.  Defaults to `false`.
* `hyperv_boot_mode` - Boot mode for Hyper-V VM, `bios` or `efi`.
  Defaults to `efi`.
* `hyperv_switch_name` - Network switch name on Packer Hyper-V builder.
  Default value is `Default Switch`.
* `mem_size` - RAM size of the created box.  Defaults to `2048` for
  minimal variant; or `4096` for `dwm`; or `4196` for `lxqt` and `xfce`
  variants.
* `num_cpus` - The number of virtual CPUs.  Defaults to 2.
* `parallels_boot_mode` - Boot mode for Parallels box.  Defaults to
  `efi`.
* `parallels_tools_flavor` - Parallels Tools ISO flavour.  Defaults
  to `lin`; the arm64 variable file selects `lin-arm`.
* `qemu_accelerator` - QEMU accelerator.  Defaults to `kvm`; the arm64
  variable file selects `hvf` for macOS.
* `qemu_binary` - QEMU executable.  Defaults to `qemu-system-x86_64`;
  the arm64 variable file selects `qemu-system-aarch64`.
* `qemu_boot_mode` - Installer boot keystrokes, `bios` or `efi`.
  Defaults to `efi`.  This does not enable UEFI firmware by itself.
* `qemu_cdrom_interface` - CD-ROM interface.  Defaults to the plugin's
  choice; the arm64 variable file selects `virtio-scsi`.
* `qemu_cpu_model` - CPU model.  Defaults to the plugin's choice;
  the arm64 variable file selects `host` for HVF.
* `qemu_display` - What QEMU `-display` option to use.  Defaults to an
  empty string; the arm64 variable file selects `cocoa`.
* `qemu_efi_boot` - Enable UEFI firmware.  Defaults to `false` to
  preserve the existing amd64 build; the arm64 variable file enables
  it.  Use `qemu_boot_mode=efi` for UEFI installer keystrokes.
* `qemu_efi_firmware_code` - UEFI firmware code path.  Defaults to the
  plugin's choice; the arm64 variable file uses Homebrew's
  `edk2-aarch64-code.fd`.
* `qemu_efi_firmware_vars` - UEFI variable-store template path.
  Defaults to unset; the arm64 variable file uses Homebrew's
  `edk2-arm-vars.fd`.
* `qemu_machine_type` - Machine type.  Defaults to `pc`; the arm64
  variable file selects `virt`.
* `qemu_use_default_display` - Determines to pass a `-display` option
  to QEMU or not.  Defaults to `true`.  An explicit `qemu_display`
  takes precedence unless `headless` is enabled.
* `qemuargs` - Additional QEMU arguments as a list of option lists.
  Defaults to a VirtIO serial controller for all variants.
  The arm64 variable file replaces this default
  with graphics, USB input and a SCSI CD-ROM attached to the plugin's
  `cdrom0` drive.
* `ssh_username` - Packer SSH login.  Defaults to `vagrant`.
* `ssh_password` - Packer SSH password.  Defaults to `vagrant`.
* `ssh_timeout` - Installation and SSH connection timeout.  Defaults
  to `60m`.
* `utm_keep_registered` - Keep the completed VM registered in UTM.
  Defaults to `false`.
* `vagrant_password` - Password for `vagrant_username`.  Defaults to
  `vagrant`.
* `vagrant_ssh_public_key` - SSH public key for Vagrant user.  Defaults
  to the public key for the Vagrant insecure private key.
* `vagrant_username` - User name used for run time.  Vagrant box is set
  for this user.  Default value is `vagrant`.
* `virtualbox_boot_mode` - Boot mode for VirtualBox box.  Defaults to
  `efi`.
* `vm_name` - VM name of the box being created.  If this value is not
  given, VM name will be determined based on Ubuntu version, CPU name,
  and variant name.
* `virtualbox_version` - Target VirtualBox version.  Defaults to
  `7.2.8`; guest additions are installed from Ubuntu packages.
* `vm_name_base` - Base name for VMs.  Defaults to `Ubuntu-26.10`;
  the variant, box version and architecture are appended.  Output
  paths append the builder name to the full VM name.
* `vmware_guest_os_type` - VMware guest type.  Defaults to `ubuntu-64`;
  the arm64 variable file selects `arm-ubuntu-64`.
* `vmware_svga_autodetect` - VMware graphics autodetection.  Defaults
  to `TRUE`.
* `vmware_usb_xhci_present` - VMware USB xHCI controller.  Defaults
  to `TRUE`.
* `vmware_boot_mode` - Boot mode for VMware box.  Defaults to `efi`.
* `vmware_cdrom_adapter_type` - CD-ROM adapter type for VMware box.
  Defaults to `ide`.
* `vmware_disk_adapter_type` - Disk adapter type for VMware box.
  Defaults to `scsi`.
* `vmware_hardware_version` - Virtual hardware version of VMware box.
  Defaults to `13`.
* `vmware_network` - Network type of VMware box.  Defaults to `nat`.
* `vmware_network_adapter_type` - Network adapter type of VMware box.
  Defaults to `e1000`.
* `vmware_vhv_enabled` - Instruct whether nested virtualisation is
  enabled for VMware box.  Defaults to `false`.

- - -

Copyright &copy; 2026 Upperstream.
