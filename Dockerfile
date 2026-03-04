FROM node:22-alpine AS deps

WORKDIR /app
COPY ./package-lock.json ./package.json ./
RUN npm install --production --frozen-lockfile


FROM deps AS builder

RUN npm install --frozen-lockfile
COPY . ./
RUN npm run build


FROM node:22-alpine AS runner

ENV NODE_ENV production
USER node
WORKDIR /app

COPY --chown=node:node --from=deps /app/package.json /app
COPY --chown=node:node --from=deps /app/package-lock.json /app
COPY --chown=node:node --from=deps /app/node_modules/ /app/node_modules/
COPY --chown=node:node --from=builder /app/next.config.mjs /app
COPY --chown=node:node --from=builder /app/.next/ /app/.next/
COPY --chown=node:node --from=builder /app/public /app/public

EXPOSE 3000

HEALTHCHECK CMD wget --no-verbose --tries=1 --spider http://127.0.0.1:3001/api/v1/health || exit 1

ENTRYPOINT ["npm", "run"]
CMD ["start"]
