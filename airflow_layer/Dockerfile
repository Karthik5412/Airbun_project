FROM apache/airflow:3.4.1-python3.11

USER root 

RUN apt-get update && apt-get install -y gcc && apt-get clean 

USER airflow

COPY requirements.txt . 

USER root

USER airflow 

RUN pip install --no-cache-dir -r requirements.txt