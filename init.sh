#!/bin/sh

set -e

OPENWRT_BARE_GIT=openwrt/
REFERENCES_DIR=reference/

if [[ ! -e "$OPENWRT_BARE_GIT" ]]; then
	git clone --bare https://github.com/openwrt/openwrt.git "$OPENWRT_BARE_GIT"
fi

mkdir -p "$REFERENCES_DIR"
if [[ ! -e "$REFERENCES_DIR/rtl8198d" ]]; then
	git clone https://github.com/ProMix0/rtl8198d-sdk.git "$REFERENCES_DIR/rtl8198d"
fi

