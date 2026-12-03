# Define the Python image
FROM python:3.14-slim

# Set the working directory inside the container
WORKDIR /app

# Copy just the requirements first (optimizes Docker caching)
COPY requirements.txt .

# Install the dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of your application code into the container
COPY app.py .

# Expose the port your app will run
# According to the documentation, the standard port for FHI Sky is 8080
EXPOSE 8080

# Start the application using Gunicorn
# I'm not sure why gunicorn in particular, but it works like that
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app:app"]