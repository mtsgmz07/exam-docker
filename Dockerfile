# Compléter ce Dockerfile afin de pouvoir lancer l'application Todolist


FROM node:22-alpine

WORKDIR /app

COPY package.json package-lock.json /app/

RUN npm install

ENV DATABASE_URL="postgresql://user:password@localhost:5432/db?schema=public"

COPY /prisma /app/

RUN npx prisma generate

COPY . /app/

RUN npm run build

EXPOSE 4173

COPY docker-entrypoint.sh /

ENTRYPOINT [ "/docker-entrypoint.sh" ]