# Use the latest official Python image
FROM python:latest

# Install bash for your exec requirements
RUN apt-get update && apt-get install -y bash && rm -rf /var/lib/apt/lists/*

# Install the Neo4j driver
RUN pip install --no-cache-dir neo4j

# Set the working directory
WORKDIR /app

# Keep the container running indefinitely
ENTRYPOINT ["tail", "-f", "/dev/null"]
