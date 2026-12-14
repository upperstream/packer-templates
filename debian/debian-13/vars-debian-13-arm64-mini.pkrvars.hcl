cpu                    = "arm64"
dwm_version            = "6.5-1+b1"
iso_name               = "mini.iso"
iso_path               = "Debian13.8/main/installer-arm64/20250803+deb13u8/images/netboot"
iso_checksum           = "sha256:d0da530b8ef7dd9217173bfcc2d771c7efb3f74193cffe28ea56bd41c0c6dba9"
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
