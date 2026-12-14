cpu                    = "arm64"
dwm_version            = "6.5-1+b1"
install_from_dvd       = true
iso_name               = "debian-13.7.0-arm64-DVD-1.iso"
iso_path               = "13.7.0/arm64/iso-dvd"
iso_checksum           = "file:https://cdimage.debian.org/debian-cd/13.7.0/arm64/iso-dvd/SHA256SUMS"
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
# Overriding -device replaces the plugin's devices, including the CD-ROM.
# Keep drive=cdrom0 aligned with the plugin's generated installation ISO.
qemuargs = [
  ["-device", "virtio-gpu-pci"],
  ["-device", "qemu-xhci"],
  ["-device", "usb-kbd"],
  ["-device", "usb-tablet"],
  ["-device", "virtio-scsi-pci,id=scsi0"],
  ["-device", "scsi-cd,bus=scsi0.0,drive=cdrom0"],
]
suckless_tools_version      = "48-1"
vmware_boot_mode            = "efi"
vmware_cdrom_adapter_type   = "sata"
vmware_disk_adapter_type    = "sata"
vmware_guest_os_type        = "arm-debian13-64"
vmware_hardware_version     = "20"
vmware_network_adapter_type = "e1000e"
