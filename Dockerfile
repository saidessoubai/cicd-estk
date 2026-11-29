# --- Build stage ---
FROM python:3.12-slim AS builder
WORKDIR /app
COPY app/requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt
# --- Final stage ---
FROM python:3.12-slim
WORKDIR /app
COPY --from=builder /root/.local /root/.local
COPY app/ ./app/
ENV PATH=/root/.local/bin:$PATH APP_VERSION=v1.0.0
EXPOSE 5000
USER 1000
CMD ["python", "-m", "app.app"]
