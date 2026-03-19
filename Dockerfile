FROM node:20-alpine
WORKDIR /usr/src/app
COPY package*.json ./
RUN npm install --production
COPY app/ ./app/
EXPOSE 3000
CMD ["node", "app/server.js"]