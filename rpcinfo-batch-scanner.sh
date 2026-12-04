#!/bin/bash
#Checking arguments
if [ -z "$1" ]
then
	echo "[*] Simple Rpc checker script."
	echo "[*] Usage : $0 <ip list file> "
	exit 1
fi
#Checking for root access
if [ "$(id -u)" -ne 0 ]
then
	echo "[*] Start with sudo."
	exit 1
fi
#Checking file availability
if [ ! -f "$1" ]
then
	echo "[*] Your file isn't available."
	exit 1
fi
while read -r ip
do
	if [ -z "$ip" ]
	then
		continue
	fi
	nmap -sV -sS -sU -p T:111,U:111 --script=rpcinfo --append-output -oN result.txt "$ip"
done < "$1"
