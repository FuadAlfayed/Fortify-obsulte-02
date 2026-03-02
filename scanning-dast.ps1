Write-Host "Mulai Trigger Scanning Fortify"
# ------------==================== Fortify Parameter ====================------------ 
# SSC

	$URL_DAST_API = "http://10.100.34.251:8281/api/v2" 
	$APITokenSSC = "ZDNmNjY2MmItNWIwZS00ZmE5LTk4MzUtODhkYTVmNTU2N2I3"
	$cicdToken="235ed78d-aed6-47b3-ab28-4ecca9c225c3"

Write-Host "--- Start Script for Scanning Fortify DAST 2 ---"
Write-Host "URL_DAST_API: $URL_DAST_API"
Write-Host "APITokenSSC: $APITokenSSC"
Write-Host "cicdToken: $cicdToken"

$url_dast="$URL_DAST_API/scans/start-scan-cicd"
$body='{
	"cicdToken": "' + $cicdToken + '",
	"name": "DASTAzure"
}'
$Header= @{"Authorization" = "FortifyToken $APITokenSSC"}
$dastscanapp = Invoke-RestMethod -Method Post -Headers $Header -ContentType "application/json" -Body $body -uri $url_dast
$hasil_dastscanapp = $dastscanapp.id
Write-Host ("Scan ID: " + $hasil_dastscanapp)