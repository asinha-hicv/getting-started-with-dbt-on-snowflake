FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    git \
    curl \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

RUN pip install snowflake-cli dbt-core dbt-snowflake sqlfluff sqlfluff-templater-dbt "shandy-sqlfmt[jinjafmt]" black
RUN npm install --global prettier

RUN mkdir /root/tb-dbt-snowflake-project
WORKDIR /root/tb-dbt-snowflake-project
