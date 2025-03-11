#!/bin/bash


read -p "[+] Enter the full path to the file: " file
read -p "[+] Enter the VirusTotalAPI: " VTAPI

sha256=$(sha256sum "$file" | awk '{print $1}')
md5=$(md5sum "$file" | awk '{print $1}')

if [ ! -f "$file" ]; then
    echo "[+] Error: File not found!"
    exit 1
fi

function check_virustotal() {
	
    #varible for changing hashes.
    local file_hash=$1
    echo "[*] Checking VirusTotal for hash: $file_hash"
	
	#taking from GPT from here to -
    response=$(curl -s --request GET \
        --url "https://www.virustotal.com/api/v3/files/${file_hash}" \
        --header "x-apikey: ${VTAPI}")

    positives=$(echo "$response" | jq -r '.data.attributes.last_analysis_stats.malicious // 0')
    total=$(echo "$response" | jq -r '.data.attributes.last_analysis_stats.total // 0')
	#here all about i dont know the query of the Virstotal output website.
	
    if [[ "$positives" == "null" || "$total" == "null" ]]; then
        echo "[-] Hash not found in VirusTotal."
    else
        echo "[+] VirusTotal Report: $positives/$total detections."
        echo "[+] Detection Names:"
        echo "$response" | jq -r '.data.attributes.last_analysis_results | to_entries[] | select(.value.category == "malicious") | .key'
    fi
}

echo "[+] SHA256: $sha256"
echo "[+] MD5: $md5"

check_virustotal "$sha256"
check_virustotal "$md5"
