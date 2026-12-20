BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "food_donation" ADD COLUMN "remainingQuantity" double precision NOT NULL DEFAULT 0;
UPDATE "food_donation" SET "remainingQuantity" = "quantity";

--
-- MIGRATION VERSION FOR foodbridge
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('foodbridge', '20261219171455537-donation_workflow', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219171455537-donation_workflow', "timestamp" = now();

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
