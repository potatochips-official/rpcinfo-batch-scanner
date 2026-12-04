# rpcinfo-batch-scanner
 
![Bash](https://img.shields.io/badge/bash-script-4EAA25?logo=gnubash&logoColor=white)
![Nmap](https://img.shields.io/badge/needs-nmap-blue)
![License](https://img.shields.io/badge/license-MIT-green)
 
**Scan many targets for RPC (port 111) with one simple command.**
 
Put your targets in a text file. Run the script. Read the results. That's it.
 
---
 
## What does it do?
 
Port 111 (`rpcbind`) shows which RPC services run on a Linux/Unix machine, like **NFS**.
This script runs Nmap's `rpcinfo` script on every target in your list, so you don't have to type the command again and again.
 
## Quick start
 
**1. Install Nmap** (if you don't have it)
 
```bash
sudo apt install nmap
```
 
**2. Download the script**
 
```bash
git clone https://github.com/potatochips-official/rpcinfo-batch-scanner.git
cd rpcinfo-batch-scanner
chmod +x rpcinfo-batch-scanner.sh
```
 
**3. Make a targets file** (one IP or domain per line)
 
```text
scanme.nmap.org
192.0.2.10
```
Or copy the example file: `cp examples/targets.example.txt targets.txt`
 
**4. Run it**
 
```bash
sudo ./rpcinfo-batch-scanner.sh targets.txt
```
 
Results are saved in `result.txt`.
 
## Example result
 
```text
PORT    STATE SERVICE VERSION
111/tcp open  rpcbind 2-4 (RPC #100000)
| rpcinfo:
|   program version    port/proto  service
|   100003  3,4         2049/tcp   nfs
|_  100005  1,2,3      42301/tcp   mountd
```
 
See `nfs` or `mountd`? That machine probably runs an NFS server.
 
*(Sample data, not a real scan.)*
 
## Good to know
 
- Run it with `sudo` (Nmap needs root for these scan types).
- Do not write `http://` before the targets. Use only the IP or domain.
- UDP scans are slow. Be patient with big lists.
- Running the script again adds new results to the end of `result.txt`.
 
## Learn how it works
 
The script is short and has comments, so it's a good file to read if you are learning Bash.
It uses: `if` checks, a `while read` loop, and one Nmap command:
 
```bash
nmap -sV -sS -sU -p T:111,U:111 --script=rpcinfo --append-output -oN result.txt "$ip"
```
 
## Legal warning
 
**Scan only systems you own or have written permission to test.**
For practice, use your own virtual machine or `scanme.nmap.org`.
 
## License
 
MIT. See [LICENSE](LICENSE).
