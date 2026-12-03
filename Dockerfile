FROM node:20 AS deps
WORKDIR /srv/app
COPY package.json package-lock.json* ./
RUN npm install --omit=dev

# Used by docker-compose (target: development). Source is bind-mounted at runtime.
FROM node:20 AS development
WORKDIR /srv/url-shortner-api
COPY package.json package-lock.json* ./
RUN npm install
COPY . .
CMD ["npm", "run", "dev"]

FROM node:20-slim AS production
WORKDIR /srv/app
COPY --from=deps --chown=node:node /srv/app/node_modules ./node_modules
COPY --chown=node:node . .
USER node
CMD ["node", "server.js"]
