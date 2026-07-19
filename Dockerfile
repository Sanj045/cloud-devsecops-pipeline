FROM python:3.9-slim

# Thiết lập thư mục làm việc
WORKDIR /app

# Sao chép file requirements.txt vào thư mục hiện tại trong container
COPY requirements.txt .

# Cài đặt các thư viện không dùng cache
RUN pip install --no-cache-dir -r requirements.txt

# Sao chép mã nguồn của ứng dụng
COPY app/ ./app/

# Khởi chạy uvicorn trên cổng 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
