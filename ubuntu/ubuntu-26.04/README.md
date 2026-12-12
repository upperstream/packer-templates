# Packer templates for Ubuntu 26.04.1 LTS

Templates to create Vagrant boxes for Ubuntu 26.04.1 LTS (amd64 and
arm64).  The box version is `2604.1.20260827`, based on the
[Ubuntu 26.04.1 release][] of 27 August 2026.

[Ubuntu 26.04.1 release]:
  https://discourse.ubuntu.com/t/ubuntu-26-04-1-lts-released/86808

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

### VirtualBox

From the terminal, invoke the following command for VirtualBox provider:

    packer build -only=virtualbox-iso.default ubuntu-26.04-minimal.pkr.hcl

You will find a vagrant box file named
`Ubuntu-26.04.1-minimal-v2604.1.20260827-amd64-virtualbox.box` in the
same directory after the command has succeeded.

Then you can add the box named `Ubuntu-26.04.1-minimal-v2604.1.20260827`
to your box list by the following command:

    vagrant box add Ubuntu-26.04.1-minimal-v2604.1.20260827-amd64-virtualbox.box \
      --name Ubuntu-26.04.1-minimal-v2604.1.20260827 --provider virtualbox

VirtualBox build intends to create amd64 box on amd64 host.

### VMware

From the terminal, invoke the following command for VMware provider:

    packer build -only=vmware-iso.default ubuntu-26.04-minimal.pkr.hcl

You will find a vagrant box file named
`Ubuntu-26.04.1-minimal-v2604.1.20260827-amd64-vmware.box` in the same
directory after the command has succeeded.

Then you can add the box named `Ubuntu-26.04.1-minimal-v2604.1.20260827`
to your box list by the following command:

    vagrant box add Ubuntu-26.04.1-minimal-v2604.1.20260827-amd64-vmware.box \
      --name Ubuntu-26.04.1-minimal-v2604.1.20260827 --provider vmware_desktop

VMware build intends to create amd64 box on amd64 host using VMware
Workstation, or create arm64 box on Apple Silicon Mac host using
VMware Fusion.

### ESXi

In order to build a VM image on ESXi, you need to provide the following
environment variables:

* `ESXI_REMOTE_HOST` - ESXi host name or IP address
* `ESXI_REMOTE_USERNAME` - ESXi login user name
* `ESXI_REMOTE_PASSWORD` - ESXi login password
* `ESXI_REMOTE_DATASTORE` - ESXi datastore name where a VM image will
  be created

You also have to enable SSH and VNC on ESXi host.

The following command will build a VM image on your ESXi:

    packer build -only=vmware-iso.esxi ubuntu-26.04-minimal.pkr.hcl

When you create a box on ESXi host version prior to 6.7, you need to
enable VNC on the host and need to disable Packer's VNC over WebSocket
feature by adding `-var esxi_vnc_over_websocket=false` parameter:

    packer build -only=vmware-iso.esxi -var esxi-vnc-over-websocket=false ubuntu-26.04-minimal.pkr.hcl

### QEMU

#### Linux with KVM/libvirt

From the terminal, invoke the following command for Libvirt provider:

    packer build -only=qemu.default ubuntu-26.04-minimal.pkr.hcl

You will find a vagrant box file named
`Ubuntu-26.04.1-minimal-v2604.1.20260827-amd64-libvirt.box` in the same
directory after the command has succeeded.

Then you can add the box named `Ubuntu-26.04.1-minimal-v2604.1.20260827`
to your box list by the following command:

    vagrant box add Ubuntu-26.04.1-minimal-v2604.1.20260827-amd64-libvirt.box \
      --name Ubuntu-26.04.1-minimal-v2604.1.20260827 --provider libvirt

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

    packer init ubuntu-26.04-minimal.pkr.hcl
    packer build -only=qemu.default \
      -var-file=vars-ubuntu-26.04-arm64.pkrvars.hcl \
      ubuntu-26.04-minimal.pkr.hcl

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
`Ubuntu-26.04.1-minimal-v2604.1.20260827-arm64-libvirt.box`.  The
`libvirt` suffix describes the box format, not a requirement to run a
libvirt daemon on macOS.  The `vagrant-qemu` provider accepts this
format directly:

    vagrant plugin install vagrant-qemu
    box=Ubuntu-26.04.1-minimal-v2604.1.20260827
    vagrant box add "$box-arm64-libvirt.box" --name "$box" --provider libvirt
    vagrant init "$box"
    vagrant up --provider qemu

The retained QCOW2 disk is also available at
`output/Ubuntu-26.04.1-minimal-v2604.1.20260827-arm64-qemu/Ubuntu-26.04.1-minimal`.

The Vagrant QEMU provider defaults to headless operation; for a
graphical desktop, set its `other_default` arguments to
`["-parallel", "none", "-monitor", "none", "-display", "cocoa", "-vga", "none"]`
and include `virtio-gpu-pci`, `qemu-xhci`, `usb-kbd` and `usb-tablet`
devices in its `extra_qemu_args`.  These runtime settings are separate
from Packer's `qemuargs`.

### Hyper-V

From the terminal, invoke the following command for Hyper-V provider:

    packer build -only=hyperv-iso.default ubuntu-26.04-minimal.pkr.hcl

You will find a vagrant box file named
`Ubuntu-26.04.1-minimal-v2604.1.20260827-amd64-hyperv.box` in the same
directory after the command has succeeded.

Then you can add the box named `Ubuntu-26.04.1-minimal-v2604.1.20260827`
to your box list by the following command:

    vagrant box add Ubuntu-26.04.1-minimal-v2604.1.20260827-amd64-hyperv.box \
      --name Ubuntu-26.04.1-minimal-v2604.1.20260827 --provider hyperv

Hyper-V build intends to create amd64 box on Windows host.

### Parallels

From the terminal, invoke the following command for Parallels provider:

    packer build -only=parallels-iso.default \
      -var-file vars-ubuntu-26.04-arm64.pkrvars.hcl ubuntu-26.04-minimal.pkr.hcl

You will find a vagrant box file named
`Ubuntu-26.04.1-minimal-v2604.1.20260827-arm64-parallels.box`
in the same directory after the command has succeeded.

Then you can add the box named `Ubuntu-26.04.1-minimal-v2604.1.20260827`
to your box list by the following command:

    vagrant box add Ubuntu-26.04.1-minimal-v2604.1.20260827-arm64-parallels.box \
      --name Ubuntu-26.04.1-minimal-v2604.1.20260827 --provider parallels

Parallels build intends to create arm64 box on Apple Silicon Mac host.

## Variants

* `ubuntu-26.04-minimal.pkr.hcl` - Ubuntu Server 26.04.1 LTS
* `ubuntu-26.04-dwm.pkr.hcl` - Ubuntu 26.04.1 LTS + [X.org][],
  [dwm][], [suckless][] tools, [ARandR][], and [xrdp][].
* `ubuntu-26.04-lxqt.pkr.hcl` - Ubuntu 26.04.1 LTS + [LXQt][]
* `ubuntu-26.04-xfce.pkr.hcl` - Ubuntu 26.04.1 LTS + [Xfce][]

[ARandR]: https://christian.amsuess.com/tools/arandr/
    "ARandR: Another XRandR GUI"
[dwm]: https://dwm.suckless.org/ "dwm - dynamic window manager"
[LXQt]: https://lxqt-project.org/ "LXQt - The Lightweight Qt Desktop
    Environment"
[suckless]: http://suckless.org/ "suckless.org software that sucks less"
[X.org]: https://www.x.org/wiki/ "X.Org"
[Xfce]: https://xfce.org/ "Xfce Desktop Environment"
[xrdp]: http://www.xrdp.org/ "xrdp"

## Installer ISO images

The `ubuntu-26.04-*.pkr.hcl` templates use
`ubuntu-26.04.1-live-server-amd64.iso` to create amd64 boxes by
default.  Using `vars-ubuntu-26.04-arm64.pkrvars.hcl` creates arm64
boxes with `ubuntu-26.04.1-live-server-arm64.iso`:

    packer build -var-file=vars-ubuntu-26.04-arm64.pkrvars.hcl ubuntu-26.04-minimal.pkr.hcl

## Build parameters

The following parameters can be set at build time by supplying `-var`
or `-var-file` command line options to `packer`:

* `archive_mirror` - URL to download packages from.  Default value is
  `http://archive.ubuntu.com/ubuntu`.
* `boot_wait` - Override `boot_wait` default setting, which is `10s`.
* `disk_size` - Disk size of the created box.  Defaults to `51200`,
  which means 50GB.
* `esxi_boot_mode` - Boot mode for ESXi box.  Defaults to `efi`.
* `esxi_guest_os_type` - Guest OS type of ESXi box.  Defaults to
  `ubuntu-64`.  Change to `other5xlinux-64` or `other5xlinux` if you
  want to use USB 3.1 controller with this box.
* `esxi_hardware_version` - Virtual hardware version of ESXi box.
  Defaults to `19`.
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
  minimal variant; or `4096` for `dwm`; or `6144` for `lxqt` and `xfce`
  variants.
* `num_cpus` - The number of virtual CPUs.  Defaults to 2.
* `parallels_boot_mode` - Boot mode for Parallels box.  Defaults to
  `efi`.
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
  Defaults to a VirtIO serial controller for minimal, or `[]` for
  desktop variants.  The arm64 variable file replaces these defaults
  with graphics, USB input and a SCSI CD-ROM attached to the plugin's
  `cdrom0` drive.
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
