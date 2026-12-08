#!/bin/sh -e

# The installer has mounted the root wedge at /mnt.  Sysinst creates
# the EFI system partition first and mounts it at /boot on aarch64.
if [ ! -c /mnt/dev/efi ]; then
	printf '%s\n' 'Error: EFI runtime services are unavailable.' >&2
	exit 1
fi

chroot /mnt /sbin/mount /boot
trap 'chroot /mnt /sbin/umount /boot' 0

if [ ! -f /mnt/boot/EFI/boot/bootaa64.efi ]; then
	printf '%s\n' 'Error: The installed EFI fallback loader is missing.' >&2
	exit 1
fi

# Sysinst labels the FAT boot partition as Microsoft basic data.  Mark
# it as an ESP without replacing wedges belonging to mounted filesystems.
chroot /mnt /sbin/gpt -n type -i 1 -T efi "$DISK"

# Quiet mode suppresses efi(8)'s interactive confirmation.  Creating an
# entry also prepends it to BootOrder, ahead of the still-attached ISO.
chroot /mnt /sbin/efi -q -c -d "$DISK" -p 1 \
	-L NetBSD -l '\EFI\boot\bootaa64.efi'
chroot /mnt /sbin/efi -v
