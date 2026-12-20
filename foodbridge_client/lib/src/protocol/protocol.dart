/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:foodbridge_client/src/protocol/foodbridge/food_donation.dart'
    as _isz7onc2;
import 'package:foodbridge_client/src/protocol/foodbridge/food_donation_listing.dart'
    as _i5hyfo4b;
import 'package:foodbridge_client/src/protocol/foodbridge/food_donation_request_view.dart'
    as _i20ug1tt;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_admin_report_view.dart'
    as _ib3dpai9;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_case_view.dart'
    as _i13lmqar;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_partner_offer_view.dart'
    as _i5lge4k4;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_partner_view.dart'
    as _i8zc1mty;
import 'package:foodbridge_client/src/protocol/foodbridge/food_recovery_user_report_view.dart'
    as _i0yxvhq1;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_ngo_review_item.dart'
    as _icyiv5wy;
import 'package:foodbridge_client/src/protocol/foodbridge/foodbridge_volunteer_view.dart'
    as _iyln7gbx;
import 'package:foodbridge_client/src/protocol/foodbridge/recipient_food_request_view.dart'
    as _ivsnme8e;
import 'package:foodbridge_client/src/protocol/foodbridge/volunteer_delivery_request_view.dart'
    as _i7hu8h38;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'foodbridge/food_category.dart' as _i0rwqcbk;
import 'foodbridge/food_donation.dart' as _iv3jph9f;
import 'foodbridge/food_donation_listing.dart' as _i0gvooj4;
import 'foodbridge/food_donation_request_view.dart' as _iv33yjhl;
import 'foodbridge/food_donation_sort_order.dart' as _ia2y01g6;
import 'foodbridge/food_donation_status.dart' as _id0ulct5;
import 'foodbridge/food_donation_validation_exception.dart' as _iebg0v5e;
import 'foodbridge/food_quantity_unit.dart' as _id217jds;
import 'foodbridge/food_recovery_admin_action.dart' as _ihbrs98z;
import 'foodbridge/food_recovery_admin_decision.dart' as _ihv2mrze;
import 'foodbridge/food_recovery_admin_decision_view.dart' as _iuag23w2;
import 'foodbridge/food_recovery_admin_offer_view.dart' as _igryriyc;
import 'foodbridge/food_recovery_admin_report_view.dart' as _iyga4ek1;
import 'foodbridge/food_recovery_case.dart' as _idehiqy7;
import 'foodbridge/food_recovery_case_status.dart' as _i4kc2uqc;
import 'foodbridge/food_recovery_case_view.dart' as _i1nqjc44;
import 'foodbridge/food_recovery_offer.dart' as _iisdufp6;
import 'foodbridge/food_recovery_offer_status.dart' as _icnsqikn;
import 'foodbridge/food_recovery_outcome.dart' as _i374e6il;
import 'foodbridge/food_recovery_partner.dart' as _ieog39mo;
import 'foodbridge/food_recovery_partner_category.dart' as _imvddp76;
import 'foodbridge/food_recovery_partner_offer_view.dart' as _io7eici4;
import 'foodbridge/food_recovery_partner_view.dart' as _ilrz6r7t;
import 'foodbridge/food_recovery_safety_assessment.dart' as _i6wyrr37;
import 'foodbridge/food_recovery_user_report_view.dart' as _itpyrcfp;
import 'foodbridge/food_recovery_validation_exception.dart' as _ixiyblaz;
import 'foodbridge/food_rejection_reason.dart' as _i559d2qv;
import 'foodbridge/food_rejection_report.dart' as _ibxkbxbi;
import 'foodbridge/food_rejection_report_status.dart' as _iqqgj1rq;
import 'foodbridge/food_type.dart' as _i557mu6v;
import 'foodbridge/foodbridge_account_role.dart' as _ibbp6llk;
import 'foodbridge/foodbridge_admin_statistics.dart' as _i2zuh26v;
import 'foodbridge/foodbridge_delivery_notification.dart' as _i6umb8ap;
import 'foodbridge/foodbridge_impact_statistics.dart' as _i55pi679;
import 'foodbridge/foodbridge_location_precision.dart' as _i8wcud58;
import 'foodbridge/foodbridge_location_source.dart' as _i5db4mmh;
import 'foodbridge/foodbridge_ngo_review_item.dart' as _imb21v8y;
import 'foodbridge/foodbridge_organization_type.dart' as _iw4jj2vn;
import 'foodbridge/foodbridge_profile.dart' as _i974t0fb;
import 'foodbridge/foodbridge_profile_validation_exception.dart' as _iao0rkq3;
import 'foodbridge/foodbridge_statistics_exception.dart' as _i35rhc3b;
import 'foodbridge/foodbridge_user_role.dart' as _i087bi2s;
import 'foodbridge/foodbridge_volunteer_view.dart' as _i6jid7dy;
import 'foodbridge/ngo_verification_status.dart' as _ie85fh9m;
import 'foodbridge/recipient_food_request.dart' as _ioc1ynbb;
import 'foodbridge/recipient_food_request_status.dart' as _i7psr0pg;
import 'foodbridge/recipient_food_request_view.dart' as _ie599zrd;
import 'foodbridge/recipient_food_validation_exception.dart' as _i5ihfo3a;
import 'foodbridge/volunteer_delivery_request_view.dart' as _iv22tn3e;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'foodbridge/food_category.dart';
export 'foodbridge/food_donation.dart';
export 'foodbridge/food_donation_listing.dart';
export 'foodbridge/food_donation_request_view.dart';
export 'foodbridge/food_donation_sort_order.dart';
export 'foodbridge/food_donation_status.dart';
export 'foodbridge/food_donation_validation_exception.dart';
export 'foodbridge/food_quantity_unit.dart';
export 'foodbridge/food_recovery_admin_action.dart';
export 'foodbridge/food_recovery_admin_decision.dart';
export 'foodbridge/food_recovery_admin_decision_view.dart';
export 'foodbridge/food_recovery_admin_offer_view.dart';
export 'foodbridge/food_recovery_admin_report_view.dart';
export 'foodbridge/food_recovery_case.dart';
export 'foodbridge/food_recovery_case_status.dart';
export 'foodbridge/food_recovery_case_view.dart';
export 'foodbridge/food_recovery_offer.dart';
export 'foodbridge/food_recovery_offer_status.dart';
export 'foodbridge/food_recovery_outcome.dart';
export 'foodbridge/food_recovery_partner.dart';
export 'foodbridge/food_recovery_partner_category.dart';
export 'foodbridge/food_recovery_partner_offer_view.dart';
export 'foodbridge/food_recovery_partner_view.dart';
export 'foodbridge/food_recovery_safety_assessment.dart';
export 'foodbridge/food_recovery_user_report_view.dart';
export 'foodbridge/food_recovery_validation_exception.dart';
export 'foodbridge/food_rejection_reason.dart';
export 'foodbridge/food_rejection_report.dart';
export 'foodbridge/food_rejection_report_status.dart';
export 'foodbridge/food_type.dart';
export 'foodbridge/foodbridge_account_role.dart';
export 'foodbridge/foodbridge_admin_statistics.dart';
export 'foodbridge/foodbridge_delivery_notification.dart';
export 'foodbridge/foodbridge_impact_statistics.dart';
export 'foodbridge/foodbridge_location_precision.dart';
export 'foodbridge/foodbridge_location_source.dart';
export 'foodbridge/foodbridge_ngo_review_item.dart';
export 'foodbridge/foodbridge_organization_type.dart';
export 'foodbridge/foodbridge_profile.dart';
export 'foodbridge/foodbridge_profile_validation_exception.dart';
export 'foodbridge/foodbridge_statistics_exception.dart';
export 'foodbridge/foodbridge_user_role.dart';
export 'foodbridge/foodbridge_volunteer_view.dart';
export 'foodbridge/ngo_verification_status.dart';
export 'foodbridge/recipient_food_request.dart';
export 'foodbridge/recipient_food_request_status.dart';
export 'foodbridge/recipient_food_request_view.dart';
export 'foodbridge/recipient_food_validation_exception.dart';
export 'foodbridge/volunteer_delivery_request_view.dart';
export 'greetings/greeting.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i0rwqcbk.FoodCategory>,
          _isc.getType<_iv3jph9f.FoodDonation>,
          _isc.getType<_i0gvooj4.FoodDonationListing>,
          _isc.getType<_iv33yjhl.FoodDonationRequestView>,
          _isc.getType<_ia2y01g6.FoodDonationSortOrder>,
          _isc.getType<_id0ulct5.FoodDonationStatus>,
          _isc.getType<_iebg0v5e.FoodDonationValidationException>,
          _isc.getType<_id217jds.FoodQuantityUnit>,
          _isc.getType<_ihbrs98z.FoodRecoveryAdminAction>,
          _isc.getType<_ihv2mrze.FoodRecoveryAdminDecision>,
          _isc.getType<_iuag23w2.FoodRecoveryAdminDecisionView>,
          _isc.getType<_igryriyc.FoodRecoveryAdminOfferView>,
          _isc.getType<_iyga4ek1.FoodRecoveryAdminReportView>,
          _isc.getType<_idehiqy7.FoodRecoveryCase>,
          _isc.getType<_i4kc2uqc.FoodRecoveryCaseStatus>,
          _isc.getType<_i1nqjc44.FoodRecoveryCaseView>,
          _isc.getType<_iisdufp6.FoodRecoveryOffer>,
          _isc.getType<_icnsqikn.FoodRecoveryOfferStatus>,
          _isc.getType<_i374e6il.FoodRecoveryOutcome>,
          _isc.getType<_ieog39mo.FoodRecoveryPartner>,
          _isc.getType<_imvddp76.FoodRecoveryPartnerCategory>,
          _isc.getType<_io7eici4.FoodRecoveryPartnerOfferView>,
          _isc.getType<_ilrz6r7t.FoodRecoveryPartnerView>,
          _isc.getType<_i6wyrr37.FoodRecoverySafetyAssessment>,
          _isc.getType<_itpyrcfp.FoodRecoveryUserReportView>,
          _isc.getType<_ixiyblaz.FoodRecoveryValidationException>,
          _isc.getType<_i559d2qv.FoodRejectionReason>,
          _isc.getType<_ibxkbxbi.FoodRejectionReport>,
          _isc.getType<_iqqgj1rq.FoodRejectionReportStatus>,
          _isc.getType<_i557mu6v.FoodType>,
          _isc.getType<_ibbp6llk.FoodBridgeAccountRole>,
          _isc.getType<_i2zuh26v.FoodBridgeAdminStatistics>,
          _isc.getType<_i6umb8ap.FoodBridgeDeliveryNotification>,
          _isc.getType<_i55pi679.FoodBridgeImpactStatistics>,
          _isc.getType<_i8wcud58.FoodBridgeLocationPrecision>,
          _isc.getType<_i5db4mmh.FoodBridgeLocationSource>,
          _isc.getType<_imb21v8y.FoodBridgeNgoReviewItem>,
          _isc.getType<_iw4jj2vn.FoodBridgeOrganizationType>,
          _isc.getType<_i974t0fb.FoodBridgeProfile>,
          _isc.getType<_iao0rkq3.FoodBridgeProfileValidationException>,
          _isc.getType<_i35rhc3b.FoodBridgeStatisticsException>,
          _isc.getType<_i087bi2s.FoodBridgeUserRole>,
          _isc.getType<_i6jid7dy.FoodBridgeVolunteerView>,
          _isc.getType<_ie85fh9m.NgoVerificationStatus>,
          _isc.getType<_ioc1ynbb.RecipientFoodRequest>,
          _isc.getType<_i7psr0pg.RecipientFoodRequestStatus>,
          _isc.getType<_ie599zrd.RecipientFoodRequestView>,
          _isc.getType<_i5ihfo3a.RecipientFoodValidationException>,
          _isc.getType<_iv22tn3e.VolunteerDeliveryRequestView>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i0rwqcbk.FoodCategory?>,
          _isc.getType<_iv3jph9f.FoodDonation?>,
          _isc.getType<_i0gvooj4.FoodDonationListing?>,
          _isc.getType<_iv33yjhl.FoodDonationRequestView?>,
          _isc.getType<_ia2y01g6.FoodDonationSortOrder?>,
          _isc.getType<_id0ulct5.FoodDonationStatus?>,
          _isc.getType<_iebg0v5e.FoodDonationValidationException?>,
          _isc.getType<_id217jds.FoodQuantityUnit?>,
          _isc.getType<_ihbrs98z.FoodRecoveryAdminAction?>,
          _isc.getType<_ihv2mrze.FoodRecoveryAdminDecision?>,
          _isc.getType<_iuag23w2.FoodRecoveryAdminDecisionView?>,
          _isc.getType<_igryriyc.FoodRecoveryAdminOfferView?>,
          _isc.getType<_iyga4ek1.FoodRecoveryAdminReportView?>,
          _isc.getType<_idehiqy7.FoodRecoveryCase?>,
          _isc.getType<_i4kc2uqc.FoodRecoveryCaseStatus?>,
          _isc.getType<_i1nqjc44.FoodRecoveryCaseView?>,
          _isc.getType<_iisdufp6.FoodRecoveryOffer?>,
          _isc.getType<_icnsqikn.FoodRecoveryOfferStatus?>,
          _isc.getType<_i374e6il.FoodRecoveryOutcome?>,
          _isc.getType<_ieog39mo.FoodRecoveryPartner?>,
          _isc.getType<_imvddp76.FoodRecoveryPartnerCategory?>,
          _isc.getType<_io7eici4.FoodRecoveryPartnerOfferView?>,
          _isc.getType<_ilrz6r7t.FoodRecoveryPartnerView?>,
          _isc.getType<_i6wyrr37.FoodRecoverySafetyAssessment?>,
          _isc.getType<_itpyrcfp.FoodRecoveryUserReportView?>,
          _isc.getType<_ixiyblaz.FoodRecoveryValidationException?>,
          _isc.getType<_i559d2qv.FoodRejectionReason?>,
          _isc.getType<_ibxkbxbi.FoodRejectionReport?>,
          _isc.getType<_iqqgj1rq.FoodRejectionReportStatus?>,
          _isc.getType<_i557mu6v.FoodType?>,
          _isc.getType<_ibbp6llk.FoodBridgeAccountRole?>,
          _isc.getType<_i2zuh26v.FoodBridgeAdminStatistics?>,
          _isc.getType<_i6umb8ap.FoodBridgeDeliveryNotification?>,
          _isc.getType<_i55pi679.FoodBridgeImpactStatistics?>,
          _isc.getType<_i8wcud58.FoodBridgeLocationPrecision?>,
          _isc.getType<_i5db4mmh.FoodBridgeLocationSource?>,
          _isc.getType<_imb21v8y.FoodBridgeNgoReviewItem?>,
          _isc.getType<_iw4jj2vn.FoodBridgeOrganizationType?>,
          _isc.getType<_i974t0fb.FoodBridgeProfile?>,
          _isc.getType<_iao0rkq3.FoodBridgeProfileValidationException?>,
          _isc.getType<_i35rhc3b.FoodBridgeStatisticsException?>,
          _isc.getType<_i087bi2s.FoodBridgeUserRole?>,
          _isc.getType<_i6jid7dy.FoodBridgeVolunteerView?>,
          _isc.getType<_ie85fh9m.NgoVerificationStatus?>,
          _isc.getType<_ioc1ynbb.RecipientFoodRequest?>,
          _isc.getType<_i7psr0pg.RecipientFoodRequestStatus?>,
          _isc.getType<_ie599zrd.RecipientFoodRequestView?>,
          _isc.getType<_i5ihfo3a.RecipientFoodValidationException?>,
          _isc.getType<_iv22tn3e.VolunteerDeliveryRequestView?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<List<_iuag23w2.FoodRecoveryAdminDecisionView>>,
          _isc.getType<List<_igryriyc.FoodRecoveryAdminOfferView>>,
          _isc.getType<List<_isz7onc2.FoodDonation>>,
          _isc.getType<List<_i20ug1tt.FoodDonationRequestView>>,
          _isc.getType<List<_iyln7gbx.FoodBridgeVolunteerView>>,
          _isc.getType<List<_i7hu8h38.VolunteerDeliveryRequestView>>,
          _isc.getType<List<_ib3dpai9.FoodRecoveryAdminReportView>>,
          _isc.getType<List<_i8zc1mty.FoodRecoveryPartnerView>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_i13lmqar.FoodRecoveryCaseView>>,
          _isc.getType<List<_i0yxvhq1.FoodRecoveryUserReportView>>,
          _isc.getType<List<_i5lge4k4.FoodRecoveryPartnerOfferView>>,
          _isc.getType<List<_icyiv5wy.FoodBridgeNgoReviewItem>>,
          _isc.getType<List<_i5hyfo4b.FoodDonationListing>>,
          _isc.getType<List<_ivsnme8e.RecipientFoodRequestView>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'FoodCategory',
          'FoodDonation',
          'FoodDonationListing',
          'FoodDonationRequestView',
          'FoodDonationSortOrder',
          'FoodDonationStatus',
          'FoodDonationValidationException',
          'FoodQuantityUnit',
          'FoodRecoveryAdminAction',
          'FoodRecoveryAdminDecision',
          'FoodRecoveryAdminDecisionView',
          'FoodRecoveryAdminOfferView',
          'FoodRecoveryAdminReportView',
          'FoodRecoveryCase',
          'FoodRecoveryCaseStatus',
          'FoodRecoveryCaseView',
          'FoodRecoveryOffer',
          'FoodRecoveryOfferStatus',
          'FoodRecoveryOutcome',
          'FoodRecoveryPartner',
          'FoodRecoveryPartnerCategory',
          'FoodRecoveryPartnerOfferView',
          'FoodRecoveryPartnerView',
          'FoodRecoverySafetyAssessment',
          'FoodRecoveryUserReportView',
          'FoodRecoveryValidationException',
          'FoodRejectionReason',
          'FoodRejectionReport',
          'FoodRejectionReportStatus',
          'FoodType',
          'FoodBridgeAccountRole',
          'FoodBridgeAdminStatistics',
          'FoodBridgeDeliveryNotification',
          'FoodBridgeImpactStatistics',
          'FoodBridgeLocationPrecision',
          'FoodBridgeLocationSource',
          'FoodBridgeNgoReviewItem',
          'FoodBridgeOrganizationType',
          'FoodBridgeProfile',
          'FoodBridgeProfileValidationException',
          'FoodBridgeStatisticsException',
          'FoodBridgeUserRole',
          'FoodBridgeVolunteerView',
          'NgoVerificationStatus',
          'RecipientFoodRequest',
          'RecipientFoodRequestStatus',
          'RecipientFoodRequestView',
          'RecipientFoodValidationException',
          'VolunteerDeliveryRequestView',
          'Greeting',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i0rwqcbk.FoodCategory) {
      return _i0rwqcbk.FoodCategory.fromJson(data) as T;
    }
    if (t == _iv3jph9f.FoodDonation) {
      return _iv3jph9f.FoodDonation.fromJson(data) as T;
    }
    if (t == _i0gvooj4.FoodDonationListing) {
      return _i0gvooj4.FoodDonationListing.fromJson(data) as T;
    }
    if (t == _iv33yjhl.FoodDonationRequestView) {
      return _iv33yjhl.FoodDonationRequestView.fromJson(data) as T;
    }
    if (t == _ia2y01g6.FoodDonationSortOrder) {
      return _ia2y01g6.FoodDonationSortOrder.fromJson(data) as T;
    }
    if (t == _id0ulct5.FoodDonationStatus) {
      return _id0ulct5.FoodDonationStatus.fromJson(data) as T;
    }
    if (t == _iebg0v5e.FoodDonationValidationException) {
      return _iebg0v5e.FoodDonationValidationException.fromJson(data) as T;
    }
    if (t == _id217jds.FoodQuantityUnit) {
      return _id217jds.FoodQuantityUnit.fromJson(data) as T;
    }
    if (t == _ihbrs98z.FoodRecoveryAdminAction) {
      return _ihbrs98z.FoodRecoveryAdminAction.fromJson(data) as T;
    }
    if (t == _ihv2mrze.FoodRecoveryAdminDecision) {
      return _ihv2mrze.FoodRecoveryAdminDecision.fromJson(data) as T;
    }
    if (t == _iuag23w2.FoodRecoveryAdminDecisionView) {
      return _iuag23w2.FoodRecoveryAdminDecisionView.fromJson(data) as T;
    }
    if (t == _igryriyc.FoodRecoveryAdminOfferView) {
      return _igryriyc.FoodRecoveryAdminOfferView.fromJson(data) as T;
    }
    if (t == _iyga4ek1.FoodRecoveryAdminReportView) {
      return _iyga4ek1.FoodRecoveryAdminReportView.fromJson(data) as T;
    }
    if (t == _idehiqy7.FoodRecoveryCase) {
      return _idehiqy7.FoodRecoveryCase.fromJson(data) as T;
    }
    if (t == _i4kc2uqc.FoodRecoveryCaseStatus) {
      return _i4kc2uqc.FoodRecoveryCaseStatus.fromJson(data) as T;
    }
    if (t == _i1nqjc44.FoodRecoveryCaseView) {
      return _i1nqjc44.FoodRecoveryCaseView.fromJson(data) as T;
    }
    if (t == _iisdufp6.FoodRecoveryOffer) {
      return _iisdufp6.FoodRecoveryOffer.fromJson(data) as T;
    }
    if (t == _icnsqikn.FoodRecoveryOfferStatus) {
      return _icnsqikn.FoodRecoveryOfferStatus.fromJson(data) as T;
    }
    if (t == _i374e6il.FoodRecoveryOutcome) {
      return _i374e6il.FoodRecoveryOutcome.fromJson(data) as T;
    }
    if (t == _ieog39mo.FoodRecoveryPartner) {
      return _ieog39mo.FoodRecoveryPartner.fromJson(data) as T;
    }
    if (t == _imvddp76.FoodRecoveryPartnerCategory) {
      return _imvddp76.FoodRecoveryPartnerCategory.fromJson(data) as T;
    }
    if (t == _io7eici4.FoodRecoveryPartnerOfferView) {
      return _io7eici4.FoodRecoveryPartnerOfferView.fromJson(data) as T;
    }
    if (t == _ilrz6r7t.FoodRecoveryPartnerView) {
      return _ilrz6r7t.FoodRecoveryPartnerView.fromJson(data) as T;
    }
    if (t == _i6wyrr37.FoodRecoverySafetyAssessment) {
      return _i6wyrr37.FoodRecoverySafetyAssessment.fromJson(data) as T;
    }
    if (t == _itpyrcfp.FoodRecoveryUserReportView) {
      return _itpyrcfp.FoodRecoveryUserReportView.fromJson(data) as T;
    }
    if (t == _ixiyblaz.FoodRecoveryValidationException) {
      return _ixiyblaz.FoodRecoveryValidationException.fromJson(data) as T;
    }
    if (t == _i559d2qv.FoodRejectionReason) {
      return _i559d2qv.FoodRejectionReason.fromJson(data) as T;
    }
    if (t == _ibxkbxbi.FoodRejectionReport) {
      return _ibxkbxbi.FoodRejectionReport.fromJson(data) as T;
    }
    if (t == _iqqgj1rq.FoodRejectionReportStatus) {
      return _iqqgj1rq.FoodRejectionReportStatus.fromJson(data) as T;
    }
    if (t == _i557mu6v.FoodType) {
      return _i557mu6v.FoodType.fromJson(data) as T;
    }
    if (t == _ibbp6llk.FoodBridgeAccountRole) {
      return _ibbp6llk.FoodBridgeAccountRole.fromJson(data) as T;
    }
    if (t == _i2zuh26v.FoodBridgeAdminStatistics) {
      return _i2zuh26v.FoodBridgeAdminStatistics.fromJson(data) as T;
    }
    if (t == _i6umb8ap.FoodBridgeDeliveryNotification) {
      return _i6umb8ap.FoodBridgeDeliveryNotification.fromJson(data) as T;
    }
    if (t == _i55pi679.FoodBridgeImpactStatistics) {
      return _i55pi679.FoodBridgeImpactStatistics.fromJson(data) as T;
    }
    if (t == _i8wcud58.FoodBridgeLocationPrecision) {
      return _i8wcud58.FoodBridgeLocationPrecision.fromJson(data) as T;
    }
    if (t == _i5db4mmh.FoodBridgeLocationSource) {
      return _i5db4mmh.FoodBridgeLocationSource.fromJson(data) as T;
    }
    if (t == _imb21v8y.FoodBridgeNgoReviewItem) {
      return _imb21v8y.FoodBridgeNgoReviewItem.fromJson(data) as T;
    }
    if (t == _iw4jj2vn.FoodBridgeOrganizationType) {
      return _iw4jj2vn.FoodBridgeOrganizationType.fromJson(data) as T;
    }
    if (t == _i974t0fb.FoodBridgeProfile) {
      return _i974t0fb.FoodBridgeProfile.fromJson(data) as T;
    }
    if (t == _iao0rkq3.FoodBridgeProfileValidationException) {
      return _iao0rkq3.FoodBridgeProfileValidationException.fromJson(data) as T;
    }
    if (t == _i35rhc3b.FoodBridgeStatisticsException) {
      return _i35rhc3b.FoodBridgeStatisticsException.fromJson(data) as T;
    }
    if (t == _i087bi2s.FoodBridgeUserRole) {
      return _i087bi2s.FoodBridgeUserRole.fromJson(data) as T;
    }
    if (t == _i6jid7dy.FoodBridgeVolunteerView) {
      return _i6jid7dy.FoodBridgeVolunteerView.fromJson(data) as T;
    }
    if (t == _ie85fh9m.NgoVerificationStatus) {
      return _ie85fh9m.NgoVerificationStatus.fromJson(data) as T;
    }
    if (t == _ioc1ynbb.RecipientFoodRequest) {
      return _ioc1ynbb.RecipientFoodRequest.fromJson(data) as T;
    }
    if (t == _i7psr0pg.RecipientFoodRequestStatus) {
      return _i7psr0pg.RecipientFoodRequestStatus.fromJson(data) as T;
    }
    if (t == _ie599zrd.RecipientFoodRequestView) {
      return _ie599zrd.RecipientFoodRequestView.fromJson(data) as T;
    }
    if (t == _i5ihfo3a.RecipientFoodValidationException) {
      return _i5ihfo3a.RecipientFoodValidationException.fromJson(data) as T;
    }
    if (t == _iv22tn3e.VolunteerDeliveryRequestView) {
      return _iv22tn3e.VolunteerDeliveryRequestView.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _isc.getType<_i0rwqcbk.FoodCategory?>()) {
      return (data != null ? _i0rwqcbk.FoodCategory.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iv3jph9f.FoodDonation?>()) {
      return (data != null ? _iv3jph9f.FoodDonation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0gvooj4.FoodDonationListing?>()) {
      return (data != null
              ? _i0gvooj4.FoodDonationListing.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iv33yjhl.FoodDonationRequestView?>()) {
      return (data != null
              ? _iv33yjhl.FoodDonationRequestView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ia2y01g6.FoodDonationSortOrder?>()) {
      return (data != null
              ? _ia2y01g6.FoodDonationSortOrder.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_id0ulct5.FoodDonationStatus?>()) {
      return (data != null ? _id0ulct5.FoodDonationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iebg0v5e.FoodDonationValidationException?>()) {
      return (data != null
              ? _iebg0v5e.FoodDonationValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_id217jds.FoodQuantityUnit?>()) {
      return (data != null ? _id217jds.FoodQuantityUnit.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihbrs98z.FoodRecoveryAdminAction?>()) {
      return (data != null
              ? _ihbrs98z.FoodRecoveryAdminAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihv2mrze.FoodRecoveryAdminDecision?>()) {
      return (data != null
              ? _ihv2mrze.FoodRecoveryAdminDecision.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iuag23w2.FoodRecoveryAdminDecisionView?>()) {
      return (data != null
              ? _iuag23w2.FoodRecoveryAdminDecisionView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_igryriyc.FoodRecoveryAdminOfferView?>()) {
      return (data != null
              ? _igryriyc.FoodRecoveryAdminOfferView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyga4ek1.FoodRecoveryAdminReportView?>()) {
      return (data != null
              ? _iyga4ek1.FoodRecoveryAdminReportView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idehiqy7.FoodRecoveryCase?>()) {
      return (data != null ? _idehiqy7.FoodRecoveryCase.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4kc2uqc.FoodRecoveryCaseStatus?>()) {
      return (data != null
              ? _i4kc2uqc.FoodRecoveryCaseStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i1nqjc44.FoodRecoveryCaseView?>()) {
      return (data != null
              ? _i1nqjc44.FoodRecoveryCaseView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iisdufp6.FoodRecoveryOffer?>()) {
      return (data != null ? _iisdufp6.FoodRecoveryOffer.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icnsqikn.FoodRecoveryOfferStatus?>()) {
      return (data != null
              ? _icnsqikn.FoodRecoveryOfferStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i374e6il.FoodRecoveryOutcome?>()) {
      return (data != null
              ? _i374e6il.FoodRecoveryOutcome.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ieog39mo.FoodRecoveryPartner?>()) {
      return (data != null
              ? _ieog39mo.FoodRecoveryPartner.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imvddp76.FoodRecoveryPartnerCategory?>()) {
      return (data != null
              ? _imvddp76.FoodRecoveryPartnerCategory.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_io7eici4.FoodRecoveryPartnerOfferView?>()) {
      return (data != null
              ? _io7eici4.FoodRecoveryPartnerOfferView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ilrz6r7t.FoodRecoveryPartnerView?>()) {
      return (data != null
              ? _ilrz6r7t.FoodRecoveryPartnerView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6wyrr37.FoodRecoverySafetyAssessment?>()) {
      return (data != null
              ? _i6wyrr37.FoodRecoverySafetyAssessment.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itpyrcfp.FoodRecoveryUserReportView?>()) {
      return (data != null
              ? _itpyrcfp.FoodRecoveryUserReportView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixiyblaz.FoodRecoveryValidationException?>()) {
      return (data != null
              ? _ixiyblaz.FoodRecoveryValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i559d2qv.FoodRejectionReason?>()) {
      return (data != null
              ? _i559d2qv.FoodRejectionReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibxkbxbi.FoodRejectionReport?>()) {
      return (data != null
              ? _ibxkbxbi.FoodRejectionReport.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqqgj1rq.FoodRejectionReportStatus?>()) {
      return (data != null
              ? _iqqgj1rq.FoodRejectionReportStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i557mu6v.FoodType?>()) {
      return (data != null ? _i557mu6v.FoodType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibbp6llk.FoodBridgeAccountRole?>()) {
      return (data != null
              ? _ibbp6llk.FoodBridgeAccountRole.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2zuh26v.FoodBridgeAdminStatistics?>()) {
      return (data != null
              ? _i2zuh26v.FoodBridgeAdminStatistics.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6umb8ap.FoodBridgeDeliveryNotification?>()) {
      return (data != null
              ? _i6umb8ap.FoodBridgeDeliveryNotification.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i55pi679.FoodBridgeImpactStatistics?>()) {
      return (data != null
              ? _i55pi679.FoodBridgeImpactStatistics.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8wcud58.FoodBridgeLocationPrecision?>()) {
      return (data != null
              ? _i8wcud58.FoodBridgeLocationPrecision.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i5db4mmh.FoodBridgeLocationSource?>()) {
      return (data != null
              ? _i5db4mmh.FoodBridgeLocationSource.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imb21v8y.FoodBridgeNgoReviewItem?>()) {
      return (data != null
              ? _imb21v8y.FoodBridgeNgoReviewItem.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iw4jj2vn.FoodBridgeOrganizationType?>()) {
      return (data != null
              ? _iw4jj2vn.FoodBridgeOrganizationType.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i974t0fb.FoodBridgeProfile?>()) {
      return (data != null ? _i974t0fb.FoodBridgeProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iao0rkq3.FoodBridgeProfileValidationException?>()) {
      return (data != null
              ? _iao0rkq3.FoodBridgeProfileValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i35rhc3b.FoodBridgeStatisticsException?>()) {
      return (data != null
              ? _i35rhc3b.FoodBridgeStatisticsException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i087bi2s.FoodBridgeUserRole?>()) {
      return (data != null ? _i087bi2s.FoodBridgeUserRole.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6jid7dy.FoodBridgeVolunteerView?>()) {
      return (data != null
              ? _i6jid7dy.FoodBridgeVolunteerView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ie85fh9m.NgoVerificationStatus?>()) {
      return (data != null
              ? _ie85fh9m.NgoVerificationStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ioc1ynbb.RecipientFoodRequest?>()) {
      return (data != null
              ? _ioc1ynbb.RecipientFoodRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7psr0pg.RecipientFoodRequestStatus?>()) {
      return (data != null
              ? _i7psr0pg.RecipientFoodRequestStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ie599zrd.RecipientFoodRequestView?>()) {
      return (data != null
              ? _ie599zrd.RecipientFoodRequestView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i5ihfo3a.RecipientFoodValidationException?>()) {
      return (data != null
              ? _i5ihfo3a.RecipientFoodValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iv22tn3e.VolunteerDeliveryRequestView?>()) {
      return (data != null
              ? _iv22tn3e.VolunteerDeliveryRequestView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_iuag23w2.FoodRecoveryAdminDecisionView>) {
      return (data as List)
              .map(
                (e) => deserialize<_iuag23w2.FoodRecoveryAdminDecisionView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_igryriyc.FoodRecoveryAdminOfferView>) {
      return (data as List)
              .map((e) => deserialize<_igryriyc.FoodRecoveryAdminOfferView>(e))
              .toList()
          as T;
    }
    if (t == List<_isz7onc2.FoodDonation>) {
      return (data as List)
              .map((e) => deserialize<_isz7onc2.FoodDonation>(e))
              .toList()
          as T;
    }
    if (t == List<_i20ug1tt.FoodDonationRequestView>) {
      return (data as List)
              .map((e) => deserialize<_i20ug1tt.FoodDonationRequestView>(e))
              .toList()
          as T;
    }
    if (t == List<_iyln7gbx.FoodBridgeVolunteerView>) {
      return (data as List)
              .map((e) => deserialize<_iyln7gbx.FoodBridgeVolunteerView>(e))
              .toList()
          as T;
    }
    if (t == List<_i7hu8h38.VolunteerDeliveryRequestView>) {
      return (data as List)
              .map(
                (e) => deserialize<_i7hu8h38.VolunteerDeliveryRequestView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_ib3dpai9.FoodRecoveryAdminReportView>) {
      return (data as List)
              .map((e) => deserialize<_ib3dpai9.FoodRecoveryAdminReportView>(e))
              .toList()
          as T;
    }
    if (t == List<_i8zc1mty.FoodRecoveryPartnerView>) {
      return (data as List)
              .map((e) => deserialize<_i8zc1mty.FoodRecoveryPartnerView>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i13lmqar.FoodRecoveryCaseView>) {
      return (data as List)
              .map((e) => deserialize<_i13lmqar.FoodRecoveryCaseView>(e))
              .toList()
          as T;
    }
    if (t == List<_i0yxvhq1.FoodRecoveryUserReportView>) {
      return (data as List)
              .map((e) => deserialize<_i0yxvhq1.FoodRecoveryUserReportView>(e))
              .toList()
          as T;
    }
    if (t == List<_i5lge4k4.FoodRecoveryPartnerOfferView>) {
      return (data as List)
              .map(
                (e) => deserialize<_i5lge4k4.FoodRecoveryPartnerOfferView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_icyiv5wy.FoodBridgeNgoReviewItem>) {
      return (data as List)
              .map((e) => deserialize<_icyiv5wy.FoodBridgeNgoReviewItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i5hyfo4b.FoodDonationListing>) {
      return (data as List)
              .map((e) => deserialize<_i5hyfo4b.FoodDonationListing>(e))
              .toList()
          as T;
    }
    if (t == List<_ivsnme8e.RecipientFoodRequestView>) {
      return (data as List)
              .map((e) => deserialize<_ivsnme8e.RecipientFoodRequestView>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i0rwqcbk.FoodCategory => 'FoodCategory',
      _iv3jph9f.FoodDonation => 'FoodDonation',
      _i0gvooj4.FoodDonationListing => 'FoodDonationListing',
      _iv33yjhl.FoodDonationRequestView => 'FoodDonationRequestView',
      _ia2y01g6.FoodDonationSortOrder => 'FoodDonationSortOrder',
      _id0ulct5.FoodDonationStatus => 'FoodDonationStatus',
      _iebg0v5e.FoodDonationValidationException =>
        'FoodDonationValidationException',
      _id217jds.FoodQuantityUnit => 'FoodQuantityUnit',
      _ihbrs98z.FoodRecoveryAdminAction => 'FoodRecoveryAdminAction',
      _ihv2mrze.FoodRecoveryAdminDecision => 'FoodRecoveryAdminDecision',
      _iuag23w2.FoodRecoveryAdminDecisionView =>
        'FoodRecoveryAdminDecisionView',
      _igryriyc.FoodRecoveryAdminOfferView => 'FoodRecoveryAdminOfferView',
      _iyga4ek1.FoodRecoveryAdminReportView => 'FoodRecoveryAdminReportView',
      _idehiqy7.FoodRecoveryCase => 'FoodRecoveryCase',
      _i4kc2uqc.FoodRecoveryCaseStatus => 'FoodRecoveryCaseStatus',
      _i1nqjc44.FoodRecoveryCaseView => 'FoodRecoveryCaseView',
      _iisdufp6.FoodRecoveryOffer => 'FoodRecoveryOffer',
      _icnsqikn.FoodRecoveryOfferStatus => 'FoodRecoveryOfferStatus',
      _i374e6il.FoodRecoveryOutcome => 'FoodRecoveryOutcome',
      _ieog39mo.FoodRecoveryPartner => 'FoodRecoveryPartner',
      _imvddp76.FoodRecoveryPartnerCategory => 'FoodRecoveryPartnerCategory',
      _io7eici4.FoodRecoveryPartnerOfferView => 'FoodRecoveryPartnerOfferView',
      _ilrz6r7t.FoodRecoveryPartnerView => 'FoodRecoveryPartnerView',
      _i6wyrr37.FoodRecoverySafetyAssessment => 'FoodRecoverySafetyAssessment',
      _itpyrcfp.FoodRecoveryUserReportView => 'FoodRecoveryUserReportView',
      _ixiyblaz.FoodRecoveryValidationException =>
        'FoodRecoveryValidationException',
      _i559d2qv.FoodRejectionReason => 'FoodRejectionReason',
      _ibxkbxbi.FoodRejectionReport => 'FoodRejectionReport',
      _iqqgj1rq.FoodRejectionReportStatus => 'FoodRejectionReportStatus',
      _i557mu6v.FoodType => 'FoodType',
      _ibbp6llk.FoodBridgeAccountRole => 'FoodBridgeAccountRole',
      _i2zuh26v.FoodBridgeAdminStatistics => 'FoodBridgeAdminStatistics',
      _i6umb8ap.FoodBridgeDeliveryNotification =>
        'FoodBridgeDeliveryNotification',
      _i55pi679.FoodBridgeImpactStatistics => 'FoodBridgeImpactStatistics',
      _i8wcud58.FoodBridgeLocationPrecision => 'FoodBridgeLocationPrecision',
      _i5db4mmh.FoodBridgeLocationSource => 'FoodBridgeLocationSource',
      _imb21v8y.FoodBridgeNgoReviewItem => 'FoodBridgeNgoReviewItem',
      _iw4jj2vn.FoodBridgeOrganizationType => 'FoodBridgeOrganizationType',
      _i974t0fb.FoodBridgeProfile => 'FoodBridgeProfile',
      _iao0rkq3.FoodBridgeProfileValidationException =>
        'FoodBridgeProfileValidationException',
      _i35rhc3b.FoodBridgeStatisticsException =>
        'FoodBridgeStatisticsException',
      _i087bi2s.FoodBridgeUserRole => 'FoodBridgeUserRole',
      _i6jid7dy.FoodBridgeVolunteerView => 'FoodBridgeVolunteerView',
      _ie85fh9m.NgoVerificationStatus => 'NgoVerificationStatus',
      _ioc1ynbb.RecipientFoodRequest => 'RecipientFoodRequest',
      _i7psr0pg.RecipientFoodRequestStatus => 'RecipientFoodRequestStatus',
      _ie599zrd.RecipientFoodRequestView => 'RecipientFoodRequestView',
      _i5ihfo3a.RecipientFoodValidationException =>
        'RecipientFoodValidationException',
      _iv22tn3e.VolunteerDeliveryRequestView => 'VolunteerDeliveryRequestView',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('foodbridge.', '');
    }

    switch (data) {
      case _i0rwqcbk.FoodCategory():
        return 'FoodCategory';
      case _iv3jph9f.FoodDonation():
        return 'FoodDonation';
      case _i0gvooj4.FoodDonationListing():
        return 'FoodDonationListing';
      case _iv33yjhl.FoodDonationRequestView():
        return 'FoodDonationRequestView';
      case _ia2y01g6.FoodDonationSortOrder():
        return 'FoodDonationSortOrder';
      case _id0ulct5.FoodDonationStatus():
        return 'FoodDonationStatus';
      case _iebg0v5e.FoodDonationValidationException():
        return 'FoodDonationValidationException';
      case _id217jds.FoodQuantityUnit():
        return 'FoodQuantityUnit';
      case _ihbrs98z.FoodRecoveryAdminAction():
        return 'FoodRecoveryAdminAction';
      case _ihv2mrze.FoodRecoveryAdminDecision():
        return 'FoodRecoveryAdminDecision';
      case _iuag23w2.FoodRecoveryAdminDecisionView():
        return 'FoodRecoveryAdminDecisionView';
      case _igryriyc.FoodRecoveryAdminOfferView():
        return 'FoodRecoveryAdminOfferView';
      case _iyga4ek1.FoodRecoveryAdminReportView():
        return 'FoodRecoveryAdminReportView';
      case _idehiqy7.FoodRecoveryCase():
        return 'FoodRecoveryCase';
      case _i4kc2uqc.FoodRecoveryCaseStatus():
        return 'FoodRecoveryCaseStatus';
      case _i1nqjc44.FoodRecoveryCaseView():
        return 'FoodRecoveryCaseView';
      case _iisdufp6.FoodRecoveryOffer():
        return 'FoodRecoveryOffer';
      case _icnsqikn.FoodRecoveryOfferStatus():
        return 'FoodRecoveryOfferStatus';
      case _i374e6il.FoodRecoveryOutcome():
        return 'FoodRecoveryOutcome';
      case _ieog39mo.FoodRecoveryPartner():
        return 'FoodRecoveryPartner';
      case _imvddp76.FoodRecoveryPartnerCategory():
        return 'FoodRecoveryPartnerCategory';
      case _io7eici4.FoodRecoveryPartnerOfferView():
        return 'FoodRecoveryPartnerOfferView';
      case _ilrz6r7t.FoodRecoveryPartnerView():
        return 'FoodRecoveryPartnerView';
      case _i6wyrr37.FoodRecoverySafetyAssessment():
        return 'FoodRecoverySafetyAssessment';
      case _itpyrcfp.FoodRecoveryUserReportView():
        return 'FoodRecoveryUserReportView';
      case _ixiyblaz.FoodRecoveryValidationException():
        return 'FoodRecoveryValidationException';
      case _i559d2qv.FoodRejectionReason():
        return 'FoodRejectionReason';
      case _ibxkbxbi.FoodRejectionReport():
        return 'FoodRejectionReport';
      case _iqqgj1rq.FoodRejectionReportStatus():
        return 'FoodRejectionReportStatus';
      case _i557mu6v.FoodType():
        return 'FoodType';
      case _ibbp6llk.FoodBridgeAccountRole():
        return 'FoodBridgeAccountRole';
      case _i2zuh26v.FoodBridgeAdminStatistics():
        return 'FoodBridgeAdminStatistics';
      case _i6umb8ap.FoodBridgeDeliveryNotification():
        return 'FoodBridgeDeliveryNotification';
      case _i55pi679.FoodBridgeImpactStatistics():
        return 'FoodBridgeImpactStatistics';
      case _i8wcud58.FoodBridgeLocationPrecision():
        return 'FoodBridgeLocationPrecision';
      case _i5db4mmh.FoodBridgeLocationSource():
        return 'FoodBridgeLocationSource';
      case _imb21v8y.FoodBridgeNgoReviewItem():
        return 'FoodBridgeNgoReviewItem';
      case _iw4jj2vn.FoodBridgeOrganizationType():
        return 'FoodBridgeOrganizationType';
      case _i974t0fb.FoodBridgeProfile():
        return 'FoodBridgeProfile';
      case _iao0rkq3.FoodBridgeProfileValidationException():
        return 'FoodBridgeProfileValidationException';
      case _i35rhc3b.FoodBridgeStatisticsException():
        return 'FoodBridgeStatisticsException';
      case _i087bi2s.FoodBridgeUserRole():
        return 'FoodBridgeUserRole';
      case _i6jid7dy.FoodBridgeVolunteerView():
        return 'FoodBridgeVolunteerView';
      case _ie85fh9m.NgoVerificationStatus():
        return 'NgoVerificationStatus';
      case _ioc1ynbb.RecipientFoodRequest():
        return 'RecipientFoodRequest';
      case _i7psr0pg.RecipientFoodRequestStatus():
        return 'RecipientFoodRequestStatus';
      case _ie599zrd.RecipientFoodRequestView():
        return 'RecipientFoodRequestView';
      case _i5ihfo3a.RecipientFoodValidationException():
        return 'RecipientFoodValidationException';
      case _iv22tn3e.VolunteerDeliveryRequestView():
        return 'VolunteerDeliveryRequestView';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'FoodCategory') {
      return deserialize<_i0rwqcbk.FoodCategory>(data['data']);
    }
    if (dataClassName == 'FoodDonation') {
      return deserialize<_iv3jph9f.FoodDonation>(data['data']);
    }
    if (dataClassName == 'FoodDonationListing') {
      return deserialize<_i0gvooj4.FoodDonationListing>(data['data']);
    }
    if (dataClassName == 'FoodDonationRequestView') {
      return deserialize<_iv33yjhl.FoodDonationRequestView>(data['data']);
    }
    if (dataClassName == 'FoodDonationSortOrder') {
      return deserialize<_ia2y01g6.FoodDonationSortOrder>(data['data']);
    }
    if (dataClassName == 'FoodDonationStatus') {
      return deserialize<_id0ulct5.FoodDonationStatus>(data['data']);
    }
    if (dataClassName == 'FoodDonationValidationException') {
      return deserialize<_iebg0v5e.FoodDonationValidationException>(
        data['data'],
      );
    }
    if (dataClassName == 'FoodQuantityUnit') {
      return deserialize<_id217jds.FoodQuantityUnit>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryAdminAction') {
      return deserialize<_ihbrs98z.FoodRecoveryAdminAction>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryAdminDecision') {
      return deserialize<_ihv2mrze.FoodRecoveryAdminDecision>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryAdminDecisionView') {
      return deserialize<_iuag23w2.FoodRecoveryAdminDecisionView>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryAdminOfferView') {
      return deserialize<_igryriyc.FoodRecoveryAdminOfferView>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryAdminReportView') {
      return deserialize<_iyga4ek1.FoodRecoveryAdminReportView>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryCase') {
      return deserialize<_idehiqy7.FoodRecoveryCase>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryCaseStatus') {
      return deserialize<_i4kc2uqc.FoodRecoveryCaseStatus>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryCaseView') {
      return deserialize<_i1nqjc44.FoodRecoveryCaseView>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryOffer') {
      return deserialize<_iisdufp6.FoodRecoveryOffer>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryOfferStatus') {
      return deserialize<_icnsqikn.FoodRecoveryOfferStatus>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryOutcome') {
      return deserialize<_i374e6il.FoodRecoveryOutcome>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryPartner') {
      return deserialize<_ieog39mo.FoodRecoveryPartner>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryPartnerCategory') {
      return deserialize<_imvddp76.FoodRecoveryPartnerCategory>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryPartnerOfferView') {
      return deserialize<_io7eici4.FoodRecoveryPartnerOfferView>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryPartnerView') {
      return deserialize<_ilrz6r7t.FoodRecoveryPartnerView>(data['data']);
    }
    if (dataClassName == 'FoodRecoverySafetyAssessment') {
      return deserialize<_i6wyrr37.FoodRecoverySafetyAssessment>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryUserReportView') {
      return deserialize<_itpyrcfp.FoodRecoveryUserReportView>(data['data']);
    }
    if (dataClassName == 'FoodRecoveryValidationException') {
      return deserialize<_ixiyblaz.FoodRecoveryValidationException>(
        data['data'],
      );
    }
    if (dataClassName == 'FoodRejectionReason') {
      return deserialize<_i559d2qv.FoodRejectionReason>(data['data']);
    }
    if (dataClassName == 'FoodRejectionReport') {
      return deserialize<_ibxkbxbi.FoodRejectionReport>(data['data']);
    }
    if (dataClassName == 'FoodRejectionReportStatus') {
      return deserialize<_iqqgj1rq.FoodRejectionReportStatus>(data['data']);
    }
    if (dataClassName == 'FoodType') {
      return deserialize<_i557mu6v.FoodType>(data['data']);
    }
    if (dataClassName == 'FoodBridgeAccountRole') {
      return deserialize<_ibbp6llk.FoodBridgeAccountRole>(data['data']);
    }
    if (dataClassName == 'FoodBridgeAdminStatistics') {
      return deserialize<_i2zuh26v.FoodBridgeAdminStatistics>(data['data']);
    }
    if (dataClassName == 'FoodBridgeDeliveryNotification') {
      return deserialize<_i6umb8ap.FoodBridgeDeliveryNotification>(
        data['data'],
      );
    }
    if (dataClassName == 'FoodBridgeImpactStatistics') {
      return deserialize<_i55pi679.FoodBridgeImpactStatistics>(data['data']);
    }
    if (dataClassName == 'FoodBridgeLocationPrecision') {
      return deserialize<_i8wcud58.FoodBridgeLocationPrecision>(data['data']);
    }
    if (dataClassName == 'FoodBridgeLocationSource') {
      return deserialize<_i5db4mmh.FoodBridgeLocationSource>(data['data']);
    }
    if (dataClassName == 'FoodBridgeNgoReviewItem') {
      return deserialize<_imb21v8y.FoodBridgeNgoReviewItem>(data['data']);
    }
    if (dataClassName == 'FoodBridgeOrganizationType') {
      return deserialize<_iw4jj2vn.FoodBridgeOrganizationType>(data['data']);
    }
    if (dataClassName == 'FoodBridgeProfile') {
      return deserialize<_i974t0fb.FoodBridgeProfile>(data['data']);
    }
    if (dataClassName == 'FoodBridgeProfileValidationException') {
      return deserialize<_iao0rkq3.FoodBridgeProfileValidationException>(
        data['data'],
      );
    }
    if (dataClassName == 'FoodBridgeStatisticsException') {
      return deserialize<_i35rhc3b.FoodBridgeStatisticsException>(data['data']);
    }
    if (dataClassName == 'FoodBridgeUserRole') {
      return deserialize<_i087bi2s.FoodBridgeUserRole>(data['data']);
    }
    if (dataClassName == 'FoodBridgeVolunteerView') {
      return deserialize<_i6jid7dy.FoodBridgeVolunteerView>(data['data']);
    }
    if (dataClassName == 'NgoVerificationStatus') {
      return deserialize<_ie85fh9m.NgoVerificationStatus>(data['data']);
    }
    if (dataClassName == 'RecipientFoodRequest') {
      return deserialize<_ioc1ynbb.RecipientFoodRequest>(data['data']);
    }
    if (dataClassName == 'RecipientFoodRequestStatus') {
      return deserialize<_i7psr0pg.RecipientFoodRequestStatus>(data['data']);
    }
    if (dataClassName == 'RecipientFoodRequestView') {
      return deserialize<_ie599zrd.RecipientFoodRequestView>(data['data']);
    }
    if (dataClassName == 'RecipientFoodValidationException') {
      return deserialize<_i5ihfo3a.RecipientFoodValidationException>(
        data['data'],
      );
    }
    if (dataClassName == 'VolunteerDeliveryRequestView') {
      return deserialize<_iv22tn3e.VolunteerDeliveryRequestView>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('foodbridge', this);
    _iacc.Protocol().registerHostProtocol('foodbridge', this);
  }

  @override
  String getModuleName() => 'foodbridge';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
