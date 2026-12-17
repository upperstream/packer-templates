# Packer templates for Alpine Linux 3.25.1

Templates to create Vagrant boxes for Alpine Linux 3.25.1.  (x86_64,
x86, and aarch64)

The [3.25.1 release][] was published on 15 December 2026.  These
templates use box version `325.1.20261215` and package pins from the
Alpine v3.25 repositories.

[3.25.1 release]: https://alpinelinux.org/posts/alpine-3.25.1-released/

## Prerequisites

* [Packer][] version 1.8.7+
* [Vagrant][] version 2.2.18+
* [Virtualbox][] version 7.0+
* [VMware][] Workstation version 17.0+ / VMware Fusion v13.0+
* [ESXi][] (vSphere Hypervisor) version 7.0+
* [QEMU][] version 4.2+ / [libvirt][] 6.0+ on Linux, or Homebrew QEMU
  on an Apple Silicon Mac
* [Hyper-V][] on Windows 10
* [Parallels][] version 18.0+
* [UTM][] on an Apple Silicon Mac, with the `vagrant-utm` Vagrant plugin

The VMware plugin is constrained below 2.0.0 to retain ESXi support.
VMware and ESXi builds have not been runtime-tested for this release.

Alpine does not provide VirtualBox Guest Additions for aarch64; use
VirtualBox only for x86 or x86_64 builds.  The VMware desktop variants
also retain an x86-only `xf86-video-vmware` package pin, so their
aarch64 builds need a suitable replacement display driver.  The
optional `open-vm-tools` package is unavailable for x86.

Initialise the required Packer plugins for the variant you intend to
build.  The UTM builder requires the
[`naveenrajm7/utm`](https://github.com/naveenrajm7/packer-plugin-utm)
Packer plugin version 4.0.0 or later:

    packer init alpine-3.25-minimal.pkr.hcl

For UTM builds, also install the Vagrant provider plugin:

    vagrant plugin install vagrant-utm

For standalone QEMU builds on Apple Silicon, install Homebrew QEMU and
the Vagrant QEMU provider:

    brew install qemu
    vagrant plugin install vagrant-qemu

The aarch64 variable files use firmware from
`/opt/homebrew/share/qemu/`.  Override `qemu_efi_firmware_code` and
`qemu_efi_firmware_vars` if QEMU is installed elsewhere.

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
[QEMU]: https://www.qemu.org/
  "QEMU"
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
  -var-file=vars-alpine-standard-3.25-x86_64.pkrvars.hcl \
  alpine-3.25-minimal.pkr.hcl
```

You will find a vagrant box file named
`Alpine-standard-3.25-minimal-v325.1.20261215-x86_64-virtualbox.box` in
the same directory after the command has succeeded.

Then you can add the box named
`Alpine-standard-3.25-minimal-v325.1.20261215-x86_64`
to your box list by the following command:

```
vagrant box add \
  Alpine-standard-3.25-minimal-v325.1.20261215-x86_64-virtualbox.box \
  --name Alpine-standard-3.25-minimal-v325.1.20261215-x86_64 \
  --provider virtualbox
```

VirtualBox build intends to create x86_64 box and x86 box on x86_64
host.

### VMware

**VMware build is not tested.**

From the terminal, invoke the following command for VMware provider:

```
packer build -only=vmware-iso.default \
  -var-file=vars-alpine-standard-3.25-x86_64.pkrvars.hcl \
  alpine-3.25-minimal.pkr.hcl
```

You will find a vagrant box file named
`Alpine-standard-3.25-minimal-v325.1.20261215-x86_64-vmware.box` in the
same directory after the command has succeeded.

Then you can add the box named
`Alpine-standard-3.25-minimal-v325.1.20261215-x86_64` to your box list
by the following command:

```
vagrant box add \
  Alpine-standard-3.25-minimal-v325.1.20261215-x86_64-vmware.box \
  --name Alpine-standard-3.25-minimal-v325.1.20261215-x86_64 \
  --provider vmware
```

VMware build intends to create x86_64 box and x86 box on x86_64 host,
and aarch64 box on Apple Silicon Mac host.

### ESXi

**ESXi build is not tested.**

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
  -var-file=vars-alpine-standard-3.25-x86_64.pkrvars.hcl \
  alpine-3.25-minimal.pkr.hcl
```

(Note that created VM will be unregistered from your Inventory.)

### QEMU

#### Linux with KVM/Libvirt

From the terminal, invoke the following command for Libvirt provider:

```
packer build -only=qemu.default \
  -var-file=vars-alpine-standard-3.25-x86_64.pkrvars.hcl \
  alpine-3.25-minimal.pkr.hcl
```

You will find a vagrant box file named
`Alpine-standard-3.25-minimal-v325.1.20261215-x86_64-libvirt.box` in the
same directory after the command has succeeded.

Then you can add the box named
`Alpine-standard-3.25-minimal-v325.1.20261215-x86_64`
to your box list by the following command:

```
vagrant box add \
  Alpine-standard-3.25-minimal-v325.1.20261215-x86_64-libvirt.box \
  --name Alpine-standard-3.25-minimal-v325.1.20261215-x86_64 \
  --provider libvirt
```

In the `output` directory you will also find a VM image that can be
directly imported to QEMU.

QEMU build intends to create x86_64 box and x86 box on x86_64 Linux
host.

#### Apple Silicon with HVF

From this directory on an Apple Silicon Mac, build the aarch64 box:

    packer build -only=qemu.default \
      -var-file=vars-alpine-standard-3.25-aarch64.pkrvars.hcl \
      -var=qemu_use_default_display=false \
      alpine-3.25-minimal.pkr.hcl

This selects HVF acceleration, the `virt` machine, a host CPU, UEFI
firmware, VirtIO graphics and SCSI CD-ROM devices, and USB keyboard
and tablet input.  Setting `qemu_use_default_display=false` enables
the `cocoa` display selected by the variable file.  The virt aarch64
variable file uses the same QEMU settings.  Linux x86 and x86_64
builds retain the KVM defaults.

Before rebooting, the aarch64 QEMU installer mounts the EFI system
partition, copies GRUB to `EFI/BOOT/BOOTAA64.EFI`, and creates an
`Alpine` firmware boot entry with `efibootmgr`.  These additional
installation commands apply only to standalone QEMU, not UTM or
other builders.

The resulting box is
`Alpine-standard-3.25-minimal-v325.1.20261215-aarch64-libvirt.box`.
The VM image is also available in
`output/Alpine-standard-3.25-minimal-v325.1.20261215-aarch64-qemu`.
Add the box to Vagrant with:

    vagrant box add \
      Alpine-standard-3.25-minimal-v325.1.20261215-aarch64-libvirt.box \
      --name Alpine-standard-3.25-minimal-v325.1.20261215-aarch64 \
      --provider libvirt

In a separate directory for your Vagrant project, initialise and start
the guest with the QEMU provider:

    vagrant init Alpine-standard-3.25-minimal-v325.1.20261215-aarch64
    vagrant up --provider qemu

The `libvirt` provider name in `vagrant box add` identifies the box
format; `qemu` in `vagrant up` selects the provider that runs the VM.
No box conversion or libvirt daemon is required on the Mac.

Replace `minimal` with `docker`, `dwm`, or `xfce` in the template name
to build another variant.  The corresponding box filename contains
that variant name instead of `minimal`.

### Hyper-V

From the terminal, invoke the following command for Hyper-V provider:

```
packer build -only=hyperv-iso.default \
  -var-file=vars-alpine-standard-3.25-x86_64.pkrvars.hcl \
  alpine-3.25-minimal.pkr.hcl
```

You will find a vagrant box file named
`Alpine-standard-3.25-minimal-v325.1.20261215-x86_64-hyperv.box`
in the same directory after the command has succeeded.

Then you can add the box named
`Alpine-standard-3.25-minimal-v325.1.20261215-x86_64`
to your box list by the following command:

```
vagrant box add \
  Alpine-standard-3.25-minimal-v325.1.20261215-x86_64-hyperv.box \
  --name Alpine-standard-3.25-minimal-v325.1.20261215-x86_64 \
  --provider hyperv
```

Hyper-V build intends to create x86 box and x86_64 box on Windows 10
host.

### Parallels

From the terminal, invoke the following command for Parallels provider:

```
packer build -only=parallels-iso.default \
  -var-file=vars-alpine-standard-3.25-aarch64.pkrvars.hcl \
  alpine-3.25-minimal.pkr.hcl
```

You will find a vagrant box file named
`Alpine-standard-3.25-minimal-v325.1.20261215-aarch64-parallels.box` in
the same directory after the command has succeeded.

Then you can add the box named
`Alpine-standard-3.25-minimal-v325.1.20261215-aarch64`
to your box list by the following command:

```
vagrant box add \
  Alpine-standard-3.25-minimal-v325.1.20261215-aarch64-parallels.box \
  --name Alpine-standard-3.25-minimal-v325.1.20261215-aarch64 \
  --provider parallels
```

Parallels build intends to create aarch64 box on Apple Silicon Mac host.

### UTM

From this directory on an Apple Silicon Mac, build the aarch64 box:

    packer build -only=utm-iso.default \
      -var-file=vars-alpine-standard-3.25-aarch64.pkrvars.hcl \
      alpine-3.25-minimal.pkr.hcl

The resulting box file is
`Alpine-standard-3.25-minimal-v325.1.20261215-aarch64-utm.box`.
Add it to Vagrant with:

    vagrant box add \
      Alpine-standard-3.25-minimal-v325.1.20261215-aarch64-utm.box \
      --name Alpine-standard-3.25-minimal-v325.1.20261215-aarch64 \
      --provider utm

UTM uses the QEMU backend with hardware virtualisation and UEFI boot.
The box architecture is recorded as `arm64` for Vagrant.  Use an
`aarch64` variable file, not an x86 or x86_64 variable file.

The UTM installer configures both `eth0` and `eth1` with DHCP through
`answers.txt.pkrtpl.hcl`.  Other builders render the same template with
only `eth0`.  UTM builds also install NFS support and run disk cleanup
before packaging.

Replace `minimal` with `docker`, `dwm`, or `xfce` in the template name
to build another variant.  The corresponding box filename contains
that variant name instead of `minimal`.

## Verification

All four templates pass `packer validate` with each of the six media
variable files.  The official SHA256 entries were checked for standard
and virt media on x86_64, x86 and aarch64.  Validation used the cached
checksums and a placeholder ESXi host; it did not connect to ESXi.
All available pinned package versions match the v3.25 main and community
indexes for those architectures; the availability gaps noted above
remain unchanged.

All four variants were built and packaged with QEMU/KVM using the
SHA256-verified Alpine 3.25.1 virt x86_64 ISO, 1 GiB RAM and a 4 GiB
disk.  Each box was imported into an isolated Vagrant home, then its
packaged disk was booted directly in QEMU snapshot mode.  Checks passed
for Alpine 3.25.1, Vagrant SSH access, passwordless `doas`, the SSH
service, installed packages and qcow2 integrity.  Docker and Compose
version checks and the Docker service check also passed.

The first dwm build timed out waiting for SSH before provisioning.
An unchanged isolated retry built successfully and passed the same
packaged-guest checks.

Other builders, x86 and aarch64 guests, native macOS acceleration,
interactive desktop sessions and RDP have not been runtime-tested.
Vagrant box import was tested, not `vagrant up` with a provider.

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

* `alpine-3.25-minimal.pkr.hcl` - Alpine Linux 3.25.1
* `alpine-3.25-docker.pkr.hcl` - Alpine Linux 3.25.1 with [Docker] and
  [Docker Compose]
* `alpine-3.25-dwm.pkr.hcl` - Alpine Linux 3.25.1 with [X.org][],
  [dwm][], [dmenu][], [st][], [SLiM][], and [xrdp][].
* `alpine-3.25-xfce.pkr.hcl` - Alpine Linux 3.25.1 with [Xfce][] and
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

Instead of `vars-alpine-standard-3.25-*.pkrvars.hcl` files you can use
`vars-alpine-virt-3.25-*.pkrvars.hcl`.  These files instruct to use ISO
images with kernels optimised for virtual machines.

## Build parameters

The following parameters can be set at build time by supplying `-var`
or `-var-file` command line options to `packer`:

* `boot_wait` - Wait for booting virtual machine.  `1m` denotes one
  minute while `15s` denotes 15 seconds.  Defaults to 30 seconds.
* `box_version` - Vagrant box version.  Defaults to
  `325.1.20261215`.
* `cpu` - Media architecture selected by the variable file.
* `docker_version` - Docker package version in the Docker variant.
* `docker_compose_version` - Docker Compose package version in the
  Docker variant.
* `disk_size` - Disk size of the created VM.  Defaults to `40960`
  which means 40GB.
* `esxi_disk_name` - Disk name for ESXi box.
* `esxi_keep_registered` - Instructs whether build artefact should be
  kept in the inventory on ESXi.  Defaults to `false`.
* `esxi_remote_datastore` - ESXi datastore name where a VM image will
  be created.
* `esxi_remote_host` - ESXi host name or IP address.
* `esxi_remote_password` - ESXi login password.
* `esxi_remote_username` - ESXi login user name.
* `esxi_vnc_over_websocket` - Controls whether or not to use VNC over
  WebSocket for ESXi.  Defaults to `true`.
* `headless` - Launch the virtual machine in headless mode if set to
  `true`.  Defaults to `false`.
* `hyperv_disk_name` - Disk name for Hyper-V box.
* `hyperv_switch_name` - Network switch name on Packer Hyper-V builder.
  Default value is `Default Switch`.
* `iso_image` - Installation ISO filename selected by the variable file.
* `iso_checksum` - Installation ISO checksum or checksum-file URL.
* `mem_size` - RAM size of the created VM.  Defaults to `512`
  which means 512MB.
* `num_cpus` - The number of CPUs.  Defaults to `2`.
* `os_ver` - Alpine release series.  Defaults to `3.25`.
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
* `ssh_username` - Build-time SSH user.  Defaults to `root`.
* `ssh_password` - Build-time SSH password.  Defaults to `vagrant`.
* `ssh_timeout` - Timeout for SSH connection.  Defaults to `1800s`.
* `utm_disk_name` - Disk name for UTM boxes.  Defaults to `vda`.
* `utm_keep_registered` - Keep the VM registered with UTM after the
  build when set to `true`.  Defaults to `false`.
* `vagrant_password` - Password for `vagrant_username`.  Defaults to
  `vagrant`.
* `vagrant_ssh_public_key` - SSH public key for Vagrant user.  Defaults
  to the public key for the Vagrant insecure private key.
* `vagrant_username` - User name used for run time.  Vagrant box is set
  for this user.  Defaults to `vagrant`.
* `variant` - Variant name used in VM and box names.
* `virtualbox_guest_os_type` - Guest OS type selected by the variable
  file.
* `esxi_guest_os_type` - ESXi guest OS type selected by the variable
  file.
* `virtualbox_disk_name` - Disk name for VirtualBox box.
* `vm_name` - VM name.  This also affects box file name and output
  directory name.
* `vm_name_base` - VM name prefix selected by the variable file, such
  as `Alpine-standard` or `Alpine-virt`.
* `vmware_cdrom_adapter_type` - CD-ROM adapter type for VMware box.
  Defaults to `ide`.
* `vmware_disk_adapter_type` - VMware disk adapter.  Defaults to `scsi`.
* `vmware_disk_name` - Disk name for VMware box.  Defaults to `sda`.
* `vmware_fusion_app_path` - Path name to the VMware Fusion on Mac.
  Defaults to `/Applications/VMware Fusion.app`.
* `vmware_hardware_version` - Virtual hardware version of VMware box.
  Defaults to `19` (`20` with an aarch64 variable file).
* `vmware_network` - Network type of VMware box.  Defaults to `nat`.
* `vmware_network_adapter_type` - Network adapter type for VMware box.
  Defaults to `e1000`.
* `vmware_guest_os_type` - VMware guest OS type selected by the
  variable file.
* `vmware_svga_autodetect` - Detect display settings.  Defaults to `TRUE`.
* `vmware_usb_xhci_present` - Enable USB 3.  Defaults to `TRUE`.
* `vmware_vhv_enabled` - Instruct whether nested virtualisation is
  enabled for VMware box.  Defaults to `false`.

- - -

Copyright &copy; 2026 Upperstream.
