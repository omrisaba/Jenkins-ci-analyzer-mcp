FROM python:3.13-slim

WORKDIR /app

COPY pyproject.toml .
COPY server.py .
COPY utils/ utils/

RUN pip install --no-cache-dir . \
    && useradd -r -u 1001 -g 0 appuser \
    && chown -R 1001:0 /app \
    && chmod -R g=u /app

USER 1001

EXPOSE 8000

CMD ["python", "server.py"]
