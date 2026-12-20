BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "foodbridge_profile" ADD COLUMN "shareLocationForMatching" boolean NOT NULL DEFAULT false;
ALTER TABLE "foodbridge_profile" ADD COLUMN "locationLatitude" double precision;
ALTER TABLE "foodbridge_profile" ADD COLUMN "locationLongitude" double precision;
ALTER TABLE "foodbridge_profile" ADD COLUMN "locationSource" text;
ALTER TABLE "foodbridge_profile" ADD COLUMN "locationPrecision" text;
ALTER TABLE "foodbridge_profile" ADD COLUMN "locationUpdatedAt" timestamp without time zone;

--
-- MIGRATION VERSION FOR foodbridge
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('foodbridge', '20261219165026578', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219165026578', "timestamp" = now();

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
