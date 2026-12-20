/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:foodbridge_client/src/protocol/foodbridge/food_category.dart'
    as _i7jcesdw;
import 'package:foodbridge_client/src/protocol/foodbridge/food_donation.dart'
    as _isz7onc2;
import 'package:foodbridge_client/src/protocol/foodbridge/food_donation_listing.dart'
    as _i5hyfo4b;
import 'package:foodbridge_client/src/protocol/foodbridge/food_donation_request_view.dart'
    as _i20ug1tt;
import 'package:foodbridge_client/src/protocol/foodbridge/food_donation_sort_order.dart'
    as _ika23p6z;
import 'package:foodbridge_client/src/protocol/foodbridge/food_quantity_unit.dart'
    as _ib8d6ota;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_admin_report_view.dart'
    as _ib3dpai9;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_case_view.dart'
    as _i13lmqar;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_offer.dart'
    as _i4pcaqhs;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_outcome.dart'
    as _ilgg1i6a;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_partner_category.dart'
    as _ihsmyk2l;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_partner_offer_view.dart'
    as _i5lge4k4;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_partner_view.dart'
    as _i8zc1mty;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_safety_assessment.dart'
    as _i23skipk;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_user_report_view.dart'
    as _i0yxvhq1;
import 'package:foodbridge_client/src/protocol/foodbridge/food_rejection_reason.dart'
    as _ij42ofg8;
import 'package:foodbridge_client/src/protocol/foodbridge/food_rejection_report.dart'
    as _iw0kty0x;
import 'package:foodbridge_client/src/protocol/foodbridge/food_type.dart'
    as _iw3k9lgz;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_account_role.dart'
    as _igl05156;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_admin_statistics.dart'
    as _ifmnljbs;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_delivery_notification.dart'
    as _iblvazoe;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_impact_statistics.dart'
    as _ihejlims;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_ngo_review_item.dart'
    as _icyiv5wy;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_organization_type.dart'
    as _ih3dzed6;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_profile.dart'
    as _iz786y0a;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_user_role.dart'
    as _iiu4anz2;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_volunteer_view.dart'
    as _iyln7gbx;
import 'package:foodbridge_client/src/protocol/foodbridge/ngo_verification_status.dart'
    as _i8fe6n4s;
import 'package:foodbridge_client/src/protocol/foodbridge/recipient_food_request.dart'
    as _irk2umeu;
import 'package:foodbridge_client/src/protocol/foodbridge/recipient_food_request_view.dart'
    as _ivsnme8e;
import 'package:foodbridge_client/src/protocol/foodbridge/volunteer_delivery_request_view.dart'
    as _i7hu8h38;
import 'package:foodbridge_client/src/protocol/greetings/greeting.dart'
    as _ic85czpy;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// {@category Endpoint}
class EndpointFoodDonation extends _isc.EndpointRef {
  EndpointFoodDonation(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'foodDonation';

  _ida.Future<_isz7onc2.FoodDonation> createDonation({
    required String foodName,
    required String? description,
    required _i7jcesdw.FoodCategory category,
    required _iw3k9lgz.FoodType foodType,
    required double quantity,
    required _ib8d6ota.FoodQuantityUnit quantityUnit,
    required int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    required String? pickupInstructions,
    required bool safetyDeclarationAccepted,
  }) => caller.callServerEndpoint<_isz7onc2.FoodDonation>(
    'foodDonation',
    'createDonation',
    {
      'foodName': foodName,
      'description': description,
      'category': category,
      'foodType': foodType,
      'quantity': quantity,
      'quantityUnit': quantityUnit,
      'peopleServed': peopleServed,
      'preparationAt': preparationAt,
      'expiresAt': expiresAt,
      'pickupAddress': pickupAddress,
      'pickupInstructions': pickupInstructions,
      'safetyDeclarationAccepted': safetyDeclarationAccepted,
    },
  );

  _ida.Future<List<_isz7onc2.FoodDonation>> getMyDonations() =>
      caller.callServerEndpoint<List<_isz7onc2.FoodDonation>>(
        'foodDonation',
        'getMyDonations',
        {},
      );

  _ida.Future<_isz7onc2.FoodDonation> getMyDonation(int donationId) =>
      caller.callServerEndpoint<_isz7onc2.FoodDonation>(
        'foodDonation',
        'getMyDonation',
        {'donationId': donationId},
      );

  _ida.Future<_isz7onc2.FoodDonation> updateDonation({
    required int donationId,
    required String foodName,
    required String? description,
    required _i7jcesdw.FoodCategory category,
    required _iw3k9lgz.FoodType foodType,
    required double quantity,
    required _ib8d6ota.FoodQuantityUnit quantityUnit,
    required int? peopleServed,
    required DateTime preparationAt,
    required DateTime expiresAt,
    required String pickupAddress,
    required String? pickupInstructions,
    required bool safetyDeclarationAccepted,
  }) => caller.callServerEndpoint<_isz7onc2.FoodDonation>(
    'foodDonation',
    'updateDonation',
    {
      'donationId': donationId,
      'foodName': foodName,
      'description': description,
      'category': category,
      'foodType': foodType,
      'quantity': quantity,
      'quantityUnit': quantityUnit,
      'peopleServed': peopleServed,
      'preparationAt': preparationAt,
      'expiresAt': expiresAt,
      'pickupAddress': pickupAddress,
      'pickupInstructions': pickupInstructions,
      'safetyDeclarationAccepted': safetyDeclarationAccepted,
    },
  );

  _ida.Future<_isz7onc2.FoodDonation> cancelDonation(int donationId) =>
      caller.callServerEndpoint<_isz7onc2.FoodDonation>(
        'foodDonation',
        'cancelDonation',
        {'donationId': donationId},
      );

  _ida.Future<List<_i20ug1tt.FoodDonationRequestView>> getIncomingRequests() =>
      caller.callServerEndpoint<List<_i20ug1tt.FoodDonationRequestView>>(
        'foodDonation',
        'getIncomingRequests',
        {},
      );

  _ida.Future<List<_iyln7gbx.FoodBridgeVolunteerView>>
  getAvailableVolunteers() =>
      caller.callServerEndpoint<List<_iyln7gbx.FoodBridgeVolunteerView>>(
        'foodDonation',
        'getAvailableVolunteers',
        {},
      );

  _ida.Future<_irk2umeu.RecipientFoodRequest> assignVolunteer({
    required int requestId,
    required int volunteerProfileId,
  }) => caller.callServerEndpoint<_irk2umeu.RecipientFoodRequest>(
    'foodDonation',
    'assignVolunteer',
    {
      'requestId': requestId,
      'volunteerProfileId': volunteerProfileId,
    },
  );

  _ida.Future<_irk2umeu.RecipientFoodRequest> approveRequest(int requestId) =>
      caller.callServerEndpoint<_irk2umeu.RecipientFoodRequest>(
        'foodDonation',
        'approveRequest',
        {'requestId': requestId},
      );

  _ida.Future<_irk2umeu.RecipientFoodRequest> rejectRequest(int requestId) =>
      caller.callServerEndpoint<_irk2umeu.RecipientFoodRequest>(
        'foodDonation',
        'rejectRequest',
        {'requestId': requestId},
      );

  _ida.Future<_irk2umeu.RecipientFoodRequest> markRequestPickedUp(
    int requestId,
  ) => caller.callServerEndpoint<_irk2umeu.RecipientFoodRequest>(
    'foodDonation',
    'markRequestPickedUp',
    {'requestId': requestId},
  );

  _ida.Future<_irk2umeu.RecipientFoodRequest> markRequestDelivered(
    int requestId,
  ) => caller.callServerEndpoint<_irk2umeu.RecipientFoodRequest>(
    'foodDonation',
    'markRequestDelivered',
    {'requestId': requestId},
  );

  _ida.Future<List<_i7hu8h38.VolunteerDeliveryRequestView>>
  getMyAssignedDeliveryRequests() =>
      caller.callServerEndpoint<List<_i7hu8h38.VolunteerDeliveryRequestView>>(
        'foodDonation',
        'getMyAssignedDeliveryRequests',
        {},
      );

  _ida.Future<bool> confirmRequestDelivery({
    required int requestId,
    required String otp,
  }) => caller.callServerEndpoint<bool>(
    'foodDonation',
    'confirmRequestDelivery',
    {
      'requestId': requestId,
      'otp': otp,
    },
  );

  _ida.Stream<_iblvazoe.FoodBridgeDeliveryNotification>
  listenForMyDeliveryNotifications() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iblvazoe.FoodBridgeDeliveryNotification>,
        _iblvazoe.FoodBridgeDeliveryNotification
      >(
        'foodDonation',
        'listenForMyDeliveryNotifications',
        {},
        {},
      );
}

/// {@category Endpoint}
class EndpointFoodRecoveryAdmin extends _isc.EndpointRef {
  EndpointFoodRecoveryAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'foodRecoveryAdmin';

  _ida.Future<List<_ib3dpai9.FoodRecoveryAdminReportView>> getReports() =>
      caller.callServerEndpoint<List<_ib3dpai9.FoodRecoveryAdminReportView>>(
        'foodRecoveryAdmin',
        'getReports',
        {},
      );

  _ida.Future<List<_i8zc1mty.FoodRecoveryPartnerView>> getPartners() =>
      caller.callServerEndpoint<List<_i8zc1mty.FoodRecoveryPartnerView>>(
        'foodRecoveryAdmin',
        'getPartners',
        {},
      );

  _ida.Future<_i8zc1mty.FoodRecoveryPartnerView> registerPartner({
    required String email,
    required _ihsmyk2l.FoodRecoveryPartnerCategory category,
  }) => caller.callServerEndpoint<_i8zc1mty.FoodRecoveryPartnerView>(
    'foodRecoveryAdmin',
    'registerPartner',
    {
      'email': email,
      'category': category,
    },
  );

  _ida.Future<_i8zc1mty.FoodRecoveryPartnerView> setPartnerStatus({
    required int partnerId,
    required bool isVerified,
    required bool isActive,
  }) => caller.callServerEndpoint<_i8zc1mty.FoodRecoveryPartnerView>(
    'foodRecoveryAdmin',
    'setPartnerStatus',
    {
      'partnerId': partnerId,
      'isVerified': isVerified,
      'isActive': isActive,
    },
  );

  _ida.Future<_i13lmqar.FoodRecoveryCaseView> reviewReport({
    required int reportId,
    required _i23skipk.FoodRecoverySafetyAssessment safetyAssessment,
    required String suitabilityNotes,
    required String collectionAddress,
    required String? collectionInstructions,
  }) => caller.callServerEndpoint<_i13lmqar.FoodRecoveryCaseView>(
    'foodRecoveryAdmin',
    'reviewReport',
    {
      'reportId': reportId,
      'safetyAssessment': safetyAssessment,
      'suitabilityNotes': suitabilityNotes,
      'collectionAddress': collectionAddress,
      'collectionInstructions': collectionInstructions,
    },
  );

  _ida.Future<_ib3dpai9.FoodRecoveryAdminReportView> dismissReport({
    required int reportId,
    required String notes,
  }) => caller.callServerEndpoint<_ib3dpai9.FoodRecoveryAdminReportView>(
    'foodRecoveryAdmin',
    'dismissReport',
    {
      'reportId': reportId,
      'notes': notes,
    },
  );

  _ida.Future<_i13lmqar.FoodRecoveryCaseView> sendOffers({
    required int caseId,
    required _ihsmyk2l.FoodRecoveryPartnerCategory category,
    required List<int> partnerIds,
  }) => caller.callServerEndpoint<_i13lmqar.FoodRecoveryCaseView>(
    'foodRecoveryAdmin',
    'sendOffers',
    {
      'caseId': caseId,
      'category': category,
      'partnerIds': partnerIds,
    },
  );

  _ida.Future<List<_i13lmqar.FoodRecoveryCaseView>> getRecoveryCases() =>
      caller.callServerEndpoint<List<_i13lmqar.FoodRecoveryCaseView>>(
        'foodRecoveryAdmin',
        'getRecoveryCases',
        {},
      );

  _ida.Future<_i13lmqar.FoodRecoveryCaseView> recordFinalOutcome({
    required int caseId,
    required _ilgg1i6a.FoodRecoveryOutcome outcome,
    required String notes,
  }) => caller.callServerEndpoint<_i13lmqar.FoodRecoveryCaseView>(
    'foodRecoveryAdmin',
    'recordFinalOutcome',
    {
      'caseId': caseId,
      'outcome': outcome,
      'notes': notes,
    },
  );
}

/// {@category Endpoint}
class EndpointFoodRecovery extends _isc.EndpointRef {
  EndpointFoodRecovery(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'foodRecovery';

  _ida.Future<_iw0kty0x.FoodRejectionReport> submitRejectionReport({
    required int recipientFoodRequestId,
    required _ij42ofg8.FoodRejectionReason reason,
    required String description,
    required String? photoReference,
  }) => caller.callServerEndpoint<_iw0kty0x.FoodRejectionReport>(
    'foodRecovery',
    'submitRejectionReport',
    {
      'recipientFoodRequestId': recipientFoodRequestId,
      'reason': reason,
      'description': description,
      'photoReference': photoReference,
    },
  );

  _ida.Future<_iw0kty0x.FoodRejectionReport> updateMyRejectionReport({
    required int reportId,
    required _ij42ofg8.FoodRejectionReason reason,
    required String description,
    required String? photoReference,
  }) => caller.callServerEndpoint<_iw0kty0x.FoodRejectionReport>(
    'foodRecovery',
    'updateMyRejectionReport',
    {
      'reportId': reportId,
      'reason': reason,
      'description': description,
      'photoReference': photoReference,
    },
  );

  _ida.Future<List<_i0yxvhq1.FoodRecoveryUserReportView>>
  getMyRejectionReports() =>
      caller.callServerEndpoint<List<_i0yxvhq1.FoodRecoveryUserReportView>>(
        'foodRecovery',
        'getMyRejectionReports',
        {},
      );

  _ida.Future<List<_i0yxvhq1.FoodRecoveryUserReportView>>
  getMyDonationRejectionReports() =>
      caller.callServerEndpoint<List<_i0yxvhq1.FoodRecoveryUserReportView>>(
        'foodRecovery',
        'getMyDonationRejectionReports',
        {},
      );

  _ida.Future<List<_i5lge4k4.FoodRecoveryPartnerOfferView>>
  getMyRecoveryOffers() =>
      caller.callServerEndpoint<List<_i5lge4k4.FoodRecoveryPartnerOfferView>>(
        'foodRecovery',
        'getMyRecoveryOffers',
        {},
      );

  _ida.Future<_i4pcaqhs.FoodRecoveryOffer> respondToRecoveryOffer({
    required int offerId,
    required bool accept,
    required String response,
  }) => caller.callServerEndpoint<_i4pcaqhs.FoodRecoveryOffer>(
    'foodRecovery',
    'respondToRecoveryOffer',
    {
      'offerId': offerId,
      'accept': accept,
      'response': response,
    },
  );

  _ida.Future<_i4pcaqhs.FoodRecoveryOffer> markOfferCollected({
    required int offerId,
    required String collectionNotes,
  }) => caller.callServerEndpoint<_i4pcaqhs.FoodRecoveryOffer>(
    'foodRecovery',
    'markOfferCollected',
    {
      'offerId': offerId,
      'collectionNotes': collectionNotes,
    },
  );
}

/// {@category Endpoint}
class EndpointFoodBridgeProfile extends _isc.EndpointRef {
  EndpointFoodBridgeProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'foodBridgeProfile';

  _ida.Future<_iiu4anz2.FoodBridgeUserRole?> getCurrentRole() =>
      caller.callServerEndpoint<_iiu4anz2.FoodBridgeUserRole?>(
        'foodBridgeProfile',
        'getCurrentRole',
        {},
      );

  _ida.Future<_iz786y0a.FoodBridgeProfile?> getMine() =>
      caller.callServerEndpoint<_iz786y0a.FoodBridgeProfile?>(
        'foodBridgeProfile',
        'getMine',
        {},
      );

  _ida.Future<_iz786y0a.FoodBridgeProfile> saveMine({
    required String fullName,
    required String phoneNumber,
    required _igl05156.FoodBridgeAccountRole accountRole,
    required String organizationName,
    required _ih3dzed6.FoodBridgeOrganizationType organizationType,
    required String address,
    required String city,
    required String state,
    required String postalCode,
    bool? shareLocationForMatching,
    double? manualLatitude,
    double? manualLongitude,
  }) => caller.callServerEndpoint<_iz786y0a.FoodBridgeProfile>(
    'foodBridgeProfile',
    'saveMine',
    {
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'accountRole': accountRole,
      'organizationName': organizationName,
      'organizationType': organizationType,
      'address': address,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'shareLocationForMatching': shareLocationForMatching,
      'manualLatitude': manualLatitude,
      'manualLongitude': manualLongitude,
    },
  );
}

/// {@category Endpoint}
class EndpointFoodBridgeStatistics extends _isc.EndpointRef {
  EndpointFoodBridgeStatistics(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'foodBridgeStatistics';

  _ida.Future<_ihejlims.FoodBridgeImpactStatistics> getImpactStatistics() =>
      caller.callServerEndpoint<_ihejlims.FoodBridgeImpactStatistics>(
        'foodBridgeStatistics',
        'getImpactStatistics',
        {},
      );

  _ida.Future<_ifmnljbs.FoodBridgeAdminStatistics> getAdminStatistics() =>
      caller.callServerEndpoint<_ifmnljbs.FoodBridgeAdminStatistics>(
        'foodBridgeStatistics',
        'getAdminStatistics',
        {},
      );
}

/// {@category Endpoint}
class EndpointNgoVerification extends _isc.EndpointRef {
  EndpointNgoVerification(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ngoVerification';

  _ida.Future<List<_icyiv5wy.FoodBridgeNgoReviewItem>> pendingReviews() =>
      caller.callServerEndpoint<List<_icyiv5wy.FoodBridgeNgoReviewItem>>(
        'ngoVerification',
        'pendingReviews',
        {},
      );

  _ida.Future<_iz786y0a.FoodBridgeProfile> setStatus({
    required _isc.UuidValue authUserId,
    required _i8fe6n4s.NgoVerificationStatus status,
  }) => caller.callServerEndpoint<_iz786y0a.FoodBridgeProfile>(
    'ngoVerification',
    'setStatus',
    {
      'authUserId': authUserId,
      'status': status,
    },
  );

  _ida.Future<_iz786y0a.FoodBridgeProfile> setProfileStatus({
    required int profileId,
    required _i8fe6n4s.NgoVerificationStatus status,
  }) => caller.callServerEndpoint<_iz786y0a.FoodBridgeProfile>(
    'ngoVerification',
    'setProfileStatus',
    {
      'profileId': profileId,
      'status': status,
    },
  );
}

/// {@category Endpoint}
class EndpointRecipientFood extends _isc.EndpointRef {
  EndpointRecipientFood(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'recipientFood';

  _ida.Future<List<_i5hyfo4b.FoodDonationListing>> discoverAvailableDonations({
    String? search,
    _i7jcesdw.FoodCategory? category,
    _iw3k9lgz.FoodType? foodType,
    _ib8d6ota.FoodQuantityUnit? quantityUnit,
    required _ika23p6z.FoodDonationSortOrder sortOrder,
  }) => caller.callServerEndpoint<List<_i5hyfo4b.FoodDonationListing>>(
    'recipientFood',
    'discoverAvailableDonations',
    {
      'search': search,
      'category': category,
      'foodType': foodType,
      'quantityUnit': quantityUnit,
      'sortOrder': sortOrder,
    },
  );

  _ida.Future<_i5hyfo4b.FoodDonationListing> getDonationDetails(
    int donationId,
  ) => caller.callServerEndpoint<_i5hyfo4b.FoodDonationListing>(
    'recipientFood',
    'getDonationDetails',
    {'donationId': donationId},
  );

  _ida.Future<_irk2umeu.RecipientFoodRequest> submitRequest({
    required int donationId,
    required double requestedQuantity,
    required _ib8d6ota.FoodQuantityUnit quantityUnit,
    required String? message,
  }) => caller.callServerEndpoint<_irk2umeu.RecipientFoodRequest>(
    'recipientFood',
    'submitRequest',
    {
      'donationId': donationId,
      'requestedQuantity': requestedQuantity,
      'quantityUnit': quantityUnit,
      'message': message,
    },
  );

  _ida.Future<List<_ivsnme8e.RecipientFoodRequestView>> getMyRequests() =>
      caller.callServerEndpoint<List<_ivsnme8e.RecipientFoodRequestView>>(
        'recipientFood',
        'getMyRequests',
        {},
      );

  _ida.Future<_irk2umeu.RecipientFoodRequest> cancelRequest(int requestId) =>
      caller.callServerEndpoint<_irk2umeu.RecipientFoodRequest>(
        'recipientFood',
        'cancelRequest',
        {'requestId': requestId},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ic85czpy.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ic85czpy.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointFoodDonation foodDonation = EndpointFoodDonation(this);

  late final EndpointFoodRecoveryAdmin foodRecoveryAdmin =
      EndpointFoodRecoveryAdmin(this);

  late final EndpointFoodRecovery foodRecovery = EndpointFoodRecovery(this);

  late final EndpointFoodBridgeProfile foodBridgeProfile =
      EndpointFoodBridgeProfile(this);

  late final EndpointFoodBridgeStatistics foodBridgeStatistics =
      EndpointFoodBridgeStatistics(this);

  late final EndpointNgoVerification ngoVerification = EndpointNgoVerification(
    this,
  );

  late final EndpointRecipientFood recipientFood = EndpointRecipientFood(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'foodDonation': foodDonation,
    'foodRecoveryAdmin': foodRecoveryAdmin,
    'foodRecovery': foodRecovery,
    'foodBridgeProfile': foodBridgeProfile,
    'foodBridgeStatistics': foodBridgeStatistics,
    'ngoVerification': ngoVerification,
    'recipientFood': recipientFood,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
