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
import 'package:foodbridge_server/src/generated/foodbridge/food_category.dart'
    as _ile342al;
import 'package:foodbridge_server/src/generated/foodbridge/food_donation_sort_order.dart'
    as _ivf3wuix;
import 'package:foodbridge_server/src/generated/foodbridge/food_quantity_unit.dart'
    as _ijr5wr2a;
import 'package:foodbridge_server/src/generated/foodbridge/food_recovery_outcome.dart'
    as _ifkjtewm;
import 'package:foodbridge_server/src/generated/foodbridge/food_recovery_partner_category.dart'
    as _i4czrmt0;
import 'package:foodbridge_server/src/generated/foodbridge/food_recovery_safety_assessment.dart'
    as _imjni3lk;
import 'package:foodbridge_server/src/generated/foodbridge/food_rejection_reason.dart'
    as _isbhz2iy;
import 'package:foodbridge_server/src/generated/foodbridge/food_type.dart'
    as _imahwcs8;
import 'package:foodbridge_server/src/generated/foodbridge/foodbridge_account_role.dart'
    as _ivrali47;
import 'package:foodbridge_server/src/generated/foodbridge/foodbridge_organization_type.dart'
    as _ibh50e8h;
import 'package:foodbridge_server/src/generated/foodbridge/ngo_verification_status.dart'
    as _iz472h8u;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../foodbridge/food_donation_endpoint.dart' as _i0q047u6;
import '../foodbridge/food_recovery_admin_endpoint.dart' as _i7yo7vn3;
import '../foodbridge/food_recovery_endpoint.dart' as _ihie0psj;
import '../foodbridge/foodbridge_profile_endpoint.dart' as _iq42n9zk;
import '../foodbridge/foodbridge_statistics_endpoint.dart' as _in8m3k4e;
import '../foodbridge/ngo_verification_endpoint.dart' as _iez630f5;
import '../foodbridge/recipient_food_endpoint.dart' as _iwe4a0yf;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'foodDonation': _i0q047u6.FoodDonationEndpoint()
        ..initialize(
          server,
          'foodDonation',
          null,
        ),
      'foodRecoveryAdmin': _i7yo7vn3.FoodRecoveryAdminEndpoint()
        ..initialize(
          server,
          'foodRecoveryAdmin',
          null,
        ),
      'foodRecovery': _ihie0psj.FoodRecoveryEndpoint()
        ..initialize(
          server,
          'foodRecovery',
          null,
        ),
      'foodBridgeProfile': _iq42n9zk.FoodBridgeProfileEndpoint()
        ..initialize(
          server,
          'foodBridgeProfile',
          null,
        ),
      'foodBridgeStatistics': _in8m3k4e.FoodBridgeStatisticsEndpoint()
        ..initialize(
          server,
          'foodBridgeStatistics',
          null,
        ),
      'ngoVerification': _iez630f5.NgoVerificationEndpoint()
        ..initialize(
          server,
          'ngoVerification',
          null,
        ),
      'recipientFood': _iwe4a0yf.RecipientFoodEndpoint()
        ..initialize(
          server,
          'recipientFood',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['foodDonation'] = _is.EndpointConnector(
      name: 'foodDonation',
      endpoint: endpoints['foodDonation']!,
      methodConnectors: {
        'createDonation': _is.MethodConnector(
          name: 'createDonation',
          params: {
            'foodName': _is.ParameterDescription(
              name: 'foodName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ile342al.FoodCategory>(),
              nullable: false,
            ),
            'foodType': _is.ParameterDescription(
              name: 'foodType',
              type: _is.getType<_imahwcs8.FoodType>(),
              nullable: false,
            ),
            'quantity': _is.ParameterDescription(
              name: 'quantity',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'quantityUnit': _is.ParameterDescription(
              name: 'quantityUnit',
              type: _is.getType<_ijr5wr2a.FoodQuantityUnit>(),
              nullable: false,
            ),
            'peopleServed': _is.ParameterDescription(
              name: 'peopleServed',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'preparationAt': _is.ParameterDescription(
              name: 'preparationAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'expiresAt': _is.ParameterDescription(
              name: 'expiresAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'pickupAddress': _is.ParameterDescription(
              name: 'pickupAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'pickupInstructions': _is.ParameterDescription(
              name: 'pickupInstructions',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'safetyDeclarationAccepted': _is.ParameterDescription(
              name: 'safetyDeclarationAccepted',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .createDonation(
                        session,
                        foodName: params['foodName'],
                        description: params['description'],
                        category: params['category'],
                        foodType: params['foodType'],
                        quantity: params['quantity'],
                        quantityUnit: params['quantityUnit'],
                        peopleServed: params['peopleServed'],
                        preparationAt: params['preparationAt'],
                        expiresAt: params['expiresAt'],
                        pickupAddress: params['pickupAddress'],
                        pickupInstructions: params['pickupInstructions'],
                        safetyDeclarationAccepted:
                            params['safetyDeclarationAccepted'],
                      ),
        ),
        'getMyDonations': _is.MethodConnector(
          name: 'getMyDonations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .getMyDonations(session),
        ),
        'getMyDonation': _is.MethodConnector(
          name: 'getMyDonation',
          params: {
            'donationId': _is.ParameterDescription(
              name: 'donationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .getMyDonation(
                        session,
                        params['donationId'],
                      ),
        ),
        'updateDonation': _is.MethodConnector(
          name: 'updateDonation',
          params: {
            'donationId': _is.ParameterDescription(
              name: 'donationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'foodName': _is.ParameterDescription(
              name: 'foodName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ile342al.FoodCategory>(),
              nullable: false,
            ),
            'foodType': _is.ParameterDescription(
              name: 'foodType',
              type: _is.getType<_imahwcs8.FoodType>(),
              nullable: false,
            ),
            'quantity': _is.ParameterDescription(
              name: 'quantity',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'quantityUnit': _is.ParameterDescription(
              name: 'quantityUnit',
              type: _is.getType<_ijr5wr2a.FoodQuantityUnit>(),
              nullable: false,
            ),
            'peopleServed': _is.ParameterDescription(
              name: 'peopleServed',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'preparationAt': _is.ParameterDescription(
              name: 'preparationAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'expiresAt': _is.ParameterDescription(
              name: 'expiresAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'pickupAddress': _is.ParameterDescription(
              name: 'pickupAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'pickupInstructions': _is.ParameterDescription(
              name: 'pickupInstructions',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'safetyDeclarationAccepted': _is.ParameterDescription(
              name: 'safetyDeclarationAccepted',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .updateDonation(
                        session,
                        donationId: params['donationId'],
                        foodName: params['foodName'],
                        description: params['description'],
                        category: params['category'],
                        foodType: params['foodType'],
                        quantity: params['quantity'],
                        quantityUnit: params['quantityUnit'],
                        peopleServed: params['peopleServed'],
                        preparationAt: params['preparationAt'],
                        expiresAt: params['expiresAt'],
                        pickupAddress: params['pickupAddress'],
                        pickupInstructions: params['pickupInstructions'],
                        safetyDeclarationAccepted:
                            params['safetyDeclarationAccepted'],
                      ),
        ),
        'cancelDonation': _is.MethodConnector(
          name: 'cancelDonation',
          params: {
            'donationId': _is.ParameterDescription(
              name: 'donationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .cancelDonation(
                        session,
                        params['donationId'],
                      ),
        ),
        'getIncomingRequests': _is.MethodConnector(
          name: 'getIncomingRequests',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .getIncomingRequests(session),
        ),
        'getAvailableVolunteers': _is.MethodConnector(
          name: 'getAvailableVolunteers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .getAvailableVolunteers(session),
        ),
        'assignVolunteer': _is.MethodConnector(
          name: 'assignVolunteer',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'volunteerProfileId': _is.ParameterDescription(
              name: 'volunteerProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .assignVolunteer(
                        session,
                        requestId: params['requestId'],
                        volunteerProfileId: params['volunteerProfileId'],
                      ),
        ),
        'approveRequest': _is.MethodConnector(
          name: 'approveRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .approveRequest(
                        session,
                        params['requestId'],
                      ),
        ),
        'rejectRequest': _is.MethodConnector(
          name: 'rejectRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .rejectRequest(
                        session,
                        params['requestId'],
                      ),
        ),
        'markRequestPickedUp': _is.MethodConnector(
          name: 'markRequestPickedUp',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .markRequestPickedUp(
                        session,
                        params['requestId'],
                      ),
        ),
        'markRequestDelivered': _is.MethodConnector(
          name: 'markRequestDelivered',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .markRequestDelivered(
                        session,
                        params['requestId'],
                      ),
        ),
        'getMyAssignedDeliveryRequests': _is.MethodConnector(
          name: 'getMyAssignedDeliveryRequests',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .getMyAssignedDeliveryRequests(session),
        ),
        'confirmRequestDelivery': _is.MethodConnector(
          name: 'confirmRequestDelivery',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'otp': _is.ParameterDescription(
              name: 'otp',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                      .confirmRequestDelivery(
                        session,
                        requestId: params['requestId'],
                        otp: params['otp'],
                      ),
        ),
        'listenForMyDeliveryNotifications': _is.MethodStreamConnector(
          name: 'listenForMyDeliveryNotifications',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['foodDonation'] as _i0q047u6.FoodDonationEndpoint)
                  .listenForMyDeliveryNotifications(session),
        ),
      },
    );
    connectors['foodRecoveryAdmin'] = _is.EndpointConnector(
      name: 'foodRecoveryAdmin',
      endpoint: endpoints['foodRecoveryAdmin']!,
      methodConnectors: {
        'getReports': _is.MethodConnector(
          name: 'getReports',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecoveryAdmin']
                          as _i7yo7vn3.FoodRecoveryAdminEndpoint)
                      .getReports(session),
        ),
        'getPartners': _is.MethodConnector(
          name: 'getPartners',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecoveryAdmin']
                          as _i7yo7vn3.FoodRecoveryAdminEndpoint)
                      .getPartners(session),
        ),
        'registerPartner': _is.MethodConnector(
          name: 'registerPartner',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_i4czrmt0.FoodRecoveryPartnerCategory>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecoveryAdmin']
                          as _i7yo7vn3.FoodRecoveryAdminEndpoint)
                      .registerPartner(
                        session,
                        email: params['email'],
                        category: params['category'],
                      ),
        ),
        'setPartnerStatus': _is.MethodConnector(
          name: 'setPartnerStatus',
          params: {
            'partnerId': _is.ParameterDescription(
              name: 'partnerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isVerified': _is.ParameterDescription(
              name: 'isVerified',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecoveryAdmin']
                          as _i7yo7vn3.FoodRecoveryAdminEndpoint)
                      .setPartnerStatus(
                        session,
                        partnerId: params['partnerId'],
                        isVerified: params['isVerified'],
                        isActive: params['isActive'],
                      ),
        ),
        'reviewReport': _is.MethodConnector(
          name: 'reviewReport',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'safetyAssessment': _is.ParameterDescription(
              name: 'safetyAssessment',
              type: _is.getType<_imjni3lk.FoodRecoverySafetyAssessment>(),
              nullable: false,
            ),
            'suitabilityNotes': _is.ParameterDescription(
              name: 'suitabilityNotes',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'collectionAddress': _is.ParameterDescription(
              name: 'collectionAddress',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'collectionInstructions': _is.ParameterDescription(
              name: 'collectionInstructions',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecoveryAdmin']
                          as _i7yo7vn3.FoodRecoveryAdminEndpoint)
                      .reviewReport(
                        session,
                        reportId: params['reportId'],
                        safetyAssessment: params['safetyAssessment'],
                        suitabilityNotes: params['suitabilityNotes'],
                        collectionAddress: params['collectionAddress'],
                        collectionInstructions:
                            params['collectionInstructions'],
                      ),
        ),
        'dismissReport': _is.MethodConnector(
          name: 'dismissReport',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecoveryAdmin']
                          as _i7yo7vn3.FoodRecoveryAdminEndpoint)
                      .dismissReport(
                        session,
                        reportId: params['reportId'],
                        notes: params['notes'],
                      ),
        ),
        'sendOffers': _is.MethodConnector(
          name: 'sendOffers',
          params: {
            'caseId': _is.ParameterDescription(
              name: 'caseId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_i4czrmt0.FoodRecoveryPartnerCategory>(),
              nullable: false,
            ),
            'partnerIds': _is.ParameterDescription(
              name: 'partnerIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecoveryAdmin']
                          as _i7yo7vn3.FoodRecoveryAdminEndpoint)
                      .sendOffers(
                        session,
                        caseId: params['caseId'],
                        category: params['category'],
                        partnerIds: params['partnerIds'],
                      ),
        ),
        'getRecoveryCases': _is.MethodConnector(
          name: 'getRecoveryCases',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecoveryAdmin']
                          as _i7yo7vn3.FoodRecoveryAdminEndpoint)
                      .getRecoveryCases(session),
        ),
        'recordFinalOutcome': _is.MethodConnector(
          name: 'recordFinalOutcome',
          params: {
            'caseId': _is.ParameterDescription(
              name: 'caseId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'outcome': _is.ParameterDescription(
              name: 'outcome',
              type: _is.getType<_ifkjtewm.FoodRecoveryOutcome>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecoveryAdmin']
                          as _i7yo7vn3.FoodRecoveryAdminEndpoint)
                      .recordFinalOutcome(
                        session,
                        caseId: params['caseId'],
                        outcome: params['outcome'],
                        notes: params['notes'],
                      ),
        ),
      },
    );
    connectors['foodRecovery'] = _is.EndpointConnector(
      name: 'foodRecovery',
      endpoint: endpoints['foodRecovery']!,
      methodConnectors: {
        'submitRejectionReport': _is.MethodConnector(
          name: 'submitRejectionReport',
          params: {
            'recipientFoodRequestId': _is.ParameterDescription(
              name: 'recipientFoodRequestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<_isbhz2iy.FoodRejectionReason>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'photoReference': _is.ParameterDescription(
              name: 'photoReference',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecovery'] as _ihie0psj.FoodRecoveryEndpoint)
                      .submitRejectionReport(
                        session,
                        recipientFoodRequestId:
                            params['recipientFoodRequestId'],
                        reason: params['reason'],
                        description: params['description'],
                        photoReference: params['photoReference'],
                      ),
        ),
        'updateMyRejectionReport': _is.MethodConnector(
          name: 'updateMyRejectionReport',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<_isbhz2iy.FoodRejectionReason>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'photoReference': _is.ParameterDescription(
              name: 'photoReference',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecovery'] as _ihie0psj.FoodRecoveryEndpoint)
                      .updateMyRejectionReport(
                        session,
                        reportId: params['reportId'],
                        reason: params['reason'],
                        description: params['description'],
                        photoReference: params['photoReference'],
                      ),
        ),
        'getMyRejectionReports': _is.MethodConnector(
          name: 'getMyRejectionReports',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecovery'] as _ihie0psj.FoodRecoveryEndpoint)
                      .getMyRejectionReports(session),
        ),
        'getMyDonationRejectionReports': _is.MethodConnector(
          name: 'getMyDonationRejectionReports',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecovery'] as _ihie0psj.FoodRecoveryEndpoint)
                      .getMyDonationRejectionReports(session),
        ),
        'getMyRecoveryOffers': _is.MethodConnector(
          name: 'getMyRecoveryOffers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecovery'] as _ihie0psj.FoodRecoveryEndpoint)
                      .getMyRecoveryOffers(session),
        ),
        'respondToRecoveryOffer': _is.MethodConnector(
          name: 'respondToRecoveryOffer',
          params: {
            'offerId': _is.ParameterDescription(
              name: 'offerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accept': _is.ParameterDescription(
              name: 'accept',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'response': _is.ParameterDescription(
              name: 'response',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecovery'] as _ihie0psj.FoodRecoveryEndpoint)
                      .respondToRecoveryOffer(
                        session,
                        offerId: params['offerId'],
                        accept: params['accept'],
                        response: params['response'],
                      ),
        ),
        'markOfferCollected': _is.MethodConnector(
          name: 'markOfferCollected',
          params: {
            'offerId': _is.ParameterDescription(
              name: 'offerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'collectionNotes': _is.ParameterDescription(
              name: 'collectionNotes',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodRecovery'] as _ihie0psj.FoodRecoveryEndpoint)
                      .markOfferCollected(
                        session,
                        offerId: params['offerId'],
                        collectionNotes: params['collectionNotes'],
                      ),
        ),
      },
    );
    connectors['foodBridgeProfile'] = _is.EndpointConnector(
      name: 'foodBridgeProfile',
      endpoint: endpoints['foodBridgeProfile']!,
      methodConnectors: {
        'getCurrentRole': _is.MethodConnector(
          name: 'getCurrentRole',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodBridgeProfile']
                          as _iq42n9zk.FoodBridgeProfileEndpoint)
                      .getCurrentRole(session),
        ),
        'getMine': _is.MethodConnector(
          name: 'getMine',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodBridgeProfile']
                          as _iq42n9zk.FoodBridgeProfileEndpoint)
                      .getMine(session),
        ),
        'saveMine': _is.MethodConnector(
          name: 'saveMine',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phoneNumber': _is.ParameterDescription(
              name: 'phoneNumber',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'accountRole': _is.ParameterDescription(
              name: 'accountRole',
              type: _is.getType<_ivrali47.FoodBridgeAccountRole>(),
              nullable: false,
            ),
            'organizationName': _is.ParameterDescription(
              name: 'organizationName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'organizationType': _is.ParameterDescription(
              name: 'organizationType',
              type: _is.getType<_ibh50e8h.FoodBridgeOrganizationType>(),
              nullable: false,
            ),
            'address': _is.ParameterDescription(
              name: 'address',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'city': _is.ParameterDescription(
              name: 'city',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'state': _is.ParameterDescription(
              name: 'state',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'postalCode': _is.ParameterDescription(
              name: 'postalCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'shareLocationForMatching': _is.ParameterDescription(
              name: 'shareLocationForMatching',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'manualLatitude': _is.ParameterDescription(
              name: 'manualLatitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'manualLongitude': _is.ParameterDescription(
              name: 'manualLongitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodBridgeProfile']
                          as _iq42n9zk.FoodBridgeProfileEndpoint)
                      .saveMine(
                        session,
                        fullName: params['fullName'],
                        phoneNumber: params['phoneNumber'],
                        accountRole: params['accountRole'],
                        organizationName: params['organizationName'],
                        organizationType: params['organizationType'],
                        address: params['address'],
                        city: params['city'],
                        state: params['state'],
                        postalCode: params['postalCode'],
                        shareLocationForMatching:
                            params['shareLocationForMatching'],
                        manualLatitude: params['manualLatitude'],
                        manualLongitude: params['manualLongitude'],
                      ),
        ),
      },
    );
    connectors['foodBridgeStatistics'] = _is.EndpointConnector(
      name: 'foodBridgeStatistics',
      endpoint: endpoints['foodBridgeStatistics']!,
      methodConnectors: {
        'getImpactStatistics': _is.MethodConnector(
          name: 'getImpactStatistics',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodBridgeStatistics']
                          as _in8m3k4e.FoodBridgeStatisticsEndpoint)
                      .getImpactStatistics(session),
        ),
        'getAdminStatistics': _is.MethodConnector(
          name: 'getAdminStatistics',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodBridgeStatistics']
                          as _in8m3k4e.FoodBridgeStatisticsEndpoint)
                      .getAdminStatistics(session),
        ),
      },
    );
    connectors['ngoVerification'] = _is.EndpointConnector(
      name: 'ngoVerification',
      endpoint: endpoints['ngoVerification']!,
      methodConnectors: {
        'pendingReviews': _is.MethodConnector(
          name: 'pendingReviews',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ngoVerification']
                          as _iez630f5.NgoVerificationEndpoint)
                      .pendingReviews(session),
        ),
        'setStatus': _is.MethodConnector(
          name: 'setStatus',
          params: {
            'authUserId': _is.ParameterDescription(
              name: 'authUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_iz472h8u.NgoVerificationStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ngoVerification']
                          as _iez630f5.NgoVerificationEndpoint)
                      .setStatus(
                        session,
                        authUserId: params['authUserId'],
                        status: params['status'],
                      ),
        ),
        'setProfileStatus': _is.MethodConnector(
          name: 'setProfileStatus',
          params: {
            'profileId': _is.ParameterDescription(
              name: 'profileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_iz472h8u.NgoVerificationStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ngoVerification']
                          as _iez630f5.NgoVerificationEndpoint)
                      .setProfileStatus(
                        session,
                        profileId: params['profileId'],
                        status: params['status'],
                      ),
        ),
      },
    );
    connectors['recipientFood'] = _is.EndpointConnector(
      name: 'recipientFood',
      endpoint: endpoints['recipientFood']!,
      methodConnectors: {
        'discoverAvailableDonations': _is.MethodConnector(
          name: 'discoverAvailableDonations',
          params: {
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ile342al.FoodCategory?>(),
              nullable: true,
            ),
            'foodType': _is.ParameterDescription(
              name: 'foodType',
              type: _is.getType<_imahwcs8.FoodType?>(),
              nullable: true,
            ),
            'quantityUnit': _is.ParameterDescription(
              name: 'quantityUnit',
              type: _is.getType<_ijr5wr2a.FoodQuantityUnit?>(),
              nullable: true,
            ),
            'sortOrder': _is.ParameterDescription(
              name: 'sortOrder',
              type: _is.getType<_ivf3wuix.FoodDonationSortOrder>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recipientFood']
                          as _iwe4a0yf.RecipientFoodEndpoint)
                      .discoverAvailableDonations(
                        session,
                        search: params['search'],
                        category: params['category'],
                        foodType: params['foodType'],
                        quantityUnit: params['quantityUnit'],
                        sortOrder: params['sortOrder'],
                      ),
        ),
        'getDonationDetails': _is.MethodConnector(
          name: 'getDonationDetails',
          params: {
            'donationId': _is.ParameterDescription(
              name: 'donationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recipientFood']
                          as _iwe4a0yf.RecipientFoodEndpoint)
                      .getDonationDetails(
                        session,
                        params['donationId'],
                      ),
        ),
        'submitRequest': _is.MethodConnector(
          name: 'submitRequest',
          params: {
            'donationId': _is.ParameterDescription(
              name: 'donationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'requestedQuantity': _is.ParameterDescription(
              name: 'requestedQuantity',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'quantityUnit': _is.ParameterDescription(
              name: 'quantityUnit',
              type: _is.getType<_ijr5wr2a.FoodQuantityUnit>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recipientFood']
                          as _iwe4a0yf.RecipientFoodEndpoint)
                      .submitRequest(
                        session,
                        donationId: params['donationId'],
                        requestedQuantity: params['requestedQuantity'],
                        quantityUnit: params['quantityUnit'],
                        message: params['message'],
                      ),
        ),
        'getMyRequests': _is.MethodConnector(
          name: 'getMyRequests',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recipientFood']
                          as _iwe4a0yf.RecipientFoodEndpoint)
                      .getMyRequests(session),
        ),
        'cancelRequest': _is.MethodConnector(
          name: 'cancelRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recipientFood']
                          as _iwe4a0yf.RecipientFoodEndpoint)
                      .cancelRequest(
                        session,
                        params['requestId'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
