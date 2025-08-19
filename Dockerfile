FROM node:18-alpine

WORKDIR /app

# Copier le package.json depuis le répertoire service IA
COPY sparkfit_service_ia/package*.json ./

RUN npm install

# Copier le code source du service IA
COPY sparkfit_service_ia/ .

RUN mkdir -p prisma
# Copier le schéma Prisma depuis la racine
COPY sparkfit_prisma-schema/schema.prisma ./prisma/schema.prisma

# Copier le script d'entrée et le rendre exécutable
COPY sparkfit_service_ia/entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

# Exposer le port sur lequel votre app va tourner
EXPOSE 3002

# Commande pour démarrer votre application
CMD ["/app/entrypoint.sh"]