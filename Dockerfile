# Python Alpine images are the smallest ones
FROM python:3.15-alpine

# Set the working directory
WORKDIR /usr/src/web

# Copy html file into container
COPY . .

# Expose the port the web server will listen on
EXPOSE 8080

# Run the Python HTTP server
CMD ["python3", "-m", "http.server", "8080", "--bind", "0.0.0.0"]
