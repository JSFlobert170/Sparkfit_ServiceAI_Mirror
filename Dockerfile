FROM node:18-alpine

WORKDIR /app

# Install git for cloning the prisma repo
RUN apk add --no-cache git

# Copier le package.json depuis le répertoire service IA
# COPY sparkfit_service_ia/package*.json ./
COPY package*.json ./

RUN npm install

# Copier le code source du service IA
# COPY sparkfit_service_ia/ .
COPY . .

RUN git clone https://${GITLAB_USER}:${GITLAB_TOKEN}@gitlab.com/JSFlobert/sparkfit_prisma-schema.git prisma-source \
  && mkdir -p prisma \
  && cp prisma-source/schema.prisma prisma/ \
  && rm -rf prisma-source

# Generate prisma client
RUN npx prisma generate --schema=prisma/schema.prisma

# Copier le script d'entrée et le rendre exécutable
# COPY sparkfit_service_ia/entrypoint.sh /app/entrypoint.sh
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

# Exposer le port sur lequel votre app va tourner
EXPOSE 3002

# Commande pour démarrer votre application
CMD ["/app/entrypoint.sh"]