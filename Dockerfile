# Dockerfile

FROM python:3.10-slim

# Set work directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements
COPY requirements.txt .

# Upgrade pip and install dependencies safely
RUN pip install --upgrade pip setuptools wheel
# Install CPU-only version of PyTorch first to avoid hash issues
RUN pip install torch --index-url https://download.pytorch.org/whl/cpu
# Then install the rest of your dependencies
RUN pip install --no-cache-dir -r requirements.txt --trusted-host pypi.org --trusted-host files.pythonhosted.org

# Copy app code
COPY app ./app

#Copy frontend folder
COPY frontend ./frontend

# Copy .env if needed
COPY .env .env

# Expose port
EXPOSE 8000

# Start server
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
