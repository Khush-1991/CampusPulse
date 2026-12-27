BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_event" (
    "id" bigserial PRIMARY KEY,
    "clubId" bigint NOT NULL,
    "clubName" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "venue" text NOT NULL,
    "startTime" timestamp without time zone NOT NULL,
    "endTime" timestamp without time zone NOT NULL,
    "capacity" bigint NOT NULL,
    "rsvpCount" bigint NOT NULL,
    "checkInCount" bigint NOT NULL,
    "checkInCode" text NOT NULL,
    "accentHex" text NOT NULL,
    "registrationUrl" text,
    "createdByUserId" bigint NOT NULL,
    "isFeatured" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "campus_event_code_idx" ON "campus_event" USING btree ("checkInCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_user" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL,
    "passwordSalt" text NOT NULL,
    "role" text NOT NULL,
    "department" text NOT NULL,
    "graduationYear" bigint NOT NULL,
    "managedClubId" bigint,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "campus_user_email_idx" ON "campus_user" USING btree ("email");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "club" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "slug" text NOT NULL,
    "category" text NOT NULL,
    "tagline" text NOT NULL,
    "description" text NOT NULL,
    "colorHex" text NOT NULL,
    "iconName" text NOT NULL,
    "memberCount" bigint NOT NULL,
    "approvalStatus" text NOT NULL,
    "isFeatured" boolean NOT NULL,
    "leadEmail" text NOT NULL,
    "leadName" text NOT NULL,
    "whatsappUrl" text,
    "instagramHandle" text,
    "discordUrl" text,
    "websiteUrl" text,
    "recruitmentStatus" text NOT NULL,
    "recruitmentDeadline" timestamp without time zone,
    "recruitmentRoles" text,
    "recruitmentUrl" text,
    "recruitmentNotes" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "club_slug_idx" ON "club" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "club_bookmark" (
    "id" bigserial PRIMARY KEY,
    "clubId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "club_bookmark_unique_idx" ON "club_bookmark" USING btree ("clubId", "userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "event_attendance" (
    "id" bigserial PRIMARY KEY,
    "eventId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "userName" text NOT NULL,
    "userEmail" text NOT NULL,
    "checkedInAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "event_attendance_unique_idx" ON "event_attendance" USING btree ("eventId", "userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "event_rsvp" (
    "id" bigserial PRIMARY KEY,
    "eventId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "userName" text NOT NULL,
    "userEmail" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "event_rsvp_unique_idx" ON "event_rsvp" USING btree ("eventId", "userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "handoff_item" (
    "id" bigserial PRIMARY KEY,
    "clubId" bigint NOT NULL,
    "itemType" text NOT NULL,
    "title" text NOT NULL,
    "content" text NOT NULL,
    "externalUrl" text,
    "authorName" text NOT NULL,
    "isCompleted" boolean NOT NULL,
    "academicYear" text NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_session" (
    "id" bigserial PRIMARY KEY,
    "token" text NOT NULL,
    "userId" bigint NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_session_token_idx" ON "user_session" USING btree ("token");


--
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261227132147397', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261227132147397', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
