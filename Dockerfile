FROM node:26-slim As builder
WORKDIR /app
COPY package*.json ./
RUN npm install
# STAGE 2
FROM node:26-slim
WORKDIR /app
COPY --from=builder /app/node_modules ./node_modules
COPY . .
EXPOSE 3030
CMD ["npm", "start"]    