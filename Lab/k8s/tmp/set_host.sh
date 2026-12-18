#!/bin/bash
cat << EOF | sudo tee /etc/hosts
127.0.0.1 localhost
172.16.13.10 registry

# The following lines are desirable for IPv6 capable hosts
::1 ip6-localhost ip6-loopback
fe00::0 ip6-localnet
ff00::0 ip6-mcastprefix
ff02::1 ip6-allnodes
ff02::2 ip6-allrouters
ff02::3 ip6-allhosts
EOF

cat << EOF | sudo tee /etc/hostname
registry
EOF

sudo hostname registry

cat << EOF | tee ~/.ssh/authorized_keys
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDElaIoXBUQw0zI888Go4hXbjgaQIc3AP7XvXnSsHhWv64ZPq3qSJxn6lLBmAQOJF+b+qpzcJUyrIQvwr/OappoeHLPiJcawY98Cq2q/8i0ERM+RvCnDfjdW+w/yEWZ0FDFJL6AwN8p/bKJzSQwjVEGfEVfkJIhz79JhjJv1wJnOYjLWqhKUydGD+I0khg6/bH9kYab7QwAyNbpxryHh/5SzkJNrCxt/n4ZX8K7kOO+/mIzKfYiseZpY9B9an2yt4tRAu3UTxzJWFVoiarg4qJZjDOY2i1WZnt/8OnL801VNRatJcQVdb9jN8vlxnHEwLYtK9RMxbypR46G+zvm0miT
EOF

cat << EOF | tee ~/.ssh/id_rsa
-----BEGIN OPENSSH PRIVATE KEY-----
b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAABFwAAAAdz
c2gtcnNhAAAAAwEAAQAAAQEAxJWiKFwVEMNMyPPPBqOIV244GkCHNwD+17150rB4
Vr+uGT6t6kicZ+pSwZgEDiRfm/qqc3CVMqyEL8K/zmqaaHhyz4iXGsGPfAqtqv/I
tBETPkbwpw343VvsP8hFmdBQxSS+gMDfKf2yic0kMI1RBnxFX5CSIc+/SYYyb9cC
ZzmIy1qoSlMnRg/iNJIYOv2x/ZGGm+0MAMjW6ca8h4f+Us5CTawsbf5+GV/Cu5Dj
vv5iMyn2IrHmaWPQfWp9sreLUQLt1E8cyVhVaImq4OKiWYwzmNotVmZ7f/Dpy/NN
VTUWrSXEFXW/YzfL5cZxxMC2LSvUTMW8qUeOhvs75tJokwAAA7iiLFBzoixQcwAA
AAdzc2gtcnNhAAABAQDElaIoXBUQw0zI888Go4hXbjgaQIc3AP7XvXnSsHhWv64Z
Pq3qSJxn6lLBmAQOJF+b+qpzcJUyrIQvwr/OappoeHLPiJcawY98Cq2q/8i0ERM+
RvCnDfjdW+w/yEWZ0FDFJL6AwN8p/bKJzSQwjVEGfEVfkJIhz79JhjJv1wJnOYjL
WqhKUydGD+I0khg6/bH9kYab7QwAyNbpxryHh/5SzkJNrCxt/n4ZX8K7kOO+/mIz
KfYiseZpY9B9an2yt4tRAu3UTxzJWFVoiarg4qJZjDOY2i1WZnt/8OnL801VNRat
JcQVdb9jN8vlxnHEwLYtK9RMxbypR46G+zvm0miTAAAAAwEAAQAAAQAB9S4yPLMx
AYuS4hVeZDkytbRKqU3aFwvIAOkPrMDmDEP4Qw7fAG4eUs++1ya4hVWLwMlQcP9A
tpsdEVFxBXrC2OrmdN5xs8UcCncu9sZ8P0HzzX0Ot4LnoXIO3eMOOcGJf74t8L3I
NfCV6BHDh1oWjcebFgjT3Ap0Tv59l/nm0UAKA6hGQe824wkon0IlI7lG423xKS36
qbcu5NRhb1GrjoXlYjXiSASEuEQwPGKRtt7qPxT5F20yp0k7g0N0M+sVgEDb8NlU
FB7O5gRsG0LdkjZHbJPjsMSXCXJ1NA3zaSXYPWRgUkAMDZyX2iiwwp2cbX6ynY98
L5laN/joV9oxAAAAgDjz/z9tS44mBN7nXomQMcsdMu7pzmKKMOhHbQ0lVJsIi0LJ
J2Je9hGNKrv49pRaiESBVztQnWf4M2HYOgjSEiPx47MX6gGkbYvyr7fCgUtmpzzb
5JG4Szf3XRPbHj4X2JHvRlRf03lSFZR9F0gwqCdj6QaYf1Qa0xGgFAUkbi9MAAAA
gQD5HyY1SdZ8aeSNfBgsGZOs/6+X6JP4rS5xs3+tv7yMgPQBve9xC7NIh3/zSkXu
wjxEn6oenz4ClNPmw8xXzcNh9bTsINP6aGRS4kIAIwv38nzm9ymWNOnJmHQAULyW
0ceNYBkbGwo3sHzRNgg1xsR28WZQCWlCt7/MQa72+BcMZQAAAIEAygMjmbxq1OZE
8HEv4YPJTOxY2MPnqgHgRh30MCXJtCgRpDntIjf4hpq3+AnHX2AVSM6Y/VyYYp9K
I7lsWNU/wDQUVlkel2yszEH36sIlhCjs111dtJL6XLwQ2lI4Wie8iYqJrDqATg0U
J9+P/8AFxsy6F7NwklyT9/KriIj5pZcAAAAAAQID
-----END OPENSSH PRIVATE KEY-----
EOF

sudo cp ~/.ssh/id_rsa /root/.ssh/id_rsa
sudo cp ~/.ssh/authorized_keys /root/.ssh/authorized_keys

sudo rm /etc/netplan/*
cat << EOF | sudo tee /etc/netplan/01_net.yaml
network:
  ethernets:
    eth0:
      addresses : ['172.16.13.10/24']
      nameservers:
         addresses: [172.16.11.254 ] 
         search: [ vmmlab.com ]
      routes: 
       - to: 0.0.0.0/0
         via: 172.16.13.254
         metric: 1
       
       
      
EOF


sleep 2

uuidgen  | sed -e 's/-//g' |  sudo tee /etc/machine-id

sleep 2

cat << EOF | tee ~/.ssh/config
Host *
   StrictHostKeyChecking no
EOF
chmod og-rwx ~/.ssh/*

sleep 2 

sudo systemctl stop sshd
sudo rm /etc/ssh/ssh_host*
sudo ssh-keygen -q -f /etc/ssh/ssh_host_key -N '' -t rsa1
sudo ssh-keygen -f /etc/ssh/ssh_host_rsa_key -N '' -t rsa
sudo ssh-keygen -f /etc/ssh/ssh_host_dsa_key -N '' -t dsa
sudo ssh-keygen -f /etc/ssh/ssh_host_ecdsa_key -N '' -t ecdsa -b 521
sudo systemctl restart sshd

sudo netplan apply