import 'package:foodbridge_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given food recovery endpoints', (sessionBuilder, endpoints) {
    setUpAll(() {
      AuthServices.set(tokenManagerBuilders: [JwtConfigFromPasswords()]);
    });

    test(
      'when a recipient reports unsafe food then only an admin can route it to one verified partner',
      () async {
        final session = sessionBuilder.build();
        final donor = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.donor,
          'recovery-donor@example.test',
        );
        final recipient = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recovery-recipient@example.test',
        );
        final otherRecipient = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recovery-other-recipient@example.test',
        );
        final animalPartner = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recovery-animal@example.test',
        );
        final wastePartner = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recovery-waste@example.test',
        );
        final secondWastePartner = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recovery-waste-2@example.test',
        );
        final admin = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'recovery-admin@example.test',
        );
        final adminSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            admin.profile.authUserId.toString(),
            {Scope.admin},
          ),
        );

        final donation = await _createDonation(session, donor);
        final request = await _createApprovedRequest(
          session,
          donation,
          recipient,
        );
        final animalPartnerRecord = await _createPartner(
          session,
          animalPartner,
          FoodRecoveryPartnerCategory.animalFeedDairyFarm,
        );
        final wastePartnerRecord = await _createPartner(
          session,
          wastePartner,
          FoodRecoveryPartnerCategory.authorizedWasteTreatment,
        );
        final secondWastePartnerRecord = await _createPartner(
          session,
          secondWastePartner,
          FoodRecoveryPartnerCategory.authorizedWasteTreatment,
        );

        final report = await endpoints.foodRecovery.submitRejectionReport(
          recipient.session,
          recipientFoodRequestId: request.id!,
          reason: FoodRejectionReason.damagedPackaging,
          description: 'The packaging was damaged and the food is unsafe.',
          photoReference: null,
        );
        expect(report.recipientProfileId, recipient.profile.id);
        expect(report.status, FoodRejectionReportStatus.pending);
        expect(
          (await endpoints.foodRecovery.getMyRejectionReports(
            otherRecipient.session,
          )),
          isEmpty,
        );
        await expectLater(
          endpoints.foodRecovery.updateMyRejectionReport(
            otherRecipient.session,
            reportId: report.id!,
            reason: FoodRejectionReason.otherSafetyConcern,
            description: 'Attempt to edit another recipient report.',
            photoReference: null,
          ),
          throwsA(isA<FoodRecoveryValidationException>()),
        );
        await expectLater(
          endpoints.foodRecovery.submitRejectionReport(
            sessionBuilder.copyWith(
              authentication: AuthenticationOverride.unauthenticated(),
            ),
            recipientFoodRequestId: request.id!,
            reason: FoodRejectionReason.spoiledFood,
            description: 'Unauthenticated report.',
            photoReference: null,
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.foodRecovery.submitRejectionReport(
            donor.session,
            recipientFoodRequestId: request.id!,
            reason: FoodRejectionReason.spoiledFood,
            description: 'Donors cannot submit recipient reports.',
            photoReference: null,
          ),
          throwsA(isA<FoodRecoveryValidationException>()),
        );
        await expectLater(
          endpoints.foodRecoveryAdmin.getReports(recipient.session),
          throwsA(isA<ServerpodInsufficientAccessException>()),
        );

        final recoveryCase = await endpoints.foodRecoveryAdmin.reviewReport(
          adminSession,
          reportId: report.id!,
          safetyAssessment:
              FoodRecoverySafetyAssessment.unsafeForWasteTreatment,
          suitabilityNotes:
              'Packaging damage and food condition are unsafe for reuse.',
          collectionAddress: 'Confirmed collection site, 12 Market Street',
          collectionInstructions: null,
        );
        expect(recoveryCase.quantity, request.requestedQuantity);
        expect(
          recoveryCase.safetyAssessment,
          FoodRecoverySafetyAssessment.unsafeForWasteTreatment,
        );

        await expectLater(
          endpoints.foodRecoveryAdmin.sendOffers(
            adminSession,
            caseId: recoveryCase.caseId,
            category: FoodRecoveryPartnerCategory.animalFeedDairyFarm,
            partnerIds: [animalPartnerRecord.id!],
          ),
          throwsA(isA<FoodRecoveryValidationException>()),
        );
        final firstOffers = await endpoints.foodRecoveryAdmin.sendOffers(
          adminSession,
          caseId: recoveryCase.caseId,
          category: FoodRecoveryPartnerCategory.authorizedWasteTreatment,
          partnerIds: [wastePartnerRecord.id!],
        );
        final firstOffer = firstOffers.offers.single;
        await endpoints.foodRecovery.respondToRecoveryOffer(
          wastePartner.session,
          offerId: firstOffer.offerId,
          accept: false,
          response: 'We cannot collect this material today.',
        );

        final fallbackOffers = await endpoints.foodRecoveryAdmin.sendOffers(
          adminSession,
          caseId: recoveryCase.caseId,
          category: FoodRecoveryPartnerCategory.authorizedWasteTreatment,
          partnerIds: [secondWastePartnerRecord.id!],
        );
        final acceptedOffer = fallbackOffers.offers.singleWhere(
          (offer) => offer.partnerId == secondWastePartnerRecord.id,
        );
        await endpoints.foodRecovery.respondToRecoveryOffer(
          secondWastePartner.session,
          offerId: acceptedOffer.offerId,
          accept: true,
          response: 'We can collect this quantity.',
        );
        await expectLater(
          endpoints.foodRecovery.respondToRecoveryOffer(
            wastePartner.session,
            offerId: firstOffer.offerId,
            accept: true,
            response: 'Trying to allocate the same quantity.',
          ),
          throwsA(isA<FoodRecoveryValidationException>()),
        );

        await endpoints.foodRecovery.markOfferCollected(
          secondWastePartner.session,
          offerId: acceptedOffer.offerId,
          collectionNotes: 'Collected by the authorized facility.',
        );
        final completedCase = await endpoints.foodRecoveryAdmin
            .recordFinalOutcome(
              adminSession,
              caseId: recoveryCase.caseId,
              outcome: FoodRecoveryOutcome.authorizedWasteTreatment,
              notes: 'Material was treated by the authorized facility.',
            );
        expect(completedCase.status, FoodRecoveryCaseStatus.completed);
        expect(
          completedCase.outcome,
          FoodRecoveryOutcome.authorizedWasteTreatment,
        );
        final completedReport = await endpoints.foodRecoveryAdmin.getReports(
          adminSession,
        );
        expect(
          completedReport.single.status,
          FoodRejectionReportStatus.resolved,
        );
        expect(
          completedReport.single.decisions.map((decision) => decision.action),
          containsAll([
            FoodRecoveryAdminAction.reportReviewed,
            FoodRecoveryAdminAction.offersSent,
            FoodRecoveryAdminAction.finalOutcomeRecorded,
          ]),
        );
        final recipientUpdates = await endpoints.foodRecovery
            .getMyRejectionReports(recipient.session);
        final donorUpdates = await endpoints.foodRecovery
            .getMyDonationRejectionReports(donor.session);
        expect(recipientUpdates.single.outcome, completedCase.outcome);
        expect(donorUpdates.single.outcome, completedCase.outcome);
      },
    );

    test(
      'when animal-feed partners reject assessed material then admin can offer it to biogas partners',
      () async {
        final session = sessionBuilder.build();
        final donor = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.donor,
          'animal-fallback-donor@example.test',
        );
        final recipient = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'animal-fallback-recipient@example.test',
        );
        final animalPartner = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'animal-fallback-partner@example.test',
        );
        final biogasPartner = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'biogas-fallback-partner@example.test',
        );
        final admin = await _createAccount(
          sessionBuilder,
          session,
          FoodBridgeAccountRole.recipient,
          'animal-fallback-admin@example.test',
        );
        final adminSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            admin.profile.authUserId.toString(),
            {Scope.admin},
          ),
        );
        final donation = await _createDonation(session, donor);
        final request = await _createApprovedRequest(
          session,
          donation,
          recipient,
        );
        final animalPartnerRecord = await _createPartner(
          session,
          animalPartner,
          FoodRecoveryPartnerCategory.animalFeedDairyFarm,
        );
        final biogasPartnerRecord = await _createPartner(
          session,
          biogasPartner,
          FoodRecoveryPartnerCategory.biogasCompost,
        );
        final report = await endpoints.foodRecovery.submitRejectionReport(
          recipient.session,
          recipientFoodRequestId: request.id!,
          reason: FoodRejectionReason.otherSafetyConcern,
          description: 'A recipient reported a quality concern for review.',
          photoReference: null,
        );
        final recoveryCase = await endpoints.foodRecoveryAdmin.reviewReport(
          adminSession,
          reportId: report.id!,
          safetyAssessment: FoodRecoverySafetyAssessment.suitableForAnimalFeed,
          suitabilityNotes:
              'Assessment confirms this batch is suitable for animal-feed use.',
          collectionAddress: 'Confirmed collection site',
          collectionInstructions: null,
        );
        final animalOffers = await endpoints.foodRecoveryAdmin.sendOffers(
          adminSession,
          caseId: recoveryCase.caseId,
          category: FoodRecoveryPartnerCategory.animalFeedDairyFarm,
          partnerIds: [animalPartnerRecord.id!],
        );
        await endpoints.foodRecovery.respondToRecoveryOffer(
          animalPartner.session,
          offerId: animalOffers.offers.single.offerId,
          accept: false,
          response: 'We do not have capacity for this batch.',
        );

        final fallbackOffers = await endpoints.foodRecoveryAdmin.sendOffers(
          adminSession,
          caseId: recoveryCase.caseId,
          category: FoodRecoveryPartnerCategory.biogasCompost,
          partnerIds: [biogasPartnerRecord.id!],
        );
        final biogasOffer = fallbackOffers.offers.singleWhere(
          (offer) => offer.partnerId == biogasPartnerRecord.id,
        );
        await endpoints.foodRecovery.respondToRecoveryOffer(
          biogasPartner.session,
          offerId: biogasOffer.offerId,
          accept: true,
          response: 'We can process this material in our biogas facility.',
        );

        final cases = await endpoints.foodRecoveryAdmin.getRecoveryCases(
          adminSession,
        );
        expect(cases.single.status, FoodRecoveryCaseStatus.allocated);
        expect(
          cases.single.offers.map((offer) => offer.category),
          contains(FoodRecoveryPartnerCategory.biogasCompost),
        );
      },
    );
  });
}

Future<_TestAccount> _createAccount(
  TestSessionBuilder sessionBuilder,
  Session session,
  FoodBridgeAccountRole role,
  String email,
) async {
  final authUser = await AuthServices.instance.authUsers.create(session);
  await AuthServices.instance.userProfiles.createUserProfile(
    session,
    authUser.id,
    UserProfileData(email: email),
  );
  final profile = await FoodBridgeProfile.db.insertRow(
    session,
    FoodBridgeProfile(
      authUserId: authUser.id,
      fullName: email,
      email: email,
      phoneNumber: '+1 555 123 4567',
      accountRole: role,
      organizationName: email,
      organizationType: role == FoodBridgeAccountRole.donor
          ? FoodBridgeOrganizationType.restaurant
          : FoodBridgeOrganizationType.other,
      address: '12 Market Street',
      city: 'Springfield',
      state: 'CA',
      postalCode: '90210',
      ngoVerificationStatus: NgoVerificationStatus.notApplicable,
    ),
  );
  final authenticated = sessionBuilder.copyWith(
    authentication: AuthenticationOverride.authenticationInfo(
      authUser.id.toString(),
      {Scope('user')},
    ),
  );
  return _TestAccount(profile: profile, session: authenticated);
}

Future<FoodDonation> _createDonation(
  Session session,
  _TestAccount donor,
) async {
  final now = DateTime.now().toUtc();
  return FoodDonation.db.insertRow(
    session,
    FoodDonation(
      donorProfileId: donor.profile.id!,
      foodName: 'Rice and lentils',
      description: 'Prepared today',
      category: FoodCategory.meals,
      foodType: FoodType.vegetarian,
      quantity: 5,
      remainingQuantity: 3,
      quantityUnit: FoodQuantityUnit.meals,
      peopleServed: 5,
      preparationAt: now.subtract(const Duration(hours: 1)),
      expiresAt: now.add(const Duration(hours: 4)),
      pickupAddress: '12 Market Street',
      pickupInstructions: 'Use the side entrance',
      safetyDeclarationAccepted: true,
      status: FoodDonationStatus.available,
      createdAt: now,
      updatedAt: now,
    ),
  );
}

Future<RecipientFoodRequest> _createApprovedRequest(
  Session session,
  FoodDonation donation,
  _TestAccount recipient,
) {
  final now = DateTime.now().toUtc();
  return RecipientFoodRequest.db.insertRow(
    session,
    RecipientFoodRequest(
      donationId: donation.id!,
      recipientProfileId: recipient.profile.id!,
      requestedQuantity: 2,
      quantityUnit: FoodQuantityUnit.meals,
      message: null,
      status: RecipientFoodRequestStatus.approved,
      pendingRequestKey: null,
      createdAt: now,
      updatedAt: now,
    ),
  );
}

Future<FoodRecoveryPartner> _createPartner(
  Session session,
  _TestAccount account,
  FoodRecoveryPartnerCategory category,
) {
  final now = DateTime.now().toUtc();
  return FoodRecoveryPartner.db.insertRow(
    session,
    FoodRecoveryPartner(
      profileId: account.profile.id,
      category: category,
      isVerified: true,
      isActive: true,
      verifiedByAuthUserId: account.profile.authUserId,
      verifiedAt: now,
      createdAt: now,
      updatedAt: now,
    ),
  );
}

class _TestAccount {
  const _TestAccount({required this.profile, required this.session});

  final FoodBridgeProfile profile;
  final TestSessionBuilder session;
}
