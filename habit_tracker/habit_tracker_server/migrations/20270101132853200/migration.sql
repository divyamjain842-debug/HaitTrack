BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "habit" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "name" text NOT NULL,
    "description" text,
    "category" text NOT NULL,
    "frequencyType" text NOT NULL,
    "selectedWeekdays" json,
    "weeklyTargetCount" bigint NOT NULL DEFAULT 1,
    "targetCount" bigint NOT NULL DEFAULT 1,
    "unitLabel" text,
    "startDate" text NOT NULL,
    "colorHex" text NOT NULL,
    "iconName" text NOT NULL DEFAULT 'check_circle'::text,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "habit_user_idx" ON "habit" USING btree ("userId");
CREATE INDEX "habit_user_active_idx" ON "habit" USING btree ("userId", "isActive");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "habit_completion" (
    "id" bigserial PRIMARY KEY,
    "habitId" bigint NOT NULL,
    "userId" uuid NOT NULL,
    "completedDate" text NOT NULL,
    "completedCount" bigint NOT NULL DEFAULT 1,
    "isCompleted" boolean NOT NULL DEFAULT true,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "habit_completion_unique_idx" ON "habit_completion" USING btree ("habitId", "completedDate");
CREATE INDEX "habit_completion_user_date_idx" ON "habit_completion" USING btree ("userId", "completedDate");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "habit_reminder" (
    "id" bigserial PRIMARY KEY,
    "habitId" bigint NOT NULL,
    "userId" uuid NOT NULL,
    "reminderTime" text NOT NULL,
    "isEnabled" boolean NOT NULL DEFAULT true,
    "daysOfWeek" json,
    "message" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "habit_reminder_unique_habit_idx" ON "habit_reminder" USING btree ("habitId");
CREATE INDEX "habit_reminder_user_idx" ON "habit_reminder" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "habit_user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "fullName" text NOT NULL,
    "email" text NOT NULL,
    "bio" text,
    "dailyGoalTarget" bigint NOT NULL DEFAULT 5,
    "timezone" text NOT NULL DEFAULT 'UTC'::text,
    "notificationsEnabled" boolean NOT NULL DEFAULT true,
    "defaultReminderTime" text NOT NULL DEFAULT '08:00'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "habit_user_profile_auth_idx" ON "habit_user_profile" USING btree ("authUserId");
CREATE INDEX "habit_user_profile_email_idx" ON "habit_user_profile" USING btree ("email");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "habit_completion"
    ADD CONSTRAINT "habit_completion_fk_0"
    FOREIGN KEY("habitId")
    REFERENCES "habit"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "habit_reminder"
    ADD CONSTRAINT "habit_reminder_fk_0"
    FOREIGN KEY("habitId")
    REFERENCES "habit"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR habit_tracker
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('habit_tracker', '20270101132853200', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20270101132853200', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
