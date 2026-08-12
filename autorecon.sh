#!/bin/bash
# AutoRecon - Simple Bug Bounty Recon Automation Script
# Author: Pankaj Kumar Yadav (Kingsoft0001)
domain=$1
if [ -z "$domain" ]; then
    echo -e "\e[31m[!] Usage: ./autorecon.sh <domain.com>\e[0m"
    exit 1
fi
echo -e "\e[34m[+] Starting Recon on $domain\e[0m"
mkdir -p "$domain"
echo -e "\e[32m[+] 1. Finding Subdomains with Subfinder...\e[0m"
subfinder -d $domain -all -silent > $domain/subdomains.txt
echo "[*] Found $(wc -l < $domain/subdomains.txt) subdomains."
echo -e "\e[32m[+] 2. Checking alive subdomains with httpx...\e[0m"
cat $domain/subdomains.txt | httpx -silent -threads 100 > $domain/alive.txt
echo "[*] Found $(wc -l < $domain/alive.txt) alive domains."
echo -e "\e[32m[+] 3. Running basic Nuclei scans on alive domains...\e[0m"
nuclei -l $domain/alive.txt -t cves/ -c 50 -o $domain/nuclei_results.txt
echo -e "\e[32m[+] Recon completed! All results are saved in the $domain/ folder.\e[0m"
