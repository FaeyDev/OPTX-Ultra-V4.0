#!/system/bin/sh

# SWAP
echo $((4086*1024*1024)) > /sys/block/vnswap0/disksize
mkswap /dev/block/vnswap0
swapon -d -p 0 /dev/block/vnswap0