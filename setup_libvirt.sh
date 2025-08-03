vmname=win11

# Setup qemu hook
sudo wget 'https://raw.githubusercontent.com/PassthroughPOST/VFIO-Tools/master/libvirt_hooks/qemu' -O /etc/libvirt/hooks/qemu
sudo chmod +x /etc/libvirt/hooks/qemu

# Before a VM is started, before resources are allocated:
sudo mkdir -p /etc/libvirt/hooks/qemu.d/$vmname/prepare/begin/

# Before a VM is started, after resources are allocated:
sudo mkdir -p /etc/libvirt/hooks/qemu.d/$vmname/start/begin/

# After a VM has started up:
sudo mkdir -p /etc/libvirt/hooks/qemu.d/$vmname/started/begin/

# After a VM has shut down, before releasing its resources:
sudo mkdir -p /etc/libvirt/hooks/qemu.d/$vmname/stopped/end/

# After a VM has shut down, after resources are released:
sudo mkdir -p /etc/libvirt/hooks/qemu.d/$vmname/release/end/

# Copy configs and scripts
sudo cp kvm.conf /etc/libvirt/hooks/
sudo cp bind_vfio.sh /etc/libvirt/hooks/qemu.d/win11/prepare/begin/
sudo cp unbind_vfio.sh /etc/libvirt/hooks/qemu.d/win11/release/end/

sudo chmod +x /etc/libvirt/hooks/kvm.conf
sudo chmod +x /etc/libvirt/hooks/qemu.d/win11/prepare/begin/bind_vfio.sh
sudo chmod +x /etc/libvirt/hooks/qemu.d/win11/release/end/unbind_vfio.sh
