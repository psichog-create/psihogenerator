$ErrorActionPreference = 'Stop'
$listener = New-Object System.Net.Sockets.TcpListener -ArgumentList ([System.Net.IPAddress]::Loopback),8765
try {
 $listener.Start()
 $page = [System.IO.File]::ReadAllBytes((Join-Path $PSScriptRoot 'index.html'))
 Write-Host 'Site running: http://127.0.0.1:8765/  (keep this window open)'
 try { Start-Process 'http://127.0.0.1:8765/#shop' } catch { Write-Host $_.Exception.Message }
 while ($true) {
  $client = $listener.AcceptTcpClient()
  try {
   $client.ReceiveTimeout = 3000
   $stream = $client.GetStream()
   $reader = New-Object System.IO.StreamReader($stream)
   $line = $reader.ReadLine()
   if (-not $line) { continue }
   do { $header = $reader.ReadLine() } while ($header)
   if ($line -match '^GET /(?:index\.html)?(?:\?[^ ]*)? HTTP/') {
    $body = $page; $status = '200 OK'; $type = 'text/html; charset=utf-8'
   } else { $body = [byte[]]@(); $status = '404 Not Found'; $type = 'text/plain' }
   $head = [Text.Encoding]::ASCII.GetBytes("HTTP/1.1 $status`r`nContent-Type: $type`r`nContent-Length: $($body.Length)`r`nConnection: close`r`n`r`n")
   $stream.Write($head,0,$head.Length)
   $stream.Write($body,0,$body.Length)
  } catch { Write-Host $_.Exception.Message } finally { $client.Close() }
 }
} finally { $listener.Stop() }
