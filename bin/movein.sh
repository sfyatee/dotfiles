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
			printf '%s  %s\n' "$sha1" "$tarball" | shasum -a 1 -c -
		)

		sudo tar -zxpf "$tmp/$tarball" -C /
	fi

	PATH="/opt/pkg/bin:/opt/pkg/sbin:$PATH"
	export PATH
	;;

NetBSD)
	;;
esac

pkgin -y install \
	foot \
	gh \
	hare \
	jj \
	jq \
	lilypond \
	mblaze \
	mergiraf \
	mumble \
	muon \
	qemu \
	seatd \
	ripgrep \
	tailscale \
	uw-ttyp0 \
	xe
