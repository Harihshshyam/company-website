# Step 1: Use official Node.js image
FROM node:18

# Step 2: Set working directory
WORKDIR /app

# Step 3: Copy package.json and install dependencies
COPY package*.json ./
RUN npm install --production

# Step 4: Copy all source code
COPY . .

# Step 5: Set environment variables
ENV PORT=5000

# Step 6: Expose the app port
EXPOSE 5000

# Step 7: Start the server
CMD ["node", "server.js"]
