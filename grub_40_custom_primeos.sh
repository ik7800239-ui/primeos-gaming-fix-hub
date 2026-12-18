#!/bin/sh
exec tail -n +3 $0
# This file provides an easy way to add custom menu entries.  Simply type the
# menu entries you want to add after this comment.  Be careful not to change
# the "exec tail" line above.

menuentry "PrimeOS" {
    insmod part_gpt
    insmod part_msdos
    insmod ext2
    search --no-floppy --set=root --file /primeos/kernel
    linux /primeos/kernel root=/dev/ram0 androidboot.selinux=permissive buildvariant=userdebug video=1366x768 SRC=/primeos
    initrd /primeos/initrd.img
}

submenu "PrimeOS (Safe Modes / Recovery)" {
    menuentry "PrimeOS (Software GL / No Logo Hang)" {
        insmod part_gpt
        insmod part_msdos
        insmod ext2
        search --no-floppy --set=root --file /primeos/kernel
        linux /primeos/kernel root=/dev/ram0 androidboot.selinux=permissive buildvariant=userdebug HWACCEL=0 video=1366x768 SRC=/primeos
        initrd /primeos/initrd.img
    }

    menuentry "PrimeOS (Safe Graphics / nomodeset)" {
        insmod part_gpt
        insmod part_msdos
        insmod ext2
        search --no-floppy --set=root --file /primeos/kernel
        linux /primeos/kernel root=/dev/ram0 androidboot.selinux=permissive nomodeset buildvariant=userdebug UVESA_MODE=1366x768 video=1366x768 SRC=/primeos
        initrd /primeos/initrd.img
    }

    menuentry "PrimeOS (Debug / Console)" {
        insmod part_gpt
        insmod part_msdos
        insmod ext2
        search --no-floppy --set=root --file /primeos/kernel
        linux /primeos/kernel root=/dev/ram0 androidboot.selinux=permissive buildvariant=userdebug DEBUG=2 SRC=/primeos
        initrd /primeos/initrd.img
    }
}
