#!/bin/bash

# Dừng thực thi script nếu có bất kỳ lệnh nào bị lỗi
set -e

echo "=== Đang khởi tạo Python Virtual Environment (venv) ==="
if [ ! -d "venv" ]; then
    python -m venv venv
fi

# Kích hoạt venv (sử dụng đường dẫn tương thích Git Bash / Linux)
echo "=== Đang kích hoạt Virtual Environment và cài đặt thư viện ==="
source venv/Scripts/activate || source venv/bin/activate

# Nâng cấp pip và cài đặt thư viện (bao gồm jinja2 lỗi thời để test SCA)
pip install --upgrade pip
pip install -r requirements.txt

echo "=== Đang khởi tạo Git Repository ==="
if [ ! -d ".git" ]; then
    git init
fi

echo "=== Thiết lập cấu hình định danh Git ==="
git config --global user.name "Sanj045"

if ! git config --global user.email > /dev/null; then
    git config --global user.email "sanj045@example.com"
fi

echo "=== Khởi tạo file .gitignore ==="
# Tránh đẩy venv, cache và db SQLite lên git repo
if [ ! -f ".gitignore" ]; then
    echo "venv/" > .gitignore
    echo "__pycache__/" >> .gitignore
    echo "*.db" >> .gitignore
    echo ".pytest_cache/" >> .gitignore
fi

echo "=== Thực hiện commit đầu tiên ==="
git add .
git commit -m "Khởi tạo Target App cho dự án DevSecOps (không dùng Docker)"

echo "=== Hoàn thành thiết lập dự án DevSecOps Target App! ==="
echo "--------------------------------------------------------"
echo "Để kích hoạt môi trường và khởi chạy ứng dụng cục bộ:"
echo "  source venv/Scripts/activate"
echo "  python -m uvicorn app.main:app --reload --port 8000"
echo "--------------------------------------------------------"
