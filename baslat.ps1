$ErrorActionPreference = "Stop"

# 1. PDF Dosyasini Kopyala
$desktopPath = [System.Environment]::GetFolderPath('Desktop')
$sourcePdf = Get-ChildItem -Path "$desktopPath\*Makro*.pdf" -ErrorAction SilentlyContinue | Select-Object -First 1
$destPdf = Join-Path $PWD "makro.pdf"

if (-not (Test-Path $destPdf)) {
    if ($sourcePdf) {
        Write-Host "PDF kitabi çalışma klasörüne kopyalanıyor, lütfen bekleyin..." -ForegroundColor Cyan
        Copy-Item $sourcePdf -Destination $destPdf -Force
        Write-Host "Kopyalama tamamlandı." -ForegroundColor Green
    } else {
        Write-Host "HATA: Masaüstünüzde '$sourcePdf' dosyası bulunamadı!" -ForegroundColor Red
        Write-Host "Lütfen PDF dosyasının adını ve yerini kontrol edin." -ForegroundColor Yellow
        Read-Host "Çıkmak için Enter'a basın..."
        exit
    }
} else {
    Write-Host "PDF kitabı zaten çalışma klasöründe (makro.pdf). Devam ediliyor..." -ForegroundColor Green
}

# 2. Yerel Sunucuyu Başlat (HTTP Listener)
$port = 8080
$prefix = "http://localhost:$port/"
$http = [System.Net.HttpListener]::new()
$http.Prefixes.Add($prefix)

try {
    $http.Start()
    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Yellow
    Write-Host " AKILLI EĞİTİM SUNUCUSU ÇALIŞIYOR" -ForegroundColor Green
    Write-Host " Kapatmak için bu pencereyi (X) kapatın." -ForegroundColor White
    Write-Host "=========================================" -ForegroundColor Yellow
    Write-Host ""
    
    # Tarayıcıyı Başlat
    Start-Process "${prefix}ogretici.html"
    
    while ($true) {
        $context = $http.GetContext()
        $req = $context.Request
        $res = $context.Response
        
        $localPath = $req.Url.LocalPath.Replace([char]47, [char]92).TrimStart('\')
        if ([string]::IsNullOrEmpty($localPath)) { $localPath = "ogretici.html" }
        
        $filePath = Join-Path $PWD $localPath
        
        try {
            if (Test-Path $filePath -PathType Leaf) {
                # MIME Types
                if ($filePath.EndsWith(".html")) { $res.ContentType = "text/html; charset=utf-8" }
                elseif ($filePath.EndsWith(".pdf")) { $res.ContentType = "application/pdf" }
                elseif ($filePath.EndsWith(".css")) { $res.ContentType = "text/css" }
                elseif ($filePath.EndsWith(".js")) { $res.ContentType = "application/javascript" }
                
                $content = [System.IO.File]::ReadAllBytes($filePath)
                $res.ContentLength64 = $content.Length
                $res.OutputStream.Write($content, 0, $content.Length)
            } else {
                $res.StatusCode = 404
                $errorMsg = [System.Text.Encoding]::UTF8.GetBytes("404 Dosya Bulunamadı")
                $res.OutputStream.Write($errorMsg, 0, $errorMsg.Length)
            }
        } catch {
            Write-Host "Sunucu Sunma Hatası: $_" -ForegroundColor Red
            $res.StatusCode = 500
        }
        
        $res.Close()
    }
} catch {
    Write-Host "Sunucu başlatılamadı. Port $port başka bir uygulama tarafından kullanılıyor olabilir." -ForegroundColor Red
    Write-Host "Hata Detayı: $_" -ForegroundColor Red
    Read-Host "Çıkmak için Enter'a basın..."
} finally {
    if ($http.IsListening) {
        $http.Stop()
    }
}
