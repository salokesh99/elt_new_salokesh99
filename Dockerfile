# # Use the official Airflow image as the base
# FROM apache/airflow:latest

# # Install the Docker provider for Airflow
# RUN pip install apache-airflow-providers-docker 

# # Use full official Airflow image
# FROM apache/airflow:2.9.2

# # Install Docker provider
# RUN pip install --no-cache-dir apache-airflow-providers-docker


# Use the official Airflow image as the base
FROM apache/airflow:2.9.2

# Switch to airflow User
USER airflow

# Install the Docker, HTTP, and Airbyte providers for Airflow
RUN pip install apache-airflow-providers-docker \
  && pip install apache-airflow-providers-http \
  && pip install apache-airflow-providers-airbyte

# Switch back to root user
USER root