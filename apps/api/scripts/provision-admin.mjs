import * as argon2 from 'argon2';
import { PrismaPg } from '@prisma/adapter-pg';
import { PrismaClient } from '../src/generated/prisma/client.ts';

const email = process.env.ADMIN_EMAIL?.trim().toLowerCase();
const password = process.env.ADMIN_PASSWORD;
const databaseUrl = process.env.DATABASE_URL;

if (!email || !password || !databaseUrl) {
  throw new Error('ADMIN_EMAIL, ADMIN_PASSWORD, and DATABASE_URL are required');
}

const prisma = new PrismaClient({
  adapter: new PrismaPg({ connectionString: databaseUrl }),
});

try {
  const existing = await prisma.user.findUnique({ where: { email } });
  if (existing) {
    console.log('Account already exists; no changes made.');
  } else {
    const passwordHash = await argon2.hash(password);
    await prisma.user.create({
      data: {
        email,
        passwordHash,
        emailVerifiedAt: new Date(),
      },
    });
    console.log('Admin login account created.');
  }
} finally {
  await prisma.$disconnect();
}
