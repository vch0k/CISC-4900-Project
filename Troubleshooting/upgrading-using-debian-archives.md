To upgrade Debian using the archived repo from **archive.debian.org**, you must create a new file in ``/etc/apt/apt.conf.d/`` naming it ``99noexpire``.
Using vim or nano, append these lines into the file and save it:
```
Acquire::Check-Valid-Until false;
Acquire::AllowInsecureRepositories true;
Acquire::AllowDowngradeToInsecureRepositories true;
APT::Get::AllowUnauthenticated true;
```

Once all upgrades using the archived repo is completed, i.e. switching back from archive.debian.org to deb.debian.org, simply delete the file using ``rm ~/etc/apt/apt.conf.d/99noexpire``.

Solution sourced from u/degaart in the comments: https://www.reddit.com/r/linuxquestions/comments/wp3zwj/problem_with_aptget_update/
