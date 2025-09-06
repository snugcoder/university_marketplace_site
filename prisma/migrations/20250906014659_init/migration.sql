/*
  Warnings:

  - You are about to drop the column `bio` on the `User` table. All the data in the column will be lost.
  - You are about to drop the column `pics` on the `apartment_listing` table. All the data in the column will be lost.
  - You are about to drop the column `pics` on the `furniture_listing` table. All the data in the column will be lost.
  - You are about to drop the `VerificationRequest` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `business_user` table. If the table is not empty, all the data it contains will be lost.
  - Added the required column `location` to the `furniture_listing` table without a default value. This is not possible if the table is not empty.

*/
-- DropForeignKey
ALTER TABLE "apartment_listing" DROP CONSTRAINT "apartment_listing_user_id_fkey";

-- DropForeignKey
ALTER TABLE "business_user" DROP CONSTRAINT "business_user_user_id_fkey";

-- DropForeignKey
ALTER TABLE "furniture_listing" DROP CONSTRAINT "furniture_listing_user_id_fkey";

-- DropIndex
DROP INDEX "Account_providerId_providerAccountId_key";

-- DropIndex
DROP INDEX "Session_accessToken_key";

-- DropIndex
DROP INDEX "Session_sessionToken_key";

-- DropIndex
DROP INDEX "User_email_key";

-- AlterTable
ALTER TABLE "User" DROP COLUMN "bio",
ADD COLUMN     "bio " TEXT,
ALTER COLUMN "emailVerified" SET DATA TYPE TIMESTAMP(6),
ALTER COLUMN "createdAt" SET DATA TYPE TIMESTAMP(6),
ALTER COLUMN "updatedAt" SET DATA TYPE TIMESTAMP(6);

-- AlterTable
ALTER TABLE "apartment_listing" DROP COLUMN "pics",
ADD COLUMN     "sold" BOOLEAN NOT NULL DEFAULT false;

-- AlterTable
ALTER TABLE "furniture_listing" DROP COLUMN "pics",
ADD COLUMN     "location" TEXT NOT NULL,
ADD COLUMN     "sold" BOOLEAN NOT NULL DEFAULT false;

-- DropTable
DROP TABLE "VerificationRequest";

-- DropTable
DROP TABLE "business_user";

-- CreateTable
CREATE TABLE "apartment_image" (
    "id" SERIAL NOT NULL,
    "apartment_listing_id" INTEGER NOT NULL,
    "image_url" TEXT NOT NULL,
    "alt_text" TEXT,
    "created_at" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "apartment_image_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "favorites" (
    "id" SERIAL NOT NULL,
    "user_id" TEXT NOT NULL,
    "listing_id" INTEGER NOT NULL,
    "listing_type" TEXT NOT NULL,

    CONSTRAINT "favorites_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "furniture_image" (
    "id" SERIAL NOT NULL,
    "furniture_listing_id" INTEGER NOT NULL,
    "image_url" TEXT NOT NULL,
    "alt_text" TEXT,
    "created_at" TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "furniture_image_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "messages" (
    "id" SERIAL NOT NULL,
    "sender_id" TEXT NOT NULL,
    "recipient_id" TEXT NOT NULL,
    "message_text" TEXT NOT NULL,
    "timestamp" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "conversation_id" TEXT,

    CONSTRAINT "messages_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "apartment_image" ADD CONSTRAINT "fk_apartment" FOREIGN KEY ("apartment_listing_id") REFERENCES "apartment_listing"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "favorites" ADD CONSTRAINT "fk_listing_apartment" FOREIGN KEY ("listing_id") REFERENCES "apartment_listing"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "favorites" ADD CONSTRAINT "fk_listing_furniture" FOREIGN KEY ("listing_id") REFERENCES "furniture_listing"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "favorites" ADD CONSTRAINT "fk_user" FOREIGN KEY ("user_id") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "furniture_image" ADD CONSTRAINT "fk_furniture" FOREIGN KEY ("furniture_listing_id") REFERENCES "furniture_listing"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "messages" ADD CONSTRAINT "fk_recipient" FOREIGN KEY ("recipient_id") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "messages" ADD CONSTRAINT "fk_sender" FOREIGN KEY ("sender_id") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
