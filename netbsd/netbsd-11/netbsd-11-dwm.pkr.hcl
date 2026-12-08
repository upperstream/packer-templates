packer {
  required_version = ">= 1.14.0"
  required_plugins {
    hyperv = {
      source  = "github.com/hashicorp/hyperv"
      version = ">= 1.1.5"
    }
    parallels = {
      source  = "github.com/hashicorp/parallels"
      version = ">= 1.2.8"
    }
    qemu = {
      source  = "github.com/hashicorp/qemu"
      version = ">= 1.1.7"
    }
    vagrant = {
      source  = "github.com/hashicorp/vagrant"
      version = ">= 1.1.7"
    }
    virtualbox = {
      source  = "github.com/hashicorp/virtualbox"
      version = ">= 1.1.5"
    }
    # VMware 2.x removed the legacy ESXi builder.
    vmware = {
      source  = "github.com/vmware/vmware"
      version = ">= 1.2.0, < 2.0.0"
    }
    utm = {
      source  = "github.com/naveenrajm7/utm"
      version = ">= v4.0.0"
    }
  }
}

variable "arch" {
  type    = string
  default = "amd64"
}

variable "boot_wait" {
  type        = string
  default     = "10s"
  description = "Override `boot_wait` default setting (10s)"
}

variable "box_version" {
  type        = string
  default     = "11.1.20261102"
  description = "Vagrant box version."
}

variable "disk_size" {
  type    = string
  default = "40960"
}

variable "dist_server" {
  type    = string
  default = "http://cdn.netbsd.org"
}

variable "esxi_disk_name" {
  type    = string
  default = "sd0"
}

variable "esxi_remote_datastore" {
  type    = string
  default = "${env("ESXI_REMOTE_DATASTORE")}"
}

variable "esxi_remote_host" {
  type    = string
  default = "${env("ESXI_REMOTE_HOST")}"
}

variable "esxi_remote_password" {
  type    = string
  default = "${env("ESXI_REMOTE_PASSWORD")}"
}

variable "esxi_remote_port" {
  type    = string
  default = "${env("ESXI_REMOTE_PORT")}"
}

variable "esxi_remote_username" {
  type    = string
  default = "${env("ESXI_REMOTE_USERNAME")}"
}

variable "esxi_vnc_over_websocket" {
  type    = string
  default = "true"
}

variable "headless" {
  type    = string
  default = "false"
}

variable "hostname" {
  type    = string
  default = "vagrant"
}

variable "hyperv_disk_name" {
  type    = string
  default = "sd0"
}

variable "hyperv_gateway" {
  type        = string
  default     = "192.168.1.1"
  description = "IP address of the gateway and the name server for the VM being built with Hyper-V builder"
}

variable "hyperv_host_cidr" {
  type        = string
  default     = "192.168.1.2/24"
  description = "CIDR notation of the VM IP address being built with Hyper-V builder"
}

variable "hyperv_netif" {
  type        = string
  default     = "hvn0"
  description = "Network interface name of the VM being build with Hyper-V builder"
}

variable "hyperv_ssh_host" {
  type        = string
  default     = "192.168.1.2"
  description = "IP address of the VM being built with Hyper-V builder"
}

variable "hyperv_switch_name" {
  type        = string
  default     = "Default Switch"
  description = "Network switch name on Hyper-V builder"
}

variable "extraction_wait" {
  type        = string
  default     = ""
  description = "Extra wait for extraction"
}

variable "iso_checksum" {
  type    = string
  default = "file:https://cdn.netbsd.org/pub/NetBSD/images/11.1/SHA512"
}

variable "iso_file_name" {
  type    = string
  default = "NetBSD-11.1-amd64.iso"
}

variable "iso_path" {
  type    = string
  default = "NetBSD/images/11.1"
}

variable "iso_url" {
  type        = string
  default     = null
  description = "Full path to the install media.  This URL will be the first preference if set."
}

variable "mem_size" {
  type    = string
  default = "1024"
}

variable "num_cpus" {
  type    = string
  default = "2"
}

variable "os_ver" {
  type    = string
  default = "11"
}

variable "package_arch" {
  type        = string
  default     = "amd64"
  description = "Architecture for binary packages."
}

variable "package_branch" {
  type        = string
  default     = "11.0_2026Q3"
  description = "pkgsrc branch name for binary packages."
}

variable "package_server" {
  type    = string
  default = "http://cdn.netbsd.org"
}

variable parallels_disk_name {
  type    = string
  default = "wd0"
}

variable "partition_name" {
  type        = string
  default     = "dk0"
  description = "Partition name of which NetBSD is install on"
}

variable "parallels_netif" {
  type        = string
  default     = "vtnet0"
  description = "Network interface for Parallels box."
}

variable "qemuargs" {
  type        = list(list(string))
  default     = []
  description = "Additional QEMU argument groups, appended to the storage and RNG devices."
}

variable "qemu_accelerator" {
  type    = string
  default = "kvm"
}

variable "qemu_binary" {
  type    = string
  default = "qemu-system-x86_64"
}

variable "qemu_cdrom_interface" {
  type        = string
  default     = null
  description = "CD-ROM interface for QEMU; null uses the plugin default."
}

variable "qemu_cpu_model" {
  type        = string
  default     = null
  description = "CPU model for QEMU; null uses the plugin default."
}

variable "qemu_disk_name" {
  type    = string
  default = "sd0"
}

variable "qemu_display" {
  type    = string
  default = ""
}

variable "qemu_efi_boot" {
  type        = bool
  default     = false
  description = "Enable UEFI boot for QEMU."
}

variable "qemu_efi_firmware_code" {
  type        = string
  default     = null
  description = "UEFI firmware code path for QEMU."
}

variable "qemu_efi_firmware_vars" {
  type        = string
  default     = null
  description = "UEFI variable-store template path for QEMU."
}

variable "qemu_ipv4_prefer" {
  type        = string
  default     = "YES"
  description = "Prefer IPv4 over IPv6 for QEMU and UTM box"
}

variable "qemu_machine_type" {
  type        = string
  default     = "pc"
  description = "Machine type for QEMU."
}

variable "qemu_use_default_display" {
  type    = string
  default = "true"
}

variable "ssh_password" {
  type    = string
  default = "vagrant"
}

variable "ssh_username" {
  type    = string
  default = "root"
}

variable "utm_disk_name" {
  type        = string
  default     = "ld4"
  description = "Disk name for UTM box"
}

variable "utm_keep_registered" {
  type        = bool
  default     = false
  description = "Set this to true to keep the VM registered with UTM"
}

variable "vagrant_group" {
  type    = string
  default = "vagrant"
}

variable "vagrant_password" {
  type    = string
  default = "vagrant"
}

variable "vagrant_username" {
  type    = string
  default = "vagrant"
}

variable "variant" {
  type    = string
  default = "dwm"
}

variable "virtualbox_disk_name" {
  type    = string
  default = "wd0"
}

variable "virtualbox_guest_os_type" {
  type    = string
  default = "NetBSD_64"
}

variable "vm_name" {
  type    = string
  default = "NetBSD-11.1"
}

variable "vmware_cdrom_adapter_type" {
  type        = string
  default     = "ide"
  description = "CD-ROM adapter type for VMware box."
}

variable "vmware_disk_adapter_type" {
  type        = string
  default     = "scsi"
  description = "Disk adapter type for VMware box."
}

variable "vmware_disk_name" {
  type    = string
  default = "sd0"
}

variable "vmware_guest_os_type" {
  type    = string
  default = "other-64"
}

variable "vmware_hardware_version" {
  type        = string
  default     = "19"
  description = "Hardware version for VMware box."
}

variable "vmware_network_adapter_type" {
  type        = string
  default     = "e1000"
  description = "Network adapter type for VMware box."
}

locals {
  boot_command_common = [
    "1<wait10><wait10><wait5>",                                                 # Welcome message
    "a<wait><enter><wait>",                                                     # Installation messages in English
    "${local.selector_keyboard_type[var.arch]}",                                # Keyboard type - US English; skip for aarch64
    "a<wait><enter><wait>",                                                     # NetBSD-11.1 Install System - Install NewtBSD to hard disk
    "b<wait><enter><wait>",                                                     # Shall we continue? - Yes
    "a<wait><enter><wait>",                                                     # Available disks - sd0
    "a<wait><enter><wait>",                                                     # Select a partitioning scheme - GPT
    "${local.selector_partition_geometry[var.arch]}",                           # Partition geometry - This is correct geometry; skip for aarch64
    "b<wait><enter><wait>",                                                     # Partition sizes - Use default partition sizes
    "x<wait><enter><wait>",                                                     # Review partition sizes - Partition sizes ok
    "b<enter><wait10><wait10><wait10>",                                         # Shall we continue? - Yes
    "${local.selector_bootblocks[var.arch]}",                                   # Select bootblocks - Use BIOS console; skip for aarch64
    "d<wait><enter><wait>",                                                     # Select distribution - Custom installation
    "${local.selector_compiler_tools[var.arch]}",                               # Distribution sets - Compiler tools - g (i386: e, aarch64: f)
    "${local.selector_manual_pages[var.arch]}",                                 # Distribution sets - Manual pages - i (i386: h, aarch64: i)
    "${local.selector_text_processors[var.arch]}",                              # Distribution sets - Text processing tools - m (i386: l, aarch64: n))
    "${local.selector_x11[var.arch]}",                                          # Distribution sets - X11 sets - n (i386: m, aarch64: o)
    "f<wait><enter><wait>",                                                     # Distribution sets - X11 sets - Select all the above sets
    "b<wait><enter><wait>",                                                     # Distribution sets - X11 sets - but X11 programming
    "x<wait><enter><wait>",                                                     # Distribution sets - X11 sets - Install selected X11 sets
    "x<wait><enter><wait>",                                                     # Distribution sets - Install selected sets
    "a<enter><wait10><wait10><wait10><wait10><wait10><wait10><wait10><wait10>", # Install from - CD-ROM
    "${var.extraction_wait}",                                                   # Extra wait for extraction
    "%s",                                                                       # Finisn sh MAKEDEV
    "%s",                                                                       # Finish /usr/sbin/certctl
    "<wait5><enter><wait5>",                                                    # The extraction of the selected sets for NetBSD is complete - Hit Enter to continue
    "${var.ssh_password}<wait><enter><wait>",                                   # New password - root password
    "${var.ssh_password}<wait><enter><wait>",                                   # Weak password warning - root password
    "${var.ssh_password}<wait><enter><wait><wait>",                             # Retype new password - root password
    "%s",                                                                       # local.selector_random_number_generator[join(",", var.arch, "${source.type}.${source.name}"]}", # Random number generator; not now - only for aarch64
    "g<wait><enter><wait>",                                                     # Configure the additional items - Enable sshd
    "h<wait><enter><wait>",                                                     # Configure the additional items - Enable ntpd
    "k<wait><enter><wait>",                                                     # Configure the additional items - Enable xdm
    "x<wait><enter><wait>",                                                     # Configure the additional items - Finished configuring
    "<wait><enter><wait5>",                                                     # Hit enter to continue
    "x<wait><enter><wait5>",                                                    # Exit Install System
  ]
  install_script_common = [
    "dhcpcd<wait><enter><wait10><wait5>",
    "ftp -o /tmp/install.sh http://{{ .HTTPIP }}:{{ .HTTPPort }}/install.sh<wait><enter><wait5>",
    "HTTPSERVER={{ .HTTPIP }}:{{ .HTTPPort }} DISK=%s PARTITION=%s HOSTNAME=${var.hostname} sh /tmp/install.sh<wait><enter><wait5>"
  ]
  iso_urls = compact([
    var.iso_url,
    "./iso/${var.iso_file_name}",
    "${var.dist_server}/pub/${var.iso_path}/${var.iso_file_name}"
  ])
  selector_keyboard_type = {
    "amd64" : "b<wait><enter><wait>",
    "i386" : "b<wait><enter><wait>",
    "aarch64" : ""
  }
  selector_partition_geometry = {
    "amd64" : "a<wait><enter><wait>",
    "i386" : "a<wait><enter><wait>",
    "aarch64" : ""
  }
  selector_bootblocks = {
    "amd64" : "a<wait><enter><wait>",
    "i386" : "a<wait><enter><wait>",
    "aarch64" : ""
  }
  selector_compiler_tools = {
    "amd64" : "g<wait><enter><wait>",
    "i386" : "e<wait><enter><wait>",
    "aarch64" : "f<wait><enter><wait>"
  }
  selector_manual_pages = {
    "amd64" : "j<wait><enter><wait>",
    "i386" : "h<wait><enter><wait>",
    "aarch64" : "i<wait><enter><wait>"
  }
  selector_text_processors = {
    "amd64" : "o<wait><enter><wait>",
    "i386" : "m<wait><enter><wait>",
    "aarch64" : "n<wait><enter><wait>"
  }
  selector_random_number_generator = {
    "amd64" : "",
    "i386" : "",
    "aarch64" : "a<enter><wait>${uuidv4()}<enter><wait10>"
  }
  selector_x11 = {
    "amd64" : "p<wait><enter><wait>",
    "i386" : "n<wait><enter><wait>",
    "aarch64" : "o<wait><enter><wait>"
  }
  selector_install_script = {
    "generic" : [
      "cat >> /mnt/etc/rc.conf << EOF",
      "#critical_filesystems_local=/var",
      "dhcpcd=YES",
      "rpcbind=YES",
      "#nfs_client=YES",
      "no_swap=YES",
      "lockd=YES",
      "statd=YES",
      "hostname=\"$HOSTNAME\"",
      "EOF",
    ],
    "hyperv" : [
      "cat >> /mnt/etc/rc.conf << EOF",
      "#critical_filesystems_local=/var",
      "dhcpcd=YES",
      "rpcbind=YES",
      "#nfs_client=YES",
      "no_swap=YES",
      "lockd=YES",
      "statd=YES",
      "hostname=$HOSTNAME",
      "ifconfig_$NETIF=\"inet $HOST_CIDR\"",
      "defaultroute=$GATEWAY",
      "EOF",
      "echo \"nameserver $GATEWAY\" > /mnt/etc/resolv.conf"
    ],
    "qemu" : [
      "cat << EOF >> /mnt/etc/rc.conf",
      "#critical_filesystems_local=/var",
      "dhcpcd=YES",
      "rpcbind=YES",
      "#nfs_client=YES",
      "no_swap=YES",
      "lockd=YES",
      "statd=YES",
      "hostname=\"$HOSTNAME\"",
      "EOF",
      "if [ \"$QEMU_IPV4_PREFER\" = \"YES\" ]; then",
      "	cat <<-EOF >> /mnt/etc/rc.conf",
      "	ip6addrctl=YES",
      "	ip6addrctl_policy=\"ipv4_prefer\"",
      "	dhcpcd_flags=\"-4\"",
      "	EOF",
      "fi"
    ],
    "vmware" : [
      "cat >> /mnt/etc/rc.conf << EOF",
      "#critical_filesystems_local=/var",
      "dhcpcd=YES",
      "rpcbind=YES",
      "#nfs_client=YES",
      "no_swap=YES",
      "lockd=YES",
      "statd=YES",
      "hostname=\"$HOSTNAME\"",
      "EOF",
      "if [ -f /tmp/dhcpcd.conf.new ]; then",
      "  mv /tmp/dhcpcd.conf.new /mnt/etc/dhcpcd.conf",
      "fi"
    ]
  }
  vm_name = "${var.vm_name}-${var.variant}-v${var.box_version}-${var.arch}"
}

source "hyperv-iso" "default" {
  boot_command = concat(
    split("\n", format(join("\n", local.boot_command_common), "", "", "")), [
      "ifconfig ${var.hyperv_netif} inet ${var.hyperv_host_cidr}<enter><wait5>",
      "ifconfig ${var.hyperv_netif} up<enter><wait10>",
      "ftp -o /tmp/install.sh http://{{ .HTTPIP }}:{{ .HTTPPort }}/install.sh<wait><enter><wait5>",
      "HTTPSERVER={{ .HTTPIP }}:{{ .HTTPPort }} DISK=${var.hyperv_disk_name} PARTITION=${var.partition_name} HOSTNAME=${var.hostname} HOST_CIDR=${var.hyperv_host_cidr} GATEWAY=${var.hyperv_gateway} NETIF=${var.hyperv_netif} sh /tmp/install.sh<wait><enter><wait5>"
    ]
  )
  boot_wait = var.boot_wait
  cpus      = var.num_cpus
  disk_size = var.disk_size
  headless  = var.headless
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      lines = local.selector_install_script["hyperv"]
    })
  }
  iso_checksum     = var.iso_checksum
  iso_urls         = local.iso_urls
  memory           = var.mem_size
  output_directory = "output/${local.vm_name}-hyperv"
  shutdown_command = "/sbin/shutdown -p now"
  ssh_host         = var.hyperv_ssh_host
  ssh_password     = var.ssh_password
  ssh_username     = var.ssh_username
  ssh_wait_timeout = "10000s"
  switch_name      = var.hyperv_switch_name
  vm_name          = "${local.vm_name}"
}

source "parallels-iso" "default" {
  boot_command = concat(
    split("\n", format(join("\n", local.boot_command_common), "", "", local.selector_random_number_generator[var.arch])),
    split("\n", format(join("\n", local.install_script_common), var.parallels_disk_name, var.partition_name))
  )
  boot_wait     = var.boot_wait
  cpus          = var.num_cpus
  disk_size     = var.disk_size
  disk_type     = "expand"
  guest_os_type = "other"
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      lines = local.selector_install_script["generic"]
    })
  }
  iso_checksum           = var.iso_checksum
  iso_urls               = local.iso_urls
  memory                 = var.mem_size
  output_directory       = "output/${local.vm_name}-parallels"
  parallels_tools_flavor = "other"
  parallels_tools_mode   = "disable"
  shutdown_command       = "/sbin/shutdown -p now"
  ssh_password           = var.ssh_password
  ssh_username           = var.ssh_username
  ssh_timeout            = "10000s"
  vm_name                = "${local.vm_name}"
}

source "qemu" "default" {
  accelerator = var.qemu_accelerator
  boot_command = concat(
    split("\n", format(join("\n", local.boot_command_common), "", "", "")), [
      "dhcpcd<wait><enter><wait10><wait5>",
      "ftp -o /tmp/install.sh http://{{ .HTTPIP }}:{{ .HTTPPort }}/install.sh<wait><enter><wait5>",
      "HTTPSERVER={{ .HTTPIP }}:{{ .HTTPPort }} DISK=${var.qemu_disk_name} PARTITION=${var.partition_name} HOSTNAME=${var.hostname} QEMU_IPV4_PREFER=${var.qemu_ipv4_prefer} sh /tmp/install.sh<wait><enter><wait5>"
    ]
  )
  boot_wait         = var.boot_wait
  cdrom_interface   = var.qemu_cdrom_interface
  cpu_model         = var.qemu_cpu_model
  disk_interface    = "virtio-scsi"
  display           = var.qemu_display
  efi_boot          = var.qemu_efi_boot
  efi_firmware_code = var.qemu_efi_firmware_code
  efi_firmware_vars = var.qemu_efi_firmware_vars
  format            = "qcow2"
  headless          = var.headless
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      lines = concat(local.selector_install_script["qemu"], var.arch == "aarch64" && var.qemu_efi_boot ? [
        "sh -e <<'QEMU_EFI'",
        file("${path.root}/qemu-efi.sh"),
        "QEMU_EFI"
      ] : [])
    })
  }
  iso_checksum     = var.iso_checksum
  iso_urls         = local.iso_urls
  machine_type     = var.qemu_machine_type
  memory           = var.mem_size
  net_device       = "virtio-net-pci"
  output_directory = "output/${local.vm_name}-qemu"
  qemu_binary      = var.qemu_binary
  qemuargs = concat([
    # ARM virt machines do not support the x86 thread topology.
    ["-smp", var.arch == "aarch64" ? "cpus=${var.num_cpus}" : "cpus=1,maxcpus=${var.num_cpus},threads=${var.num_cpus}"],
    ["-device", "virtio-rng-pci"],
    ["-device", "virtio-scsi-pci,id=scsi0"],
    ["-device", "scsi-hd,bus=scsi0.0,drive=drive0"]
  ], var.qemuargs)
  shutdown_command    = "/sbin/shutdown -p now"
  ssh_password        = var.ssh_password
  ssh_port            = 22
  ssh_timeout         = "10000s"
  ssh_username        = var.ssh_username
  use_default_display = var.qemu_use_default_display
  vm_name             = "${local.vm_name}"
}

source "utm-iso" "default" {
  boot_command = concat(
    split("\n", format(join("\n", local.boot_command_common), "", "", "")), [
      "dhcpcd<wait><enter><wait10><wait5>",
      "ftp -o /tmp/install.sh http://{{ .HTTPIP }}:{{ .HTTPPort }}/install.sh<wait><enter><wait5>",
      "HTTPSERVER={{ .HTTPIP }}:{{ .HTTPPort }} DISK=${var.utm_disk_name} PARTITION=${var.partition_name} HOSTNAME=${var.hostname} QEMU_IPV4_PREFER=${var.qemu_ipv4_prefer} sh /tmp/install.sh<wait><enter><wait5>"
    ]
  )
  boot_nopause          = true
  boot_wait             = var.boot_wait
  cpus                  = var.num_cpus
  display_hardware_type = "virtio-gpu-pci"
  display_nopause       = true
  disk_size             = var.disk_size
  export_nopause        = true
  guest_additions_mode  = "disable"
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      lines = local.selector_install_script["qemu"]
    })
  }
  hypervisor       = true
  iso_checksum     = var.iso_checksum
  iso_urls         = local.iso_urls
  keep_registered  = var.utm_keep_registered
  memory           = var.mem_size
  output_directory = "output/${local.vm_name}-utm"
  ssh_username     = var.ssh_username
  ssh_password     = var.ssh_password
  shutdown_command = "/sbin/shutdown -p now"
  uefi_boot        = true
  vm_backend       = "qemu"
  vm_icon          = "netbsd"
  vm_name          = "${local.vm_name}"
}

source "virtualbox-iso" "default" {
  boot_command = concat(
    split("\n", format(join("\n", local.boot_command_common), "", "", "")),
    split("\n", format(join("\n", local.install_script_common), var.virtualbox_disk_name, var.partition_name))
  )
  boot_wait            = var.boot_wait
  cpus                 = var.num_cpus
  disk_size            = var.disk_size
  guest_additions_mode = "disable"
  guest_os_type        = var.virtualbox_guest_os_type
  headless             = var.headless
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      lines = local.selector_install_script["generic"]
    })
  }
  iso_checksum     = var.iso_checksum
  iso_urls         = local.iso_urls
  memory           = var.mem_size
  output_directory = "output/${local.vm_name}-virtualbox"
  shutdown_command = "/sbin/shutdown -p now"
  ssh_password     = var.ssh_password
  ssh_port         = 22
  ssh_timeout      = "10000s"
  ssh_username     = var.ssh_username
  vboxmanage = [
    ["modifyvm", "{{ .Name }}", "--nat-localhostreachable1", "on"],
    ["modifyvm", "{{ .Name }}", "--natdnsproxy1", "on"],
    ["modifyvm", "{{ .Name }}", "--rtcuseutc", "on"]
  ]
  virtualbox_version_file = ".vbox_version"
  vm_name                 = "${local.vm_name}"
}

source "vmware-iso" "default" {
  boot_command = concat(
    split("\n", format(join("\n", local.boot_command_common), "<enter><wait5>", "<enter><wait5>", local.selector_random_number_generator[var.arch])),
    split("\n", format(join("\n", [
      "sed 's/^#clientid/clientid/;s/^duid/#duid/' /etc/dhcpcd.conf > /tmp/dhcpcd.conf.new<wait><enter>",
      "dhcpcd -f /tmp/dhcpcd.conf.new<wait><enter><wait10><wait5>",
      "ftp -o /tmp/install.sh http://{{ .HTTPIP }}:{{ .HTTPPort }}/install.sh<wait><enter><wait5>",
      "HTTPSERVER={{ .HTTPIP }}:{{ .HTTPPort }} DISK=%s PARTITION=%s HOSTNAME=${var.hostname} sh /tmp/install.sh<wait><enter><wait5>"
    ]), var.vmware_disk_name, var.partition_name))
  )
  boot_wait          = var.boot_wait
  cdrom_adapter_type = var.vmware_cdrom_adapter_type
  cpus               = var.num_cpus
  disk_adapter_type  = var.vmware_disk_adapter_type
  disk_size          = var.disk_size
  disk_type_id       = "0"
  guest_os_type      = var.vmware_guest_os_type
  headless           = var.headless
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      lines = local.selector_install_script["vmware"]
    })
  }
  iso_checksum         = var.iso_checksum
  iso_urls             = local.iso_urls
  memory               = var.mem_size
  network              = "nat"
  network_adapter_type = var.vmware_network_adapter_type
  output_directory     = "output/${local.vm_name}-vmware"
  shutdown_command     = "/sbin/shutdown -p now"
  ssh_password         = var.ssh_password
  ssh_port             = 22
  ssh_timeout          = "10000s"
  ssh_username         = var.ssh_username
  usb                  = true
  version              = var.vmware_hardware_version
  vhv_enabled          = true
  vm_name              = "${local.vm_name}"
  vmx_data = {
    "ethernet0.addressType"     = "generated"
    "ethernet0.present"         = "TRUE"
    "ethernet0.wakeOnPcktRcv"   = "FALSE"
    "remotedisplay.vnc.enabled" = "TRUE"
    "usb_xhci.present"          = "TRUE"
  }
}

source "vmware-iso" "esxi" {
  boot_command = concat(
    split("\n", format(join("\n", local.boot_command_common), "", "", "")),
    split("\n", format(join("\n", [
      "sed 's/^#clientid$/clientid/;s/^duid$/#duid/' /etc/dhcpcd.conf > /tmp/dhcpcd.conf.new<wait><enter>",
      "dhcpcd -f /tmp/dhcpcd.conf.new<wait><enter><wait10><wait5>",
      "ftp -o /tmp/install.sh http://{{ .HTTPIP }}:{{ .HTTPPort }}/install.sh<wait><enter><wait5>",
      "HTTPSERVER={{ .HTTPIP }}:{{ .HTTPPort }} DISK=%s PARTITION=%s HOSTNAME=${var.hostname} sh /tmp/install.sh<wait><enter><wait5>"
    ]), var.vmware_disk_name, var.partition_name))
  )
  boot_wait     = var.boot_wait
  cpus          = var.num_cpus
  disk_size     = var.disk_size
  disk_type_id  = "thin"
  guest_os_type = var.vmware_guest_os_type
  headless      = var.headless
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      lines = local.selector_install_script["vmware"]
    })
  }
  insecure_connection  = true
  iso_checksum         = var.iso_checksum
  iso_urls             = local.iso_urls
  memory               = var.mem_size
  network              = "bridged"
  network_adapter_type = "e1000"
  network_name         = "VM Network"
  output_directory     = "${local.vm_name}"
  remote_datastore     = var.esxi_remote_datastore
  remote_host          = var.esxi_remote_host
  remote_password      = var.esxi_remote_password
  remote_type          = "esx5"
  remote_username      = var.esxi_remote_username
  shutdown_command     = "/sbin/shutdown -p now"
  skip_export          = true
  ssh_password         = var.ssh_password
  ssh_port             = 22
  ssh_timeout          = "10000s"
  ssh_username         = var.ssh_username
  vhv_enabled          = true
  vm_name              = "${local.vm_name}"
  vmx_data = {
    "ethernet0.addressType"     = "generated"
    "ethernet0.present"         = "TRUE"
    "ethernet0.wakeOnPcktRcv"   = "FALSE"
    "remotedisplay.vnc.enabled" = "TRUE"
  }
  vnc_over_websocket = "${var.esxi_vnc_over_websocket}"
}

build {
  sources = [
    "source.hyperv-iso.default",
    "source.parallels-iso.default",
    "source.qemu.default",
    "source.utm-iso.default",
    "source.virtualbox-iso.default",
    "source.vmware-iso.default",
    "source.vmware-iso.esxi"
  ]

  provisioner "shell" {
    inline = [
      "echo \"PKG_PATH=${var.package_server}/pub/pkgsrc/packages/NetBSD/${var.package_arch}/${var.package_branch}/All\" > /etc/pkg_install.conf"
    ]
    inline_shebang = "/bin/sh -ex"
  }

  provisioner "shell" {
    only = ["qemu.default"]
    inline = [
      "if [ '${var.arch}' = aarch64 ]; then",
      "  mkdir -p /etc/X11/xorg.conf.d",
      "  printf '%s\\n' 'Section \"Device\"' '    Identifier \"Card0\"' '    Driver \"wsfb\"' 'EndSection' > /etc/X11/xorg.conf.d/wsfb.conf",
      "fi"
    ]
  }

  provisioner "shell" {
    environment_vars = [
      "DOAS=doas-6.3p2nb2",
      "RSYNC=rsync-3.5.2nb1",
      "VAGRANT_GROUP=${var.vagrant_group}",
      "VAGRANT_PASSWORD=${var.vagrant_password}",
      "VAGRANT_USER=${var.vagrant_username}"
    ]
    execute_command = "chmod +x {{ .Path }}; {{ .Vars }} PATH=$PATH:/usr/sbin {{ .Path }}"
    script          = "../provisioners/vagrant_netbsd8+.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "QEMU_GUEST_AGENT=qemu-guest-agent-11.1.1nb1"
    ]
    execute_command = "chmod +x {{ .Path }}; {{ .Vars }} PATH=$PATH:/usr/sbin {{ .Path }}"
    only = [
      "qemu.default",
      "utm-iso.default"
    ]
    script = "../provisioners/qemu.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "OPEN_VM_TOOLS=open-vm-tools-12.5.4nb4"
      #      "XF86_INPUT_VMMOUSE=xf86-input-vmmouse",
      #      "XF86_VIDEO_VMWARE=xf86-video-vmware"
    ]
    execute_command = "chmod +x {{ .Path }}; {{ .Vars }} PATH=$PATH:/usr/sbin {{ .Path }}"
    only = [
      "vmware-iso.*"
    ]
    script = "../provisioners/vmware-xorg_netbsd8+.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "DMENU=dmenu-5.4",
      "DWM=dwm-6.8",
      "ST_TERM=st-term-0.9.3",
      "VAGRANT_GROUP=${var.vagrant_group}",
      "VAGRANT_USER=${var.vagrant_username}",
      "X11VNC=x11vnc-0.9.17nb5",
      "XRANDR=xrandr-1.5.4"
    ]
    execute_command = "chmod +x {{ .Path }}; {{ .Vars }} PATH=$PATH:/usr/sbin {{ .Path }}"
    script          = "../provisioners/dwm+st+dmenu_netbsd9.3+.sh"
  }

  provisioner "shell" {
    except = [
      "vmware-iso.esxi"
    ]
    script = "../provisioners/disk_cleanup.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "ENABLE_DHCP=yes"
    ]
    script = "../provisioners/finalise.sh"
  }

  post-processor "vagrant" {
    compression_level = 9
    only = [
      "hyperv-iso.default",
      "parallels-iso.default",
      "virtualbox-iso.default",
      "vmware-iso.default"
    ]
    output               = "./${local.vm_name}-{{ .Provider }}.box"
    vagrantfile_template = "../vagrantfiles/Vagrantfile.NetBSD-8.3+"
  }

  post-processor "vagrant" {
    keep_input_artifact = true
    compression_level   = 9
    architecture        = var.arch == "aarch64" ? "arm64" : null
    only = [
      "qemu.default"
    ]
    output               = "./${local.vm_name}-{{ .Provider }}.box"
    vagrantfile_template = "../vagrantfiles/Vagrantfile.NetBSD-8.3+"
  }

  post-processor "utm-vagrant" {
    compression_level = 9
    only = [
      "utm-iso.default"
    ]
    output               = "./${local.vm_name}-{{ .Provider }}.box"
    vagrantfile_template = "../vagrantfiles/Vagrantfile.NetBSD-8.3+"
    architecture         = "arm64"
  }
}
