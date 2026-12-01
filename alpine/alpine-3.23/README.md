# Packer templates for Alpine Linux 3.23.8

Templates to create Vagrant boxes for Alpine Linux 3.23.8.  (x86_64,
x86, and aarch64)

## Prerequisites

* [Packer][] version 1.8.7+
* [Vagrant][] version 2.2.18+
* [Virtualbox][] version 7.0+
* [VMware][] Workstation version 17.0+ / VMware Fusion v13.0+
* [ESXi][] (vSphere Hypervisor) version 7.0+
* [QEMU][] version 10.0+ / [libvirt][] 6.0+ on Linux, or Homebrew QEMU
  on an Apple Silicon Mac
* [Hyper-V][] on Windows 10
* [Parallels][] version 18.0+
* [UTM][] on an Apple Silicon Mac, with the `vagrant-utm` Vagrant plugin

[ESXi]: http://www.vmware.com/products/vsphere-hypervisor
  "Free VMware vSphere Hypervisor, Free Virtualization (ESXi)"
[Hyper-V]: https://docs.microsoft.com/en-us/virtualization/hyper-v-on-windows/about/
  "Introduction to Hyper-V on Windows 10 | Microsoft Docs"
[libvirt]: https://libvirt.org/
  "libvirt: The virtualization API"
[Packer]: https://www.packer.io/
  "Packer by HashiCorp"
[Parallels]: https://www.parallels.com/products/desktop/
  "Parallels Desktop18 for Mac"
[QEMU]: https://www.qemu.org/ "QEMU"
[UTM]: https://mac.getutm.app/ "UTM | Virtual machines for Mac"
[Vagrant]: https://www.vagrantup.com/
  "Vagrant"
[VirtualBox]: https://www.virtualbox.org/ "Oracle VM VirtualBox"
[VMware]: http://www.vmware.com/
  "VMware Virtualization for Desktop &amp; Server, Application, Public
  &amp; Hybrid Clouds"

## Provisioned software tools

* VirtualBox Guest Additions, [open-vm-tools][], or Hyper-V daemons
* sshd
* doas
* chronyd (NTP daemon)
* rsync
* NFS (installed but not enabled)
* `vagrant` user and its insecure public key

Note that `sudo` is not installed while `doas` is.

[open-vm-tools]: https://github.com/vmware/open-vm-tools
    "Official repository of VMware open-vm-tools project"

## How to create a box

### VirtualBox

From the terminal, invoke the following command for VirtualBox provider:

```
packer build -only=virtualbox-iso.default \
  -var-file=vars-alpine-standard-3.23-x86_64.pkrvars.hcl \
  alpine-3.23-minimal.pkr.hcl
```

You will find a vagrant box file named
`Alpine-standard-3.23-minimal-v323.8.20261105-x86_64-virtualbox.box` in
the same directory after the command has succeeded.

Then you can add the box named
`Alpine-standard-3.23-minimal-v323.8.20261105-x86_64`
to your box list by the following command:

```
vagrant box add \
  Alpine-standard-3.23-minimal-v323.8.20261105-x86_64-virtualbox.box \
  --name Alpine-standard-3.23-minimal-v323.8.20261105-x86_64 \
  --provider virtualbox
```

VirtualBox build intends to create x86_64 box and x86 box on x86_64
host.

### VMware

From the terminal, invoke the following command for VMware provider:

```
packer build -only=vmware-iso.default \
  -var-file=vars-alpine-standard-3.23-x86_64.pkrvars.hcl \
  alpine-3.23-minimal.pkr.hcl
```

You will find a vagrant box file named
`Alpine-standard-3.23-minimal-v323.8.20261105-x86_64-vmware.box` in the
same directory after the command has succeeded.

Then you can add the box named
`Alpine-standard-3.23-minimal-v323.8.20261105-x86_64` to your box list
by the following command:

```
vagrant box add \
  Alpine-standard-3.23-minimal-v323.8.20261105-x86_64-vmware.box \
  --name Alpine-standard-3.23-minimal-v323.8.20261105-x86_64 \
  --provider vmware
```

VMware build intends to create x86_64 box and x86 box on x86_64 host,
and aarch64 box on Apple Silicon Mac host.

### ESXi

In order to build a VM image on ESXi, you need to provide the following
environment variables:

* `ESXI_REMOTE_HOST` - ESXi host name or IP address
* `ESXI_REMOTE_USERNAME` - ESXi login user name
* `ESXI_REMOTE_PASSWORD` - ESXi login password
* `ESXI_REMOTE_DATASTORE` - ESXi datastore name where a VM image will be
  created

You also have to enable SSH on ESXi host.

The following command will build a VM image on your ESXi:

```
packer build -only=vmware-iso.esxi \
  -var-file=vars-alpine-standard-3.23-x86_64.pkrvars.hcl \
  alpine-3.23-minimal.pkr.hcl
```

(Note that created VM will be unregistered from your Inventory.)

When you create a box on ESXi host version prior to 6.7, you need to
enable VNC on the host and need to disable Packer's VNC over WebSocket
feature by adding `-var esxi_vnc_over_websocket=false` parameter:

```
packer build -only=vmware-iso.esxi -var esxi_vnc_over_websocket=false \
  -var-file=vars-alpine-standard-3.23-x86_64.pkrvars.hcl \
  alpine-3.23-minimal.pkr.hcl
```

### QEMU

#### Linux with KVM/Libvirt

From the terminal, invoke the following command for Libvirt provider:

```
packer build -only=qemu.default \
  -var-file=vars-alpine-standard-3.23-x86_64.pkrvars.hcl \
  alpine-3.23-minimal.pkr.hcl
```

You will find a vagrant box file named
`Alpine-standard-3.23-minimal-v323.8.20261105-x86_64-libvirt.box` in the
same directory after the command has succeeded.

Then you can add the box named
`Alpine-standard-3.23-minimal-v323.8.20261105-x86_64`
to your box list by the following command:

```
vagrant box add \
  Alpine-standard-3.23-minimal-v323.8.20261105-x86_64-libvirt.box \
  --name Alpine-standard-3.23-minimal-v323.8.20261105-x86_64 \
  --provider libvirt
```

In the `output` directory you will also find a VM image that can be
directly imported to QEMU.

The default QEMU settings create an amd64 box on an amd64 Linux host
with KVM acceleration.

#### Apple Silicon with HVF

On an Apple Silicon Mac, use the aarch64 variable file:

    packer build -only=qemu.default \
      -var-file=vars-alpine-standard-3.23-aarch64.pkrvars.hcl \
      -var=qemu_use_default_display=false \
      alpine-3.23-minimal.pkr.hcl

This selects HVF acceleration, the `virt` machine, UEFI firmware,
VirtIO graphics and SCSI CD-ROM devices, and USB keyboard and tablet
input.  Setting `qemu_use_default_display=false` enables the `cocoa`
display selected by the variable file instead of QEMU's default
display.  The virt aarch64 variable file uses the same QEMU settings.

Before rebooting, the aarch64 QEMU installer mounts the EFI system
partition, copies GRUB to `EFI/BOOT/BOOTAA64.EFI`, and creates an
`Alpine` firmware boot entry with `efibootmgr`.  These additional
installation commands apply only to the QEMU builder.

The resulting box is
`Alpine-standard-3.23-minimal-v323.8.20261105-aarch64-libvirt.box`.
The VM image is also available in
`output/Alpine-standard-3.23-minimal-v323.8.20261105-aarch64-qemu`.
The box uses the libvirt format, which Vagrant's QEMU provider accepts
directly on Apple Silicon Macs.  No box conversion or libvirt daemon
is required.  Add the box to Vagrant with:

    vagrant box add \
      Alpine-standard-3.23-minimal-v323.8.20261105-aarch64-libvirt.box \
      --name Alpine-standard-3.23-minimal-v323.8.20261105-aarch64 \
      --provider libvirt

In a separate directory for your Vagrant project, initialise and start
the guest with the QEMU provider:

    vagrant init Alpine-standard-3.23-minimal-v323.8.20261105-aarch64
    vagrant up --provider qemu

The `libvirt` provider name in `vagrant box add` identifies the box
format; `qemu` in `vagrant up` selects the provider that runs the VM.

### Hyper-V

From the terminal, invoke the following command for Hyper-V provider:

```
packer build -only=hyperv-iso.default \
  -var-file=vars-alpine-standard-3.23-x86_64.pkrvars.hcl \
  alpine-3.23-minimal.pkr.hcl
```

You will find a vagrant box file named
`Alpine-standard-3.23-minimal-v323.8.20261105-x86_64-hyperv.box`
in the same directory after the command has succeeded.

Then you can add the box named
`Alpine-standard-3.23-minimal-v323.8.20261105-x86_64`
to your box list by the following command:

```
vagrant box add \
  Alpine-standard-3.23-minimal-v323.8.20261105-x86_64-hyperv.box \
  --name Alpine-standard-3.23-minimal-v323.8.20261105-x86_64 \
  --provider hyperv
```

Hyper-V build intends to create x86 box and x86_64 box on Windows 10
host.

### Parallels

From the terminal, invoke the following command for Parallels provider:

```
packer build -only=parallels-iso.default \
  -var-file=vars-alpine-standard-3.23-x86_64.pkrvars.hcl \
  alpine-3.23-minimal.pkr.hcl
```

You will find a vagrant box file named
`Alpine-standard-3.23-minimal-v323.8.20261105-x86_64-parallels.box` in
the same directory after the command has succeeded.

Then you can add the box named
`Alpine-standard-3.23-minimal-v323.8.20261105-x86_64`
to your box list by the following command:

```
vagrant box add \
  Alpine-standard-3.23-minimal-v323.8.20261105-x86_64-parallels.box \
  --name Alpine-standard-3.23-minimal-v323.8.20261105-x86_64 \
  --provider parallels
```

Parallels build intends to create aarch64 box on Apple Silicon Mac host.

### UTM

From this directory on an Apple Silicon Mac, build the aarch64 box:

    packer build -only=utm-iso.default \
      -var-file=vars-alpine-standard-3.23-aarch64.pkrvars.hcl \
      alpine-3.23-minimal.pkr.hcl

The resulting box file is
`Alpine-standard-3.23-minimal-v323.8.20261105-aarch64-utm.box`.
Add it to Vagrant with:

    vagrant box add \
      Alpine-standard-3.23-minimal-v323.8.20261105-aarch64-utm.box \
      --name Alpine-standard-3.23-minimal-v323.8.20261105-aarch64 \
      --provider utm

UTM uses the QEMU backend with hardware virtualisation and UEFI boot.
The box architecture is recorded as `arm64` for Vagrant.  Use an
`aarch64` variable file, not an x86 or x86_64 variable file.

The UTM installer configures both `eth0` and `eth1` with DHCP through
`answers.txt.pkrtpl.hcl`.  Other builders retain `answers.txt` with
only `eth0`.  UTM builds also install NFS support and run disk cleanup
before packaging.

## Default settings

These default settings are done by the file `Vagrantfile.Alpine3.15+`
which will be included in the box.  You can override this setting by
your own `Vagrantfile`.

### Synced Folder

Synced Folder of this box is disabled by default, although VirtualBox
Guest Additions is installed on the box.  You can enable this feature
using `config.vm.synced_folder` method in your `Vagrantfile`.

Because `doas` command is installed in this box instead of `sudo`, the
rsync path needs to be `doas rsync` for rsync type sync'ed folder.  You
can add `rsync__rsync_path: "doas rsync"` option to your sync'ed folder
settings when you choose rsync type sync'ed folder to implement this
requirement.

### SSH Shell

Because Bash is not the standard shell for Alpine Linux, default shell
for SSH connection of this box is set to `/bin/ash`.

### Substituting a user during SSH command execution

Because `doas` command is installed in this box instead of `sudo`,
command for SSH command execution in privileged mode is configured to
use `doas`.

## Variants

* `alpine-3.23-minimal.pkr.hcl` - Alpine Linux 3.23.8
* `alpine-3.23-docker.pkr.hcl` - Alpine Linux 3.23.8 with [Docker] and
  [Docker Compose]
* `alpine-3.23-dwm.pkr.hcl` - Alpine Linux 3.23.8 with [X.org][],
  [dwm][], [dmenu][], [st][], [SLiM][], and [xrdp][].
* `alpine-3.23-xfce.pkr.hcl` - Alpine Linux 3.23.8 with [Xfce][] and
  [xrdp][].

[dmenu]: http://tools.suckless.org/dmenu/
  "dmenu | suckless.org tools"
[Docker]: https://www.docker.com/
  "Docker - Build, Ship and Run Any App, Anywhere"
[Docker Compose]: https://docs.docker.com/compose/
  "Docker Compose - Docker Documentation"
[dwm]: http://dwm.suckless.org/
  "suckless.org dwm - dynamic window manager"
[SLiM]: https://sourceforge.net/projects/slim.berlios/
  "SLiM download | SourceForge.net"
[st]: http://st.suckless.org/ "suckless.org st - simple terminal"
[X.org]: https://www.x.org/wiki/ "X.Org"
[Xfce]: http://www.xfce.org/ "Xfce Desktop Environment"
[xrdp]: http://www.xrdp.org/ "xrdp"

## Supported CPUs

Templates support various CPUs.  The following list describes which
`vars-*.pkrvars.hcl` file is for which CPU:

* x86_64 - `vars-alpine-*-x86_64.pkrvars.hcl`
* x86 - `vars-alpine-*-x86.pkrvars.hcl`
* aarch64 - `vars-alpine-*-aarch64.pkrvars.hcl`

## Optimised kernel for virtual machines

Instead of `vars-alpine-standard-3.23-*.pkrvars.hcl` files you can use
`vars-alpine-virt-3.23-*.pkrvars.hcl`.  These files instruct to use ISO
images with kernels optimised for virtual machines.

## Build parameters

The following parameters can be set at build time by supplying `-var`
or `-var-file` command line options to `packer`:

* `boot_wait` - Wait for booting virtual machine.  `1m` denotes 1
  minutes while `15s` denotes 15 seconds.  Defaults to 30 seconds.
* `disk_size` - Disk size of the created VM.  Defaults to `40960`
  which means 40GB.
* `esxi_disk_name` - Disk name for ESXi box.
* `esxi_keep_registered` - instructs whether build artefact should be
  kept in the inventory on ESXi.  Defaults to `false`.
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
* `hyperv_disk_name` - Disk name for Hyper-V box.
* `hyperv_switch_name` - Network switch name on Packer Hyper-V builder.
  Default value is `Default Switch`.
* `mem_size` - RAM size of the created VM.  Defaults to `512`
  which means 512MB.
* `num_cpus` - The number of CPUs.  Defaults to `2`.
* `parallels_disk_name` - Disk name for Parallels box.
* `qemuargs` - Additional QEMU argument groups.  Defaults to `[]`.
* `qemu_accelerator` - QEMU accelerator.  Defaults to `kvm`; the
  aarch64 variable files select `hvf` for Apple Silicon Macs.
* `qemu_binary` - QEMU executable.  Defaults to `qemu-system-x86_64`;
  the aarch64 variable files select `qemu-system-aarch64`.
* `qemu_cdrom_interface` - CD-ROM interface.  Defaults to `null`,
  using the plugin default.  The aarch64 files select `virtio-scsi`.
* `qemu_disk_name` - Disk name for QEMU box.
* `qemu_display` - Value for `-display` option for QEMU.  Defaults to an
  empty string; the aarch64 files select `cocoa`.  Only used when
  `qemu_use_default_display` is `false`.
* `qemu_efi_boot` - Enable UEFI boot.  Defaults to `false`; the
  aarch64 variable files set this to `true`.
* `qemu_efi_firmware_code` - UEFI firmware code path.  Defaults to
  `null`; the aarch64 files select
  `/opt/homebrew/share/qemu/edk2-aarch64-code.fd`.
* `qemu_efi_firmware_vars` - UEFI variable-store template path.
  Defaults to `null`; the aarch64 files select
  `/opt/homebrew/share/qemu/edk2-arm-vars.fd`.
* `qemu_install_commands` - Extra installer shell commands run before
  rebooting.  Defaults to `[]`; the aarch64 files configure the EFI
  fallback loader and firmware boot entry.
* `qemu_machine_type` - QEMU machine type.  Defaults to `pc`; the
  aarch64 variable files select `virt`.
* `qemu_use_default_display` - Do not pass `-display` option to QEMU if
  `true`.  Defaults to `true`.
* `root_password` - Password for `root` user.  Defaults to `vagrant`.
* `ssh_timeout` - Timeout for SSH connection.  Defaults to `1800s`.
* `utm_disk_name` - Disk name for UTM boxes.  Defaults to `vda`.
* `utm_keep_registered` - Keep the VM registered with UTM after the
  build when set to `true`.  Defaults to `false`.
* `vagrant_password` - Password for `vagrant_username`.  Defaults to
  `vagrant`.  This is also used for SSH password during build time.
* `vagrant_ssh_public_key` - SSH public key for Vagrant user.  Defaults
  to the public key for the Vagrant insecure private key.
* `vagrant_username` - User name used for run time.  Vagrant box is set
  for this user.  Defaults to `vagrant`.  This is also used for SSH
  user name during build time.
* `virtualbox_disk_name` - Disk name for VirtualBox box.
* `vm_name` - VM name.  This also affects box file name and output
  directory name.
* `vmware_cdrom_adapter_type` - CD-ROM adapter type for VMware box.
  Defaults to `ide`.
* `vmware_disk_name` - Disk name for VMware box.  Defaults to `scsi`.
* `vmware_fusion_app_path` - Path name to the VMware Fusion on Mac.
  Defaults to `/Applications/VMware Fusion.app`.
* `vmware_hardware_version` - Virtual hardware version of VMware box.
  Defaults to `9`.
* `vmware_network` - Network type of VMware box.  Defaults to `nat`.
* `vmware_network_adapter_type` - Network adapter type for VMware box.
  Defaults to `e1000`.
* `vmware_vhv_enabled` - Instruct whether nested virtualisation is
  enabled for VMware box.  Defaults to `false`.

- - -

Copyright &copy; 2025, 2026 Upperstream.
