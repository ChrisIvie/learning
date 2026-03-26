# Monitoring Disk Space
# Another important task of the system  administrator is to keep track of disk usage on the system. 
# Weather you're running a simple linux desktop or a large Linux server, you'll need to know how much space you have for your applications. 

# There are a few commands line commands you can use to help you manage the media environment on your linux system. 

# The Mount command 
# By default the moun command displays a list of media devices currently mounted to the system: 
mount

: <<'OUTPUT'
overlay on / type overlay (rw,relatime,lowerdir=/var/lib/docker/overlay2/l/UPZVTDULYB2FOJJ6OHQXEFWKMK:/var/lib/docker/overlay2/l/WPF6T3T5URXQA5JVCNMMRMMZUG:/var/lib/docker/overlay2/l/VQYFVRA6SA6GYQIB3XBIP4WQCM:/var/lib/docker/overlay2/l/7SFQLEYEOY7TAAG6TNSNZBX5II:/var/lib/docker/overlay2/l/FKBOB2LSOWLP3Z2UOUADBBU55T:/var/lib/docker/overlay2/l/AJLJFZUDJF6YB5UPATSLIX62K5:/var/lib/docker/overlay2/l/QEHGXHJTBC6DV3WJEVX4RU6WDU:/var/lib/docker/overlay2/l/Y3AW4QVRFA7K2TO2JOKPPYDLED:/var/lib/docker/overlay2/l/2X2LRTDXUP6TCQK3UTENLB3GAN:/var/lib/docker/overlay2/l/Z5WUQXP5W4E4QSOUMLB3IJGSOH:/var/lib/docker/overlay2/l/P2EAX36BS3ZYT4YZ7XI56KBNM7:/var/lib/docker/overlay2/l/VYNODWDI6ZAPH4SVH7IL3FXGZW:/var/lib/docker/overlay2/l/KHQNS5KJK5USSILHV2DO7HBCDC,upperdir=/var/lib/docker/overlay2/4e48402d1dd360c23610d3815d56c244e7705397a4fcaa549eb6901bd09624eb/diff,workdir=/var/lib/docker/overlay2/4e48402d1dd360c23610d3815d56c244e7705397a4fcaa549eb6901bd09624eb/work,nouserxattr)
proc on /proc type proc (rw,nosuid,nodev,noexec,relatime)
tmpfs on /dev type tmpfs (rw,nosuid,size=65536k,mode=755,inode64)
devpts on /dev/pts type devpts (rw,nosuid,noexec,relatime,gid=5,mode=620,ptmxmode=666)
sysfs on /sys type sysfs (ro,nosuid,nodev,noexec,relatime)
cgroup on /sys/fs/cgroup type cgroup2 (ro,nosuid,nodev,noexec,relatime,nsdelegate,memory_recursiveprot)
mqueue on /dev/mqueue type mqueue (rw,nosuid,nodev,noexec,relatime)
shm on /dev/shm type tmpfs (rw,nosuid,nodev,noexec,relatime,size=65536k,inode64)
/dev/sda2 on /etc/resolv.conf type ext4 (rw,relatime,errors=remount-ro)
/dev/sda2 on /etc/hostname type ext4 (rw,relatime,errors=remount-ro)
/dev/sda2 on /etc/hosts type ext4 (rw,relatime,errors=remount-ro)
proc on /proc/bus type proc (ro,nosuid,nodev,noexec,relatime)
proc on /proc/fs type proc (ro,nosuid,nodev,noexec,relatime)
proc on /proc/irq type proc (ro,nosuid,nodev,noexec,relatime)
proc on /proc/sys type proc (ro,nosuid,nodev,noexec,relatime)
proc on /proc/sysrq-trigger type proc (ro,nosuid,nodev,noexec,relatime)
tmpfs on /proc/acpi type tmpfs (ro,relatime,inode64)
tmpfs on /proc/asound type tmpfs (ro,relatime,inode64)
tmpfs on /proc/interrupts type tmpfs (rw,nosuid,size=65536k,mode=755,inode64)
tmpfs on /proc/kcore type tmpfs (rw,nosuid,size=65536k,mode=755,inode64)
tmpfs on /proc/keys type tmpfs (rw,nosuid,size=65536k,mode=755,inode64)
tmpfs on /proc/latency_stats type tmpfs (rw,nosuid,size=65536k,mode=755,inode64)
tmpfs on /proc/scsi type tmpfs (ro,relatime,inode64)
tmpfs on /proc/timer_list type tmpfs (rw,nosuid,size=65536k,mode=755,inode64)
tmpfs on /sys/devices/virtual/powercap type tmpfs (ro,relatime,inode64)
tmpfs on /sys/firmware type tmpfs (ro,relatime,inode64)
tmpfs on /sys/devices/system/cpu/cpu0/thermal_throttle type tmpfs (ro,relatime,inode64)
tmpfs on /sys/devices/system/cpu/cpu1/thermal_throttle type tmpfs (ro,relatime,inode64)
tmpfs on /sys/devices/system/cpu/cpu2/thermal_throttle type tmpfs (ro,relatime,inode64)
tmpfs on /sys/devices/system/cpu/cpu3/thermal_throttle type tmpfs (ro,relatime,inode64)
OUTPUT
echo "Check file for example output"

# The mount command provides four pieces of information:
# * The device file name of the media
# * The mount point in the virutal directory where the media is mounted. 
# * The file system type
# * The access status of te mounted media 

# To manually mount a media device in the virtual directory, you'll need to be logged in as the root user. 
# Example: mount -t type device directory

# The type parameter defines the filesystem type the disk was formatted under. 
# There are lots of different filesystem types that linux recongnizes.
# If you share removable media devices with your Windows PCs, the types you're most likely to run into are: 
# * vfat: Windows long filesystem. 
# * ntfs: Windows advanced filesystem used in Windows NT, XP, and Vista. 
# * iso9660: The standard CD-ROM filesystem. 

# Most usb memory sticks and floppies are formatted using the vfat filesystem. 

# The next two parameters define the location of the device file for the media device and the location in the virutal directory for the mount point. 
# Example command: mount -t vfat /dev/sdb1 /media/disk - To manually mount the USB memory sitck at device /dev/sdb1 at location /media/disk/

# Once a media device is mounted in the virtual directory, the root user will have full access to the device, but access by other users will be restricted. 

# The mount command parameters: 
# -a - Mount all filesystem specified in the /etc/fstab file. 
# -f - Causes the mount command to simulate mounting a device, but not actually mounting it. 
# -F - When used with the -a parameter, mounts all filesystems at the same time. 
# -v - Verbose mode, explains all the steps required to mount the device. 
# -I - Don't use any filesystem helper files under /sbin/mount.filesystem.
# -l - Add the filesystem labels automatically for ext2,ext3, or XFS filesystems. 
# -n - Mount the device without registering it in the /etc/mstab mounted device file. 
# -p num - For encrypted mounted, read the passphrase from the file descriptor num. 
# -s - Ignore mount options not supported by the filesystem. 
# -r - Mount the device as read-only. 
# -w - Mount the device as read-write (the default).
# -L label - Mount the device with specified label. 
# -U uuid - Mount the device with the specified UUID. 
# -O - When used with the -a parameter, limits the set of filesystems applied. 
# -o - Add specific options to th filesystem. 
    # The -o option allows you to mount the filesystem with a comma-separated list of addiontal options. 
    # ro: Mount as read only. 
    # rw: Mount as read-write. 
    # user: Allow an ordinary user to mount the filesystem. 
    # check=none: Mount the file system without performing an integrity check. 
    # loop: Mount a file. 

# TBC - pg.111