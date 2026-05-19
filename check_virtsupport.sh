#! /vendor/bin/sh

# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
# SPDX-License-Identifier: BSD-3-Clause-Clear

# Initialise list of supported SoC IDs
supported_socs="739 740 554 579"

# Read current SoC ID
if [ -f /sys/devices/soc0/soc_id ]; then
  socid=$(cat /sys/devices/soc0/soc_id)
fi

# Check if current SoC ID is in the list
for soc in $supported_socs; do
    if [ "$socid" = "$soc" ]; then
        setprop vendor.virt.service.enabled true
        exit 0
    fi
done

# Default: property not set or false
setprop vendor.virt.service.enabled false
