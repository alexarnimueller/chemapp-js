FROM node:22-alpine

WORKDIR /app

# Copy app files
COPY package*.json ./
COPY public public/

# Install serve to host static files
RUN npm install -g serve

# Expose port
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://localhost:3000 || exit 1

CMD serve -l 3000 -s public
