#!/bin/bash
#
# rpcinfo-batch-scanner.sh
#
# Description:
#   Reads a list of targets (IPs or domain names) from a file and checks
#   RPC / portmapper (port 111, TCP and UDP) on each one using Nmap's
#   "rpcinfo" script. All results are saved in result.txt.
#
# Usage:
#   sudo ./rpcinfo-batch-scanner.sh <targets-file>
#
# Input file format:
#   One IP address or domain name per line (no http:// or https://).
#
# Requirements:
#   bash, nmap, root access
#
# WARNING:
#   Use this script only on systems you own or have written permission
#   to test. Unauthorized scanning may be illegal.
#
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
