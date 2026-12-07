#!/bin/sh
 
set -eu

OS=$(uname -s)

# silly
pigeon=

if [ "$OS" = Darwin ] && [ ! -x /opt/pkg/bin/pkgin ]; then
	tarball=bootstrap-macos15.5-trunk-arm64-20261015.tar.gz
	sha1=32ac98b3f2002bccdc0c95e1ac2bca6c177cfe55
	tmp=$(mktemp -d)
	trap 'rm -rf "$tmp"' 0

	(
		cd "$tmp"
		curl -fsSLO "https://pkgsrc.smartos.org/packages/Darwin/bootstrap/$tarball"
		echo "${sha1}  ${tarball}" | shasum -c-
	)

	sudo tar -zxpf "$tmp/$tarball" -C /
fi

if [ "$OS" = Darwin ]; then
	pigeon=sudo
	PATH="/opt/pkg/bin:/opt/pkg/sbin:$PATH"; export PATH
	$pigeon pkgin -y install \
		mandoc \
		tmux
else
	pkgin -y install \
		jq
fi

# XXX; drawterm: add Wayland option and default to Metal on MacOS
$pigeon pkgin -y install \
	catgirl \
	chawan \
	doas \
	foot \
	gh \
	go \
	gopls \
	hare \
	jj \
	mblaze \
	mergiraf \
	mpv \
	mumble \
	muon \
	obs-studio \
	qemu \
	ripgrep \
	sbcl \
	seatd \
	sequoia-sq \
	tailscale \
	uw-ttyp0 \
	vis-editor \
	xe \
	yt-dlp

if [ "$OS" = Darwin ]; then
	$pigeon makewhatis /opt/pkg/share/man
fi

# go install github.com/kr/text/mc@master
# go install robpike.io/ivy@master
