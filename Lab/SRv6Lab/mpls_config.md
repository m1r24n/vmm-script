# r5

    set protocols bgp group to_edge type internal
    set protocols bgp group to_edge local-address 172.16.255.5
    set protocols bgp group to_edge passive
    set protocols bgp group to_edge family inet any
    set protocols bgp group to_edge family inet6 any
    set protocols bgp group to_edge family evpn signaling
    set protocols bgp group to_edge allow 172.16.255.0/24
    set routing-options autonomous-system 4200000001
    set interfaces ge-0/0/4 unit 0 family inet address 172.16.13.1/31
    set protocols isis export to_isis
    set policy-options policy-statement to_isis term 1 from protocol static
    set policy-options policy-statement to_isis term 1 then accept
    set routing-options static route 172.16.12.0/24 next-hop 172.16.13.0
    



# r1/r2/r9/r10

    set routing-options autonomous-system 4200000001
    set protocols bgp group to_r5 type internal
    set protocols bgp group to_r5 local-address 172.16.255.10
    set protocols bgp group to_r5 neighbor 172.16.255.5
    set protocols bgp group to_r5 family inet any
    set protocols bgp group to_r5 family inet6 any
    set protocols bgp group to_r5 family evpn signaling
    set policy-options policy-statement NH term 1 then next-hop self
    set policy-options policy-statement NH term 1 then  accept
    set interfaces ge-0/0/0 encapsulation flexible-ethernet-services
    set interfaces ge-0/0/0 flexible-vlan-tagging
    set interfaces ge-0/0/0.101 encapsulation vlan-bridge
    set interfaces ge-0/0/0.101 vlan-id 101

    set routing-instances evpn1 instance-type evpn
    set routing-instances evpn1 vrf-target target:1000:1001
    set routing-instances evpn1 interface ge-0/0/0.101
    set routing-instances evpn1 instance-type evpn
    set routing-instances evpn1 protocols evpn interface ge-0/0/0.101




# evpn

    #/bin/bash
    export LXC_NAME=lxc2
    export VLAN=101
    export OVS=r2ge0
    export IPv4=192.168.101.102
    export GWv4=192.168.101.1
    export IPv6=fc00:dead:beef:a101::1000:102/64
    export GWv6=fc00:dead:beef:a101::1
    export SOURCE_LXC=server
    export DNS=8.8.8.8
    echo "Creating VM ${LXC_NAME}"
    lxc copy ${SOURCE_LXC} ${LXC_NAME}
    lxc query --request PATCH /1.0/instances/${LXC_NAME} --data "{
        \"devices\": {
            \"eth0\" :{
                \"name\": \"eth0\",
                \"nictype\": \"bridged\",
                \"parent\": \"${OVS}\",
                \"type\": \"nic\",
                \"vlan\" : \"${VLAN}\"
            }
        }
    }"
    echo "push configuration into node ${LXC_NAME}"
    cat << EOF | tee ./interface.conf
    auto eth0
    iface eth0 inet static
        address ${IPv4}
        mtu 1500
        gateway ${GWv4}
    iface eth0 inet6 static
        address ${IPv6}
        gateway ${GWv6}
    EOF

    lxc file push ./interface.conf ${LXC_NAME}/etc/network/interfaces
    cat << EOF | tee ./resolv.conf
    nameserver ${DNS}
    EOF
    lxc file push ./resolv.conf ${LXC_NAME}/etc/resolv.conf
    lxc start ${LXC_NAME}
    

    

