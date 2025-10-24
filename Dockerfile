FROM nginx:alpine

# Metadata
LABEL maintainer="tu-email@example.com"
LABEL version="1.0"
LABEL description="Custom web server for Docker learning"

# Necesario para el healthcheck
RUN apk add --no-cache curl

# Copiar HTML
COPY index.html /usr/share/nginx/html/

# Exponer puerto
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -fsS http://localhost/ || exit 1
