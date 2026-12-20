import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class FoodRecoveryAdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  @override
  Set<Scope> get requiredScopes => {Scope.admin};

  Future<List<FoodRecoveryAdminReportView>> getReports(
    Session session,
  ) async {
    return session.db.transaction((transaction) async {
      final reports = await FoodRejectionReport.db.find(
        session,
        orderBy: (report) => report.createdAt.desc(),
        transaction: transaction,
      );
      return [
        for (final report in reports)
          await _toAdminReportView(session, report, transaction),
      ];
    });
  }

  Future<List<FoodRecoveryPartnerView>> getPartners(Session session) async {
    return session.db.transaction((transaction) async {
      final partners = await FoodRecoveryPartner.db.find(
        session,
        orderBy: (partner) => partner.createdAt.desc(),
        transaction: transaction,
      );
      final result = <FoodRecoveryPartnerView>[];
      for (final partner in partners) {
        result.add(await _toPartnerView(session, partner, transaction));
      }
      return result;
    });
  }

  Future<FoodRecoveryPartnerView> registerPartner(
    Session session, {
    required String email,
    required FoodRecoveryPartnerCategory category,
  }) async {
    return session.db.transaction((transaction) async {
      final normalizedEmail = email.trim().toLowerCase();
      if (normalizedEmail.length > 254 ||
          !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(normalizedEmail)) {
        throw FoodRecoveryValidationException(
          message: 'Enter the email of an existing FoodBridge account.',
        );
      }
      final profile = await FoodBridgeProfile.db.findFirstRow(
        session,
        where: (profile) => profile.email.equals(normalizedEmail),
        transaction: transaction,
      );
      if (profile == null || profile.id == null) {
        throw FoodRecoveryValidationException(
          message: 'No FoodBridge profile was found for that email.',
        );
      }
      final existing = await FoodRecoveryPartner.db.findFirstRow(
        session,
        where: (partner) => partner.profileId.equals(profile.id!),
        transaction: transaction,
      );
      if (existing != null) {
        throw FoodRecoveryValidationException(
          message: 'This account is already registered as a recovery partner.',
        );
      }

      final now = DateTime.now().toUtc();
      final partner = await FoodRecoveryPartner.db.insertRow(
        session,
        FoodRecoveryPartner(
          profileId: profile.id,
          category: category,
          isVerified: false,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      await _recordDecision(
        session,
        transaction,
        partnerId: partner.id,
        action: FoodRecoveryAdminAction.partnerRegistered,
        decision: 'Partner registered as ${_categoryLabel(category)}.',
      );
      return _toPartnerView(session, partner, transaction);
    });
  }

  Future<FoodRecoveryPartnerView> setPartnerStatus(
    Session session, {
    required int partnerId,
    required bool isVerified,
    required bool isActive,
  }) async {
    return session.db.transaction((transaction) async {
      final partner = await FoodRecoveryPartner.db.findById(
        session,
        partnerId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (partner == null) {
        throw FoodRecoveryValidationException(
          message: 'That recovery partner was not found.',
        );
      }
      final now = DateTime.now().toUtc();
      final updatedPartner = await FoodRecoveryPartner.db.updateRow(
        session,
        partner.copyWith(
          isVerified: isVerified,
          isActive: isActive,
          verifiedByAuthUserId: isVerified
              ? session.authenticated!.authUserId
              : null,
          verifiedAt: isVerified ? now : null,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      await _recordDecision(
        session,
        transaction,
        partnerId: partnerId,
        action: isActive && isVerified
            ? FoodRecoveryAdminAction.partnerVerified
            : FoodRecoveryAdminAction.partnerSuspended,
        decision: isActive && isVerified
            ? 'Partner verified and active.'
            : 'Partner disabled or unverified.',
      );
      return _toPartnerView(session, updatedPartner, transaction);
    });
  }

  Future<FoodRecoveryCaseView> reviewReport(
    Session session, {
    required int reportId,
    required FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    required String? collectionInstructions,
  }) async {
    return session.db.transaction((transaction) async {
      final report = await FoodRejectionReport.db.findById(
        session,
        reportId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (report == null) {
        throw FoodRecoveryValidationException(
          message: 'That food-safety report was not found.',
        );
      }
      if (report.status != FoodRejectionReportStatus.pending) {
        throw FoodRecoveryValidationException(
          message: 'Only pending reports can be assessed.',
        );
      }
      final existingCase = await FoodRecoveryCase.db.findFirstRow(
        session,
        where: (recoveryCase) => recoveryCase.reportId.equals(reportId),
        transaction: transaction,
      );
      if (existingCase != null) {
        throw FoodRecoveryValidationException(
          message: 'A recovery case already exists for this report.',
        );
      }

      final request = await RecipientFoodRequest.db.findById(
        session,
        report.recipientFoodRequestId,
        transaction: transaction,
      );
      if (request == null ||
          request.donationId != report.donationId ||
          request.requestedQuantity <= 0 ||
          !_isReportableRequest(request.status)) {
        throw FoodRecoveryValidationException(
          message:
              'The report no longer has a valid approved donation quantity.',
        );
      }
      final notes = _requiredText(
        suitabilityNotes,
        'Suitability assessment',
        maxLength: 2000,
      );
      if (safetyAssessment ==
              FoodRecoverySafetyAssessment.suitableForAnimalFeed &&
          notes.length < 20) {
        throw FoodRecoveryValidationException(
          message:
              'Animal-feed suitability needs a specific assessment of at least 20 characters.',
        );
      }
      final address = _requiredText(
        collectionAddress,
        'Collection address',
        maxLength: 300,
      );
      final instructions = _optionalText(
        collectionInstructions,
        'Collection instructions',
        maxLength: 1000,
      );
      final now = DateTime.now().toUtc();
      final recoveryCase = await FoodRecoveryCase.db.insertRow(
        session,
        FoodRecoveryCase(
          reportId: reportId,
          quantity: request.requestedQuantity,
          quantityUnit: request.quantityUnit,
          safetyAssessment: safetyAssessment,
          suitabilityNotes: notes,
          collectionAddress: address,
          collectionInstructions: instructions,
          status: FoodRecoveryCaseStatus.awaitingOffers,
          createdByAuthUserId: session.authenticated!.authUserId,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      await FoodRejectionReport.db.updateRow(
        session,
        report.copyWith(
          status: FoodRejectionReportStatus.awaitingRecovery,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      await _recordDecision(
        session,
        transaction,
        reportId: reportId,
        recoveryCaseId: recoveryCase.id,
        action: FoodRecoveryAdminAction.reportReviewed,
        decision: 'Assessed as ${_assessmentLabel(safetyAssessment)}.',
        notes: notes,
      );
      return _toCaseView(session, recoveryCase, transaction);
    });
  }

  Future<FoodRecoveryAdminReportView> dismissReport(
    Session session, {
    required int reportId,
    required String notes,
  }) async {
    return session.db.transaction((transaction) async {
      final report = await FoodRejectionReport.db.findById(
        session,
        reportId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (report == null) {
        throw FoodRecoveryValidationException(
          message: 'That food-safety report was not found.',
        );
      }
      if (report.status != FoodRejectionReportStatus.pending) {
        throw FoodRecoveryValidationException(
          message: 'Only pending reports can be dismissed.',
        );
      }
      final recoveryCase = await FoodRecoveryCase.db.findFirstRow(
        session,
        where: (item) => item.reportId.equals(reportId),
        transaction: transaction,
      );
      if (recoveryCase != null) {
        throw FoodRecoveryValidationException(
          message: 'A report with a recovery case cannot be dismissed.',
        );
      }
      final decisionNotes = _requiredText(
        notes,
        'Decision notes',
        maxLength: 2000,
      );
      final updated = await FoodRejectionReport.db.updateRow(
        session,
        report.copyWith(
          status: FoodRejectionReportStatus.dismissed,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
      await _recordDecision(
        session,
        transaction,
        reportId: reportId,
        action: FoodRecoveryAdminAction.reportDismissed,
        decision: 'Report dismissed.',
        notes: decisionNotes,
      );
      return _toAdminReportView(session, updated, transaction);
    });
  }

  Future<FoodRecoveryCaseView> sendOffers(
    Session session, {
    required int caseId,
    required FoodRecoveryPartnerCategory category,
    required List<int> partnerIds,
  }) async {
    return session.db.transaction((transaction) async {
      final recoveryCase = await FoodRecoveryCase.db.findById(
        session,
        caseId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (recoveryCase == null || recoveryCase.id == null) {
        throw FoodRecoveryValidationException(
          message: 'That recovery case was not found.',
        );
      }
      if (recoveryCase.status != FoodRecoveryCaseStatus.awaitingOffers &&
          recoveryCase.status != FoodRecoveryCaseStatus.offering) {
        throw FoodRecoveryValidationException(
          message: 'This quantity is already allocated or no longer available.',
        );
      }
      if (partnerIds.isEmpty || partnerIds.length > 20) {
        throw FoodRecoveryValidationException(
          message: 'Select between one and twenty verified partners.',
        );
      }
      final uniquePartnerIds = partnerIds.toSet();
      if (uniquePartnerIds.length != partnerIds.length) {
        throw FoodRecoveryValidationException(
          message: 'A partner can only receive one offer for this case.',
        );
      }
      _validatePartnerCategory(recoveryCase.safetyAssessment, category);

      final existingOffers = await FoodRecoveryOffer.db.find(
        session,
        where: (offer) => offer.recoveryCaseId.equals(caseId),
        transaction: transaction,
      );
      if (existingOffers.any(
        (offer) => offer.status == FoodRecoveryOfferStatus.offered,
      )) {
        throw FoodRecoveryValidationException(
          message:
              'Wait for the current partners to respond before offering again.',
        );
      }
      if (existingOffers.any(
        (offer) => uniquePartnerIds.contains(offer.partnerId),
      )) {
        throw FoodRecoveryValidationException(
          message:
              'A selected partner has already received an offer for this case.',
        );
      }

      final partners = await FoodRecoveryPartner.db.find(
        session,
        where: (partner) =>
            partner.id.inSet(uniquePartnerIds) &
            partner.category.equals(category) &
            partner.isVerified.equals(true) &
            partner.isActive.equals(true),
        transaction: transaction,
      );
      if (partners.length != uniquePartnerIds.length) {
        throw FoodRecoveryValidationException(
          message:
              'Every selected partner must be verified, active, and in the chosen category.',
        );
      }
      final now = DateTime.now().toUtc();
      for (final partner in partners) {
        await FoodRecoveryOffer.db.insertRow(
          session,
          FoodRecoveryOffer(
            recoveryCaseId: caseId,
            partnerId: partner.id!,
            status: FoodRecoveryOfferStatus.offered,
            offeredAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      }
      final updatedCase = await FoodRecoveryCase.db.updateRow(
        session,
        recoveryCase.copyWith(
          status: FoodRecoveryCaseStatus.offering,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      final report = await FoodRejectionReport.db.findById(
        session,
        recoveryCase.reportId,
        transaction: transaction,
      );
      await _recordDecision(
        session,
        transaction,
        reportId: report?.id,
        recoveryCaseId: caseId,
        action: FoodRecoveryAdminAction.offersSent,
        decision:
            'Sent ${partners.length} offer(s) to ${_categoryLabel(category)} partners.',
      );
      return _toCaseView(session, updatedCase, transaction);
    });
  }

  Future<List<FoodRecoveryCaseView>> getRecoveryCases(
    Session session,
  ) async {
    return session.db.transaction((transaction) async {
      final cases = await FoodRecoveryCase.db.find(
        session,
        orderBy: (recoveryCase) => recoveryCase.createdAt.desc(),
        transaction: transaction,
      );
      return [
        for (final recoveryCase in cases)
          await _toCaseView(session, recoveryCase, transaction),
      ];
    });
  }

  Future<FoodRecoveryCaseView> recordFinalOutcome(
    Session session, {
    required int caseId,
    required FoodRecoveryOutcome outcome,
    required String notes,
  }) async {
    return session.db.transaction((transaction) async {
      final recoveryCase = await FoodRecoveryCase.db.findById(
        session,
        caseId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (recoveryCase == null || recoveryCase.id == null) {
        throw FoodRecoveryValidationException(
          message: 'That recovery case was not found.',
        );
      }
      if (recoveryCase.status != FoodRecoveryCaseStatus.collected) {
        throw FoodRecoveryValidationException(
          message: 'Record a final outcome only after collection is confirmed.',
        );
      }
      final collectionOffers = await FoodRecoveryOffer.db.find(
        session,
        where: (offer) =>
            offer.recoveryCaseId.equals(caseId) &
            offer.status.equals(FoodRecoveryOfferStatus.collected),
        transaction: transaction,
      );
      if (collectionOffers.length != 1) {
        throw FoodRecoveryValidationException(
          message: 'The collected partner offer could not be determined.',
        );
      }
      final offer = collectionOffers.single;
      final partner = await FoodRecoveryPartner.db.findById(
        session,
        offer.partnerId,
        transaction: transaction,
      );
      if (partner == null ||
          !_outcomeMatchesCategory(outcome, partner.category)) {
        throw FoodRecoveryValidationException(
          message: 'The outcome must match the collecting partner category.',
        );
      }
      final finalNotes = _requiredText(
        notes,
        'Final outcome notes',
        maxLength: 2000,
      );
      final now = DateTime.now().toUtc();
      final updatedCase = await FoodRecoveryCase.db.updateRow(
        session,
        recoveryCase.copyWith(
          status: FoodRecoveryCaseStatus.completed,
          finalOutcome: outcome,
          finalOutcomeNotes: finalNotes,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      await FoodRecoveryOffer.db.updateRow(
        session,
        offer.copyWith(
          status: FoodRecoveryOfferStatus.completed,
          completedAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      final report = await FoodRejectionReport.db.findById(
        session,
        recoveryCase.reportId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (report == null) {
        throw FoodRecoveryValidationException(
          message: 'The report for this recovery case could not be found.',
        );
      }
      await FoodRejectionReport.db.updateRow(
        session,
        report.copyWith(
          status: FoodRejectionReportStatus.resolved,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      await _recordDecision(
        session,
        transaction,
        reportId: report.id,
        recoveryCaseId: caseId,
        partnerId: partner.id,
        action: FoodRecoveryAdminAction.finalOutcomeRecorded,
        decision: 'Recorded outcome: ${_outcomeLabel(outcome)}.',
        notes: finalNotes,
      );
      return _toCaseView(session, updatedCase, transaction);
    });
  }

  Future<FoodRecoveryAdminReportView> _toAdminReportView(
    Session session,
    FoodRejectionReport report,
    Transaction transaction,
  ) async {
    final request = await RecipientFoodRequest.db.findById(
      session,
      report.recipientFoodRequestId,
      transaction: transaction,
    );
    final donation = await FoodDonation.db.findById(
      session,
      report.donationId,
      transaction: transaction,
    );
    final recipient = report.recipientProfileId == null
        ? null
        : await FoodBridgeProfile.db.findById(
            session,
            report.recipientProfileId!,
            transaction: transaction,
          );
    final donor = donation?.donorProfileId == null
        ? null
        : await FoodBridgeProfile.db.findById(
            session,
            donation!.donorProfileId!,
            transaction: transaction,
          );
    if (request == null ||
        donation == null ||
        recipient == null ||
        donor == null ||
        report.id == null) {
      throw FoodRecoveryValidationException(
        message: 'A report is missing its donation, request, or profile.',
      );
    }
    final recoveryCase = await FoodRecoveryCase.db.findFirstRow(
      session,
      where: (item) => item.reportId.equals(report.id!),
      transaction: transaction,
    );
    final decisions = await FoodRecoveryAdminDecision.db.find(
      session,
      where: (decision) => decision.reportId.equals(report.id!),
      orderBy: (decision) => decision.createdAt,
      transaction: transaction,
    );
    return FoodRecoveryAdminReportView(
      reportId: report.id!,
      recipientFoodRequestId: report.recipientFoodRequestId,
      donationId: report.donationId,
      donationName: donation.foodName,
      foodCategory: donation.category,
      foodType: donation.foodType,
      quantity: request.requestedQuantity,
      quantityUnit: request.quantityUnit,
      donorOrganizationName: donor.organizationName,
      recipientName: recipient.fullName,
      recipientOrganizationName: recipient.organizationName,
      reason: report.reason,
      description: report.description,
      photoReference: report.photoReference,
      status: report.status,
      preparationAt: donation.preparationAt,
      expiresAt: donation.expiresAt,
      pickupAddress: donation.pickupAddress,
      pickupInstructions: donation.pickupInstructions,
      recoveryCaseId: recoveryCase?.id,
      decisions: [
        for (final decision in decisions)
          FoodRecoveryAdminDecisionView(
            action: decision.action,
            decision: decision.decision,
            notes: decision.notes,
            createdAt: decision.createdAt,
          ),
      ],
      createdAt: report.createdAt,
      updatedAt: report.updatedAt,
    );
  }

  Future<FoodRecoveryPartnerView> _toPartnerView(
    Session session,
    FoodRecoveryPartner partner,
    Transaction transaction,
  ) async {
    final profileId = partner.profileId;
    if (profileId == null || partner.id == null) {
      throw FoodRecoveryValidationException(
        message: 'A recovery partner is missing its linked FoodBridge profile.',
      );
    }
    final profile = await FoodBridgeProfile.db.findById(
      session,
      profileId,
      transaction: transaction,
    );
    if (profile == null) {
      throw FoodRecoveryValidationException(
        message: 'The FoodBridge profile for a recovery partner is missing.',
      );
    }
    return FoodRecoveryPartnerView(
      partnerId: partner.id!,
      organizationName: profile.organizationName,
      email: profile.email,
      category: partner.category,
      isVerified: partner.isVerified,
      isActive: partner.isActive,
      createdAt: partner.createdAt,
    );
  }

  Future<FoodRecoveryCaseView> _toCaseView(
    Session session,
    FoodRecoveryCase recoveryCase,
    Transaction transaction,
  ) async {
    if (recoveryCase.id == null) {
      throw FoodRecoveryValidationException(
        message: 'The recovery case is missing its identifier.',
      );
    }
    final report = await FoodRejectionReport.db.findById(
      session,
      recoveryCase.reportId,
      transaction: transaction,
    );
    final donation = report == null
        ? null
        : await FoodDonation.db.findById(
            session,
            report.donationId,
            transaction: transaction,
          );
    if (report == null || donation == null || report.id == null) {
      throw FoodRecoveryValidationException(
        message: 'A recovery case is missing its report or donation.',
      );
    }
    final offers = await FoodRecoveryOffer.db.find(
      session,
      where: (offer) => offer.recoveryCaseId.equals(recoveryCase.id!),
      orderBy: (offer) => offer.offeredAt,
      transaction: transaction,
    );
    final offerViews = <FoodRecoveryAdminOfferView>[];
    for (final offer in offers) {
      final partner = await FoodRecoveryPartner.db.findById(
        session,
        offer.partnerId,
        transaction: transaction,
      );
      final profile = partner?.profileId == null
          ? null
          : await FoodBridgeProfile.db.findById(
              session,
              partner!.profileId!,
              transaction: transaction,
            );
      if (partner == null || profile == null || offer.id == null) {
        throw FoodRecoveryValidationException(
          message: 'A recovery offer is missing its partner profile.',
        );
      }
      offerViews.add(
        FoodRecoveryAdminOfferView(
          offerId: offer.id!,
          partnerId: partner.id!,
          partnerOrganizationName: profile.organizationName,
          category: partner.category,
          status: offer.status,
          quantity: recoveryCase.quantity,
          quantityUnit: recoveryCase.quantityUnit,
          response: offer.response,
          offeredAt: offer.offeredAt,
          respondedAt: offer.respondedAt,
          collectedAt: offer.collectedAt,
          collectionNotes: offer.collectionNotes,
          completedAt: offer.completedAt,
        ),
      );
    }
    return FoodRecoveryCaseView(
      caseId: recoveryCase.id!,
      reportId: report.id!,
      donationName: donation.foodName,
      quantity: recoveryCase.quantity,
      quantityUnit: recoveryCase.quantityUnit,
      safetyAssessment: recoveryCase.safetyAssessment,
      suitabilityNotes: recoveryCase.suitabilityNotes,
      collectionAddress: recoveryCase.collectionAddress,
      collectionInstructions: recoveryCase.collectionInstructions,
      status: recoveryCase.status,
      outcome: recoveryCase.finalOutcome,
      outcomeNotes: recoveryCase.finalOutcomeNotes,
      offers: offerViews,
      createdAt: recoveryCase.createdAt,
      updatedAt: recoveryCase.updatedAt,
    );
  }

  Future<void> _recordDecision(
    Session session,
    Transaction transaction, {
    int? reportId,
    int? recoveryCaseId,
    int? partnerId,
    required FoodRecoveryAdminAction action,
    required String decision,
    String? notes,
  }) async {
    await FoodRecoveryAdminDecision.db.insertRow(
      session,
      FoodRecoveryAdminDecision(
        reportId: reportId,
        recoveryCaseId: recoveryCaseId,
        partnerId: partnerId,
        adminAuthUserId: session.authenticated!.authUserId,
        action: action,
        decision: decision,
        notes: notes,
        createdAt: DateTime.now().toUtc(),
      ),
      transaction: transaction,
    );
  }

  void _validatePartnerCategory(
    FoodRecoverySafetyAssessment assessment,
    FoodRecoveryPartnerCategory category,
  ) {
    final allowed = switch (assessment) {
      FoodRecoverySafetyAssessment.suitableForAnimalFeed =>
        category == FoodRecoveryPartnerCategory.animalFeedDairyFarm ||
            category == FoodRecoveryPartnerCategory.biogasCompost ||
            category == FoodRecoveryPartnerCategory.authorizedWasteTreatment,
      FoodRecoverySafetyAssessment.suitableForBiogasCompost =>
        category == FoodRecoveryPartnerCategory.biogasCompost ||
            category == FoodRecoveryPartnerCategory.authorizedWasteTreatment,
      FoodRecoverySafetyAssessment.unsafeForWasteTreatment =>
        category == FoodRecoveryPartnerCategory.authorizedWasteTreatment,
    };
    if (!allowed) {
      throw FoodRecoveryValidationException(
        message:
            'The selected partner category is not suitable for this safety assessment. Unsafe material can only go to authorized waste treatment.',
      );
    }
  }

  bool _outcomeMatchesCategory(
    FoodRecoveryOutcome outcome,
    FoodRecoveryPartnerCategory category,
  ) => switch (category) {
    FoodRecoveryPartnerCategory.animalFeedDairyFarm =>
      outcome == FoodRecoveryOutcome.animalFeed,
    FoodRecoveryPartnerCategory.biogasCompost =>
      outcome == FoodRecoveryOutcome.biogas ||
          outcome == FoodRecoveryOutcome.compost,
    FoodRecoveryPartnerCategory.authorizedWasteTreatment =>
      outcome == FoodRecoveryOutcome.authorizedWasteTreatment,
  };

  bool _isReportableRequest(RecipientFoodRequestStatus status) =>
      status == RecipientFoodRequestStatus.approved ||
      status == RecipientFoodRequestStatus.pickedUp ||
      status == RecipientFoodRequestStatus.delivered;

  String _requiredText(String value, String label, {required int maxLength}) {
    final normalized = value.trim();
    if (normalized.isEmpty || normalized.length > maxLength) {
      throw FoodRecoveryValidationException(
        message:
            '$label is required and must be at most $maxLength characters.',
      );
    }
    return normalized;
  }

  String? _optionalText(
    String? value,
    String label, {
    required int maxLength,
  }) {
    final normalized = value?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    if (normalized.length > maxLength) {
      throw FoodRecoveryValidationException(
        message: '$label must be at most $maxLength characters.',
      );
    }
    return normalized;
  }

  String _categoryLabel(FoodRecoveryPartnerCategory category) =>
      switch (category) {
        FoodRecoveryPartnerCategory.animalFeedDairyFarm =>
          'animal-feed / dairy',
        FoodRecoveryPartnerCategory.biogasCompost => 'biogas / compost',
        FoodRecoveryPartnerCategory.authorizedWasteTreatment =>
          'authorized waste-treatment',
      };

  String _assessmentLabel(FoodRecoverySafetyAssessment assessment) =>
      switch (assessment) {
        FoodRecoverySafetyAssessment.suitableForAnimalFeed =>
          'explicitly suitable for animal feed',
        FoodRecoverySafetyAssessment.suitableForBiogasCompost =>
          'suitable for biogas / compost',
        FoodRecoverySafetyAssessment.unsafeForWasteTreatment =>
          'unsafe for recovery and requiring authorized waste treatment',
      };

  String _outcomeLabel(FoodRecoveryOutcome outcome) => switch (outcome) {
    FoodRecoveryOutcome.animalFeed => 'animal feed',
    FoodRecoveryOutcome.biogas => 'biogas',
    FoodRecoveryOutcome.compost => 'compost',
    FoodRecoveryOutcome.authorizedWasteTreatment =>
      'authorized waste treatment',
  };
}
