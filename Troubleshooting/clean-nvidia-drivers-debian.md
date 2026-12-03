# Removing the proprietary Nvidia drivers on Debian 9-12

To remove the proprietary drivers and revert back to the open-source Nouveau drivers, in the root account run:
```
sudo apt-get purge '*nvidia*'
sudo apt remove --purge '^nvidia-.*'
sudo apt-get autoremove --purge
sudo apt-get autoclean
```
Solution retrieved from: https://fmorenovr.medium.com/how-to-correctly-delete-nvidia-driver-from-your-pc-linux-ce0a74828603

Archived version: https://archive.is/pGBeL

# Reinstalling the proprietary Nvidia drivers on Debian 12

> [!NOTE]
> Most of the machines with the exception of Metis in the Metis Cluster are currently equipped with Quadro K4200 GPUs.
> In the official Nvidia documentation, they are currently listed as unsupported[^1] by the latest drivers, thus they need a older driver version to work on Debian 12[^2].

(1) Switch to the root user:
```
su -
```

(2) Enable the required repositiories in /etc/apt/sources.list and save the changes:
```
deb http://deb.debian.org/debian bookworm main contrib non-free non-free-firmware
deb http://deb.debian.org/debian bookworm-updates main contrib non-free non-free-firmware
deb http://security.debian.org/debian-security bookworm-security main contrib non-free non-free-firmware
```

(3) Install the kernel headers, the proprietary drivers themselves, and its monitoring command:
```
apt update
apt Install linux-headers-amd64 linux-headers-$(uname -r)
apt install nvidia-tesla-470-driver nvidia-tesla-470-smi
```

(4) Check that the module was built successfully:
```
dkms status
```
(5) Reboot and verify after logging back in:
```
nvidia-smi
```

[^1]: https://www.nvidia.com/en-us/drivers/unix/legacy-gpu/
[^2]: https://wiki.debian.org/NvidiaGraphicsDrivers




