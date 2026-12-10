boot_command_prefix    = "<left><left><left><left><left><left><left><left><left><left><left><left><left><left>"
cpu                    = "arm64"
iso_checksum           = "file:https://cdimages.ubuntu.com/ubuntu/releases/24.04.5/release/SHA256SUMS"
iso_name               = "ubuntu-24.04.5-live-server-arm64.iso"
parallels_tools_flavor = "lin-arm"
qemu_accelerator       = "hvf"
qemu_binary            = "qemu-system-aarch64"
qemu_boot_mode         = "efi"
qemu_cdrom_interface   = "virtio-scsi"
qemu_cpu_model         = "host"
qemu_display           = "cocoa"
qemu_efi_boot          = true
qemu_efi_firmware_code = "/opt/homebrew/share/qemu/edk2-aarch64-code.fd"
qemu_efi_firmware_vars = "/opt/homebrew/share/qemu/edk2-arm-vars.fd"
qemu_machine_type      = "virt"
# The virt machine needs explicit graphics, USB input and a SCSI CD-ROM.
# Keep drive=cdrom0 aligned with the QEMU plugin's generated ISO drive.
qemuargs = [
  ["-device", "virtio-gpu-pci"],
  ["-device", "qemu-xhci"],
  ["-device", "usb-kbd"],
  ["-device", "usb-tablet"],
  ["-device", "virtio-scsi-pci,id=scsi0"],
  ["-device", "scsi-cd,bus=scsi0.0,drive=cdrom0"],
]
release                     = "release"
vmware_boot_mode            = "efi"
vmware_cdrom_adapter_type   = "sata"
vmware_disk_adapter_type    = "sata"
vmware_guest_os_type        = "arm-ubuntu-64"
vmware_hardware_version     = "20"
vmware_network_adapter_type = "e1000e"
