#!/bin/bash

QEMU_CMD="qemu-system-i386 -nodefaults -smp cores=1 -m 256 -vga std -net nic -net user,hostfwd=tcp::2222-:22 -drive media=disk,file=CSE331VM.vdi"

echo "Starting VM..."
$QEMU_CMD &
QEMU_PID=$!

echo "Waiting for SSH to become available on port 2222..."
while  ! nc -z localhost 2222; do
	sleep 2
done

sshpass -p "1234" ssh -oHostKeyAlgorithms=+ssh-rsa -oKexAlgorithms=+diffie-hellman-group1-sha1 -p 2222 root@127.0.0.1

kill $QEMU_PID
