FROM node:20-alpine

WORKDIR /opt/app

COPY . .

RUN yarn install

EXPOSE 3000

CMD ["yarn", "dev", "--turbopack"]