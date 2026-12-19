#!/bin/bash

cat << EOF | sudo tee /etc/coredns/Corefile
.:53 {
    forward . 10.49.32.95 10.49.32.97 
    
    log
    errors
}
vmmlab.com:53 {
    file /etc/coredns/vmmlab.com.db
    log
    errors
}
EOF



cat << EOF | sudo tee /etc/coredns/vmmlab.com.db
\$ORIGIN vmmlab.com.
@    IN       SOA    vmmlab.com. mir.vmmlab.com 2502011720 7200 3600 1209600 3600
ac IN A 172.16.11.10
node0a IN A 172.16.11.11
node0b IN A 172.16.11.12
node0c IN A 172.16.11.13
node1 IN A 172.16.11.21
node2 IN A 172.16.11.22
node3 IN A 172.16.11.23
node4 IN A 172.16.11.24
nfs1 IN A 172.16.11.25
registry IN A 172.16.13.10


EOF


cat << EOF | sudo tee /etc/netplan/02_net.yaml
network:
  ethernets:
    eth1:
      addresses : ['172.16.11.254/24']
      mtu: 9000
       
    eth2:
      addresses : ['172.16.12.254/24']
      mtu: 9000
       
    eth3:
      addresses : ['172.16.13.254/24']
      mtu: 9000
       
      
EOF



cat << EOF | tee ~/.ssh/authorized_keys
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDElaIoXBUQw0zI888Go4hXbjgaQIc3AP7XvXnSsHhWv64ZPq3qSJxn6lLBmAQOJF+b+qpzcJUyrIQvwr/OappoeHLPiJcawY98Cq2q/8i0ERM+RvCnDfjdW+w/yEWZ0FDFJL6AwN8p/bKJzSQwjVEGfEVfkJIhz79JhjJv1wJnOYjLWqhKUydGD+I0khg6/bH9kYab7QwAyNbpxryHh/5SzkJNrCxt/n4ZX8K7kOO+/mIzKfYiseZpY9B9an2yt4tRAu3UTxzJWFVoiarg4qJZjDOY2i1WZnt/8OnL801VNRatJcQVdb9jN8vlxnHEwLYtK9RMxbypR46G+zvm0miT
EOF

cat << EOF |  tee ~/.ssh/id_rsa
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

chmod og-rwx ~/.ssh/*

sudo netplan apply

sudo mv ~/kea-dhcp4.conf /etc/kea/kea-dhcp4.conf
sudo systemctl restart kea-dhcp4-server.service
sudo systemctl restart tftpd-hpa.service
sudo systemctl restart coredns.service
sudo mv ~/tftp/*.conf /srv/tftp/

sudo rm /etc/resolv.conf
cat << EOF | sudo tee /etc/resolv.conf
nameserver 127.0.0.1
search vmmlab.com
EOF

# sudo reboot
