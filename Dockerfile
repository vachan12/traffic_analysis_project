# Use Python 3.10 as the base image
FROM python:3.10-slim

# Prevent Python from writing .pyc files
ENV PYTHONDONTWRITEBYTECODE=1

# Ensure Python output is sent straight to terminal
ENV PYTHONUNBUFFERED=1

# Set working directory
WORKDIR /app

# Install Java (required for PySpark)
RUN apt-get update && apt-get install -y \
    default-jdk \
    wget \
    curl \
    procps \
    && rm -rf /var/lib/apt/lists/*

# Set JAVA_HOME
ENV JAVA_HOME=/usr/lib/jvm/default-java

# Upgrade pip
RUN pip install --upgrade pip

# Copy project files
COPY . /app

# Install Python dependencies
RUN pip install --no-cache-dir \
    pandas \
    numpy \
    pyspark==3.3.0 \
    kafka-python \
    psycopg2-binary \
    pyarrow \
    scikit-learn \
    joblib \
    streamlit \
    plotly \
    plotly.express

# Streamlit port
EXPOSE 8501

# Default command
CMD ["streamlit", "run", "scripts/dashboard.py", "--server.address=0.0.0.0", "--server.port=8501"]