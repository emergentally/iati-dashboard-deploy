#!/bin/bash
# Set up salt-ssh to run as your own user rather than root. Run once from the
# repo root, after creating the virtualenv (see README).

# salt-ssh authenticates with the key in its pki directory.
SSH_KEY_DIR=salt-config/pki/ssh
mkdir -p $SSH_KEY_DIR
ln -sf ~/.ssh/id_ed25519 $SSH_KEY_DIR/salt-ssh.rsa
ln -sf ~/.ssh/id_ed25519.pub $SSH_KEY_DIR/salt-ssh.rsa.pub

# Keep salt-ssh's cache, keys and logs in this repo. Salt needs absolute
# paths here, so this file is generated per machine and gitignored.
mkdir -p salt-config/master.d
pwd=$(pwd)
echo "cachedir: $pwd/cache/
log_file: $pwd/log
ssh_log_file: $pwd/ssh_log
pki_dir: $pwd/salt-config/pki/
user: $USER" > salt-config/master.d/localuser.conf
