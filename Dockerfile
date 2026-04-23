FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    git \
    && rm -rf /var/lib/apt/lists/*

RUN pip install snowflake-cli dbt-core dbt-snowflake

RUN mkdir /root/tb-dbt-snowflake-project
WORKDIR /root/tb-dbt-snowflake-project
