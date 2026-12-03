In Debian 10 (Buster), there is a known compatiblity issue involving the `-no-dbus` argument in `/etc/default/nis`. Upgrading in-place from a older version, i.e Debian 9 (Stretch) will cause ypbind to fail to start.

To check if this is the issue for yourself, run this command in the terminal:
```
grep YPBINDARGS /etc/default/nis
```
If grep shows a result, then remove the argument from the `YPBINDARGS=` line using either vim or nano in the file `/etc/default/nis`. Then restart the NIS service by typing `systemctl restart nis` in the terminal or just reboot the system.

Link to the offical Debian documentation about this issue under "Upgrade issues": 
https://wiki.debian.org/NewInBuster
