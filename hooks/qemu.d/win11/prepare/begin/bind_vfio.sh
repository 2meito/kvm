#!/bin/bash

## Load the config file
source "/etc/libvirt/hooks/kvm.conf"

## Load vfio
bind_vfio | tee /home/flugel/Documents/vfio/libvirt/bind_vfio.log

