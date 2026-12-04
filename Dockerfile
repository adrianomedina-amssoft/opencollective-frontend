FROM node:24.22

WORKDIR /usr/src/frontend

# Install dependencies first
COPY package*.json .npmrc ./
RUN npm ci

COPY . .

ARG PORT=3000
ENV PORT $PORT

ARG NODE_ENV=production
ENV NODE_ENV $NODE_ENV

ARG API_URL=https://api-staging.opencollective.com
ENV API_URL $API_URL

ARG INTERNAL_API_URL=https://api-staging-direct.opencollective.com
ENV INTERNAL_API_URL $INTERNAL_API_URL

ARG IMAGES_URL=https://images-staging.opencollective.com
ENV IMAGES_URL $IMAGES_URL

ARG PDF_SERVICE_URL=https://pdf-staging.opencollective.com
ENV PDF_SERVICE_URL $PDF_SERVICE_URL

ARG ML_SERVICE_URL=https://ml.opencollective.com
ENV ML_SERVICE_URL $ML_SERVICE_URL

ARG WEBSITE_URL=https://tib.amssoft.com.br
ENV WEBSITE_URL=$WEBSITE_URL

ARG NEXT_BUILD_CPUS=2
ARG BUILD_NODE_MAX_OLD_SPACE_SIZE=5120
RUN find scripts -name '*.sh' -exec sed -i 's/\r$//' {} + && npm run build

RUN npm prune --production

EXPOSE $PORT

CMD [ "npm", "run", "start" ]
