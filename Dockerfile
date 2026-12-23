FROM hugomods/hugo:0.165.0 AS build
WORKDIR /src
COPY . .
RUN hugo --minify

FROM nginx:1.31.11-alpine
ARG VERSION
ENV VERSION=$VERSION
WORKDIR /usr/share/nginx/html
COPY --from=build /src/public/ .
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY _info.json .
