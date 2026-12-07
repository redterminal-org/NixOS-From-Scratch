{ ... }:

{
  # SSHFS and BorgBackup mounts need the FUSE userspace helper and /etc/fuse.conf.
  programs.fuse.enable = true;
}
