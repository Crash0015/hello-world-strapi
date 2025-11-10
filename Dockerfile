# Use a imagen base oficial de Node.js (Lightweight Alpine version)
FROM node:18-alpine

# Sets the working directory within the container
WORKDIR /opt/

# Copies the package.json and package-lock.json files
COPY package.json package-lock.json ./

# Installs production dependencies
RUN npm install --omit=dev

# Copies the rest of the project files to the container
COPY . .

# Exposes port 1337 (the one used by Strapi)
EXPOSE 1337

# The command to start the Strapi application in production mode
CMD ["npm", "run", "start"]