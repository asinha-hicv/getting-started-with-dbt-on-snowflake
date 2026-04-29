FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    git \
    npm \
    && rm -rf /var/lib/apt/lists/*

RUN pip install \
    dbt-core \
    dbt-snowflake \
    snowflake-cli \
    black \
    "shandy-sqlfmt[jinjafmt]" \
    sqlfluff \
    sqlfluff-templater-dbt \
    && rm -rf /root/.cache/pip \
    && npm install --global prettier

RUN mkdir /root/tb-dbt-snowflake-project
WORKDIR /root/tb-dbt-snowflake-project
