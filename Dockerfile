# Use Node.js 22 Alpine for smaller image size
FROM node:22-alpine

# Set working directory
WORKDIR /app

# Install build dependencies for native modules
RUN apk add --no-cache \
    python3 \
    make \
    g++ \
    git \
    curl

# Copy package files
COPY package.json ./
COPY yarn.lock ./

# Install dependencies
RUN yarn install

# Copy TypeScript configuration
COPY tsconfig.json ./

# Copy source code
COPY src ./src/

# Copy public directory  
COPY public ./public/

# Copy circuits
COPY circuits ./circuits/

# Download zkLogin.zkey file
RUN curl -L https://github.com/sui-foundation/zklogin-ceremony-contributions/raw/main/zkLogin-main.zkey -o zkLogin.zkey

# Expose the web server port
EXPOSE 5173

# Start the web server
CMD ["yarn", "run", "web"]