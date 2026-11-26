# Use Python base image
FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Copy downloaded packages
COPY packages/ /packages/

# Install Flask without internet access
RUN pip install --no-index --find-links=/packages Flask

# Copy application
COPY app.py .

# Expose application port
EXPOSE 5000

# Run Flask application
CMD ["python", "app.py"]
