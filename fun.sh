#!/bin/bash
read -p "Enter the target domain: " target
report="recon_report.txt"

echo "===RECON REPORT===" >"$report"
echo "Target: $target" >> "$report"
echo "Date: $(date)" >> "$report"
echo "" >>"$report"


dns_recon(){
 echo "[+] DNS Records" >> "$report"
 dig A "$target" +short >> "$report"
 dig NS "$target" +short >> "$report"
 dig MX "$target" +short >> "$report"
 echo "" >> "$report"
}

subdomain_enum(){
 echo "[+] Subdomain Enumeration" >> "$report"
 while read sub; do
  result=$(dig +short "$sub.$target")
  if [[ -n "$result" ]]; then
   echo "$sun.$target --> $result" >>"$report"
  fi
 done <subs.txt
 echo "" >>"$report"
}

port_scan() {
  echo "[+] Port Scan" >> $report
  ports=(21 22 80 443 3306)
  for p in "${ports[@]}"; do
    nc -zv $target $p 2>&1 | grep -E "open|succeeded" >> $report
  done
  echo "" >> $report
}

web_enum(){
 echo "[+] Web enumertaion">>"$report"
 curl -w "%{http_code}" -s -o  /dev/null "https://$target" >> "$report"
 curl -I "http://$target" | grep -i server >> "$report"
 echo "" >> "$report"
}

dir_enum() {
  echo "[+] Directory Enumeration" >> $report
  while read path; do
    code=$(curl -o /dev/null -s -w "%{http_code}" http://$target/$path)
    if [[ "$code" != "404" ]]; then
      echo "/$path --> $code" >> $report
    fi
  done < paths.txt
}

dns_recon
subdomain_enum
port_scan
web_enum
dir_enum
echo ""
echo "Recon completed!"
echo "Report saved as $report"
