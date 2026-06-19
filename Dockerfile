# Use official Node.js Alpine base image for a lightweight and secure container
FROM node:18-alpine

# Set working directory inside the container
WORKDIR /usr/src/app

# Copy dependency manifests
COPY package*.json ./

# Install production dependencies
RUN npm ci --only=production

# Copy application source code
COPY index.js ./

# Expose port 3000 to the host
EXPOSE 3000

# Command to run the application
CMD [ "node", "index.js" ]
