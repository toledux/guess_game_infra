FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Dependências de sistema para PostgreSQL (ex.: psycopg2 / libpq)
RUN apt-get update && apt-get install -y --no-install-recommends \
    libpq-dev \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Copia os arquivos da aplicação a partir da pasta ./app
COPY app/ /app/

# Instala as dependências Python
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Corrige possíveis finais de linha CRLF (Windows) e dá permissão de execução
RUN sed -i 's/\r$//' start-backend.sh \
    && chmod +x start-backend.sh

EXPOSE 5000

CMD ["./start-backend.sh"] 