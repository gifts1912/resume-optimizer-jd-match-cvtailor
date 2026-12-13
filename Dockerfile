FROM node:24-alpine

WORKDIR /app

RUN npm install -g resume-optimizer-jd-match-cvtailor-mcp@latest

ENTRYPOINT ["cvtailor", "mcp"]
