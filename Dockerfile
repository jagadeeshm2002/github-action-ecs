# Dummy Dockerfile for ECS test
FROM node:18-alpine
WORKDIR /app

# Create a simple HTTP server
RUN echo 'console.log("ECS Test App Running on Port 3000"); require("http").createServer((_, res) => res.end("Hello from ECS Test!")).listen(3000);' > server.js

EXPOSE 3000
CMD ["node", "server.js"]