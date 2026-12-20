BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "officer" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "officer" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text,
    "email" text NOT NULL,
    "name" text NOT NULL,
    "role" text NOT NULL,
    "district" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "officer_auth_idx" ON "officer" USING btree ("authUserId");
CREATE UNIQUE INDEX "officer_email_idx" ON "officer" USING btree ("email");

--
-- ACTION RESTORE FOREIGN KEY
--
ALTER TABLE ONLY "inspection"
    ADD CONSTRAINT "inspection_fk_0"
    FOREIGN KEY("officerId")
    REFERENCES "officer"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- MIGRATION VERSION FOR nirikshak
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('nirikshak', '20261219120313359-officer-email', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219120313359-officer-email', "timestamp" = now();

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
