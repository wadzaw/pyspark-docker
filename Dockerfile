# Base image
FROM python:3.10-slim-bullseye

# Install Java + utilities
RUN apt-get update && \
    apt-get install -y --no-install-recommends openjdk-11-jdk wget curl git && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Set JAVA_HOME
ENV JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
ENV PATH=$JAVA_HOME/bin:$PATH

# Install PySpark + Jupyter
RUN pip install --upgrade pip

#OPTIONAL : this is only if we need jupyter, but we can use VSCode with Dev containers
RUN pip install pyspark==3.4.1 jupyter notebook

# Set working directory
WORKDIR /workspace

# Default command
CMD ["bash"]