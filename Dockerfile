FROM node:22-alpine

WORKDIR /app

# Install dependencies first for better caching
COPY package.json package-lock.json ./
RUN npm ci

# Copy source code
COPY . .

# Expose Vite dev server port
EXPOSE 5173

# Vite handles hot reload. Docker Compose publishes the port on loopback.
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]
