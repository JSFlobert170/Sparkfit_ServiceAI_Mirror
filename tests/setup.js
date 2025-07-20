const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

// Configuration des variables d'environnement pour les tests
process.env.NODE_ENV = 'test';
process.env.JWT_SECRET = 'test-secret-key';
process.env.PORT = '3003';

beforeAll(async () => {
  // Vérifier la connexion à la base de données
  try {
    await prisma.$connect();
  } catch (error) {
    console.error('Erreur de connexion à la base de données:', error);
    process.exit(1);
  }
});

afterAll(async () => {
  // Fermer la connexion à la base de données
  await prisma.$disconnect();
}); 