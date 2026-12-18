packer {
  required_version = ">= 1.7.0"
  required_plugins {
    hyperv = {
      source  = "github.com/hashicorp/hyperv"
      version = ">= 1.1.4"
    }
    parallels = {
      source  = "github.com/hashicorp/parallels"
      version = ">= 1.2.8"
    }
    qemu = {
      source  = "github.com/hashicorp/qemu"
      version = ">= 1.1.3"
    }
    utm = {
      source  = "github.com/naveenrajm7/utm"
      version = ">= v4.0.0"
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
      version = ">= 1.1.0, < 2.0.0"
    }
  }
}

variable "archive_mirror" {
  type        = string
  default     = "http://archive.ubuntu.com/ubuntu"
  description = "Package archive mirror URL."
}

variable "boot_command_prefix" {
  type        = string
  default     = ""
  description = "Additional installer boot keystrokes."
}

variable "boot_wait" {
  type        = string
  default     = "10s"
  description = "Override `boot_wait` default setting, which is 10s."
}

variable "box_version" {
  type        = string
  default     = "2610.0.20261015"
  description = "Version number of this Vagrant box."
}

variable "cpu" {
  type        = string
  default     = "amd64"
  description = "CPU"
}

variable "disk_size" {
  type        = string
  default     = "51200"
  description = "The size of the primary storage."
}

variable "esxi_boot_mode" {
  type        = string
  default     = "efi"
  description = "Installer boot mode for ESXi."
}

variable "esxi_guest_os_type" {
  type        = string
  default     = "ubuntu-64"
  description = "Guest OS type of ESXi box.  Change to `other5xlinux-64` or `other5xlinux` if you want to use USB 3.1 controller with this box."
}

variable "esxi_hardware_version" {
  type        = string
  default     = "19"
  description = "Virtual hardware version of ESXi box."
}

variable "esxi_insecure_connection" {
  type        = bool
  default     = false
  description = "Skip ESXi TLS certificate verification only with explicit opt-in."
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
  description = "SSH password for the ESXi server to create this box."
}

variable "esxi_remote_username" {
  type        = string
  default     = "${env("ESXI_REMOTE_USERNAME")}"
  description = "SSH username for the ESXi server to create this box."
}

variable "esxi_vhv_enabled" {
  type        = bool
  default     = false
  description = "Enable nested virtualisation on ESXi VM."
}

variable "esxi_vnc_over_websocket" {
  type        = string
  default     = "true"
  description = "Connect VNC server over a websocket for building ESXi box."
}

variable "headless" {
  type        = string
  default     = "false"
  description = "VM window is not displayed if true."
}

variable "hyperv_boot_mode" {
  type        = string
  default     = "efi"
  description = "Installer boot mode for Hyper-V."
}

variable "hyperv_switch_name" {
  type        = string
  default     = "Default Switch"
  description = "Switch name for Hyper-V box."
}

variable "iso_checksum" {
  type        = string
  default     = "file:https://releases.ubuntu.com/26.10/SHA256SUMS"
  description = "SHA256 checksum of the install media."
}

variable "iso_name" {
  type        = string
  default     = "ubuntu-26.10-live-server-amd64.iso"
  description = "File name of the install media."
}

variable "iso_url" {
  type        = string
  default     = null
  description = "Full path to the install media.  This URL will be the first preference if set."
}

variable "mem_size" {
  type        = string
  default     = "4096"
  description = "Memory size of this box."
}

variable "num_cpus" {
  type        = string
  default     = "2"
  description = "The number of CPUs of this box."
}

variable "os_version" {
  type        = string
  default     = "26.10"
  description = "Ubuntu release version used in installation media URLs."
}

variable "parallels_boot_mode" {
  type        = string
  default     = "efi"
  description = "`bios` or `efi` for Parallels box."
}

variable "parallels_tools_flavor" {
  type        = string
  default     = "lin"
  description = "The flavour name of Parallels Tools."
}

variable "release" {
  type        = string
  default     = "release"
  description = "Installation media directory on cdimages.ubuntu.com."
}

variable "qemu_accelerator" {
  type        = string
  default     = "kvm"
  description = "QEMU accelerator, such as kvm, hvf or tcg."
}

variable "qemu_binary" {
  type        = string
  default     = "qemu-system-x86_64"
  description = "QEMU system emulator executable."
}

variable "qemu_boot_mode" {
  type        = string
  default     = "efi"
  description = "`bios` or `efi` for QEMU box."
}

variable "qemu_cdrom_interface" {
  type        = string
  default     = null
  description = "QEMU CD-ROM interface; null uses the plugin default."
}

variable "qemu_cpu_model" {
  type        = string
  default     = null
  description = "QEMU CPU model; null uses the plugin default."
}

variable "qemu_display" {
  type        = string
  default     = ""
  description = "Display name for QEMU box."
}

variable "qemu_efi_boot" {
  type        = bool
  default     = false
  description = "Boot QEMU with UEFI firmware."
}

variable "qemu_efi_firmware_code" {
  type        = string
  default     = null
  description = "Path to QEMU UEFI firmware code; null uses the plugin default."
}

variable "qemu_efi_firmware_vars" {
  type        = string
  default     = null
  description = "Path to the QEMU UEFI variable-store template."
}

variable "qemu_machine_type" {
  type        = string
  default     = "pc"
  description = "QEMU machine type."
}

variable "qemu_use_default_display" {
  type        = bool
  default     = true
  description = "Use the default display for QEMU box if true."
}

variable "qemuargs" {
  type        = list(list(string))
  default     = [["-device", "virtio-serial-pci"]]
  description = "Additional QEMU arguments, grouped by option."
}

variable "utm_keep_registered" {
  type        = bool
  default     = false
  description = "Set this to true to keep the VM registered with UTM after build."
}

variable "ssh_password" {
  type        = string
  default     = "vagrant"
  sensitive   = false
  description = "Password for the root user of this box."
}

variable "ssh_timeout" {
  type        = string
  default     = "60m"
  description = "SSH timeout to connect this box being created."
}

variable "ssh_username" {
  type        = string
  default     = "vagrant"
  description = "SSH username to connect this box being created."
}

variable "vagrant_password" {
  type        = string
  default     = "vagrant"
  sensitive   = false
  description = "Password for the Vagrant user of this box."
}

variable "vagrant_ssh_public_key" {
  type        = string
  default     = ""
  description = "SSH public key for Vagrant user"
}

variable "vagrant_username" {
  type        = string
  default     = "vagrant"
  description = "Username for the Vagrant user of this box."
}

variable "virtualbox_boot_mode" {
  type        = string
  default     = "efi"
  description = "`bios` or `efi` for VirtualBox box."
}

variable "virtualbox_version" {
  type        = string
  default     = "7.2.8"
  description = "Targeting VirtualBox version."
}

variable "vm_name" {
  type        = string
  default     = ""
  description = "Overriding VM name"
}

variable "vm_name_base" {
  type        = string
  default     = "Ubuntu-26.10"
  description = "Base part of default VM name"
}

variable "vmware_boot_mode" {
  type        = string
  default     = "efi"
  description = "`bios` or `efi` for VMware box."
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

variable "vmware_guest_os_type" {
  type        = string
  default     = "ubuntu-64"
  description = "Guest OS type of VMware box."
}

variable "vmware_hardware_version" {
  type        = string
  default     = "13"
  description = "Virtual hardware version of VMware box."
}

variable "vmware_network" {
  type        = string
  default     = "nat"
  description = "Network type of VMware box.  This does not affect network for ESXi box."
}

variable "vmware_network_adapter_type" {
  type        = string
  default     = "e1000"
  description = "Network adapter type for VMware box."
}

variable "vmware_svga_autodetect" {
  type        = string
  default     = "TRUE"
  description = "Automatically detect VMware graphics settings."
}

variable "vmware_usb_xhci_present" {
  type        = string
  default     = "TRUE"
  description = "Enable the VMware USB xHCI controller."
}

variable "vmware_vhv_enabled" {
  type        = bool
  default     = false
  description = "Enable nested virtualisation."
}

locals {
  boot_command_edit = {
    "bios" = "<wait><esc><wait0.1s><esc><wait0.5s><f6><wait0.5s><esc>"
    "efi"  = "e<down><down><down><down>"
  }
  boot_command_exec = {
    "bios" = "<enter>"
    "efi"  = "<f10>"
  }
  boot_command = [
    "%s%s<left><left><left><left><left>autoinstall <wait>ds='nocloud-net;<wait>s=http://{{.HTTPIP}}:<wait>{{.HTTPPort}}/' <wait>net.ifnames=0 biosdevnames=0 <wait5>%s",
  ]
  iso_urls = compact([
    var.iso_url,
    "iso/${var.iso_name}",
    var.cpu == "arm64" ? "https://cdimages.ubuntu.com/ubuntu/releases/${var.os_version}/${var.release}/${var.iso_name}" : "https://releases.ubuntu.com/${var.os_version}/${var.iso_name}"
  ])
  vm_name = coalesce(var.vm_name, "${var.vm_name_base}-dwm-v${var.box_version}-${var.cpu}")
}

source "hyperv-iso" "default" {
  boot_command         = split("\n", format(join("\n", local.boot_command), local.boot_command_edit[var.hyperv_boot_mode], var.boot_command_prefix, local.boot_command_exec[var.hyperv_boot_mode]))
  boot_wait            = var.boot_wait
  cpus                 = var.num_cpus
  disk_size            = var.disk_size
  guest_additions_mode = "disable"
  headless             = var.headless
  http_content = {
    "/user-data" = templatefile("${path.root}/http/user-data.pkrtpl", {
      identity = {
        "username" = var.vagrant_username
        "password" = bcrypt(var.vagrant_password)
      }
      network_interfaces        = ["eth0"]
      additional_early_commands = []
      additional_late_commands = [
        "curtin in-target --target=/target -- apt install -y linux-cloud-tools-common",
        "curtin in-target --target=/target -- apt install -y linux-tools-$(ls /target/boot/vmlinuz-* | cut -f2- -d- | sort -t- -k1,1nr -k2,2nr | head -n1) linux-cloud-tools-$(ls /target/boot/vmlinuz-* | cut -f2- -d- | sort -t- -k1,1nr -k2,2nr | head -n1)",
        "curtin in-target --target=/target -- systemctl enable hv-kvp-daemon.service"
      ]
    })
    "/meta-data" = file("${path.root}/http/meta-data")
  }
  iso_checksum     = var.iso_checksum
  iso_urls         = local.iso_urls
  memory           = var.mem_size
  output_directory = "output/${local.vm_name}-hyperv"
  shutdown_command = "echo ${var.vagrant_password} | sudo -S /sbin/shutdown -h now"
  ssh_password     = var.ssh_password
  ssh_port         = 22
  ssh_timeout      = var.ssh_timeout
  ssh_username     = var.ssh_username
  switch_name      = var.hyperv_switch_name
  vm_name          = local.vm_name
}

source "parallels-iso" "default" {
  boot_command  = split("\n", format(join("\n", local.boot_command), local.boot_command_edit[var.parallels_boot_mode], var.boot_command_prefix, local.boot_command_exec[var.parallels_boot_mode]))
  boot_wait     = var.boot_wait
  cpus          = var.num_cpus
  disk_size     = var.disk_size
  guest_os_type = "ubuntu"
  http_content = {
    "/user-data" = templatefile("${path.root}/http/user-data.pkrtpl", {
      identity = {
        "username" = var.vagrant_username
        "password" = bcrypt(var.vagrant_password)
      }
      network_interfaces        = ["eth0"]
      additional_early_commands = []
      additional_late_commands  = []
    })
    "/meta-data" = file("${path.root}/http/meta-data")
  }
  iso_checksum               = var.iso_checksum
  iso_urls                   = local.iso_urls
  memory                     = var.mem_size
  output_directory           = "output/${local.vm_name}-parallels"
  parallels_tools_flavor     = var.parallels_tools_flavor
  parallels_tools_guest_path = "/tmp/prl-tools-{{.Flavor}}.iso"
  shutdown_command           = "echo ${var.vagrant_password} | sudo -S /sbin/shutdown -h now"
  ssh_password               = var.ssh_password
  ssh_port                   = 22
  ssh_timeout                = var.ssh_timeout
  ssh_username               = var.ssh_username
  vm_name                    = local.vm_name
}

source "qemu" "default" {
  accelerator       = var.qemu_accelerator
  boot_command      = split("\n", format(join("\n", local.boot_command), local.boot_command_edit[var.qemu_boot_mode], var.boot_command_prefix, local.boot_command_exec[var.qemu_boot_mode]))
  boot_wait         = var.boot_wait
  cdrom_interface   = var.qemu_cdrom_interface
  cpu_model         = var.qemu_cpu_model
  cpus              = var.num_cpus
  disk_interface    = "virtio"
  disk_size         = var.disk_size
  display           = var.qemu_display
  efi_boot          = var.qemu_efi_boot
  efi_firmware_code = var.qemu_efi_firmware_code
  efi_firmware_vars = var.qemu_efi_firmware_vars
  format            = "qcow2"
  headless          = var.headless
  http_content = {
    "/user-data" = templatefile("${path.root}/http/user-data.pkrtpl", {
      identity = {
        "username" = var.vagrant_username
        "password" = bcrypt(var.vagrant_password)
      }
      network_interfaces        = ["eth0"]
      additional_early_commands = []
      additional_late_commands  = []
    })
    "/meta-data" = file("${path.root}/http/meta-data")
  }
  iso_checksum        = var.iso_checksum
  iso_urls            = local.iso_urls
  machine_type        = var.qemu_machine_type
  memory              = var.mem_size
  net_device          = "virtio-net"
  output_directory    = "output/${local.vm_name}-qemu"
  qemuargs            = var.qemuargs
  qemu_binary         = var.qemu_binary
  shutdown_command    = "echo ${var.vagrant_password} | sudo -S /sbin/shutdown -h now"
  ssh_password        = var.ssh_password
  ssh_port            = 22
  ssh_timeout         = var.ssh_timeout
  ssh_username        = var.ssh_username
  use_default_display = var.qemu_use_default_display
  vm_name             = local.vm_name
}

source "utm-iso" "default" {
  boot_command          = split("\n", format(join("\n", local.boot_command), local.boot_command_edit["efi"], var.boot_command_prefix, local.boot_command_exec["efi"]))
  boot_nopause          = true
  boot_wait             = var.boot_wait
  cpus                  = var.num_cpus
  display_hardware_type = "virtio-gpu-pci"
  display_nopause       = true
  disk_size             = var.disk_size
  export_nopause        = true
  guest_additions_mode  = "disable"
  http_content = {
    "/user-data" = templatefile("${path.root}/http/user-data.pkrtpl", {
      identity = {
        "username" = var.vagrant_username
        "password" = bcrypt(var.vagrant_password)
      }
      network_interfaces        = ["eth0", "eth1"]
      additional_early_commands = []
      additional_late_commands  = []
    })
    "/meta-data" = file("${path.root}/http/meta-data")
  }
  hypervisor       = true
  iso_checksum     = var.iso_checksum
  iso_urls         = local.iso_urls
  keep_registered  = var.utm_keep_registered
  memory           = var.mem_size
  output_directory = "output/${local.vm_name}-utm"
  shutdown_command = "echo ${var.vagrant_password} | sudo -S /sbin/shutdown -h now"
  ssh_password     = var.ssh_password
  ssh_port         = 22
  ssh_timeout      = var.ssh_timeout
  ssh_username     = var.ssh_username
  uefi_boot        = true
  vm_arch          = var.cpu == "arm64" ? "aarch64" : "x86_64"
  vm_backend       = "qemu"
  vm_icon          = "ubuntu"
  vm_name          = local.vm_name
}

source "virtualbox-iso" "default" {
  boot_command         = split("\n", format(join("\n", local.boot_command), local.boot_command_edit[var.virtualbox_boot_mode], var.boot_command_prefix, local.boot_command_exec[var.virtualbox_boot_mode]))
  boot_wait            = var.boot_wait
  cpus                 = var.num_cpus
  disk_size            = var.disk_size
  guest_additions_mode = "disable"
  guest_os_type        = "Ubuntu_64"
  headless             = var.headless
  http_content = {
    "/user-data" = templatefile("${path.root}/http/user-data.pkrtpl", {
      identity = {
        "username" = var.vagrant_username
        "password" = bcrypt(var.vagrant_password)
      }
      network_interfaces        = ["eth0"]
      additional_early_commands = []
      additional_late_commands  = []
    })
    "/meta-data" = file("${path.root}/http/meta-data")
  }
  iso_checksum     = var.iso_checksum
  iso_urls         = local.iso_urls
  memory           = var.mem_size
  output_directory = "output/${local.vm_name}-virtualbox"
  shutdown_command = "echo ${var.vagrant_password} | sudo -S /sbin/shutdown -h now"
  ssh_password     = var.ssh_password
  ssh_port         = 22
  ssh_timeout      = var.ssh_timeout
  ssh_username     = var.ssh_username
  vboxmanage = [
    ["modifyvm", "{{ .Name }}", "--nat-localhostreachable1", "on"],
    ["modifyvm", "{{ .Name }}", "--rtcuseutc", "on"],
    ["modifyvm", "{{ .Name }}", "--vram", "16"]
  ]
  virtualbox_version_file = ".vbox_version"
  vm_name                 = local.vm_name
}

source "vmware-iso" "default" {
  boot_command       = split("\n", format(join("\n", local.boot_command), local.boot_command_edit[var.vmware_boot_mode], var.boot_command_prefix, local.boot_command_exec[var.vmware_boot_mode]))
  boot_wait          = var.boot_wait
  cdrom_adapter_type = var.vmware_cdrom_adapter_type
  cpus               = var.num_cpus
  disk_adapter_type  = var.vmware_disk_adapter_type
  disk_size          = var.disk_size
  disk_type_id       = "0"
  guest_os_type      = var.vmware_guest_os_type
  headless           = var.headless
  http_content = {
    "/user-data" = templatefile("${path.root}/http/user-data.pkrtpl", {
      identity = {
        "username" = var.vagrant_username
        "password" = bcrypt(var.vagrant_password)
      }
      network_interfaces = ["eth0"]
      additional_early_commands = [
        "systemctl stop open-vm-tools",
        "systemctl disable open-vm-tools"
      ]
      additional_late_commands = [
        "curtin in-target --target=/target -- systemctl enable open-vm-tools",
        "curtin in-target --target=/target -- dhcpcd --rebind"
      ]
    })
    "/meta-data" = file("${path.root}/http/meta-data")
  }
  iso_checksum         = var.iso_checksum
  iso_urls             = local.iso_urls
  memory               = var.mem_size
  network              = var.vmware_network
  network_adapter_type = var.vmware_network_adapter_type
  output_directory     = "output/${local.vm_name}-vmware"
  shutdown_command     = "echo ${var.vagrant_password} | sudo -S /sbin/shutdown -h now"
  ssh_password         = var.ssh_password
  ssh_port             = 22
  ssh_timeout          = var.ssh_timeout
  ssh_username         = var.ssh_username
  version              = var.vmware_hardware_version
  vhv_enabled          = var.vmware_vhv_enabled
  vm_name              = local.vm_name
  vmx_data = {
    "ethernet0.addressType"     = "generated"
    "ethernet0.present"         = "TRUE"
    "ethernet0.wakeOnPcktRcv"   = "FALSE"
    "remotedisplay.vnc.enabled" = "TRUE"
    "svga.autodetect"           = var.vmware_svga_autodetect
    "usb_xhci.present"          = var.vmware_usb_xhci_present
  }
}

source "vmware-iso" "esxi" {
  boot_command  = split("\n", format(join("\n", local.boot_command), local.boot_command_edit[var.esxi_boot_mode], var.boot_command_prefix, local.boot_command_exec[var.esxi_boot_mode]))
  boot_wait     = var.boot_wait
  cpus          = var.num_cpus
  disk_size     = var.disk_size
  disk_type_id  = "thin"
  guest_os_type = var.esxi_guest_os_type
  headless      = var.headless
  http_content = {
    "/user-data" = templatefile("${path.root}/http/user-data.pkrtpl", {
      identity = {
        "username" = var.vagrant_username
        "password" = bcrypt(var.vagrant_password)
      }
      network_interfaces = ["eth0"]
      additional_early_commands = [
        "systemctl stop open-vm-tools",
        "systemctl disable open-vm-tools"
      ]
      additional_late_commands = [
        "curtin in-target --target=/target -- systemctl enable open-vm-tools",
        "curtin in-target --target=/target -- dhcpcd --rebind"
      ]
    })
    "/meta-data" = file("${path.root}/http/meta-data")
  }
  insecure_connection     = var.esxi_insecure_connection
  iso_checksum            = var.iso_checksum
  iso_urls                = local.iso_urls
  memory                  = var.mem_size
  network                 = "bridged"
  network_adapter_type    = "e1000"
  remote_datastore        = var.esxi_remote_datastore
  remote_host             = var.esxi_remote_host
  remote_output_directory = local.vm_name
  remote_password         = var.esxi_remote_password
  remote_type             = "esx5"
  remote_username         = var.esxi_remote_username
  shutdown_command        = "echo ${var.vagrant_password} | sudo -S /sbin/shutdown -h now"
  skip_export             = true
  ssh_password            = var.ssh_password
  ssh_port                = 22
  ssh_timeout             = var.ssh_timeout
  ssh_username            = var.ssh_username
  version                 = var.esxi_hardware_version
  vhv_enabled             = var.esxi_vhv_enabled
  vm_name                 = local.vm_name
  vmx_data = {
    "ethernet0.addressType"     = "generated"
    "ethernet0.networkName"     = "VM Network"
    "ethernet0.present"         = "TRUE"
    "ethernet0.wakeOnPcktRcv"   = "FALSE"
    "remotedisplay.vnc.enabled" = "TRUE"
    "svga.vramSize"             = "16777216"
  }
  vnc_disable_password = true
  vnc_over_websocket   = var.esxi_vnc_over_websocket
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
      "ARCHIVE_MIRROR=${var.archive_mirror}",
      "DEBIAN_FRONTEND=noninteractive",
      "VAGRANT_SSH_PUBLIC_KEY=${var.vagrant_ssh_public_key}",
      "VAGRANT_USERNAME=${var.vagrant_username}"
    ]
    execute_command = "echo '${var.vagrant_password}' | {{ .Vars }} sudo --preserve-env=ARCHIVE_MIRROR,DEBIAN_FRONTEND,VAGRANT_SSH_PUBLIC_KEY,VAGRANT_USERNAME,VIRTUALBOX_VERSION -S sh -ex '{{ .Path }}'"
    scripts = [
      "../provisioners/update_mirror.sh",
      "../provisioners/base_ubuntu1804+.sh",
      "../provisioners/vagrant_ubuntu25.10+.sh"
    ]
  }

  provisioner "shell" {
    execute_command = "echo '${var.vagrant_password}' | {{ .Vars }} sudo -S sh -ex '{{ .Path }}'"
    only = [
      "hyperv-iso.default"
    ]
    script = "../provisioners/hyperv.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "PRL_TOOLS=/tmp/prl-tools-${var.parallels_tools_flavor}.iso"
    ]
    execute_command = "echo '${var.vagrant_password}' | {{ .Vars }} sudo --preserve-env=PRL_TOOLS -S sh -ex '{{ .Path }}'"
    only = [
      "parallels-iso.default"
    ]
    script = "../provisioners/parallels.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "DEBIAN_FRONTEND=noninteractive",
      "QEMU_GUEST_AGENT=qemu-guest-agent=1:11.0.3+ds-2ubuntu2.1"
    ]
    execute_command = "echo '${var.vagrant_password}' | {{ .Vars }} sudo --preserve-env=DEBIAN_FRONTEND,QEMU_GUEST_AGENT -S sh -ex '{{ .Path }}'"
    only = [
      "qemu.default",
      "utm-iso.default"
    ]
    script = "../provisioners/qemu.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "DEBIAN_FRONTEND=noninteractive",
      "USE_VIRTUALBOX_UBUNTU_PACKAGE=yes",
      "VAGRANT_USERNAME=${var.vagrant_username}",
      "VIRTUALBOX_VERSION=${var.virtualbox_version}",
      "VIRTUALBOX_WITH_XORG=yes"
    ]
    execute_command = "echo '${var.vagrant_password}' | {{ .Vars }} sudo --preserve-env=DEBIAN_FRONTEND,USE_VIRTUALBOX_UBUNTU_PACKAGE,VAGRANT_USERNAME,VIRTUALBOX_VERSION,VIRTUALBOX_WITH_XORG -S sh -ex '{{ .Path }}'"
    only = [
      "virtualbox-iso.default"
    ]
    script = "../provisioners/virtualbox.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "DEBIAN_FRONTEND=noninteractive",
      "OPEN_VM_TOOLS_DESKTOP=open-vm-tools-desktop=2:13.0.10-1ubuntu6"
    ]
    execute_command = "echo '${var.vagrant_password}' | {{ .Vars }} sudo --preserve-env=DEBIAN_FRONTEND,OPEN_VM_TOOLS_DESKTOP -S sh -ex '{{ .Path }}'"
    only = [
      "vmware-iso.default",
      "vmware-iso.esxi"
    ]
    script = "../provisioners/vmware-desktop.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "ARANDR=arandr=0.1.11-2build1",
      "DEBIAN_FRONTEND=noninteractive",
      "DWM=dwm=6.8-1",
      "STTERM=stterm=0.9.3-2",
      "SUCKLESS_TOOLS=suckless-tools=49-1",
      "XORG=xorg=1:7.7+26ubuntu2"
    ]
    execute_command = "echo '${var.vagrant_password}' | {{ .Vars }} sudo --preserve-env=ARANDR,DEBIAN_FRONTEND,DWM,STTERM,SUCKLESS_TOOLS,XORG -S sh -ex '{{ .Path }}'"
    script          = "../provisioners/dwm.sh"
  }

  provisioner "shell" {
    execute_command = "echo '${var.vagrant_password}' | {{ .Vars }} sudo -S sh -ex '{{ .Path }}'"
    except = [
      "vmware-iso.esxi"
    ]
    script = "../provisioners/disk_cleanup.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "VAGRANT_USERNAME=${var.vagrant_username}"
    ]
    execute_command = "echo '${var.vagrant_password}' | {{ .Vars }} sudo --preserve-env=VAGRANT_USERNAME -S sh -ex '{{ .Path }}'"
    script          = "../provisioners/cleanup.sh"
  }

  post-processor "vagrant" {
    compression_level = 9
    except = [
      "qemu.default",
      "utm-iso.default",
      "vmware-iso.esxi"
    ]
    output               = "./${local.vm_name}-{{ .Provider }}.box"
    vagrantfile_template = "../vagrantfiles/Vagrantfile.ubuntu-2604+"
  }

  post-processor "vagrant" {
    keep_input_artifact  = true
    compression_level    = 9
    only                 = ["qemu.default"]
    output               = "./${local.vm_name}-{{ .Provider }}.box"
    vagrantfile_template = "../vagrantfiles/Vagrantfile.ubuntu-2604+"
  }

  post-processor "utm-vagrant" {
    compression_level = 9
    only = [
      "utm-iso.default"
    ]
    output               = "./${local.vm_name}-{{ .Provider }}.box"
    vagrantfile_template = "../vagrantfiles/Vagrantfile.ubuntu-2604+"
    architecture         = var.cpu
  }
}
