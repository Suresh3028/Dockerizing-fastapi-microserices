# Use the official Python 3.11 slim image as the base.
FROM python:3.11-slim

# Set the working directory inside the container.
WORKDIR /app

# Copy the requirements file and install dependencies first.
# This improves layer caching.
COPY requirements.txt .

# Install Python dependencies.
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code into the container.
COPY . .

# Expose port 8000.
EXPOSE 8000

# Command to run the FastAPI application with Uvicorn.
# The host 0.0.0.0 is needed for the container to be accessible from outside.
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]