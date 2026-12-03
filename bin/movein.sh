#!/bin/sh
 
set -eu

OS=$(uname -s)

case "$OS" in
Darwin)
	if [ ! -x /opt/pkg/bin/pkgin ]; then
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

	PATH="/opt/pkg/bin:/opt/pkg/sbin:$PATH"
	export PATH
	# silly
	pigeon=sudo
	;;

NetBSD)
	;;
esac

$pigeon pkgin -y install \
	doas \
	foot \
	gh \
	gopls \
	hare \
	jj \
	jq \
	mblaze \
	mergiraf \
	mpv \
	mumble \
	muon \
	qemu \
	sbcl \
	seatd \
	ripgrep \
	tailscale \
	uw-ttyp0 \
	xe \
	yt-dlp
