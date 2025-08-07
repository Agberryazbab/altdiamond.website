# Binance API credentials
$apiKey = "ICloebUPc86E5hlgjJKUW024astHRwLqbOPPPzVmrzD1i8EERTpaB84bsHMI1smf"
$secretKey = "FNzEKqvjnu0IAC8ZDS2CgcaOsuUdsbstxLjeXlhHisZ7myOghPCkM5u65ZoirnSX"

# Generate timestamp (milliseconds)
$timestamp = [int64]((Get-Date).ToUniversalTime() - [datetime]'1970-01-01').TotalMilliseconds
$queryString = "timestamp=$timestamp"

# Create HMAC-SHA256 signature
$hmac = New-Object System.Security.Cryptography.HMACSHA256
$hmac.Key = [System.Text.Encoding]::UTF8.GetBytes($secretKey)
$signatureBytes = $hmac.ComputeHash([System.Text.Encoding]::UTF8.GetBytes($queryString))
$signature = [BitConverter]::ToString($signatureBytes) -replace '-', ''

# Construct full request URL
$uri = "https://api.binance.com/api/v3/account?$queryString&signature=$signature"

# Add API key header
$headers = @{
    "X-MBX-APIKEY" = $apiKey
}
# Send the HTTPS GET request
try {
   Write-Host "`n💰 Binance Spot; Wallet Balances:"
    $response = Invoke-RestMethod -Uri $uri -Headers $headers -Method Get

    # Show balances with non-zero 'free' amounts
    $nonZeroBalances = $response.balances | Where-Object { [decimal]$_.free -gt 0 }
    
   if ($nonZeroBalances.Count -gt 0) {
    Write-Host "`n💰 Binance Spot; Wallet Balances;"
    $nonZeroBalances | Format-Table asset, free, locked -AutoSize
} else {
    Write-Host "`n🚫 No available balances found in your spot wallet."
} 
}
catch {
    Write-Host "`n⚠ Error communicating with Binance API:"
    Write-Host $_.Exception.Message
}