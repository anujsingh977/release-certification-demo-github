FROM node:20-alpine
WORKDIR /app
COPY package.json ./
COPY src ./src
COPY tests ./tests
EXPOSE 8080
USER node
CMD ["node", "src/server.js"]

