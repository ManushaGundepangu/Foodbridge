import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class FoodRecoveryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<FoodRejectionReport> submitRejectionReport(
    Session session, {
    required int recipientFoodRequestId,
    required FoodRejectionReason reason,
    required String description,
    required String? photoReference,
  }) async {
    return session.db.transaction((transaction) async {
      final recipient = await _requireProfile(
        session,
        transaction,
        FoodBridgeAccountRole.recipient,
      );
      final recipientId = recipient.id;
      if (recipientId == null) {
        throw FoodRecoveryValidationException(
          message: 'Your recipient profile is not ready to report a problem.',
        );
      }

      final request = await RecipientFoodRequest.db.findFirstRow(
        session,
        where: (request) =>
            request.id.equals(recipientFoodRequestId) &
            request.recipientProfileId.equals(recipientId),
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (request == null) {
        throw FoodRecoveryValidationException(
          message: 'That request was not found in your account.',
        );
      }
      if (!_isReportableRequest(request.status)) {
        throw FoodRecoveryValidationException(
          message:
              'You can report a problem only for an approved, picked-up, or delivered donation.',
        );
      }

      final existing = await FoodRejectionReport.db.findFirstRow(
        session,
        where: (report) =>
            report.recipientFoodRequestId.equals(recipientFoodRequestId),
        transaction: transaction,
      );
      if (existing != null) {
        throw FoodRecoveryValidationException(
          message:
              'A report already exists for this request. Update your pending report instead.',
        );
      }

      final descriptionText = _requiredText(
        description,
        'Feedback',
        maxLength: 2000,
      );
      final photo = _normalizePhotoReference(photoReference);
      final now = DateTime.now().toUtc();
      return FoodRejectionReport.db.insertRow(
        session,
        FoodRejectionReport(
          recipientFoodRequestId: recipientFoodRequestId,
          donationId: request.donationId,
          recipientProfileId: recipientId,
          reason: reason,
          description: descriptionText,
          photoReference: photo,
          status: FoodRejectionReportStatus.pending,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    });
  }

  Future<FoodRejectionReport> updateMyRejectionReport(
    Session session, {
    required int reportId,
    required FoodRejectionReason reason,
    required String description,
    required String? photoReference,
  }) async {
    return session.db.transaction((transaction) async {
      final recipient = await _requireProfile(
        session,
        transaction,
        FoodBridgeAccountRole.recipient,
      );
      final recipientId = recipient.id;
      if (recipientId == null) {
        throw FoodRecoveryValidationException(
          message: 'Your recipient profile is not ready to update reports.',
        );
      }

      final report = await FoodRejectionReport.db.findFirstRow(
        session,
        where: (report) =>
            report.id.equals(reportId) &
            report.recipientProfileId.equals(recipientId),
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (report == null) {
        throw FoodRecoveryValidationException(
          message: 'That report was not found in your account.',
        );
      }
      if (report.status != FoodRejectionReportStatus.pending) {
        throw FoodRecoveryValidationException(
          message: 'Only pending reports can be edited.',
        );
      }

      return FoodRejectionReport.db.updateRow(
        session,
        report.copyWith(
          reason: reason,
          description: _requiredText(description, 'Feedback', maxLength: 2000),
          photoReference: _normalizePhotoReference(photoReference),
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });
  }

  Future<List<FoodRecoveryUserReportView>> getMyRejectionReports(
    Session session,
  ) async {
    return session.db.transaction((transaction) async {
      final recipient = await _requireProfile(
        session,
        transaction,
        FoodBridgeAccountRole.recipient,
      );
      final recipientId = recipient.id;
      if (recipientId == null) {
        throw FoodRecoveryValidationException(
          message: 'Your recipient profile is not ready to view reports.',
        );
      }
      final reports = await FoodRejectionReport.db.find(
        session,
        where: (report) => report.recipientProfileId.equals(recipientId),
        orderBy: (report) => report.updatedAt.desc(),
        transaction: transaction,
      );
      return [
        for (final report in reports)
          await _toUserReportView(session, report, transaction),
      ];
    });
  }

  Future<List<FoodRecoveryUserReportView>> getMyDonationRejectionReports(
    Session session,
  ) async {
    return session.db.transaction((transaction) async {
      final donor = await _requireProfile(
        session,
        transaction,
        FoodBridgeAccountRole.donor,
      );
      final donorId = donor.id;
      if (donorId == null) {
        throw FoodRecoveryValidationException(
          message: 'Your donor profile is not ready to view reports.',
        );
      }
      final donations = await FoodDonation.db.find(
        session,
        where: (donation) => donation.donorProfileId.equals(donorId),
        transaction: transaction,
      );
      final donationIds = donations
          .map((donation) => donation.id)
          .whereType<int>()
          .toSet();
      if (donationIds.isEmpty) return <FoodRecoveryUserReportView>[];
      final reports = await FoodRejectionReport.db.find(
        session,
        where: (report) => report.donationId.inSet(donationIds),
        orderBy: (report) => report.updatedAt.desc(),
        transaction: transaction,
      );
      return [
        for (final report in reports)
          await _toUserReportView(session, report, transaction),
      ];
    });
  }

  Future<List<FoodRecoveryPartnerOfferView>> getMyRecoveryOffers(
    Session session,
  ) async {
    return session.db.transaction((transaction) async {
      final partner = await _requireVerifiedPartner(session, transaction);
      final offers = await FoodRecoveryOffer.db.find(
        session,
        where: (offer) => offer.partnerId.equals(partner.id!),
        orderBy: (offer) => offer.offeredAt.desc(),
        transaction: transaction,
      );
      return [
        for (final offer in offers)
          await _toPartnerOfferView(session, offer, partner, transaction),
      ];
    });
  }

  Future<FoodRecoveryOffer> respondToRecoveryOffer(
    Session session, {
    required int offerId,
    required bool accept,
    required String response,
  }) async {
    return session.db.transaction((transaction) async {
      final partner = await _requireVerifiedPartner(session, transaction);
      final initialOffer = await FoodRecoveryOffer.db.findById(
        session,
        offerId,
        transaction: transaction,
      );
      if (initialOffer == null || initialOffer.partnerId != partner.id) {
        throw FoodRecoveryValidationException(
          message: 'That recovery offer was not found for your organization.',
        );
      }

      final recoveryCase = await FoodRecoveryCase.db.findById(
        session,
        initialOffer.recoveryCaseId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (recoveryCase == null) {
        throw FoodRecoveryValidationException(
          message: 'The recovery case for this offer could not be found.',
        );
      }
      final offer = await FoodRecoveryOffer.db.findById(
        session,
        offerId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (offer == null ||
          offer.partnerId != partner.id ||
          offer.status != FoodRecoveryOfferStatus.offered) {
        throw FoodRecoveryValidationException(
          message: 'This recovery offer is no longer awaiting a response.',
        );
      }
      if (accept && recoveryCase.status != FoodRecoveryCaseStatus.offering) {
        throw FoodRecoveryValidationException(
          message:
              'This quantity has already been allocated or is no longer available.',
        );
      }

      final responseText = _requiredText(
        response,
        'Partner response',
        maxLength: 1000,
      );
      final now = DateTime.now().toUtc();
      final updatedOffer = await FoodRecoveryOffer.db.updateRow(
        session,
        offer.copyWith(
          status: accept
              ? FoodRecoveryOfferStatus.accepted
              : FoodRecoveryOfferStatus.rejected,
          response: responseText,
          respondedAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      if (!accept) return updatedOffer;

      final report = await FoodRejectionReport.db.findById(
        session,
        recoveryCase.reportId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (report == null ||
          report.status != FoodRejectionReportStatus.awaitingRecovery) {
        throw FoodRecoveryValidationException(
          message: 'This report is no longer awaiting recovery.',
        );
      }
      await FoodRecoveryCase.db.updateRow(
        session,
        recoveryCase.copyWith(
          status: FoodRecoveryCaseStatus.allocated,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      await FoodRejectionReport.db.updateRow(
        session,
        report.copyWith(
          status: FoodRejectionReportStatus.inRecovery,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      final otherOffers = await FoodRecoveryOffer.db.find(
        session,
        where: (candidate) =>
            candidate.recoveryCaseId.equals(recoveryCase.id!) &
            candidate.id.notEquals(offerId) &
            candidate.status.equals(FoodRecoveryOfferStatus.offered),
        transaction: transaction,
      );
      for (final otherOffer in otherOffers) {
        await FoodRecoveryOffer.db.updateRow(
          session,
          otherOffer.copyWith(
            status: FoodRecoveryOfferStatus.withdrawn,
            response: 'Another verified partner accepted this quantity.',
            respondedAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      }
      return updatedOffer;
    });
  }

  Future<FoodRecoveryOffer> markOfferCollected(
    Session session, {
    required int offerId,
    required String collectionNotes,
  }) async {
    return session.db.transaction((transaction) async {
      final partner = await _requireVerifiedPartner(session, transaction);
      final initialOffer = await FoodRecoveryOffer.db.findById(
        session,
        offerId,
        transaction: transaction,
      );
      if (initialOffer == null || initialOffer.partnerId != partner.id) {
        throw FoodRecoveryValidationException(
          message: 'That recovery offer was not found for your organization.',
        );
      }
      final recoveryCase = await FoodRecoveryCase.db.findById(
        session,
        initialOffer.recoveryCaseId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (recoveryCase == null ||
          recoveryCase.status != FoodRecoveryCaseStatus.allocated) {
        throw FoodRecoveryValidationException(
          message: 'Only allocated recovery material can be collected.',
        );
      }
      final offer = await FoodRecoveryOffer.db.findById(
        session,
        offerId,
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );
      if (offer == null ||
          offer.partnerId != partner.id ||
          offer.status != FoodRecoveryOfferStatus.accepted) {
        throw FoodRecoveryValidationException(
          message: 'Only an accepted offer can be marked collected.',
        );
      }
      final now = DateTime.now().toUtc();
      final updatedOffer = await FoodRecoveryOffer.db.updateRow(
        session,
        offer.copyWith(
          status: FoodRecoveryOfferStatus.collected,
          collectionNotes: _requiredText(
            collectionNotes,
            'Collection details',
            maxLength: 1000,
          ),
          collectedAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      await FoodRecoveryCase.db.updateRow(
        session,
        recoveryCase.copyWith(
          status: FoodRecoveryCaseStatus.collected,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      return updatedOffer;
    });
  }

  Future<FoodBridgeProfile> _requireProfile(
    Session session,
    Transaction transaction,
    FoodBridgeAccountRole role,
  ) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await FoodBridgeProfile.db.findFirstRow(
      session,
      where: (profile) => profile.authUserId.equals(authUserId),
      transaction: transaction,
    );
    if (profile == null || profile.accountRole != role) {
      throw FoodRecoveryValidationException(
        message:
            'Only ${role == FoodBridgeAccountRole.recipient ? 'recipient' : 'donor'} accounts with a FoodBridge profile can do this.',
      );
    }
    return profile;
  }

  Future<FoodRecoveryPartner> _requireVerifiedPartner(
    Session session,
    Transaction transaction,
  ) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await FoodBridgeProfile.db.findFirstRow(
      session,
      where: (profile) => profile.authUserId.equals(authUserId),
      transaction: transaction,
    );
    final profileId = profile?.id;
    if (profileId == null) {
      throw FoodRecoveryValidationException(
        message: 'A FoodBridge profile is required for partner access.',
      );
    }
    final partner = await FoodRecoveryPartner.db.findFirstRow(
      session,
      where: (partner) =>
          partner.profileId.equals(profileId) &
          partner.isVerified.equals(true) &
          partner.isActive.equals(true),
      transaction: transaction,
    );
    if (partner == null || partner.id == null) {
      throw FoodRecoveryValidationException(
        message: 'Your recovery partner account is not verified or active.',
      );
    }
    return partner;
  }

  Future<FoodRecoveryUserReportView> _toUserReportView(
    Session session,
    FoodRejectionReport report,
    Transaction transaction,
  ) async {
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
    if (donation == null || recipient == null || report.id == null) {
      throw FoodRecoveryValidationException(
        message: 'A donation linked to a report could not be found.',
      );
    }
    final recoveryCase = await FoodRecoveryCase.db.findFirstRow(
      session,
      where: (recoveryCase) => recoveryCase.reportId.equals(report.id!),
      transaction: transaction,
    );
    return FoodRecoveryUserReportView(
      reportId: report.id!,
      recipientFoodRequestId: report.recipientFoodRequestId,
      donationName: donation.foodName,
      recipientName: recipient.fullName,
      recipientOrganizationName: recipient.organizationName,
      reason: report.reason,
      description: report.description,
      photoReference: report.photoReference,
      status: report.status,
      outcome: recoveryCase?.finalOutcome,
      outcomeNotes: recoveryCase?.finalOutcomeNotes,
      updatedAt: report.updatedAt,
    );
  }

  Future<FoodRecoveryPartnerOfferView> _toPartnerOfferView(
    Session session,
    FoodRecoveryOffer offer,
    FoodRecoveryPartner partner,
    Transaction transaction,
  ) async {
    final recoveryCase = await FoodRecoveryCase.db.findById(
      session,
      offer.recoveryCaseId,
      transaction: transaction,
    );
    if (recoveryCase == null || offer.id == null || recoveryCase.id == null) {
      throw FoodRecoveryValidationException(
        message: 'The recovery case for this offer could not be found.',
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
    if (report == null || donation == null) {
      throw FoodRecoveryValidationException(
        message: 'The donation details for this offer could not be found.',
      );
    }
    return FoodRecoveryPartnerOfferView(
      offerId: offer.id!,
      caseId: recoveryCase.id!,
      donationName: donation.foodName,
      foodCategory: donation.category,
      quantity: recoveryCase.quantity,
      quantityUnit: recoveryCase.quantityUnit,
      pickupAddress: recoveryCase.collectionAddress,
      pickupInstructions: recoveryCase.collectionInstructions,
      expiresAt: donation.expiresAt,
      reason: report.reason,
      feedback: report.description,
      safetyAssessment: recoveryCase.safetyAssessment,
      suitabilityNotes: recoveryCase.suitabilityNotes,
      partnerCategory: partner.category,
      status: offer.status,
      response: offer.response,
      offeredAt: offer.offeredAt,
      respondedAt: offer.respondedAt,
      collectedAt: offer.collectedAt,
      collectionNotes: offer.collectionNotes,
    );
  }

  bool _isReportableRequest(RecipientFoodRequestStatus status) =>
      status == RecipientFoodRequestStatus.approved ||
      status == RecipientFoodRequestStatus.pickedUp ||
      status == RecipientFoodRequestStatus.delivered;

  String _requiredText(
    String value,
    String label, {
    required int maxLength,
  }) {
    final normalized = value.trim();
    if (normalized.isEmpty || normalized.length > maxLength) {
      throw FoodRecoveryValidationException(
        message:
            '$label is required and must be at most $maxLength characters.',
      );
    }
    return normalized;
  }

  String? _normalizePhotoReference(String? value) {
    final normalized = value?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    final uri = Uri.tryParse(normalized);
    if (normalized.length > 500 ||
        uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty) {
      throw FoodRecoveryValidationException(
        message:
            'Photo reference must be a valid HTTPS link of 500 characters or fewer.',
      );
    }
    return normalized;
  }
}
