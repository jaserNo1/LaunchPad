FROM node:20-alpine

WORKDIR /opt/app

COPY . .

RUN yarn install

ENV NODE_ENV=development

EXPOSE 1337

CMD ["yarn", "develop"]

