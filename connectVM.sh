#!/bin/bash
sshpass -p "1234" ssh -oHostKeyAlgorithms=+ssh-rsa -oKexAlgorithms=+diffie-hellman-group1-sha1 -p 2222 root@127.0.0.1
