BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "finding" (
    "id" bigserial PRIMARY KEY,
    "inspectionId" bigint NOT NULL,
    "ruleCode" text NOT NULL,
    "title" text NOT NULL,
    "legalRef" text NOT NULL,
    "outcome" text NOT NULL,
    "message" text NOT NULL,
    "evidenceText" text,
    "retakeHint" text,
    "advisory" boolean NOT NULL DEFAULT false
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "inspection" (
    "id" bigserial PRIMARY KEY,
    "officerId" bigint NOT NULL,
    "storeId" bigint NOT NULL,
    "productId" bigint,
    "imagePath" text NOT NULL,
    "imageUrl" text,
    "status" text NOT NULL,
    "outcome" text,
    "ruleSetVersion" bigint,
    "labelFields" json,
    "stickers" json,
    "imageUsable" boolean,
    "imageIssue" text,
    "packFullyVisible" boolean,
    "categoryGuess" text,
    "gtin" text,
    "measuredNetQty" double precision,
    "rawExtractionJson" text,
    "promptVersion" text,
    "extractionMs" bigint,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "insp_store_time_idx" ON "inspection" USING btree ("storeId", "createdAt");
CREATE INDEX "insp_outcome_idx" ON "inspection" USING btree ("outcome");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "officer" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "name" text NOT NULL,
    "role" text NOT NULL,
    "district" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "officer_auth_idx" ON "officer" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "product" (
    "id" bigserial PRIMARY KEY,
    "gtin" text NOT NULL,
    "brand" text NOT NULL,
    "genericName" text NOT NULL,
    "declaredNetQty" double precision NOT NULL,
    "unit" text NOT NULL,
    "referenceMrp" double precision NOT NULL,
    "manufacturer" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "product_gtin_idx" ON "product" USING btree ("gtin");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rule_def" (
    "id" bigserial PRIMARY KEY,
    "ruleSetId" bigint NOT NULL,
    "code" text NOT NULL,
    "title" text NOT NULL,
    "legalRef" text NOT NULL,
    "paramsJson" text NOT NULL,
    "enabled" boolean NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rule_set" (
    "id" bigserial PRIMARY KEY,
    "version" bigint NOT NULL,
    "title" text NOT NULL,
    "active" boolean NOT NULL,
    "publishedBy" text NOT NULL,
    "publishedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "ruleset_version_idx" ON "rule_set" USING btree ("version");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "store" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "district" text NOT NULL,
    "address" text NOT NULL,
    "lat" double precision NOT NULL,
    "lng" double precision NOT NULL,
    "riskScore" double precision NOT NULL DEFAULT 0,
    "inspectionCount" bigint NOT NULL DEFAULT 0,
    "flaggedCount" bigint NOT NULL DEFAULT 0,
    "lastInspectedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "store_district_risk_idx" ON "store" USING btree ("district", "riskScore");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "finding"
    ADD CONSTRAINT "finding_fk_0"
    FOREIGN KEY("inspectionId")
    REFERENCES "inspection"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "inspection"
    ADD CONSTRAINT "inspection_fk_0"
    FOREIGN KEY("officerId")
    REFERENCES "officer"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "inspection"
    ADD CONSTRAINT "inspection_fk_1"
    FOREIGN KEY("storeId")
    REFERENCES "store"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "inspection"
    ADD CONSTRAINT "inspection_fk_2"
    FOREIGN KEY("productId")
    REFERENCES "product"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "rule_def"
    ADD CONSTRAINT "rule_def_fk_0"
    FOREIGN KEY("ruleSetId")
    REFERENCES "rule_set"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR nirikshak
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('nirikshak', '20261219114542934-nirikshak-models', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219114542934-nirikshak-models', "timestamp" = now();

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
