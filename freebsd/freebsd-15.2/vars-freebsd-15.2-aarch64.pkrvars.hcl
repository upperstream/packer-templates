ABI                 = "FreeBSD:15:aarch64"
arch                = "aarch64"
ca_root_nss_version = "3.134"
DISTRIBUTIONS       = "'base.txz kernel.txz'"
iso_checksum        = "file:https://download.freebsd.org/releases/ISO-IMAGES/15.2/CHECKSUM.SHA256-FreeBSD-15.2-RELEASE-arm64-aarch64"
iso_name            = "FreeBSD-15.2-RELEASE-arm64-aarch64-dvd1.iso"
qemuargs = [
  # Keep the EFI framebuffer: FreeBSD's built-in VirtIO GPU lacks mmap
  # support required by the scfb X.Org driver.
  ["-device", "ramfb"],
  ["-device", "qemu-xhci"],
  ["-device", "usb-kbd"],
  ["-device", "usb-tablet"],
  ["-device", "virtio-scsi-pci,id=scsi0"],
  ["-device", "scsi-cd,bus=scsi0.0,drive=cdrom0"],
]
qemu_accelerator            = "hvf"
qemu_binary                 = "qemu-system-aarch64"
qemu_cdrom_interface        = "virtio-scsi"
qemu_display                = "cocoa"
qemu_efi_boot               = true
qemu_efi_firmware_code      = "/opt/homebrew/share/qemu/edk2-aarch64-code.fd"
qemu_efi_firmware_vars      = "/opt/homebrew/share/qemu/edk2-arm-vars.fd"
qemu_machine_type           = "virt"
slim_version                = "1.3.6_29"
virtualbox_guest_os_type    = "FreeBSD" # Note: VirtualBox might not officially support FreeBSD/aarch64, this is likely a generic fallback.
vmware_disk_adapter_type    = "sata"
vmware_guest_os_type        = "arm-freebsd15-64"
vmware_hardware_version     = "19"
vmware_network_adapter_type = "e1000e"
vmware_partition            = "ada0"
xf86_input_vmmouse          = "xf86-input-libinput-1.5.0"
xf86_video_vmware           = "xf86-video-scfb-0.0.7_2"
