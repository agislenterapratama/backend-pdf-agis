# Gunakan image Python ringan
FROM python:3.9-slim

# Install system dependencies (Wajib untuk pdf2image)
RUN apt-get update && apt-get install -y \
    poppler-utils \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy requirements dan install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy semua kode
COPY . .

# Buat folder uploads
RUN mkdir uploads

# Expose port
EXPOSE 5000

# Jalankan dengan Gunicorn (Production Ready)
# Timeout 120 detik agar tidak putus saat convert file besar
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "2", "--timeout", "120", "app:app"]