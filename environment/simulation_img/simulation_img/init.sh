#!/bin/bash
IMG=root.img

if [ -n "$1" ]; then
  FOLDER=$1
  sudo rm -rf $IMG
  sudo rm -rf ./ext
  sudo cp -r ./extractions/openwrt-malta-le-rootfs-ext4.img.extracted/0/rootfs/ ./ext
  sudo rsync -va $FOLDER/ ./ext/
  dd if=/dev/zero of=$IMG bs=1M count=500
  mkfs.ext4 $IMG
  sudo mkdir /mnt/rootfs
  sudo mount -o loop $IMG /mnt/rootfs
  sudo chmod 777 ./ext
  sudo cp -a ./ext/* /mnt/rootfs/
  sudo umount /mnt/rootfs
  sudo rmdir /mnt/rootfs/
fi
 
echo -e "\033[32m[o]\033[0m Starting QEMU"
sudo qemu-system-mipsel -M malta -m 512\
  -drive file=$IMG,format=raw \
  -kernel openwrt-malta-le-vmlinux.elf\
  -nographic -append "root=/dev/sda console=ttyS0" -net nic -net tap,ifname=tap0
