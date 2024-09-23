# Use a slim base image
FROM python:3.12.6-slim-bookworm

# Set the working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y gcc 

# Install dependencies
COPY ./requirements.txt requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code
COPY . .

# Expose port
EXPOSE 8080

# Set environment variables
ENV FLASK_APP=run.py

# Run the Flask application
CMD ["python", "./run.py"]
# CMD ["flask", "run", "--host=0.0.0.0", "--port=8080"]