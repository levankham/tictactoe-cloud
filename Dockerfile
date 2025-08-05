# Chọn image Python nhẹ
FROM python:3.10-slim

# Đặt thư mục làm việc trong container
WORKDIR /app

# Copy requirements và cài thư viện
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy toàn bộ code vào container
COPY . .

# Container sẽ mở port 5000
EXPOSE 5000

# Lệnh chạy app Flask
CMD ["python", "app.py"]
