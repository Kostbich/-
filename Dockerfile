FROM node:20-alpine

WORKDIR /app

COPY package.json ./

RUN npm install --no-optional && npm prune --production

COPY . .

EXPOSE 8080

CMD ["npm", "start"]