
import prisma from "./config/prisma";

async function testDatabase() {
  try {
    const result = await prisma.$queryRaw`SELECT 1 AS connection_test`;

    console.log("Database connection successful!");
    console.log(result);
  } catch (error) {
    console.error("Database connection failed:", error);
  } finally {
    await prisma.$disconnect();
  }
}

testDatabase();
