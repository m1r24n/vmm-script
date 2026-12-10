#!/usr/bin/env python3
import paramiko

#ssh ssh-geo.axisapps.io  -l 2928a37a6c4048199f62aeb8c7fe414f
# ssh ssh-geo.axisapps.io  -l fc39adb61baf4282837b9f0e5ea2de86
host="ssh-geo.axisapps.io"
user="fc39adb61baf4282837b9f0e5ea2de86"
password=""


# host="10.52.192.182"
# user="ubuntu"
# password="pass01"
# host="2001:448a:2020:13bb:be09:1bff:fe84:b403"
# user="irzan"
# password="dyahr015"
ssh=paramiko.SSHClient()
ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
ssh.connect(hostname=host, username=user)
# cmd1 = 'sudo ovs-vsctl show | grep Bridge| sed -e "s/Bridge//"| tr -d " "'
cmd1 = "df"
_,s2,_=ssh.exec_command(cmd1)
print(s2.read().decode())
# ovs_l = [ i.rstrip() for i in s2.readlines()]
# print(ovs_l)
ssh.close()
