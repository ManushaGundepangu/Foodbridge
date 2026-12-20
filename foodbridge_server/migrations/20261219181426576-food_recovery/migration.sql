BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "food_recovery_admin_decision" (
    "id" bigserial PRIMARY KEY,
    "reportId" bigint,
    "recoveryCaseId" bigint,
    "partnerId" bigint,
    "adminAuthUserId" uuid,
    "action" text NOT NULL,
    "decision" text NOT NULL,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "food_recovery_admin_decision_report_idx" ON "food_recovery_admin_decision" USING btree ("reportId", "createdAt");
CREATE INDEX "food_recovery_admin_decision_case_idx" ON "food_recovery_admin_decision" USING btree ("recoveryCaseId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "food_recovery_case" (
    "id" bigserial PRIMARY KEY,
    "reportId" bigint NOT NULL,
    "quantity" double precision NOT NULL,
    "quantityUnit" text NOT NULL,
    "safetyAssessment" text NOT NULL,
    "suitabilityNotes" text NOT NULL,
    "collectionAddress" text NOT NULL,
    "collectionInstructions" text,
    "status" text NOT NULL DEFAULT 'awaitingOffers'::text,
    "finalOutcome" text,
    "finalOutcomeNotes" text,
    "createdByAuthUserId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "food_recovery_case_report_unique_idx" ON "food_recovery_case" USING btree ("reportId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "food_recovery_offer" (
    "id" bigserial PRIMARY KEY,
    "recoveryCaseId" bigint NOT NULL,
    "partnerId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'offered'::text,
    "response" text,
    "offeredAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "respondedAt" timestamp without time zone,
    "collectedAt" timestamp without time zone,
    "collectionNotes" text,
    "completedAt" timestamp without time zone,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "food_recovery_offer_case_partner_unique_idx" ON "food_recovery_offer" USING btree ("recoveryCaseId", "partnerId");
CREATE INDEX "food_recovery_offer_partner_status_idx" ON "food_recovery_offer" USING btree ("partnerId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "food_recovery_partner" (
    "id" bigserial PRIMARY KEY,
    "profileId" bigint,
    "category" text NOT NULL,
    "isVerified" boolean NOT NULL DEFAULT false,
    "isActive" boolean NOT NULL DEFAULT true,
    "verifiedByAuthUserId" uuid,
    "verifiedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "food_recovery_partner_profile_unique_idx" ON "food_recovery_partner" USING btree ("profileId");
CREATE INDEX "food_recovery_partner_category_status_idx" ON "food_recovery_partner" USING btree ("category", "isVerified", "isActive");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "food_rejection_report" (
    "id" bigserial PRIMARY KEY,
    "recipientFoodRequestId" bigint NOT NULL,
    "donationId" bigint NOT NULL,
    "recipientProfileId" bigint,
    "reason" text NOT NULL,
    "description" text NOT NULL,
    "photoReference" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "food_rejection_report_request_unique_idx" ON "food_rejection_report" USING btree ("recipientFoodRequestId");
CREATE INDEX "food_rejection_report_donation_status_idx" ON "food_rejection_report" USING btree ("donationId", "status");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "food_recovery_admin_decision"
    ADD CONSTRAINT "food_recovery_admin_decision_fk_0"
    FOREIGN KEY("reportId")
    REFERENCES "food_rejection_report"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "food_recovery_admin_decision"
    ADD CONSTRAINT "food_recovery_admin_decision_fk_1"
    FOREIGN KEY("recoveryCaseId")
    REFERENCES "food_recovery_case"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "food_recovery_admin_decision"
    ADD CONSTRAINT "food_recovery_admin_decision_fk_2"
    FOREIGN KEY("partnerId")
    REFERENCES "food_recovery_partner"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "food_recovery_case"
    ADD CONSTRAINT "food_recovery_case_fk_0"
    FOREIGN KEY("reportId")
    REFERENCES "food_rejection_report"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "food_recovery_offer"
    ADD CONSTRAINT "food_recovery_offer_fk_0"
    FOREIGN KEY("recoveryCaseId")
    REFERENCES "food_recovery_case"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "food_recovery_offer"
    ADD CONSTRAINT "food_recovery_offer_fk_1"
    FOREIGN KEY("partnerId")
    REFERENCES "food_recovery_partner"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "food_recovery_partner"
    ADD CONSTRAINT "food_recovery_partner_fk_0"
    FOREIGN KEY("profileId")
    REFERENCES "foodbridge_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "food_rejection_report"
    ADD CONSTRAINT "food_rejection_report_fk_0"
    FOREIGN KEY("recipientFoodRequestId")
    REFERENCES "recipient_food_request"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "food_rejection_report"
    ADD CONSTRAINT "food_rejection_report_fk_1"
    FOREIGN KEY("donationId")
    REFERENCES "food_donation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "food_rejection_report"
    ADD CONSTRAINT "food_rejection_report_fk_2"
    FOREIGN KEY("recipientProfileId")
    REFERENCES "foodbridge_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR foodbridge
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('foodbridge', '20261219181426576-food_recovery', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219181426576-food_recovery', "timestamp" = now();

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
