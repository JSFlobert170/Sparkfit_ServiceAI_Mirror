FROM node:18-alpine

WORKDIR /app

# Copier le package.json depuis le répertoire service IA
COPY sparkfit_service_ia/package*.json ./

RUN npm install

# Copier le code source du service IA
COPY sparkfit_service_ia/ .

# Copier le schéma Prisma depuis la racine
COPY sparkfit_prisma-schema/schema.prisma ./prisma/schema.prisma
COPY sparkfit_prisma-schema/migrations ./prisma/migrations

# Générer le client Prisma
RUN npx prisma generate --schema=./prisma/schema.prisma

# Créer un script d'entrée pour s'assurer que Prisma est prêt
RUN echo '#!/bin/sh' > /app/start.sh && \
    echo 'echo "Vérification du client Prisma..."' >> /app/start.sh && \
    echo 'if [ ! -f "/app/node_modules/.prisma/client/index.js" ]; then' >> /app/start.sh && \
    echo '  echo "Génération du client Prisma..."' >> /app/start.sh && \
    echo '  npx prisma generate --schema=./prisma/schema.prisma' >> /app/start.sh && \
    echo 'fi' >> /app/start.sh && \
    echo 'echo "Démarrage du service IA..."' >> /app/start.sh && \
    echo 'exec node src/app.js' >> /app/start.sh && \
    chmod +x /app/start.sh

# Exposer le port sur lequel votre app va tourner
EXPOSE 3002

# Commande pour démarrer votre application
CMD ["/app/start.sh"] 