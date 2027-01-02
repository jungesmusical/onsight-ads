ARG NODE_VERSION=20.18.3-alpine@sha256:053c1d99e608fe9fa0db6821edd84276277c0a663cd181f4a3e59ee20f5f07ea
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
