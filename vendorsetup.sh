#!/bin/bash
#
# This file is part of the OrangeFox Recovery Project
# Copyright (C) 2024-2025 The OrangeFox Recovery Project
#
# OrangeFox is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# any later version.
#
# OrangeFox is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# This software is released under GPL version 3 or any later version.
# See <http://www.gnu.org/licenses/>.
#
# Please maintain this if you use this script or any part of it
#

FDEVICE="CL6"

# OrangeFox build variables. FOX_* must be environment variables, so they are
# exported here and this script is sourced before lunch.
if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
	case "${BASH_SOURCE[0]}${0}" in
		*"/CL6/"*) FOX_BUILD_DEVICE="$FDEVICE" ;;
	esac
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
	export LC_ALL="C"
	export ALLOW_MISSING_DEPENDENCIES=true
	export FOX_BUILD_DEVICE=CL6
	export FOX_BUILD_TYPE=Unofficial
	export FOX_ENABLE_APP_MANAGER=1
	export FOX_USE_BASH_SHELL=1
	export FOX_USE_TAR_BINARY=1
	export FOX_USE_SED_BINARY=1
	export FOX_USE_GREP_BINARY=1
	export FOX_USE_BUSYBOX_BINARY=1
	export FOX_USE_LZ4_BINARY=1
	export FOX_USE_ZSTD_BINARY=1
	export FOX_USE_DATE_BINARY=1
	export FOX_USE_XZ_UTILS=1
	export FOX_USE_FSCK_EROFS_BINARY=1
	export FOX_DELETE_AROMAFM=1
	export FOX_SETTINGS_ROOT_DIRECTORY=/data/recovery
	export FOX_MISCELLANEOUS_ROOT_DIRECTORY=/sdcard
	export FOX_AB_DEVICE=1
	export FOX_VIRTUAL_AB_DEVICE=1
	export FOX_VENDOR_BOOT_RECOVERY=1
	export FOX_INSTALLER_VENDOR_BOOT_RAMDISK_INSTALL=0
	export FOX_RECOVERY_VENDOR_BOOT_PARTITION="/dev/block/by-name/vendor_boot"
	export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
	export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"
	OF_MAINTAINER_TREE="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
	export OF_MAINTAINER_AVATAR="$OF_MAINTAINER_TREE/maintainer_avatar.png"
	OF_THEME_ABOUT="$(gettop 2>/dev/null || true)/bootable/recovery/gui/theme/portrait_hdpi/images/Default/About"
	if [ -f "$OF_MAINTAINER_AVATAR" ] && [ -d "$OF_THEME_ABOUT" ]; then
		cp -f "$OF_MAINTAINER_AVATAR" "$OF_THEME_ABOUT/maintainer.png"
	fi
fi

apply_CL6_patch() {
	local tree="$1"
	local patch="$2"
	local name="${patch#*/patches/}"
	if git -C "$tree" apply --reverse --check "$patch" >/dev/null 2>&1; then
		echo "Already applied: $name"
	elif git -C "$tree" apply --check "$patch"; then
		git -C "$tree" apply "$patch" || return 1
		echo "Applied: $name"
	else
		echo "ERROR: Cannot apply $patch to $tree; resolve the conflict first." >&2
		return 1
	fi
}

setup_CL6() {
	local device_dir root patches patch rel target
	local found=0
	device_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd) || return 1
	root=$(cd -- "$device_dir/../../.." && pwd) || return 1
	patches="$device_dir/patches"

	if [ ! -d "$patches" ]; then
		echo "ERROR: Patches directory not found: $patches" >&2
		return 1
	fi

	# Auto-discover patches mirroring their target source-tree paths.
	while IFS= read -r patch; do
		[ -n "$patch" ] || continue
		found=$((found + 1))
		rel="${patch#"$patches"/}"
		target="${rel%.patch}"
		if [ ! -d "$root/$target" ]; then
			echo "ERROR: Target repository not found: $root/$target (for $rel)" >&2
			return 1
		fi
		apply_CL6_patch "$root/$target" "$patch" || return 1
	done < <(find "$patches" -type f -name '*.patch' | LC_ALL=C sort)

	if [ "$found" -eq 0 ]; then
		echo "ERROR: No patch files found under $patches" >&2
		return 1
	fi

	echo "OK: All patched ($found)"
}

setup_CL6
