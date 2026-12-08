arch = "aarch64"
iso_file_name = "NetBSD-11.1-evbarm-aarch64.iso"
iso_checksum = "file:https://cdn.netbsd.org/pub/NetBSD/images/11.1/SHA512"
package_arch = "aarch64"
partition_name = "dk1"
qemuargs = [
  # Retain the EFI framebuffer for NetBSD's wsfb X.Org driver.
  ["-device", "ramfb"],
  ["-device", "qemu-xhci"],
  ["-device", "usb-kbd"],
  ["-device", "usb-tablet"],
  # Explicit devices replace the plugin's list; retain its CD-ROM drive.
  ["-device", "scsi-cd,bus=scsi0.0,drive=cdrom0"],
]
qemu_accelerator = "hvf"
qemu_binary = "qemu-system-aarch64"
qemu_cdrom_interface = "virtio-scsi"
qemu_cpu_model = "host"
qemu_display = "cocoa"
qemu_efi_boot = true
qemu_efi_firmware_code = "/opt/homebrew/share/qemu/edk2-aarch64-code.fd"
qemu_efi_firmware_vars = "/opt/homebrew/share/qemu/edk2-arm-vars.fd"
qemu_machine_type = "virt"
virtualbox_guest_os_type = "NetBSD"
vmware_cdrom_adapter_type = "sata"
vmware_disk_adapter_type = "sata"
vmware_disk_name = "wd0"
vmware_guest_os_type = "arm-other-64"
vmware_hardware_version = "19"
vmware_network_adapter_type = "e1000e"
