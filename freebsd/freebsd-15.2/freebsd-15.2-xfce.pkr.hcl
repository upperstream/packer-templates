packer {
  required_version = ">= 1.7.0"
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
      version = ">= 1.1.3"
    }
    vagrant = {
      source  = "github.com/hashicorp/vagrant"
      version = ">= 1.1.5"
    }
    virtualbox = {
      source  = "github.com/hashicorp/virtualbox"
      version = ">= 1.1.2"
    }
    vmware = {
      source  = "github.com/hashicorp/vmware"
      version = ">= 1.0.11, < 2.0.0"
    }
    utm = {
      source  = "github.com/naveenrajm7/utm"
      version = ">= v4.0.0"
    }
  }
}

variable "ABI" {
  type        = string
  default     = "FreeBSD:15:amd64"
  description = "FreeBSD package ABI."
}

variable "DISTRIBUTIONS" {
  type        = string
  default     = "'base.txz kernel.txz lib32.txz'"
  description = "Distribution sets to install."
}

variable "arandr_version" {
  type        = string
  default     = "0.1.11_3"
  description = "Version of `arandr` package."
}

variable "arch" {
  type        = string
  default     = "amd64"
  description = "Architecture name"
}

variable "boot_wait" {
  type        = string
  default     = "10s"
  description = "Override `boot_wait` default setting (10s)"
}

variable "box_version" {
  type        = string
  default     = "15.2.20261215"
  description = "Version of the Vagrant box."
}

variable "ca_root_nss_version" {
  type        = string
  default     = "3.132"
  description = "Version of `ca_root_nss` package."
}

variable "disk_size" {
  type        = string
  default     = "51200"
  description = "Disk size of the creating VM."
}

variable "dist_site" {
  type        = string
  default     = "https://download.freebsd.org/releases"
  description = "Distribution site URL"
}

variable "doas" {
  type        = string
  default     = "opendoas-6.8.2"
  description = "Version of `doas` package."
}

variable "esxi_hardware_version" {
  type        = string
  default     = "19"
  description = "Virtual hardware version of ESXi box."
}

variable "esxi_remote_datastore" {
  type        = string
  default     = "${env("ESXI_REMOTE_DATASTORE")}"
  description = "ESXi datastore name to create this box in."
}

variable "esxi_remote_host" {
  type        = string
  default     = "${env("ESXI_REMOTE_HOST")}"
  description = "Remote host name of the ESXi server to create this box on."
}

variable "esxi_remote_password" {
  type        = string
  default     = "${env("ESXI_REMOTE_PASSWORD")}"
  sensitive   = true
  description = "SSH password for the ESXi server to create this box."
}

variable "esxi_remote_username" {
  type        = string
  default     = "${env("ESXI_REMOTE_USERNAME")}"
  description = "SSH username for the ESXi server to create this box."
}

variable "esxi_vnc_over_websocket" {
  type        = string
  default     = "true"
  description = "Controls whether or not to use VNC over WebSocket feature for ESXi."
}

variable "headless" {
  type        = string
  default     = "false"
  description = "Launch the virtual machine in headless mode if set to `true`."
}

variable "hyperv_netif" {
  type        = list(string)
  default     = ["hn0"]
  description = "Network interface for Hyper-V box."
}

variable "hyperv_partition" {
  type        = string
  default     = "da0"
  description = "Disk name for Hyper-V box."
}

variable "hyperv_switch_name" {
  type        = string
  default     = "Default Switch"
  description = "Network switch name on Packer Hyper-V builder."
}

variable "iso_checksum" {
  type        = string
  default     = "file:https://download.freebsd.org/releases/ISO-IMAGES/15.2/CHECKSUM.SHA256-FreeBSD-15.2-RELEASE-amd64"
  description = "SHA256 checksum of the install media."
}

variable "iso_name" {
  type        = string
  default     = "FreeBSD-15.2-RELEASE-amd64-dvd1.iso"
  description = "File name of the install media."
}

variable "iso_path" {
  type        = string
  default     = "releases/ISO-IMAGES/15.2"
  description = "Relative path to search the install media."
}

variable "mem_size" {
  type        = string
  default     = "1024"
  description = "RAM size of the creating VM."
}

variable "num_cpus" {
  type        = string
  default     = "2"
  description = "Number of virtual CPUs."
}

variable "open_vm_tools_version" {
  type        = string
  default     = "13.1.0,2"
  description = "Version of `open-vm-tools` package."
}

variable "os_version" {
  type        = string
  default     = "15.2-RELEASE"
  description = "OS version"
}

variable "parallels_netif" {
  type        = list(string)
  default     = ["vtnet0"]
  description = "Network interface for Parallels box."
}

variable "parallels_partition" {
  type        = string
  default     = "ada0"
  description = "Disk name for Parallels box."
}

variable "qemuargs" {
  type        = list(list(string))
  default     = []
  description = "Additional QEMU argument groups."
}

variable "qemu_accelerator" {
  type        = string
  default     = "kvm"
  description = "Accelerator for QEMU."
}

variable "qemu_binary" {
  type        = string
  default     = "qemu-system-x86_64"
  description = "Name of QEMU binary"
}

variable "qemu_cdrom_interface" {
  type        = string
  default     = null
  description = "CD-ROM interface for QEMU; null uses the plugin default."
}

variable "qemu_display" {
  type        = string
  default     = ""
  description = "Value for `-display` option for QEMU."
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

variable "qemu_machine_type" {
  type        = string
  default     = "pc"
  description = "Machine type for QEMU."
}

variable "qemu_netif" {
  type        = list(string)
  default     = ["vtnet0"]
  description = "Network interface for QEMU box."
}

variable "qemu_partition" {
  type        = string
  default     = "vtbd0"
  description = "Disk name for QEMU box."
}

variable "qemu_use_default_display" {
  type        = string
  default     = "true"
  description = "Do not pass `-display` option to QEMU if `true`."
}

variable "root_password" {
  type        = string
  default     = "vagrant"
  sensitive   = false
  description = "Password for `root` user."
}

variable "slim_version" {
  type        = string
  default     = "1.3.6_29"
  description = "Version of `slim` package."
}

variable "ssh_timeout" {
  type        = string
  default     = "60m"
  description = "SSH timeout to connect this box being created."
}

variable "utm_keep_registered" {
  type        = bool
  default     = false
  description = "Set this to true to keep the VM registered with UTM."
}

variable "utm_netif" {
  type        = list(string)
  default     = ["vtnet0", "vtnet1"]
  description = "Network interfaces for UTM box."
}

variable "utm_partition" {
  type        = string
  default     = "vtbd0"
  description = "Disk name for UTM box."
}

variable "vagrant_group" {
  type        = string
  default     = "vagrant"
  description = "Group name that `vagrant_username` belongs to."
}

variable "vagrant_password" {
  type        = string
  default     = "vagrant"
  sensitive   = false
  description = "Password for `vagrant_username`.  This is also used for SSH password during build time."
}

variable "vagrant_username" {
  type        = string
  default     = "vagrant"
  description = "User name used for runtime.  This is also used for SSH user name during build time."
}

variable "variant" {
  type        = string
  default     = "xfce"
  description = "Variant name used in VM and box names."
}

variable "virtualbox_guest_os_type" {
  type        = string
  default     = "FreeBSD_64"
  description = "Guest OS type of VirtualBox box."
}

variable "virtualbox_netif" {
  type        = list(string)
  default     = ["em0"]
  description = "Network interface for VirtualBox box."
}

variable "virtualbox_partition" {
  type        = string
  default     = "ada0"
  description = "Disk name for VirtualBox box."
}

variable "vm_name" {
  type        = string
  default     = "FreeBSD-15.2-RELEASE"
  description = "VM name of the creating box."
}

variable "vmware_disk_adapter_type" {
  type        = string
  default     = "scsi"
  description = "Disk adapter type for VMware box."
}

variable "vmware_guest_os_type" {
  type        = string
  default     = "freebsd-64"
  description = "Guest OS type of VMware box."
}

variable "vmware_hardware_version" {
  type        = string
  default     = "19"
  description = "Hardware version for VMware box."
}

variable "vmware_netif" {
  type        = list(string)
  default     = ["em0"]
  description = "Network interface name for VMware box."
}

variable "vmware_network_adapter_type" {
  type        = string
  default     = "e1000"
  description = "Network adapter type for VMware box."
}

variable "vmware_partition" {
  type        = string
  default     = "da0"
  description = "Disk name for VMware box."
}

variable "xf86_input_vmmouse" {
  type        = string
  default     = "xf86-input-vmmouse-13.1.0_7"
  description = "Package for X.Org vmmouse input driver"
}

variable "xf86_video_vmware" {
  type        = string
  default     = "xf86-video-vmware-13.4.0"
  description = "Package for X.Org vmware display driver"
}

variable "xrdp_version" {
  type        = string
  default     = "0.10.6.1_3,1"
  description = "Version of `xrdp` package."
}

variable "xterm_version" {
  type        = string
  default     = "411"
  description = "Version of `xterm` package."
}

locals {
  boot_command = [
    "%s",
    "<wait10><wait10><wait10><wait10>",
    "s",
    "<wait5>",
    "%s",
    "fetch -o /tmp/install.sh http://{{ .HTTPIP }}:{{ .HTTPPort }}/install.sh<enter>",
    "<wait>",
    "bsdinstall script /tmp/install.sh<enter>",
    "<wait10><wait10><wait10><wait10><wait10><wait10>"
  ]
  bsdinstall_distsite = "${var.dist_site}/${replace(var.arch, "aarch64", "arm64/aarch64")}/${var.os_version}/"
  first_boot_command  = (var.arch == "aarch64") ? "" : "<enter>"
  iso_urls = [
    "./iso/${var.iso_name}",
    "https://download.freebsd.org/${var.iso_path}/${var.iso_name}",
    "http://ftp.jp.freebsd.org/pub/FreeBSD/${var.iso_path}/${var.iso_name}",
    "http://ftp6.jp.freebsd.org/pub/FreeBSD/${var.iso_path}/${var.iso_name}",
    "http://ftp11.freebsd.org/pub/FreeBSD/${var.iso_path}/${var.iso_name}",
    "https://ftp4.tw.freebsd.org/pub/FreeBSD/${var.iso_path}/${var.iso_name}"
  ]
  vm_name = "${var.vm_name}-${var.variant}-v${var.box_version}-${var.arch}"
}

source "hyperv-iso" "default" {
  boot_command = split("\n", format(join("\n", local.boot_command), local.first_boot_command, join("", [for netif in var.hyperv_netif : "dhclient ${netif}<enter><wait5>"])))
  boot_wait    = var.boot_wait
  cpus         = var.num_cpus
  disk_size    = var.disk_size
  headless     = var.headless
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      "variables" = {
        "BSDINSTALL_DISTDIR"      = "/usr/freebsd-dist"
        "BSDINSTALL_DISTSITE"     = local.bsdinstall_distsite
        "export DISTRIBUTIONS"    = var.DISTRIBUTIONS
        "export ZFSBOOT_DISKS"    = var.hyperv_partition
        "export nonInteractive"   = "YES"
        "export ABI"              = var.ABI
        "export CA_ROOT_NSS"      = "ca_root_nss-${var.ca_root_nss_version}"
        "export DOAS"             = var.doas
        "export NETIF"            = "\"${join(" ", var.hyperv_netif)}\""
        "export ROOT_PASSWORD"    = var.root_password
        "export VAGRANT_USER"     = var.vagrant_username
        "export VAGRANT_PASSWORD" = var.vagrant_password
        "export VAGRANT_GROUP"    = var.vagrant_group
      },
      "make_conf" = {
        "WITHOUT_X11" = ""
      }
    })
  }
  iso_checksum     = var.iso_checksum
  iso_urls         = local.iso_urls
  memory           = var.mem_size
  output_directory = "output/${local.vm_name}-hyperv"
  shutdown_command = "shutdown -p now"
  ssh_password     = var.root_password
  ssh_timeout      = var.ssh_timeout
  ssh_username     = "root"
  switch_name      = var.hyperv_switch_name
  vm_name          = local.vm_name
}

source "parallels-iso" "default" {
  boot_command  = split("\n", format(join("\n", local.boot_command), local.first_boot_command, join("", [for netif in var.parallels_netif : "dhclient ${netif}<enter><wait5>"])))
  boot_wait     = var.boot_wait
  cpus          = "${var.num_cpus}"
  disk_size     = "${var.disk_size}"
  disk_type     = "expand"
  guest_os_type = "freebsd"
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      "variables" = {
        "BSDINSTALL_DISTDIR"      = "/usr/freebsd-dist"
        "BSDINSTALL_DISTSITE"     = local.bsdinstall_distsite
        "export DISTRIBUTIONS"    = var.DISTRIBUTIONS
        "export ZFSBOOT_DISKS"    = var.parallels_partition
        "export nonInteractive"   = "YES"
        "export ABI"              = var.ABI
        "export CA_ROOT_NSS"      = "ca_root_nss-${var.ca_root_nss_version}"
        "export DOAS"             = var.doas
        "export NETIF"            = "\"${join(" ", var.parallels_netif)}\""
        "export ROOT_PASSWORD"    = var.root_password
        "export VAGRANT_USER"     = var.vagrant_username
        "export VAGRANT_PASSWORD" = var.vagrant_password
        "export VAGRANT_GROUP"    = var.vagrant_group
      },
      "make_conf" = {
        "WITHOUT_X11" = ""
      }
    })
  }
  iso_checksum           = "${var.iso_checksum}"
  iso_urls               = local.iso_urls
  memory                 = "${var.mem_size}"
  output_directory       = "output/${local.vm_name}-parallels"
  parallels_tools_flavor = "other"
  parallels_tools_mode   = "disable"
  shutdown_command       = "shutdown -p now"
  ssh_password           = "${var.root_password}"
  ssh_timeout            = var.ssh_timeout
  ssh_username           = "root"
  vm_name                = local.vm_name
}

source "qemu" "default" {
  accelerator       = var.qemu_accelerator
  boot_command      = split("\n", format(join("\n", local.boot_command), local.first_boot_command, join("", [for netif in var.qemu_netif : "dhclient ${netif}<enter><wait5>"])))
  boot_wait         = var.boot_wait
  cdrom_interface   = var.qemu_cdrom_interface
  cpu_model         = "host"
  cpus              = var.num_cpus
  disk_compression  = true
  disk_interface    = "virtio"
  disk_size         = var.disk_size
  display           = var.qemu_display
  efi_boot          = var.qemu_efi_boot
  efi_firmware_code = var.qemu_efi_firmware_code
  efi_firmware_vars = var.qemu_efi_firmware_vars
  format            = "qcow2"
  headless          = var.headless
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      "variables" = {
        "BSDINSTALL_DISTDIR"      = "/usr/freebsd-dist"
        "BSDINSTALL_DISTSITE"     = local.bsdinstall_distsite
        "export DISTRIBUTIONS"    = var.DISTRIBUTIONS
        "export ZFSBOOT_DISKS"    = var.qemu_partition
        "export nonInteractive"   = "YES"
        "export ABI"              = var.ABI
        "export CA_ROOT_NSS"      = "ca_root_nss-${var.ca_root_nss_version}"
        "export DOAS"             = var.doas
        "export NETIF"            = "\"${join(" ", var.qemu_netif)}\""
        "export ROOT_PASSWORD"    = var.root_password
        "export VAGRANT_USER"     = var.vagrant_username
        "export VAGRANT_PASSWORD" = var.vagrant_password
        "export VAGRANT_GROUP"    = var.vagrant_group
      },
      "make_conf" = {
        "WITHOUT_X11" = ""
      }
    })
  }
  iso_checksum        = var.iso_checksum
  iso_urls            = local.iso_urls
  machine_type        = var.qemu_machine_type
  memory              = var.mem_size
  net_device          = "virtio-net"
  output_directory    = "output/${local.vm_name}-qemu"
  qemuargs            = var.qemuargs
  qemu_binary         = var.qemu_binary
  shutdown_command    = "shutdown -p now"
  ssh_password        = var.root_password
  ssh_timeout         = var.ssh_timeout
  ssh_username        = "root"
  use_default_display = var.qemu_use_default_display
  vm_name             = local.vm_name
}

source "utm-iso" "default" {
  boot_command          = split("\n", format(join("\n", local.boot_command), local.first_boot_command, join("", [for netif in var.utm_netif : "dhclient ${netif}<enter><wait5>"])))
  boot_nopause          = true
  boot_wait             = var.boot_wait
  cpus                  = var.num_cpus
  disk_size             = var.disk_size
  display_hardware_type = "virtio-gpu-pci"
  display_nopause       = true
  export_nopause        = true
  guest_additions_mode  = "disable"
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      "variables" = {
        "BSDINSTALL_DISTDIR"      = "/usr/freebsd-dist"
        "BSDINSTALL_DISTSITE"     = local.bsdinstall_distsite
        "export DISTRIBUTIONS"    = var.DISTRIBUTIONS
        "export ZFSBOOT_DISKS"    = var.utm_partition
        "export nonInteractive"   = "YES"
        "export ABI"              = var.ABI
        "export CA_ROOT_NSS"      = "ca_root_nss-${var.ca_root_nss_version}"
        "export DOAS"             = var.doas
        "export NETIF"            = "\"${join(" ", var.utm_netif)}\""
        "export ROOT_PASSWORD"    = var.root_password
        "export VAGRANT_USER"     = var.vagrant_username
        "export VAGRANT_PASSWORD" = var.vagrant_password
        "export VAGRANT_GROUP"    = var.vagrant_group
      },
      "make_conf" = {
        "WITHOUT_X11" = ""
      }
    })
  }
  hypervisor       = true
  iso_checksum     = var.iso_checksum
  iso_urls         = local.iso_urls
  keep_registered  = var.utm_keep_registered
  memory           = var.mem_size
  output_directory = "output/${local.vm_name}-utm"
  shutdown_command = "shutdown -p now"
  ssh_password     = var.root_password
  ssh_timeout      = var.ssh_timeout
  ssh_username     = "root"
  uefi_boot        = true
  vm_backend       = "qemu"
  vm_icon          = "freebsd"
  vm_name          = local.vm_name
}

source "virtualbox-iso" "default" {
  boot_command         = split("\n", format(join("\n", local.boot_command), local.first_boot_command, join("", [for netif in var.virtualbox_netif : "dhclient ${netif}<enter><wait5>"])))
  boot_wait            = var.boot_wait
  cpus                 = var.num_cpus
  disk_size            = var.disk_size
  guest_additions_mode = "disable"
  guest_os_type        = var.virtualbox_guest_os_type
  headless             = var.headless
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      "variables" = {
        "BSDINSTALL_DISTDIR"      = "/usr/freebsd-dist"
        "BSDINSTALL_DISTSITE"     = local.bsdinstall_distsite
        "export DISTRIBUTIONS"    = var.DISTRIBUTIONS
        "export ZFSBOOT_DISKS"    = var.virtualbox_partition
        "export nonInteractive"   = "YES"
        "export ABI"              = var.ABI
        "export CA_ROOT_NSS"      = "ca_root_nss-${var.ca_root_nss_version}"
        "export DOAS"             = var.doas
        "export NETIF"            = "\"${join(" ", var.virtualbox_netif)}\""
        "export ROOT_PASSWORD"    = var.root_password
        "export VAGRANT_USER"     = var.vagrant_username
        "export VAGRANT_PASSWORD" = var.vagrant_password
        "export VAGRANT_GROUP"    = var.vagrant_group
      },
      "make_conf" = {
        "WITHOUT_X11" = ""
      }
    })
  }
  iso_checksum     = var.iso_checksum
  iso_urls         = local.iso_urls
  memory           = var.mem_size
  output_directory = "output/${local.vm_name}-virtualbox"
  shutdown_command = "shutdown -p now"
  ssh_password     = var.root_password
  ssh_timeout      = var.ssh_timeout
  ssh_username     = "root"
  vboxmanage = [
    ["modifyvm", "{{ .Name }}", "--nat-localhostreachable1", "on"],
    ["modifyvm", "{{ .Name }}", "--rtcuseutc", "on"],
    ["modifyvm", "{{ .Name }}", "--vram", "16"]
  ]
  vm_name = local.vm_name
}

source "vmware-iso" "default" {
  boot_command      = split("\n", format(join("\n", local.boot_command), local.first_boot_command, join("", [for netif in var.vmware_netif : "dhclient ${netif}<enter><wait5>"])))
  boot_wait         = var.boot_wait
  cpus              = var.num_cpus
  disk_adapter_type = var.vmware_disk_adapter_type
  disk_size         = var.disk_size
  disk_type_id      = "0"
  guest_os_type     = var.vmware_guest_os_type
  headless          = var.headless
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      "variables" = {
        "BSDINSTALL_DISTDIR"      = "/usr/freebsd-dist"
        "BSDINSTALL_DISTSITE"     = local.bsdinstall_distsite
        "export DISTRIBUTIONS"    = var.DISTRIBUTIONS
        "export ZFSBOOT_DISKS"    = var.vmware_partition
        "export nonInteractive"   = "YES"
        "export ABI"              = var.ABI
        "export CA_ROOT_NSS"      = "ca_root_nss-${var.ca_root_nss_version}"
        "export DOAS"             = var.doas
        "export NETIF"            = "\"${join(" ", var.vmware_netif)}\""
        "export ROOT_PASSWORD"    = var.root_password
        "export VAGRANT_USER"     = var.vagrant_username
        "export VAGRANT_PASSWORD" = var.vagrant_password
        "export VAGRANT_GROUP"    = var.vagrant_group
      },
      "make_conf" = {
        "WITHOUT_X11" = ""
      }
    })
  }
  iso_checksum         = var.iso_checksum
  iso_urls             = local.iso_urls
  memory               = var.mem_size
  network              = "nat"
  network_adapter_type = var.vmware_network_adapter_type
  output_directory     = "output/${local.vm_name}-vmware"
  shutdown_command     = "shutdown -p now"
  ssh_password         = var.root_password
  ssh_timeout          = var.ssh_timeout
  ssh_username         = "root"
  usb                  = true
  version              = var.vmware_hardware_version
  vhv_enabled          = true
  vm_name              = local.vm_name
  vmx_data = {
    "ethernet0.addressType"     = "generated"
    "ethernet0.present"         = "TRUE"
    "ethernet0.wakeOnPcktRcv"   = "FALSE"
    "remotedisplay.vnc.enabled" = "TRUE"
    "svga.vramSize"             = "16777216"
    "usb_xhci.present"          = "TRUE"
  }
}

source "vmware-iso" "esxi" {
  boot_command  = split("\n", format(join("\n", local.boot_command), local.first_boot_command, join("", [for netif in var.vmware_netif : "dhclient ${netif}<enter><wait5>"])))
  boot_wait     = var.boot_wait
  cpus          = var.num_cpus
  disk_size     = var.disk_size
  disk_type_id  = "thin"
  guest_os_type = var.vmware_guest_os_type
  headless      = var.headless
  http_content = {
    "/install.sh" = templatefile("${path.root}/install.sh.pkrtpl.hcl", {
      "variables" = {
        "BSDINSTALL_DISTDIR"      = "/usr/freebsd-dist"
        "BSDINSTALL_DISTSITE"     = local.bsdinstall_distsite
        "export DISTRIBUTIONS"    = var.DISTRIBUTIONS
        "export ZFSBOOT_DISKS"    = var.vmware_partition
        "export nonInteractive"   = "YES"
        "export ABI"              = var.ABI
        "export CA_ROOT_NSS"      = "ca_root_nss-${var.ca_root_nss_version}"
        "export DOAS"             = var.doas
        "export NETIF"            = "\"${join(" ", var.vmware_netif)}\""
        "export ROOT_PASSWORD"    = var.root_password
        "export VAGRANT_USER"     = var.vagrant_username
        "export VAGRANT_PASSWORD" = var.vagrant_password
        "export VAGRANT_GROUP"    = var.vagrant_group
      },
      "make_conf" = {
        "WITHOUT_X11" = ""
      }
    })
  }
  insecure_connection  = true
  iso_checksum         = var.iso_checksum
  iso_urls             = local.iso_urls
  memory               = var.mem_size
  network              = "bridged"
  network_adapter_type = "e1000"
  output_directory     = "output/${local.vm_name}-esxi"
  remote_datastore     = var.esxi_remote_datastore
  remote_host          = var.esxi_remote_host
  remote_password      = var.esxi_remote_password
  remote_type          = "esx5"
  remote_username      = var.esxi_remote_username
  shutdown_command     = "shutdown -p now"
  skip_export          = true
  ssh_password         = var.root_password
  ssh_timeout          = var.ssh_timeout
  ssh_username         = "root"
  version              = var.esxi_hardware_version
  vhv_enabled          = true
  vm_name              = local.vm_name
  vmx_data = {
    "ethernet0.addressType"     = "generated"
    "ethernet0.networkName"     = "VM Network"
    "ethernet0.present"         = "TRUE"
    "ethernet0.wakeOnPcktRcv"   = "FALSE"
    "remotedisplay.vnc.enabled" = "TRUE"
    "svga.vramSize"             = "16777216"
  }
  vnc_over_websocket = var.esxi_vnc_over_websocket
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
    environment_vars = [
      "VAGRANT_PASSWORD=${var.vagrant_password}",
      "VAGRANT_USER=${var.vagrant_username}"
    ]
    execute_command = "chmod +x {{ .Path }}; env {{ .Vars }} {{ .Path }}"
    script          = "../provisioners/vagrant-11.1+.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "PARALLELS_WITH_XORG=yes",
      "XF86_VIDEO_SCFB=xf86-video-scfb-0.0.7_2"
    ]
    execute_command = "chmod +x {{ .Path }}; env {{ .Vars }} {{ .Path }}"
    only = [
      "parallels-iso.default"
    ]
    script = "../provisioners/parallels.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "QEMU_WITH_XORG=yes",
      "QEMU_GUEST_AGENT=qemu-guest-agent-11.1.2_1",
      "XF86_VIDEO=${var.arch == "aarch64" ? "xf86-video-scfb-0.0.7_2" : "xf86-video-vesa-2.6.0"}"
    ]
    execute_command = "chmod +x {{ .Path }}; env {{ .Vars }} {{ .Path }}"
    only = [
      "qemu.default"
    ]
    script = "../provisioners/qemu.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "UTM_WITH_XORG=yes",
      "QEMU_GUEST_AGENT=qemu-guest-agent-11.1.2_1",
      "XF86_VIDEO=xf86-video-vesa-2.6.0"
    ]
    execute_command = "chmod +x {{ .Path }}; env {{ .Vars }} {{ .Path }}"
    only = [
      "utm-iso.default"
    ]
    script = "../provisioners/utm.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "VIRTUALBOX_OSE_ADDITIONS=virtualbox-ose-additions-70-7.0.26.1501000_2"
    ]
    execute_command = "chmod +x {{ .Path }}; env {{ .Vars }} {{ .Path }}"
    only = [
      "virtualbox-iso.default"
    ]
    script = "../provisioners/virtualbox_ose_additions-10.4+.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "OPEN_VM_TOOLS=open-vm-tools-${var.open_vm_tools_version}",
      "VMWARE_WITH_XORG=1",
      "XF86_INPUT_VMMOUSE=${var.xf86_input_vmmouse}",
      "XF86_VIDEO_VMWARE=${var.xf86_video_vmware}"
    ]
    execute_command = "chmod +x {{ .Path }}; env {{ .Vars }} {{ .Path }}"
    only = [
      "vmware-iso.default",
      "vmware-iso.esxi"
    ]
    script = "../provisioners/vmware-guest.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "ARANDR=arandr-${var.arandr_version}",
      "SLIM=slim-${var.slim_version}",
      "SLIM_THEMES=slim-themes-1.0.1_2",
      "TWM=twm-1.0.13.1",
      "VAGRANT_USER=${var.vagrant_username}",
      "XCLOCK=xclock-1.2.1",
      "XFCE=xfce-4.20_2",
      "XORG_MINIMAL=xorg-minimal-7.5.2_3",
      "XORGXRDP=xorgxrdp-0.10.5_1",
      "XRANDR=xrandr-1.5.4",
      "XRDP=xrdp-${var.xrdp_version}",
      "XTERM=xterm-${var.xterm_version}"
    ]
    execute_command = "chmod +x {{ .Path }}; env {{ .Vars }} {{ .Path }}"
    scripts = [
      "../provisioners/xorg_freebsd15.1.sh",
      "../provisioners/xfce.sh",
      "../provisioners/slim.sh",
      "../provisioners/xrdp.sh",
      "../provisioners/cleanup.sh"
    ]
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
    vagrantfile_template = "../vagrantfiles/Vagrantfile.FreeBSD-13.2+"
  }

  post-processor "vagrant" {
    keep_input_artifact = true
    compression_level   = 9
    only = [
      "qemu.default"
    ]
    output               = "./${local.vm_name}-{{ .Provider }}.box"
    vagrantfile_template = "../vagrantfiles/Vagrantfile.FreeBSD-13.2+"
  }

  post-processor "utm-vagrant" {
    compression_level = 9
    only = [
      "utm-iso.default"
    ]
    output               = "./${local.vm_name}-{{ .Provider }}.box"
    vagrantfile_template = "../vagrantfiles/Vagrantfile.FreeBSD-13.2+"
  }
}
