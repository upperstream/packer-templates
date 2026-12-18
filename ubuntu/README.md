# Packer templates for Ubuntu

## Current Ubuntu releases

Templates support amd64 and arm64 unless otherwise noted.

* [ubuntu-26.10](ubuntu-26.10/README.md) - templates for Ubuntu 26.10
  * Ubuntu Server 26.10
  * Ubuntu 26.10 + X.org + dwm + suckless tools
  * Ubuntu 26.10 + LXQt
  * Ubuntu 26.10 + Xfce
* [ubuntu-26.04](ubuntu-26.04/README.md) - templates for Ubuntu 26.04.1
  * Ubuntu Server 26.04.1 LTS
  * Ubuntu 26.04.1 LTS + X.org + dwm + suckless tools
  * Ubuntu 26.04.1 LTS + LXQt
  * Ubuntu 26.04.1 LTS + Xfce
* [ubuntu-24.04](ubuntu-24.04/README.md) - templates for Ubuntu 24.04.5
  * Ubuntu Server 24.04.5 LTS
  * Ubuntu 24.04.5 LTS + X.org + dwm + suckless tools
  * Ubuntu 24.04.5 LTS + LXQt
  * Ubuntu 24.04.5 LTS + Xfce
* [ubuntu-22.04](ubuntu-22.04/README.md) - templates for Ubuntu 22.04.3
  * Ubuntu Server 22.04.3 LTS
  * Ubuntu 22.04.3 LTS + X.org + dwm + suckless tools
  * Ubuntu 22.04.3 LTS + LXQt
  * Ubuntu 22.04.3 LTS + Xfce

## QEMU guest agent

The Ubuntu 24.04, 26.04 and 26.10 QEMU and UTM templates install the QEMU
guest agent.  Provisioning starts it only when the host supplies
`/dev/virtio-ports/org.qemu.guest_agent.0`.  Without that port, startup
is deferred to udev when a runtime host provides the guest-agent
channel.  A missing build-time channel does not abort provisioning;
installation errors and startup failures with the port present still
fail the build.

## Outdated Ubuntu releases

Templates support amd64 unless otherwise noted.

* [ubuntu-20.04](ubuntu-20.04/README.md) - templates for Ubuntu 20.04.6
* [ubuntu-18.04](ubuntu-18.04/README.md) - templates for Ubuntu 18.04.6
* [ubuntu-17.10](ubuntu-17.10/README.md) - templates for Ubuntu 17.10.1
* [ubuntu-17.04](ubuntu-17.04/README.md) - templates for Ubuntu 17.04
* [ubuntu-16.10](ubuntu-16.10/README.md) - templates for Ubuntu 16.10
* [ubuntu-16.04](ubuntu-16.04/README.md) - templates for Ubuntu 16.04.4
* [ubuntu-15.10](ubuntu-15.10/README.md) - templates for Ubuntu 15.10
* [ubuntu-15.04](ubuntu-15.04/README.md) - templates for Ubuntu 15.04
* [ubuntu-14.10](ubuntu-14.10/README.md) - templates for Ubuntu 14.10
* [ubuntu-14.04](ubuntu-14.04/README.md) - templates for Ubuntu 14.04.5
* [ubuntu-12.04](ubuntu-12.04/README.md) - template for Ubuntu 12.04.5

- - -

Copyright &copy; 2014-2018, 2023-2026 Upperstream.
