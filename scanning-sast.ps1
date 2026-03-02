$URL_SC_CTRL = "http://10.100.34.250:8280/scancentral-ctrl/"
$SASTToken = "536adc43-48b0-40d6-9fcd-067a75fca724"
$APP_NAME_SSC = "riches-demo"
$APP_VERSION_SSC = "1.0"
$BUILD = "none" # none, mvn, gradle, msbuildm3, omkmmoi

Write-Host ("Fortify Trigger Scan SAST!")
$argument_list = "scancentral -url $URL_SC_CTRL start -bt $BUILD -upload -application $APP_NAME_SSC -version $APP_VERSION_SSC -uptoken $SASTToken"
$output = Invoke-Expression "$argument_list"
Write-Host ($output)