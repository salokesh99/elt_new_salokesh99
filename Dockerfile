# # Use the official Airflow image as the base
# FROM apache/airflow:latest

# # Install the Docker provider for Airflow
# RUN pip install apache-airflow-providers-docker 

# Use full official Airflow image
FROM apache/airflow:2.9.2

# Install Docker provider
RUN pip install --no-cache-dir apache-airflow-providers-docker
