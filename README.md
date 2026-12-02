# System Administration of the Metis Cluster

Vincent Chok - CISC 4900, Fall 2026

The Metis Cluster is a cluster of physical computers in the Brooklyn College CIS department. I was first assigned to rebuild one physical cluster machine aptly named Canary as a new Debian 13 client node, reinstall its required software, recreate its necessary local configuration, and connect it to the cluster's existing central services. Professor Gross is my supervisor and the source of project requirements and approval.

> [!NOTE]
> The central NIS/NFS server is already configured. Building or administering that server, or rebuilding every cluster node, is outside the scope of this project.

## System boundary and responsibilities

| Part | Role | My responsibility? |
| --- | --- | --- |
| Professor Gross | Supervisor and stakeholder; He provides the requirements and validates the machines | Coordinate, setup, and report progress |
| Assigned physical machine (Canary) | Cluster client node | Install, configure, and test |
| Existing central servers (Metis & Gomara) | Metis provides NIS and Gomara provides NFS services for the nodes | Connect the client machines to these nodes; do not rebuild the server |
| Authorized cluster users | Use the configured machine and shared resources | Verify that their intended access works |
| Debian package repositories | Source of packages and updates through APT | Configure and use from the client |

## What NIS and NFS do on the Clusters

**NIS (Network Information Service)** setup as the Master server on Metis node provides the centralized account and group information to connected client machines, so management of the cluster nodes are synced to use the most updated and consistent user identities and permissions. 

**NFS (Network File System)** hosted on the Gomara node, lets the node clients on the network access the shared directories and files hosted on the server needed for the NIS user accounts to work as mounted network filesystems. 


## Client-node goals

- Inventory the assigned machine and identify required data, packages, services, network settings, user access, and configuration files before making changes.
- Preserve necessary local data and settings with an approved backup or recovery plan.
- Install a minimal Debian 13 system on the assigned physical machine.
- Configure networking, hostname, SSH access, and required local users or permissions as appropriate.
- Reinstall the software packages required for the node's role using APT.
- Recreate and review local configuration files for the new installation. In addition, I will not blindly just copy old settings that might be obsolete or hardware-specific.
- Configure the machine as an NIS client and an NFS client of the existing central server.
- Test the node, document the result, and hand it off to Professor Gross.

**Trello Board Link:** https://trello.com/b/3IGl0cox/cisc-4900-project-tracker
