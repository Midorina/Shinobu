FROM python:3.13-slim

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .

# BOT_NAME selects config_<BOT_NAME>.json and the database to use
ENV BOT_NAME=shinobu
CMD ["sh", "-c", "exec python run.py \"$BOT_NAME\""]
