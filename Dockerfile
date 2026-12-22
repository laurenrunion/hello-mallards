# Tiny web page that shows a message on a colored background.
# nginx-unprivileged runs as a non-root user and listens on 8080.
FROM nginxinc/nginx-unprivileged:1.27-alpine

# Defaults so nginx always starts. The Deployment overrides these with env vars.
ENV MESSAGE="Hello, Mallards!" \
    BG_COLOR="#2563eb" \
    APP_TITLE="hello-mallards" \
    APP_VERSION="dev"

# On startup the nginx image fills ${VARS} in this template from env vars
# and writes the result to /etc/nginx/conf.d/default.conf
COPY default.conf.template /etc/nginx/templates/default.conf.template

EXPOSE 8080
