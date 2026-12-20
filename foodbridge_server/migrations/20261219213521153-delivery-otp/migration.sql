BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "recipient_food_request" ADD COLUMN "assignedVolunteerProfileId" bigint;
ALTER TABLE "recipient_food_request" ADD COLUMN "deliveryOtp" text;
ALTER TABLE "recipient_food_request" ADD COLUMN "deliveryOtpAttempts" bigint DEFAULT 0;
CREATE UNIQUE INDEX "recipient_food_request__deliveryOtp__unique_idx" ON "recipient_food_request" USING btree ("deliveryOtp");
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "recipient_food_request"
    ADD CONSTRAINT "recipient_food_request_fk_2"
    FOREIGN KEY("assignedVolunteerProfileId")
    REFERENCES "foodbridge_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- MIGRATION VERSION FOR foodbridge
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('foodbridge', '20261219213521153-delivery-otp', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219213521153-delivery-otp', "timestamp" = now();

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
