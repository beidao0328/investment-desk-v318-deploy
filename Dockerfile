FROM alpine:3.20 AS unpack
RUN apk add --no-cache unzip
WORKDIR /src
COPY render-deploy.zip /tmp/app.zip
RUN unzip -q /tmp/app.zip -d /src

FROM node:22-bookworm-slim
WORKDIR /app
COPY --from=unpack /src /app/
ENV NODE_ENV=production HOST=0.0.0.0 PORT=8080 WB_CLOUD_SYNC=1 WB_DATA_DIR=/tmp/investment-desk-data
EXPOSE 8080
CMD ["node", "server.js"]
