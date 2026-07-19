# Dừng nếu có lỗi
$ErrorActionPreference = "Stop"

Write-Host "=== Đang khởi tạo Python Virtual Environment (venv) ===" -ForegroundColor Cyan
if (-not (Test-Path "venv")) {
    python -m venv venv
}

Write-Host "=== Đang kích hoạt Virtual Environment và cài đặt thư viện ===" -ForegroundColor Cyan
# Kích hoạt venv trong PowerShell
. .\venv\Scripts\Activate.ps1

# Nâng cấp pip và cài đặt thư viện
python -m pip install --upgrade pip
pip install -r requirements.txt

Write-Host "=== Đang khởi tạo Git Repository ===" -ForegroundColor Cyan
if (-not (Test-Path ".git")) {
    git init
}

Write-Host "=== Thiết lập cấu hình định danh Git ===" -ForegroundColor Cyan
git config --global user.name "Sanj045"

# Kiểm tra và thiết lập email nếu chưa có
try {
    $gitEmail = git config --global user.email
} catch {
    $gitEmail = $null
}
if ([string]::IsNullOrEmpty($gitEmail)) {
    git config --global user.email "sanj045@example.com"
}

Write-Host "=== Khởi tạo file .gitignore ===" -ForegroundColor Cyan
if (-not (Test-Path ".gitignore")) {
    @("venv/", "__pycache__/", "*.db", ".pytest_cache/") | Out-File -FilePath ".gitignore" -Encoding utf8
}

Write-Host "=== Thực hiện commit đầu tiên ===" -ForegroundColor Cyan
git add .
git commit -m "Khởi tạo Target App cho dự án DevSecOps (không dùng Docker)"

Write-Host "=== Hoàn thành thiết lập dự án DevSecOps Target App! ===" -ForegroundColor Green
Write-Host "--------------------------------------------------------"
Write-Host "Để khởi chạy ứng dụng cục bộ:"
Write-Host "  python -m uvicorn app.main:app --reload --port 8000"
Write-Host "--------------------------------------------------------"
