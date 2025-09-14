FROM alpine:3.17 AS base

FROM base AS builder
RUN apk update && \
apk add --no-cache git npm && \
rm -rf /var/cache/apk/* && \
git clone --depth=1 https://github.com/Lissy93/dashy.git
WORKDIR dashy
RUN npm install --production && \
npm run build

FROM base AS dashy-prod
RUN apk update && \
apk add --no-cache nodejs && \
rm -rf /var/cache/apk/*
WORKDIR dashy
COPY --from=builder /dashy/package*.json ./
COPY --from=builder /dashy/dist ./
COPY --from=builder /dashy/server.js ./
COPY --from=builder /dashy/node_modules ./
ENTRYPOINT ["node","server.js"]
