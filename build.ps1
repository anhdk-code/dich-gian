# Tạo index.html (trang hoàn chỉnh để đưa lên hosting) từ page.html.
# Chạy lại mỗi khi sửa page.html:  powershell -File build.ps1
$dir  = Split-Path -Parent $MyInvocation.MyCommand.Path
$page = [IO.File]::ReadAllText((Join-Path $dir 'page.html'), [Text.Encoding]::UTF8)
$cut  = $page.IndexOf('<header')
$head = $page.Substring(0, $cut).Trim()
$body = $page.Substring($cut).Trim()
$html = @"
<!doctype html>
<html lang="vi">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
$head
</head>
<body>
$body
</body>
</html>
"@
[IO.File]::WriteAllText((Join-Path $dir 'index.html'), $html, (New-Object Text.UTF8Encoding $false))
Write-Output "Đã tạo index.html"
