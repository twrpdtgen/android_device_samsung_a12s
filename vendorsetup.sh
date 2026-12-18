#!/usr/bin/env bash
#
# Variáveis de ambiente OrangeFox R17.0 para a12s
#

FDEVICE="a12s"

fox_get_target_device() {
  local chkdev
  chkdev=$(echo "${BASH_SOURCE[0]:-}" | grep -w "$FDEVICE" 2>/dev/null || true)
  if [ -n "$chkdev" ]; then
    FOX_BUILD_DEVICE="$FDEVICE"
  else
    chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE" 2>/dev/null || true)
    if [ -n "$chkdev" ]; then
      FOX_BUILD_DEVICE="$FDEVICE"
    fi
  fi
}

if [ -z "${1:-}" ] && [ -z "${FOX_BUILD_DEVICE:-}" ]; then
  fox_get_target_device
fi

if [ "${1:-}" = "$FDEVICE" ] || [ "${FOX_BUILD_DEVICE:-}" = "$FDEVICE" ]; then
  export ALLOW_MISSING_DEPENDENCIES=true
  export FOX_BUILD_DEVICE="a12s"
  export FOX_TARGET_DEVICES="a12s"
  export FOX_MAINTAINER_PATCH_VERSION="1"
  export FOX_BUILD_TYPE="Unofficial"
  export OF_MAINTAINER="a12s-builder"
  export TW_DEVICE_VERSION="R17.0-A17"
  export OF_SCREEN_H=1600
  export OF_STATUS_H=80
  export OF_HIDE_NOTCH=1
  export OF_USE_MAGISKBOOT=1
  export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
  export OF_ENABLE_LPTOOLS=1
  export OF_PATCH_AVB20=1
  export OF_KEEP_DM_VERITY=1
  export LC_ALL="C"
fi
