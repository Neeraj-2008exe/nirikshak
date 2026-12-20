BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "finding" ADD COLUMN "coverage" text;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "inspection" ADD COLUMN "commodity" text;
ALTER TABLE "inspection" ADD COLUMN "premises" text;
ALTER TABLE "inspection" ADD COLUMN "importStatus" text;
ALTER TABLE "inspection" ADD COLUMN "locationText" text;
ALTER TABLE "inspection" ADD COLUMN "ordinaryRetailPackage" boolean;
ALTER TABLE "inspection" ADD COLUMN "packedBeforeSale" text;
ALTER TABLE "inspection" ADD COLUMN "manufacturerPackerSame" text;
ALTER TABLE "inspection" ADD COLUMN "packageShape" text;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "inspection_photo" (
    "id" bigserial PRIMARY KEY,
    "inspectionId" bigint NOT NULL,
    "surface" text NOT NULL,
    "kind" text NOT NULL,
    "imagePath" text NOT NULL,
    "imageUrl" text,
    "photoIndex" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "insp_photo_insp_idx" ON "inspection_photo" USING btree ("inspectionId", "photoIndex");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "inspection_photo"
    ADD CONSTRAINT "inspection_photo_fk_0"
    FOREIGN KEY("inspectionId")
    REFERENCES "inspection"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR nirikshak
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('nirikshak', '20261219222419204-multi-photo-context', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219222419204-multi-photo-context', "timestamp" = now();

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
