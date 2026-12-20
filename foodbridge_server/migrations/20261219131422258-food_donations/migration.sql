BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "food_donation" (
    "id" bigserial PRIMARY KEY,
    "donorProfileId" bigint,
    "foodName" text NOT NULL,
    "description" text,
    "category" text NOT NULL,
    "foodType" text NOT NULL,
    "quantity" double precision NOT NULL,
    "quantityUnit" text NOT NULL,
    "peopleServed" bigint,
    "preparationAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "pickupAddress" text NOT NULL,
    "pickupInstructions" text,
    "safetyDeclarationAccepted" boolean NOT NULL,
    "status" text NOT NULL DEFAULT 'available'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "food_donation_donor_profile_idx" ON "food_donation" USING btree ("donorProfileId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "food_donation"
    ADD CONSTRAINT "food_donation_fk_0"
    FOREIGN KEY("donorProfileId")
    REFERENCES "foodbridge_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR foodbridge
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('foodbridge', '20261219131422258-food_donations', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219131422258-food_donations', "timestamp" = now();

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
