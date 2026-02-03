FROM node:18-alpine

WORKDIR /app

# Copy backend files
COPY backend/package*.json ./
RUN npm install --only=production

COPY backend/src ./src

EXPOSE 3001

CMD ["node", "src/server.js"]