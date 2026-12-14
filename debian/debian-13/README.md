# Packer templates for Debian 13.8

Templates to create Vagrant boxes for Debian 13.8 (amd64 and arm64).

The box version is `13.8.20261121`.  The Docker variant pins
`docker.io` to `26.1.5+dfsg1-9+deb13u1`, and the dwm and desktop
variants pin `xrdp` to `0.10.1-3.1+deb13u2`.

## Prerequisites

* [Packer][] v1.10+
* [Vagrant][] v2.4+
* [VirtualBox][] v7.2+
* [VMware][] Workstation v17.0+ / VMware Fusion v13.0+
* [ESXi][] (vSphere Hypervisor) v7.0+
* [QEMU][] version 4.2+ / [libvirt][] 6.0+ on Linux, or Homebrew QEMU
  on an Apple Silicon Mac; [vagrant-qemu][] for Vagrant usage on macOS
* [Hyper-V][] on Windows 10
* [Parallels][] Desktop 18+
* [UTM][] on macOS, with [packer-plugin-utm][] v4.0.0+ and
  [vagrant-utm][] for Vagrant usage

[ESXi]: http://www.vmware.com/products/vsphere-hypervisor
    "Free VMware vSphere Hypervisor, Free Virtualization (ESXi)"
[Hyper-V]: https://docs.microsoft.com/en-us/virtualization/hyper-v-on-windows/about/
    "Introduction to Hyper-V on Windows 10"
[libvirt]: https://libvirt.org/ "libvirt: The virtualization API"
[Packer]: https://www.packer.io/ "Packer by HashiCorp"
[Parallels]: https://www.parallels.com/ "Run Windows on Mac - Parallels Desktop"
[QEMU]: https://www.qemu.org/ "QEMU"
[vagrant-qemu]: https://github.com/ppggff/vagrant-qemu
    "Vagrant provider for QEMU"
[UTM]: https://mac.getutm.app/ "UTM"
[packer-plugin-utm]: https://github.com/naveenrajm7/packer-plugin-utm
    "Packer plugin for UTM"
[vagrant-utm]: https://github.com/naveenrajm7/vagrant_utm
    "Vagrant provider for UTM"
[Vagrant]: https://developer.hashicorp.com/vagrant
    "Vagrant | HashiCorp Developer"
[VirtualBox]: https://www.virtualbox.org/ "Oracle VM VirtualBox"
[VMware]: http://www.vmware.com/ "VMware Virtualization for Desktop & Server, Application, Public & Hybrid Clouds"

## Provisioned software tools

* VirtualBox Guest Additions, [open-vm-tools][], or Parallels Tools
* sshd
* QEMU guest agent for UTM builds
* sudo
* `vagrant` user and its insecure public key

[open-vm-tools]: https://github.com/vmware/open-vm-tools
    "Official repository of VMware open-vm-tools project"

## How to create a box

### VirtualBox

From the terminal, invoke the following command for VirtualBox provider:

    packer build -only=virtualbox-iso.default debian-13-minimal.pkr.hcl

You will find a vagrant box file named
`Debian-13-minimal-v13.8.20261121-amd64-virtualbox.box` in the
same directory after the command has succeeded.

Then you can add the box named `Debian-13-minimal-v13.8.20261121-amd64`
to your box list by the following command:

    vagrant box add Debian-13-minimal-v13.8.20261121-amd64-virtualbox.box \
      --name Debian-13-minimal-v13.8.20261121-amd64 --provider virtualbox

VirtualBox build intends to create amd64 box on amd64 host.

### VMware

**VMware build is no longer tested!!!**

From the terminal, invoke the following command for VMware provider:

    packer build -only=vmware-iso.default debian-13-minimal.pkr.hcl

You will find a vagrant box file named
`Debian-13-minimal-v13.8.20261121-amd64-vmware.box` in the same
directory after the command has succeeded.

Then you can add the box named `Debian-13-minimal-v13.8.20261121-amd64`
to your box list by the following command:

    vagrant box add Debian-13-minimal-v13.8.20261121-amd64-vmware.box \
      --name Debian-13-minimal-v13.8.20261121-amd64 \
      --provider vmware_desktop

VMware build intends to create amd64 box on amd64 host
using VMware Workstation, or create arm64 box on Apple Silicon Mac
host using VMware Fusion.

### ESXi
**ESXi build is no longer tested!!!**

In order to build a VM image on ESXi, you need to provide the following
environment variables:

* `ESXI_REMOTE_HOST` - ESXi host name or IP address
* `ESXI_REMOTE_USERNAME` - ESXi login user name
* `ESXI_REMOTE_PASSWORD` - ESXi login password
* `ESXI_REMOTE_DATASTORE` - ESXi datastore name where a VM image will
  be created

The following command will build a VM image on your ESXi:

    packer build -only=vmware-iso.esxi debian-13-minimal.pkr.hcl

When you create a box on ESXi host version prior to 6.7, you need to
enable VNC on the host and need to disable Packer's VNC over WebSocket
feature by adding `-var esxi_vnc_over_websocket=false` parameter:

    packer build -only=vmware-iso.esxi -var esxi-vnc-over-websocket=false debian-13-minimal.pkr.hcl

### QEMU

#### Linux with KVM/libvirt

From the terminal, invoke the following command for Libvirt provider:

    packer build -only=qemu.default debian-13-minimal.pkr.hcl

You will find a vagrant box file named
`Debian-13-minimal-v13.8.20261121-amd64-libvirt.box` in the same
directory after the command has succeeded.

Then you can add the box named `Debian-13-minimal-v13.8.20261121-amd64`
to your box list by the following command:

    vagrant box add Debian-13-minimal-v13.8.20261121-amd64-libvirt.box \
      --name Debian-13-minimal-v13.8.20261121-amd64 --provider libvirt

In the `output` directory you will also find a VM image that can be
directly imported to QEMU.

The default QEMU settings create an amd64 box on an amd64 Linux host
with KVM acceleration.

#### Apple Silicon with HVF

Install QEMU on macOS using Homebrew:

    brew install qemu

All four variants support native arm64 builds.  Each arm64 installer
variable file selects the AArch64 emulator, HVF acceleration, the
`virt` machine, the host CPU and UEFI firmware.  It also configures a
Cocoa display, VirtIO graphics, USB keyboard and tablet input, and a
VirtIO SCSI CD-ROM:

    packer init debian-13-minimal.pkr.hcl
    packer build -only=qemu.default \
      -var-file=vars-debian-13-arm64-netinst.pkrvars.hcl \
      debian-13-minimal.pkr.hcl

Replace `minimal` in the template filename with `docker`, `dwm` or
`desktop` to build another variant.  The arm64 mini and DVD variable
files select the same QEMU settings with different installation media.

The firmware defaults are
`/opt/homebrew/share/qemu/edk2-aarch64-code.fd` and
`/opt/homebrew/share/qemu/edk2-arm-vars.fd`.  Override
`qemu_efi_firmware_code` and `qemu_efi_firmware_vars` if your QEMU
installation uses different paths.  Packer copies the variable-store
template into the output directory rather than modifying the original.
Use `-var headless=true` to build without the Cocoa window.  Increase
`boot_wait` if keystrokes arrive before the GRUB menu on a slower host.

The resulting box is named
`Debian-13-minimal-v13.8.20261121-arm64-libvirt.box`.  The `libvirt`
suffix describes the box format, not a requirement to run a libvirt
daemon on macOS.  The Vagrant QEMU provider accepts it directly:

    vagrant plugin install vagrant-qemu
    box=Debian-13-minimal-v13.8.20261121-arm64
    vagrant box add "$box-libvirt.box" --name "$box" --provider libvirt
    vagrant init "$box"
    vagrant up --provider qemu

The retained QCOW2 disk is also available at
`output/Debian-13-minimal-v13.8.20261121-arm64-qemu/Debian-13-minimal-v13.8.20261121-arm64`.

The Vagrant QEMU provider defaults to headless operation.  For a
graphical desktop, set its `other_default` arguments to
`["-parallel", "none", "-monitor", "none", "-display", "cocoa", "-vga", "none"]`
and include `virtio-gpu-pci`, `qemu-xhci`, `usb-kbd` and `usb-tablet`
devices in its `extra_qemu_args`.  These runtime settings are separate
from Packer's `qemuargs`.

### Hyper-V

From the terminal, invoke the following command for Hyper-V provider:

    packer build -only=hyperv-iso.default debian-13-minimal.pkr.hcl

You will find a vagrant box file named
`Debian-13-minimal-v13.8.20261121-amd64-hyperv.box` in the same
directory after the command has succeeded.

Then you can add the box named `Debian-13-minimal-v13.8.20261121-amd64`
to your box list by the following command:

    vagrant box add Debian-13-minimal-v13.8.20261121-amd64-hyperv.box \
      --name Debian-13-minimal-v13.8.20261121-amd64 --provider hyperv

Hyper-V build intends to create amd64 box on Windows host.

### Parallels

From the terminal, invoke the following command for Parallels provider:

    packer build -only=parallels-iso.default debian-13-minimal.pkr.hcl

You will find a vagrant box file named
`Debian-13-minimal-v13.8.20261121-arm64-parallels.box` in the same
directory after the command has succeeded.

Then you can add the box named `Debian-13-minimal-v13.8.20261121-arm64`
to your box list by the following command:

    vagrant box add Debian-13-minimal-v13.8.20261121-arm64-parallels.box \
      --name Debian-13-minimal-v13.8.20261121-arm64 --provider parallels

Parallels build intends to create arm64 box on Apple Silicon Mac host.

### UTM

Use a UTM version supported by the Packer plugin.  Plugin v4.0.0
supports UTM 4.5, 4.6 and 4.7.  Put `utmctl` on `PATH` and allow the
terminal to control UTM through macOS Automation permissions.

All four variants support the UTM QEMU backend with native hardware
virtualisation and UEFI boot.  Build an arm64 guest on an Apple Silicon
Mac using an arm64 installer variable file:

    packer init debian-13-minimal.pkr.hcl
    packer build -only=utm-iso.default \
      -var-file=vars-debian-13-arm64-netinst.pkrvars.hcl \
      debian-13-minimal.pkr.hcl

Replace the template filename with the Docker, dwm or desktop variant
to build that variant.  The UTM boot mode is always UEFI; changing
`qemu_boot_mode` does not affect UTM builds.

For an Intel Mac, use an amd64 installer variable file instead.  The
guest architecture must match the host for hardware virtualisation.

Installation uses `eth1`, the emulated VLAN interface used for HTTP
preseeding and forwarded SSH.  The installed guest also enables DHCP
on `eth0`, the shared-network interface.  The QEMU guest agent is
installed and started for Vagrant integration.

The build produces `Debian-13-minimal-v{box_version}-arm64-utm.box`,
where `{box_version}` is the template's `box_version` value.  The VM
is exported to
`output/Debian-13-minimal-v{box_version}-arm64-utm/`.
The `vm_name` parameter overrides the base name of both outputs.

Install the Vagrant provider and add the generated box:

    vagrant plugin install vagrant_utm
    vagrant box add ./Debian-13-minimal-v*-arm64-utm.box \
      --name debian-13-minimal --provider utm

Use the exact box filename if multiple matching boxes exist.  Set
`utm_keep_registered=true` to retain the VM in UTM after the build;
by default, it is unregistered after export.

## Variants

* `debian-13-minimal.pkr.hcl` - Debian 13 minimal installation
* `debian-13-docker.pkr.hcl` - Debian 13 with [Docker][] +
  [Docker Compose][]
* `debian-13-dwm.pkr.hcl` - Debian 13 with [X.org][], [suckless][]
  tools, [ARandR][], and [xrdp][].
* `debian-13-desktop.pkr.hcl` - Debian 13 with [xrdp][] + various
  desktop environment such as:
  * `xfce` - [Xfce][] (default)
  * `cinnamon` - [Cinnamon][]
  * `gnome` - [GNOME][]
  * `gnome-flashback` - [GNOME Flashback][]
  * `kde` - [KDE Plasma][]
  * `lxde` - [LXDE][]
  * `lxqt` - [LXQt][]
  * `mate` - [MATE][]

  Adding `-var 'desktop=xfce'` to the command line can specify the
  desktop environment.

[ARandR]: https://christian.amsuess.com/tools/arandr/
    "ARandR: Another XRandR GUI"
[Cinnamon]: https://projects.linuxmint.com/cinnamon/
    "Linux Mint Projects by linuxmint"
[Docker]: https://www.docker.com/
    "Docker - Build, Ship and Run Any App, Anywhere"
[Docker Compose]: https://docs.docker.com/compose/ "Docker Compose"
[GNOME]: https://www.gnome.org/ "GNOME"
[GNOME Flashback]: https://wiki.gnome.org/Projects/GnomeFlashback
    "Gnome Flashback"
[KDE Plasma]: https://kde.org/plasma-desktop/ "KDE Plasma Desktop"
[LXDE]: https://lxde.org/ "LXDE"
[LXQt]: https://lxqt-project.org/ "LXQt"
[MATE]: https://mate-desktop.org/ "MATE Desktop Environment"
[suckless]: http://suckless.org/ "suckless.org software that sucks less"
[Xfce]: https://xfce.org/ "Xfce Desktop Environment"
[X.org]: https://www.x.org/wiki/ "X.Org"
[xrdp]: http://www.xrdp.org/ "xrdp"

## Installer CD images

Optional var files are provided to instruct to use alternative
installer CD images, i.e.,
`vars-debian-13-amd64-dvd.pkrvars.hcl` instructs to use
`debian-13.8.0-amd64-DVD-1.iso` while
`vars-debian-13-amd64-netinst.pkrvars.hcl` does
`debian-13.8.0-amd64-netinst.iso` respectively.  Without using these
var files, `debian-13-*.pkr.hcl` templates use netboot `mini.iso` for
amd64.

Depending on situation you can specify either of var files on the
command line:

    packer build -var-file=vars-debian-13-amd64-dvd.pkrvars.hcl debian-13-minimal.pkr.hcl

* amd64 ISO images
  * `vars-debian-13-amd64-dvd.pkrvars.hcl` -
    `debian-13.8.0-amd64-DVD-1.iso`
  * `vars-debian-13-amd64-netinst.pkrvars.hcl` -
    `debian-13.8.0-amd64-netinst.iso`
* arm64 ISO images
  * `vars-debian-13-arm64-dvd.pkrvars.hcl` -
    `debian-13.8.0-arm64-DVD-1.iso`
  * `vars-debian-13-arm64-netinst.pkrvars.hcl` -
    `debian-13.8.0-arm64-netinst.iso`
  * `vars-debian-13-arm64-mini.pkrvars.hcl` - netboot CD `mini.iso`

It is recommended to use "jigdo" to download large iso image file and
put it in `./iso` directory.  Templates instruct `packer` to use the
image file rather than downloading an image from a mirror site.

## Build parameters

The following parameters can be set at build time by supplying `-var`
or `-var-file` command line options to `packer`:

* `boot_wait` - Override `boot_wait` default setting, which is `10s`.
* `desktop` - Specify the desktop environment to install.  Defaults to
  `xfce`.  (Only valid for `debian-13-desktop.pkr.hcl` variant)
* `disk_size` - Disk size of the created box.  Defaults to `51200`,
  which means 50GB.
* `esxi_boot_mode` - Boot mode for ESXi VM, `bios` or `efi`.  Defaults
  to `bios`.
* `esxi_vhv_enabled` - Instruct whether nested virtualisation is
  enabled for ESXi box.  Defaults to `TRUE`.
* `esxi_vnc_over_websocket` - Controls whether or not to use VNC over
  WebSocket feature for ESXi.  Defaults to `true`.  Set to `false` if
  your ESXi host version is prior to 6.7 which supports VNC server.
* `headless` - Launch the virtual machine in headless mode if set to
  `true`.  Defaults to `false`.
* `hyperv_boot_mode` - Boot mode for Hyper-V VM, `bios` or `efi`.
  Defaults to `bios`.
* `hyperv_switch_name` - Network switch name on Packer Hyper-V builder.
  Default value is `Default Switch`.
* `mem_size` - RAM size of the created box.  Defaults to `1024`, `1536`
  for `dwm` variant, and `2048` for `xfce` variant.
* `num_cpus` - The number of CPUs of the box.  Defaults to `2`.
* `parallels_boot_mode` - Boot mode for Parallels VM, `bios` or `efi`.
  Defaults to `efi`.
* `qemu_accelerator` - QEMU accelerator name for QEMU VM.  Defaults to
  `kvm`; arm64 variable files select `hvf`.
* `qemu_binary` - QEMU system emulator.  Defaults to
  `qemu-system-x86_64`; arm64 variable files select
  `qemu-system-aarch64`.
* `qemu_boot_mode` - Installer keystroke mode, `bios` or `efi`.
  Defaults to `bios`; arm64 variable files select `efi`.  This does
  not enable firmware; use `qemu_efi_boot` for UEFI boot.
* `qemu_cdrom_interface` - CD-ROM interface.  Defaults to `null` to use
  the plugin default; arm64 variable files select `virtio-scsi`.
* `qemu_cpu_model` - CPU model.  Defaults to `null` to use the plugin
  default; arm64 variable files select `host`.
* `qemu_display` - What QEMU `-display` option to use.  Defaults to an
  empty string; arm64 variable files select `cocoa`.
* `qemu_efi_boot` - Enable UEFI firmware.  Defaults to `false`; arm64
  variable files select `true`.
* `qemu_efi_firmware_code` - Path to UEFI firmware code.  Defaults to
  `null` to use the plugin default.
* `qemu_efi_firmware_vars` - Path to the UEFI variable-store template.
  Defaults to `null` to use the plugin default.  Arm64 variable files
  select the Homebrew firmware paths documented above.
* `qemu_machine_type` - Machine type.  Defaults to `pc`; arm64 variable
  files select `virt`.
* `qemu_use_default_display` - Determines to pass a `-display` option
  to QEMU or not.  Defaults to `true`.  An explicit `qemu_display`
  takes precedence unless `headless` is enabled.
* `qemuargs` - Extra QEMU arguments, grouped by option.  Defaults to
  an empty list.  Arm64 variable files configure graphics, USB input
  and the SCSI CD-ROM.  Overriding `-device` replaces the plugin's
  device list, so retain the CD-ROM controller and `drive=cdrom0`.
* `root_password` - Password for `root` user.  Defaults to `vagrant`.
  Set `sensitive` attribute to `true` when you change this password.
* `ssh_timeout` - SSH timeout to connect this box being created.
  Defaults to `60m`.
* `utm_keep_registered` - Keep the VM registered with UTM after the
  build.  Defaults to `false`.
* `vagrant_password` - Password for `vagrant_username`.  Defaults to
  `vagrant`.  Set `sensitive` attribute to `true` when you change this
  password.
* `vagrant_ssh_public_key` - SSH public key for Vagrant user.  Defaults
  to the public key for the Vagrant insecure private key.
* `vagrant_username` - User name used for run time.  Vagrant box is set
  for this user.  Default value is `vagrant`.
* `virtualbox_boot_mode` - Boot mode for VirtualBox VM, `bios` or
  `efi`.  Defaults to `bios`.
* `virtualbox_version` - VirtualBox Guest Additions version number.
  Defaults to `7.2.6`.
* `vmware_boot_mode` - Boot mode for VMware VM, `bios` or `efi`.
  Defaults to `bios`.
* `vmware_cdrom_adapter_type` - CD-ROM adapter type for VMware box.
  Defaults to `ide`.
* `vmware_disk_adapter_type` - Disk adapter type for VMware box.
  Defaults to `scsi`.
* `vmware_hardware_version` - Virtual hardware version of VMware box.
  Defaults to `9`.
* `vmware_network` - Network type of VMware box.  Defaults to `nat`.
* `vmware_network_adapter_type` - Network adapter type of VMware box.
  Defaults to `e1000`.
* `vmware_vhv_enabled` - Instruct whether nested virtualisation is
  enabled for VMware box.  Defaults to `FALSE`.
* `vm_name` - VM name of the box being created.  If this value is not
  given, VM name will be determined based on Debian release version, CPU
  name, and variant name.

- - -

Copyright &copy; 2025, 2026 Upperstream.
