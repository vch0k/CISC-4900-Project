In Debian 10 (Buster), there is a known compatiblity issue involving the `-no-dbus` arguemnt in `/etc/default/nis`. Upgrading in-place from a older version i.e Debian 9 (Stretch) will cause ypbind to fail to start.

To check if this is the cause, run this command to check if this is the case:
```
grep YPBINDARGS /etc/default/nis
```
If grep shows a result, then remove the argument using either vim or nano on the file in `/etc/default/nis`, then restart the nis service using `systemctl restart nis` or reboot the system.

Link to the offical Debian documentation about this issue under "Upgrade issues": 
https://wiki.debian.org/NewInBuster
