FROM node:22

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY src/index.js ./src/index.js

EXPOSE 3000

CMD [ "node", "src/index.js"  ]