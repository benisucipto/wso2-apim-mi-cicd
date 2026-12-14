param(
  [Parameter(Mandatory = $true)]
  [string]$EnvName,

  [string]$ApiPath = "D:\Latihan\WSO2mi\wso2-apim\apis\PaygateAPI_1.0.0",

  [string]$ConfigFile = "D:\Latihan\WSO2mi\wso2-apim\config\dev-config.yaml"
)

if (-not (Get-Command apictl -ErrorAction SilentlyContinue)) {
  throw "apictl belum ditemukan di PATH. Instal WSO2 API Controller (apictl) terlebih dahulu lalu jalankan ulang skrip ini."
}

Write-Host "Meng-import API dari $ApiPath ke environment '$EnvName' menggunakan $ConfigFile..."
apictl import api -f $ApiPath -e $EnvName --config $ConfigFile --update --preserve-provider=false
