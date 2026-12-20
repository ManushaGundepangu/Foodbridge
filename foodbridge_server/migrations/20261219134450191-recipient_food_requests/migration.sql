BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "recipient_food_request" (
    "id" bigserial PRIMARY KEY,
    "donationId" bigint NOT NULL,
    "recipientProfileId" bigint,
    "requestedQuantity" double precision NOT NULL,
    "quantityUnit" text NOT NULL,
    "message" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "pendingRequestKey" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "recipient_food_request__pendingRequestKey__unique_idx" ON "recipient_food_request" USING btree ("pendingRequestKey");
CREATE INDEX "recipient_food_request_recipient_created_idx" ON "recipient_food_request" USING btree ("recipientProfileId", "createdAt");
CREATE INDEX "recipient_food_request_donation_status_idx" ON "recipient_food_request" USING btree ("donationId", "status");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "recipient_food_request"
    ADD CONSTRAINT "recipient_food_request_fk_0"
    FOREIGN KEY("donationId")
    REFERENCES "food_donation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recipient_food_request"
    ADD CONSTRAINT "recipient_food_request_fk_1"
    FOREIGN KEY("recipientProfileId")
    REFERENCES "foodbridge_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR foodbridge
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('foodbridge', '20261219134450191-recipient_food_requests', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219134450191-recipient_food_requests', "timestamp" = now();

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
