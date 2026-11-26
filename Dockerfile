FROM node:22-alpine
WORKDIR /app
ENV NODE_ENV=production
COPY app.zip /tmp/app.zip
RUN unzip -q /tmp/app.zip -d /app && rm /tmp/app.zip
RUN npm install --omit=dev --no-audit --no-fund
RUN mkdir -p /app/data/uploads && chown -R node:node /app
USER node
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=5s CMD wget -qO- http://127.0.0.1:${PORT:-3000}/api/health || exit 1
CMD ["node", "src/index.js"]
