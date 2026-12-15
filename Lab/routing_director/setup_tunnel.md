# setup tunnel

    #!/bin/bash
    sudo hostname rdnet
    hostname | sudo tee /etc/hostname
    export SRC_IP=10.38.38.135
    export DST_IP=10.52.119.82
    export IP_GRE=172.16.20.0/31
    sudo modprobe ip_gre
    sudo ip tunnel add gre1 mode gre local ${SRC_IP} remote ${DST_IP} ttl 255
    sudo ip link set gre1 up
    sudo ip addr add dev gre1 ${IP_GRE}
    sudo ip route add 172.16.11.0/24 via 172.16.20.1
    sudo ip route add 172.16.12.0/24 via 172.16.20.1



    #!/bin/bash
    sudo hostname gwrd
    hostname | sudo tee /etc/hostname
    export DST_IP=10.38.38.135
    export SRC_IP=10.52.119.82
    export IP_GRE=172.16.20.1/31
    sudo modprobe ip_gre
    sudo ip tunnel add gre1 mode gre local ${SRC_IP} remote ${DST_IP} ttl 255
    sudo ip link set gre1 up
    sudo ip addr add dev gre1 ${IP_GRE}
    sudo ip route add 10.100.255.0/24 via 172.16.20.0
    sudo ip route add 172.16.10.0/24 via 172.16.20.0
