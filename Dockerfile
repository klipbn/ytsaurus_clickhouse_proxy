# syntax=docker/dockerfile:1
FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY yt_clickhouse_proxy ./yt_clickhouse_proxy
COPY README.md ./README.md

EXPOSE 8123

# Required: set YT_PROXY to your YTsaurus cluster address
ENV YT_PROXY="" \
    CLIQUE_ALIAS="ch_public" \
    YT_TOKEN_PATH="/root/.yt/token" \
    DEFAULT_FORMAT="RowBinaryWithNamesAndTypes" \
    MAX_TABLES_IN_COLUMNS_UNION="100"

CMD ["uvicorn", "yt_clickhouse_proxy:app", "--host", "0.0.0.0", "--port", "8123"]
