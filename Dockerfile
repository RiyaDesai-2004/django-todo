# Base image - using a lightweight Python image
FROM python:3.11-slim

# Set the working directory inside the container
WORKDIR /app

# Environment variables - prevent Python from writing .pyc files
# and make sure output is sent straight to the terminal (no buffering)
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Copy only requirements.txt first (for Docker layer caching,
# so dependencies aren't reinstalled every time the code changes)
COPY requirements.txt /app/

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the project code into the container
COPY . /app/

# Default port the Django app runs on
EXPOSE 8000

# Command that runs when the container starts
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
