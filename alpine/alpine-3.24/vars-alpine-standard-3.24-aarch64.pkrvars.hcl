vm_name_base       = "Alpine-standard"
iso_image          = "alpine-standard-3.24.4-aarch64.iso"
iso_checksum       = "file:https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/aarch64/alpine-standard-3.24.4-aarch64.iso.sha256"
cpu                = "aarch64"
esxi_guest_os_type = "arm-other5xlinux-64"
qemuargs = [
  ["-device", "virtio-gpu-pci"],
  ["-device", "qemu-xhci"],
  ["-device", "usb-kbd"],
  ["-device", "usb-tablet"],
  ["-device", "virtio-scsi-pci,id=scsi0"],
  ["-device", "scsi-cd,bus=scsi0.0,drive=cdrom0"],
]
qemu_accelerator       = "hvf"
qemu_binary            = "qemu-system-aarch64"
qemu_cdrom_interface   = "virtio-scsi"
qemu_display           = "cocoa"
qemu_efi_boot          = true
qemu_efi_firmware_code = "/opt/homebrew/share/qemu/edk2-aarch64-code.fd"
qemu_efi_firmware_vars = "/opt/homebrew/share/qemu/edk2-arm-vars.fd"
qemu_install_commands = [
  "# After setup-disk, before reboot.",
  "apk add efibootmgr",
  "[ -d /sys/firmware/efi/efivars ] && mountpoint -q /sys/firmware/efi/efivars \\",
  "  || mount -t efivarfs efivarfs /sys/firmware/efi/efivars",
  "mkdir -p /tmp/esp && mount /dev/$${DISK}1 /tmp/esp",
  "loader=$(cd /tmp/esp && find EFI -iname \"grub*.efi\" | head -1)",
  "echo \"ESP loader: $loader\"",
  "# Fall back to the disk even without a firmware boot entry.",
  "mkdir -p /tmp/esp/EFI/BOOT",
  "cp \"/tmp/esp/$loader\" /tmp/esp/EFI/BOOT/BOOTAA64.EFI",
  "# Place the new entry at the front of BootOrder.",
  "efibootmgr -c -d /dev/$${DISK} -p 1 -L Alpine -l \"\\\\$(echo \"$loader\" | tr / \"\\\\\")\"",
  "umount /tmp/esp",
]
qemu_machine_type           = "virt"
virtualbox_guest_os_type    = "Linux_64"
vmware_cdrom_adapter_type   = "sata"
vmware_disk_adapter_type    = "sata"
vmware_guest_os_type        = "arm-other5xlinux-64"
vmware_hardware_version     = 20
vmware_network_adapter_type = "e1000e"
