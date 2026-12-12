#!/bin/sh -ex
apt-get install -y ${QEMU_GUEST_AGENT:-qemu-guest-agent}
systemctl enable qemu-guest-agent
# The service depends on a host-provided VirtIO port.  When the build VM
# lacks it, udev will start the agent when a runtime host provides it.
if [ -e /dev/virtio-ports/org.qemu.guest_agent.0 ]; then
	systemctl start qemu-guest-agent
fi
