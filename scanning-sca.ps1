Param(
    $basicurlsonatype="https://devappnexus01.maylab.net:8443",
    $usersonatype="UAfbkGRf",
    $passsonatype="eZMKySMLA7wb6Fx7HJ4q8SvEMfOAs2P1XJfF8JGn8IWG",
    $iqpid="",
    $basicurlssc="https://devapfortify01n.maylab.net:8443/ssc",
    $appssc="",
    $versionappssc="",
    $ssctoken="",
    $scansast = "no"
    )
$authuser=$usersonatype+":"+$passsonatype

$command = "sourceandlibscanner -auto -bt none -sonatype -iqurl $basicurlsonatype -nexusauth $authuser -iqappid $iqpid -stage build -upload -ssc $basicurlssc -application $appssc -version $versionappssc -ssctoken $ssctoken"
if($scansast -eq "no"){
	Invoke-Expression ($command)
}else {
	Invoke-Expression ($command + "-scan")
}