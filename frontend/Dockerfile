FROM ubuntu:22.04

WORKDIR /app/frontend

RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

RUN curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash

COPY app/frontend/ /app/frontend/

RUN bash -c 'source ~/.nvm/nvm.sh && nvm install 18.17.0 && nvm use 18.17.0 && corepack enable && npm install'

CMD ["bash", "-c", "source ~/.nvm/nvm.sh && nvm use 18.17.0 && export REACT_APP_BACKEND_URL=${REACT_APP_BACKEND_URL:-http://localhost} && yarn start"]