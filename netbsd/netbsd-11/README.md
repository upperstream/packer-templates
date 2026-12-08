# Packer templates for NetBSD 11.1

Templates to create Vagrant boxes for NetBSD 11.1 (amd64, i386, and aarch64).

## Prerequisites

* [Packer][] v1.16+
* [Vagrant][] v2.4+
* [VirtualBox][] version 7.2+
* [VMware][] Workstation version 17.0+ / VMware Fusion v13.0+
* [ESXi][] (vSphere Hypervisor) version 7.0+
* [QEMU][] version 4.2+ / [libvirt][] 6.0+
* [UTM][] v4.7.5
* [Hyper-V][] on Windows 11+

Initialize the required Packer plugins before building a template:

    packer init netbsd-11-minimal.pkr.hcl

Run `packer init` with the template for the variant you intend to build.
The templates require these minimum Packer plugin versions:

* Hyper-V: 1.1.5
* Parallels: 1.2.8
* QEMU: 1.1.7
* Vagrant: 1.1.7
* VirtualBox: 1.1.5
* VMware: 1.2.0 (below 2.0.0)
* UTM: 4.0.0

The VMware plugin is constrained to versions below 2.0.0 because these
templates retain the ESXi builder, which was removed in version 2.0.0.

[ESXi]: http://www.vmware.com/products/vsphere-hypervisor
  "Free VMware vSphere Hypervisor, Free Virtualization (ESXi)"
[Hyper-V]: https://docs.microsoft.com/en-us/virtualization/hyper-v-on-windows/about/
  "Introduction to Hyper-V on Windows 10 | Microsoft Docs"
[libvirt]: https://libvirt.org/ "libvirt: The virtualization API"
[Packer]: https://www.packer.io/ "Packer by HashiCorp"
[QEMU]: https://www.qemu.org/ "QEMU"
[UTM]: https://mac.getutm.app/ "UTM | Virtual machines for Mac"
[Vagrant]: https://www.vagrantup.com/ "Vagrant"
[VirtualBox]: https://www.virtualbox.org/ "Oracle VM VirtualBox"
[VMware]: http://www.vmware.com/
  "VMware Virtualization for Desktop &amp; Server, Application, Public &amp; Hybrid Clouds"

## Provisioned software tools

* sshd
* doas
* rsync
* ntpd
* `vagrant` user and its insecure public key

## How to create a box

### VirtualBox

From the terminal, invoke the following command for VirtualBox provider:

    packer build -only=virtualbox-iso.default netbsd-11-minimal.pkr.hcl

You will find a vagrant box file named `NetBSD-11.1-minimal-v11.1.20261102-amd64-virtualbox.box`
in the same directory after the command has succeeded.

Then you can add the box named `NetBSD-11.1-minimal-v11.1.20261102`
to your box list by the following command:

    vagrant box add NetBSD-11.1-minimal-v11.1.20261102-amd64-virtualbox.box \
        --name NetBSD-11.1-minimal-v11.1.20261102 --provider virtualbox

### VMware

**VMware build is no longer tested!!!**

From the terminal, invoke the following command for VMware provider:

    packer build -only=vmware-iso.default netbsd-11-minimal.pkr.hcl

You will find a vagrant box file named `NetBSD-11.1-minimal-v11.1.20261102-amd64-vmware.box`
in the same directory after the command has succeeded.

Then you can add the box named `NetBSD-11.1-minimal-v11.1.20261102`
to your box list by the following command:

    vagrant box add NetBSD-11.1-minimal-v11.1.20261102-amd64-vmware.box \
        --name NetBSD-11.1-minimal-v11.1.20261102 --provider vmware_desktop

VMware builds were previously tested with amd64 and i386 guests on an
amd64 host, and evbarm aarch64 guests on an Apple Silicon Mac host.

### ESXi

**ESXi build is no longer tested!!!**

In order to build a VM image on ESXi, you need to provide the following
environment variables:

* `ESXI_REMOTE_HOST` - ESXi host name or IP address
* `ESXI_REMOTE_USERNAME` - ESXi login user name
* `ESXI_REMOTE_PASSWORD` - ESXi login password
* `ESXI_REMOTE_DATASTORE` - ESXi datastore name where a VM image will be
  created

You also have to enable SSH on ESXi host.

The following command will build a VM image on your ESXi:

    packer build -only=vmware-iso.esxi netbsd-11-minimal.pkr.hcl

(Note that created VM will be unregistered from your Inventory.)

When you create a box on ESXi host version prior to 6.7, you need to
enable VNC on the host and need to disable Packer's VNC over WebSocket
feature by adding `-var esxi_vnc_over_websocket=false` parameter:

    packer build -only=vmware-iso.esxi \
        -var esxi_vnc_over_websocket=false netbsd-11-minimal.pkr.hcl

### QEMU/libvirt

From the terminal, invoke the following command for Libvirt provider:

    packer build -only=qemu.default netbsd-11-minimal.pkr.hcl

You will find a vagrant box file named `NetBSD-11.1-minimal-v11.1.20261102-amd64-libvirt.box`
in the same directory after the command has succeeded.

Then you can add the box named `NetBSD-11.1-minimal-v11.1.20261102`
to your box list by the following command:

    vagrant box add NetBSD-11.1-minimal-v11.1.20261102-amd64-libvirt.box \
        --name NetBSD-11.1-minimal-v11.1.20261102 --provider libvirt

In the `output` directory you will also find a VM image that can be
directly imported to QEMU.

QEMU/libvirt build is tested with only amd64 and i386 guests on amd64
host.

### Hyper-V

From the terminal, invoke the following command for Hyper-V provider:

    packer build -only=hyperv-iso.default -var hyperv_ssh_host=192.168.1.2 \
        -var hyperv_host_cidr=192.168.1.2/24 \
        -var hyperv_gateway=192.168.1.1 netbsd-11-minimal.pkr.hcl

Because Packer Hyper-V builder cannot detect IP address of a NetBSD VM,
you must provide static network settings so that the VM is configured to
have a static IP address.

You will find a vagrant box file named `NetBSD-11.1-minimal-v11.1.20261102-amd64-hyperv.box`
in the same directory after the command has succeeded.

Then you can add the box named `NetBSD-11.1-minimal-v11.1.20261102`
to your box list by the following command:

    vagrant box add NetBSD-11.1-minimal-v11.1.20261102-amd64-hyperv.box \
        --name NetBSD-11.1-minimal-v11.1.20261102 --provider hyperv

### UTM

This release includes support for building aarch64 boxes using UTM and
the [UTM builder for Packer][].  From the terminal, invoke the following
command:

    packer build -only=utm-iso.default \
        -var-file vars-netbsd-11-aarch64.pkrvars.hcl \
        netbsd-11-minimal.pkr.hcl

You can also use the same command with `netbsd-11-xorg.pkr.hcl`,
`netbsd-11-dwm.pkr.hcl`, or `netbsd-11-xfce.pkr.hcl`.

Set `utm_keep_registered` to `true` if you would like to keep the VM
registered after build.

Then add the box named `NetBSD-11.1-minimal-v11.1.20261102`:

    vagrant box add NetBSD-11.1-minimal-v11.1.20261102-aarch64-utm.box \
        --name NetBSD-11.1-minimal-v11.1.20261102 --provider utm

Note: UTM builds are intended for aarch64 images on Apple Silicon hosts.

[UTM builder for Packer]: https://github.com/naveenrajm7/packer-plugin-utm
  "naveenrajm7/packer-plugin-utm: UTM builder for Packer"

## Default settings

These default settings are done by the file `Vagrantfile.NetBSD-8.3+`
which will be included in the box.  Users can override this setting by
users' own `Vagrantfile`s.

### Synced Folder

Due to limitation of Vagrant's support for NetBSD, Synced Folder of
this box is disabled by default.

Because `doas` command is installed in this box instead of `sudo`,
rsync path is set to `doas rsync` for `/vagrant` sync'ed folder by
default.  You still need to add `rsync__rsync_path: "doas rsync"`
option to your sync'ed folder settings when you choose rsync type
sync'ed folder for other locations than `/vagrant`.

### SSH Shell

Because Bash is not the standard shell for NetBSD, default shell for
SSH connection of this box is set to `/bin/sh`.

### Substituting a user during SSH command execution

Because `doas` command is installed in this box instead of `sudo`,
command for SSH command execution in privileged mode is configured to
use `doas`.

## Variants

Each template supports the following builders: VirtualBox, VMware, ESXi,
Hyper-V, QEMU/libvirt, and UTM.

* `netbsd-11-minimal.pkr.hcl` - NetBSD 11.1
* `netbsd-11-xorg.pkr.hcl` - NetBSD 11.1 + [X.Org][]
* `netbsd-11-dwm.pkr.hcl` - NetBSD 11.1 + X.Org + [dwm][] + [st][] +
  [dmenu][], with [XDM] enabled
* `netbsd-11-xfce.pkr.hcl` - NetBSD 11.1 + [Xfce][], with XDM
  enabled

While `netbsd-11-*.pkr.hcl` templates generate amd64 boxes by
default, using `vars-netbsd-11-aarch64.pkrvars.hcl` generates
aarch64 boxes:

    packer build -var-file=vars-netbsd-11-aarch64.pkrvars.hcl netbsd-11-minimal.pkr.hcl

and using `vars-netbsd-11-i386.pkrvars.hcl` generates i386
boxes:

    packer build -var-file vars-netbsd-11-i386.pkrvars.hcl netbsd-11-minimal.pkr.hcl

[dmenu]: http://tools.suckless.org/dmenu/ "dmenu | suckless.org tools"
[dwm]: http://dwm.suckless.org/
  "suckless.org dwm - dynamic window manager"
[st]: http://st.suckless.org/ "suckless.org st - simple terminal"
[X.Org]: https://www.x.org/wiki/ "X.Org"
[XDM]: https://www.x.org/releases/X11R7.6/doc/man/man1/xdm.1.xhtml "XDM"
[Xfce]: http://www.xfce.org/ "Xfce Desktop Environment"

## Build parameters

The following parameters can be set at build time by supplying `-var`
or `-var-file` command line options to `packer`:

* `arch` - Target architecture.  Default value is `amd64`.  Valid values
  are `amd64`, `i386`, and `aarch64`.
* `boot_wait` - Override `boot_wait` default setting, which is `10s`.
  On slower hosts, use `-var boot_wait=90s` if installer answers arrive
  before the language menu.  Use `extraction_wait` separately if answers
  arrive before distribution-set extraction has finished.
* `box_version` - Vagrant box version.  Default value is `11.1.20261102`.
* `disk_size` - Disk size of the created VM.  Default value is `40960`
  which means 40GB.
* `dist_server` - Distribution server for ISO downloads.  Default value
  is `http://cdn.netbsd.org`.
* `esxi_disk_name` - Disk name for ESXi box.  Default value is `sd0`.
* `esxi_remote_datastore` - ESXi datastore name where a VM image will
  be created.
* `esxi_remote_host` - ESXi host name or IP address.
* `esxi_remote_password` - ESXi login password.
* `esxi_remote_port` - ESXi remote port.
* `esxi_remote_username` - ESXi login user name.
* `esxi_vnc_over_websocket` - Controls whether or not to use VNC over
  WebSocket feature for ESXi.  Defaults to `true`.  Set to `false` if
  your ESXi host version is prior to 6.7 which supports VNC server.
* `extraction_wait` - Extra Packer boot-command wait sequence after
  distribution-set extraction starts, in addition to the template's
  existing wait.  Defaults to an empty string.  For slower machines,
  use a value such as `<wait10><wait10><wait10>` to add 30 seconds:

      packer build -only=virtualbox-iso.default \
          -var 'extraction_wait=<wait10><wait10><wait10>' \
          netbsd-11-minimal.pkr.hcl

* `hostname` - Host name of the created VM.  Default value is `vagrant`.
* `headless` - Launch the virtual machine in headless mode if set to
  `true`.  Defaults to `false`.
* `hyperv_disk_name` - Disk name for Hyper-V box.  Default value is `sd0`.
* `hyperv_gateway` - IP address of the gateway and the name server for
  the VM being built with Hyper-V builder.  You must provide an
  appropriate value.
* `hyperv_host_cidr` - CIDR notation of the VM IP address being built
  with Hyper-V builder.  You must provide an appropriate value.
* `hyperv_netif` - Network interface name of the VM being build with
  Hyper-V builder.  Default value is `hvn0`.
* `hyperv_ssh_host` - IP address of the VM being built with Hyper-V
  builder.  You must provide an appropriate value.
* `hyperv_switch_name` - Network switch name on Hyper-V builder.
  Default value is `Default Switch`.
* `iso_checksum` - ISO checksum value or URL.  Default value is
  `file:https://cdn.netbsd.org/pub/NetBSD/images/11.1/SHA512`.
* `iso_file_name` - ISO filename.  Default value depends on architecture:
  `NetBSD-11.1-amd64.iso`, `NetBSD-11.1-i386.iso`, or
  `NetBSD-11.1-evbarm-aarch64.iso`.
* `iso_path` - ISO path on the distribution server.  Default value is
  `NetBSD/images/11.1`.
* `iso_url` - Full path to the install media.  This URL will be the
   first preference if set.
* `mem_size` - RAM size of the created VM.  Default value is `512`
  which means 512MB.
* `num_cpus` - Number of virtual CPUs.  Default value is 2.
* `os_ver` - OS version.  Default value is `11`.
* `package_arch` - Architecture for binary packages.  Default value is
  `amd64`.
* `package_branch` - pkgsrc branch name for binary packages to install.
  Default value is `11.0_2026Q3`.  This branch provides the pinned
  packages for all three architectures, including the Xfce metapackage
  on aarch64.
  The Xfce variant uses the shared NetBSD 9.5+ provisioner to install
  service scripts and start a private D-Bus session without patching
  packaged files.
* `package_server` - Host name to download packages from.  Default value
  is `http://cdn.netbsd.org`.
* `parallels_disk_name` - Disk name for Parallels box.  Default value is
  `wd0`.
* `parallels_netif` - Network interface for Parallels box.  Default
  value is `vtnet0`.
* `partition_name` - Partition name of which NetBSD is install on.
* `qemu_accelerator` - Accelerator type to run the VM with.  Default
  value is `kvm`.
* `qemu_binary` - Name of QEMU binary to invoke. Default value is
  `qemu-system-x86_64` for amd64 boxes and `qemu-system-i386` for i386
  boxes.
* `qemu_disk_name` - Disk name for QEMU box.  Default value is `sd0`.
* `qemu_display` - Value for `-display` option for QEMU.  Default value
  is an empty string.
* `qemu_ipv4_prefer` - Prefer IPv4 over IPv6 for QEMU and UTM box.
  Default value is `YES`.
* `qemu_use_default_display` - Do not pass `-display` option to QEMU if
  `true`.  Default value is `true`.
* `ssh_password` - SSH password for `ssh_user` during build time.
  Default value is `vagrant`.
* `ssh_username` - User name to login via SSH during build time.
  Default value is `root`.
* `utm_disk_name` - Disk name for UTM box.  Default value is `ld4`.
* `utm_keep_registered` - Set to `true` to keep the VM registered with
  UTM after build.  Default value is `false`.
* `vagrant_group` - Group name that `vagrant_username` belongs to.
  Default value is `vagrant`.
* `vagrant_password` - Password for `user_name`.  Default value is
  `vagrant`.
* `vagrant_username` - User name during run time.  Vagrant box is set
  for this user.  Default value is `vagrant`.
* `variant` - Box variant.  Valid values are `minimal`, `xorg`, `dwm`,
  and `xfce`.  Default depends on the template file used.
* `vm_name` - Base VM name.  Default value is `NetBSD-11.1`.  The full
  name is `{vm_name}-{variant}-v{box_version}-{arch}`.  This also affects
  box file name and output directory name.
* `vmware_cdrom_adapter_type` - CD-ROM adapter type for VMware box.
* `vmware_disk_adapter_type` - Disk adapter type for VMware.  Defaults
  to `scsi`.
* `vmware_disk_name` - Disk name for VMware box.  Default value is `sd0`.
* `vmware_guest_os_type` - Guest OS type for VMware box.  Default value
  is `other-64`.
* `vmware_hardware_version` - Hardware version for VMware.  Default
  value is `19`.
* `vmware_network_adapter_type` - Network adapter type for VMware.
  Defaults to `e1000`.
* `virtualbox_disk_name` - Disk name for VirtualBox box.  Default value
  is `wd0`.
* `virtualbox_guest_os_type` - Guest OS type for VirtualBox.  Default
  value is `NetBSD_64`.

- - -

Copyright &copy; 2026 Upperstream.
