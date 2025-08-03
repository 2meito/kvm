#!/bin/bash

## Load the config file
source "/etc/libvirt/hooks/kvm.conf"

## Unload vfio
unbind_vfio | tee /home/flugel/Documents/vfio/libvirt/unbind_vfio.log
