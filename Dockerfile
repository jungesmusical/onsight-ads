ARG NODE_VERSION=24-alpine@sha256:deb5d6677935319519001805859a80efb24b45a7e9e291f574809f3b938eba6f
ARG OUT_DIR=dist

FROM node:${NODE_VERSION} AS build

WORKDIR /app

COPY ./package*.json ./
RUN npm ci

COPY . .

RUN npm run build

FROM node:${NODE_VERSION}

ARG OUT_DIR
WORKDIR /app

COPY --from=build /app/package*.json ./
COPY --from=build /app/${OUT_DIR} ./${OUT_DIR}

ENV OUT_DIR=${OUT_DIR}

RUN npm ci --omit dev

CMD node ${OUT_DIR}
