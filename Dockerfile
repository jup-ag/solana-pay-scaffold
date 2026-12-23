FROM node:24-alpine

WORKDIR /opt/app

COPY package*.json ./
RUN npm ci

COPY . /opt/app
RUN npm run build

ENV NODE_ENV=production
CMD [ "npm", "start" ]
