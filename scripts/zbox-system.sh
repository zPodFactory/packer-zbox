#!/bin/bash -eux

##
## Debian system
## Install system utilities
##

echo '> Installing System Utilities...'

apt-get install -y \
  jq \
  bat \
  duf \
  eza \
  fzf \
  git \
  man \
  vim \
  file \
  btop \
  htop \
  lnav \
  tmux \
  bzip2 \
  unzip \
  xh \
  ripgrep \
  git-delta \
  syslog-ng \
  cloud-init

# Debian's syslog-ng-core postinst only registers the sysvinit script (update-rc.d) and
# starts the daemon once through invoke-rc.d; it never enables the systemd unit, so the
# appliance boots with syslog-ng "disabled; preset: enabled" and no /var/log/syslog.
systemctl enable syslog-ng.service

# delta as the git pager for every user (git diff, git log -p, git add -p)
git config --system core.pager delta
git config --system interactive.diffFilter 'delta --color-only'
git config --system delta.navigate true
# ANSI look: the terminal's own 16 colors, no colored backgrounds (follows the terminal theme).
# Changed lines keep syntax highlighting; red/green line numbers and words mark the change.
git config --system delta.dark true
git config --system delta.syntax-theme ansi
git config --system delta.minus-style syntax
git config --system delta.minus-emph-style 'bold red ul'
git config --system delta.plus-style syntax
git config --system delta.plus-emph-style 'bold green ul'
git config --system delta.line-numbers true
git config --system delta.line-numbers-minus-style red
git config --system delta.line-numbers-plus-style green
git config --system delta.line-numbers-zero-style brightblack
git config --system delta.zero-style syntax
git config --system delta.file-style 'bold blue'
git config --system delta.file-decoration-style 'blue ul'
git config --system delta.hunk-header-style 'file line-number syntax'
git config --system delta.hunk-header-decoration-style 'blue box'
git config --system merge.conflictStyle zdiff3


#
# Install fx (JSON tool)
# https://github.com/antonmedv/fx
#
curl https://fx.wtf/install.sh | sh


#
# Install chezmoi (https://chezmoi.io/)
# https://github.com/twpayne/chezmoi
#
curl -s https://api.github.com/repos/twpayne/chezmoi/releases/latest \
| grep browser_download_url \
| grep linux_amd64.deb \
| cut -d '"' -f 4 \
| xargs curl -LO \
&& dpkg -i chezmoi_*_linux_amd64.deb && rm chezmoi_*_linux_amd64.deb

echo '> Configuring zBox console + zBoxTUI...'
/sbin/zbox-zboxtui-setup.sh --install

echo '> Done'
