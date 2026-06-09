import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
    // ROLES
    const superAdminRole = await prisma.role.upsert({
        where: { name: 'SUPER_ADMIN' },
        update: {},
        create: {
            name: 'SUPER_ADMIN',
        },
    });

    const adminRole = await prisma.role.upsert({
        where: { name: 'ADMIN' },
        update: {},
        create: {
            name: 'ADMIN',
        },
    });

    const userRole = await prisma.role.upsert({
        where: { name: 'USER' },
        update: {},
        create: {
            name: 'USER',
        },
    });

    console.log({
        superAdminRole,
        adminRole,
        userRole,
    });
}

main()
    .catch(console.error)
    .finally(async () => {
        await prisma.$disconnect();
    });