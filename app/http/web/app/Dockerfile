FROM node:16-bullseye
WORKDIR /app
COPY package*.json ./
RUN npm install --legacy-peer-deps
COPY . .
ENV HOST=0.0.0.0
EXPOSE 8080
CMD ["npm","start"]
