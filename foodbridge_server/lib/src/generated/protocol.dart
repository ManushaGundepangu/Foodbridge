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
import 'package:foodbridge_server/src/generated/foodbridge/food_donation.dart'
    as _izoc9zk2;
import 'package:foodbridge_server/src/generated/foodbridge/food_donation_listing.dart'
    as _iahto1wu;
import 'package:foodbridge_server/src/generated/foodbridge/food_donation_request_view.dart'
    as _ioggbfbf;
import 'package:foodbridge_server/src/generated/foodbridge/food_recovery_admin_report_view.dart'
    as _iplkerqe;
import 'package:foodbridge_server/src/generated/foodbridge/food_recovery_case_view.dart'
    as _iin9pw9g;
import 'package:foodbridge_server/src/generated/foodbridge/food_recovery_partner_offer_view.dart'
    as _ifl7bxog;
import 'package:foodbridge_server/src/generated/foodbridge/food_recovery_partner_view.dart'
    as _i26rh4hv;
import 'package:foodbridge_server/src/generated/foodbridge/food_recovery_user_report_view.dart'
    as _ihy8husj;
import 'package:foodbridge_server/src/generated/foodbridge/foodbridge_ngo_review_item.dart'
    as _ipmmos30;
import 'package:foodbridge_server/src/generated/foodbridge/foodbridge_volunteer_view.dart'
    as _ivs18x9u;
import 'package:foodbridge_server/src/generated/foodbridge/recipient_food_request_view.dart'
    as _i4nybqjd;
import 'package:foodbridge_server/src/generated/foodbridge/volunteer_delivery_request_view.dart'
    as _iopdao10;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i0rwqcbk.FoodCategory>,
          _is.getType<_iv3jph9f.FoodDonation>,
          _is.getType<_i0gvooj4.FoodDonationListing>,
          _is.getType<_iv33yjhl.FoodDonationRequestView>,
          _is.getType<_ia2y01g6.FoodDonationSortOrder>,
          _is.getType<_id0ulct5.FoodDonationStatus>,
          _is.getType<_iebg0v5e.FoodDonationValidationException>,
          _is.getType<_id217jds.FoodQuantityUnit>,
          _is.getType<_ihbrs98z.FoodRecoveryAdminAction>,
          _is.getType<_ihv2mrze.FoodRecoveryAdminDecision>,
          _is.getType<_iuag23w2.FoodRecoveryAdminDecisionView>,
          _is.getType<_igryriyc.FoodRecoveryAdminOfferView>,
          _is.getType<_iyga4ek1.FoodRecoveryAdminReportView>,
          _is.getType<_idehiqy7.FoodRecoveryCase>,
          _is.getType<_i4kc2uqc.FoodRecoveryCaseStatus>,
          _is.getType<_i1nqjc44.FoodRecoveryCaseView>,
          _is.getType<_iisdufp6.FoodRecoveryOffer>,
          _is.getType<_icnsqikn.FoodRecoveryOfferStatus>,
          _is.getType<_i374e6il.FoodRecoveryOutcome>,
          _is.getType<_ieog39mo.FoodRecoveryPartner>,
          _is.getType<_imvddp76.FoodRecoveryPartnerCategory>,
          _is.getType<_io7eici4.FoodRecoveryPartnerOfferView>,
          _is.getType<_ilrz6r7t.FoodRecoveryPartnerView>,
          _is.getType<_i6wyrr37.FoodRecoverySafetyAssessment>,
          _is.getType<_itpyrcfp.FoodRecoveryUserReportView>,
          _is.getType<_ixiyblaz.FoodRecoveryValidationException>,
          _is.getType<_i559d2qv.FoodRejectionReason>,
          _is.getType<_ibxkbxbi.FoodRejectionReport>,
          _is.getType<_iqqgj1rq.FoodRejectionReportStatus>,
          _is.getType<_i557mu6v.FoodType>,
          _is.getType<_ibbp6llk.FoodBridgeAccountRole>,
          _is.getType<_i2zuh26v.FoodBridgeAdminStatistics>,
          _is.getType<_i6umb8ap.FoodBridgeDeliveryNotification>,
          _is.getType<_i55pi679.FoodBridgeImpactStatistics>,
          _is.getType<_i8wcud58.FoodBridgeLocationPrecision>,
          _is.getType<_i5db4mmh.FoodBridgeLocationSource>,
          _is.getType<_imb21v8y.FoodBridgeNgoReviewItem>,
          _is.getType<_iw4jj2vn.FoodBridgeOrganizationType>,
          _is.getType<_i974t0fb.FoodBridgeProfile>,
          _is.getType<_iao0rkq3.FoodBridgeProfileValidationException>,
          _is.getType<_i35rhc3b.FoodBridgeStatisticsException>,
          _is.getType<_i087bi2s.FoodBridgeUserRole>,
          _is.getType<_i6jid7dy.FoodBridgeVolunteerView>,
          _is.getType<_ie85fh9m.NgoVerificationStatus>,
          _is.getType<_ioc1ynbb.RecipientFoodRequest>,
          _is.getType<_i7psr0pg.RecipientFoodRequestStatus>,
          _is.getType<_ie599zrd.RecipientFoodRequestView>,
          _is.getType<_i5ihfo3a.RecipientFoodValidationException>,
          _is.getType<_iv22tn3e.VolunteerDeliveryRequestView>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i0rwqcbk.FoodCategory?>,
          _is.getType<_iv3jph9f.FoodDonation?>,
          _is.getType<_i0gvooj4.FoodDonationListing?>,
          _is.getType<_iv33yjhl.FoodDonationRequestView?>,
          _is.getType<_ia2y01g6.FoodDonationSortOrder?>,
          _is.getType<_id0ulct5.FoodDonationStatus?>,
          _is.getType<_iebg0v5e.FoodDonationValidationException?>,
          _is.getType<_id217jds.FoodQuantityUnit?>,
          _is.getType<_ihbrs98z.FoodRecoveryAdminAction?>,
          _is.getType<_ihv2mrze.FoodRecoveryAdminDecision?>,
          _is.getType<_iuag23w2.FoodRecoveryAdminDecisionView?>,
          _is.getType<_igryriyc.FoodRecoveryAdminOfferView?>,
          _is.getType<_iyga4ek1.FoodRecoveryAdminReportView?>,
          _is.getType<_idehiqy7.FoodRecoveryCase?>,
          _is.getType<_i4kc2uqc.FoodRecoveryCaseStatus?>,
          _is.getType<_i1nqjc44.FoodRecoveryCaseView?>,
          _is.getType<_iisdufp6.FoodRecoveryOffer?>,
          _is.getType<_icnsqikn.FoodRecoveryOfferStatus?>,
          _is.getType<_i374e6il.FoodRecoveryOutcome?>,
          _is.getType<_ieog39mo.FoodRecoveryPartner?>,
          _is.getType<_imvddp76.FoodRecoveryPartnerCategory?>,
          _is.getType<_io7eici4.FoodRecoveryPartnerOfferView?>,
          _is.getType<_ilrz6r7t.FoodRecoveryPartnerView?>,
          _is.getType<_i6wyrr37.FoodRecoverySafetyAssessment?>,
          _is.getType<_itpyrcfp.FoodRecoveryUserReportView?>,
          _is.getType<_ixiyblaz.FoodRecoveryValidationException?>,
          _is.getType<_i559d2qv.FoodRejectionReason?>,
          _is.getType<_ibxkbxbi.FoodRejectionReport?>,
          _is.getType<_iqqgj1rq.FoodRejectionReportStatus?>,
          _is.getType<_i557mu6v.FoodType?>,
          _is.getType<_ibbp6llk.FoodBridgeAccountRole?>,
          _is.getType<_i2zuh26v.FoodBridgeAdminStatistics?>,
          _is.getType<_i6umb8ap.FoodBridgeDeliveryNotification?>,
          _is.getType<_i55pi679.FoodBridgeImpactStatistics?>,
          _is.getType<_i8wcud58.FoodBridgeLocationPrecision?>,
          _is.getType<_i5db4mmh.FoodBridgeLocationSource?>,
          _is.getType<_imb21v8y.FoodBridgeNgoReviewItem?>,
          _is.getType<_iw4jj2vn.FoodBridgeOrganizationType?>,
          _is.getType<_i974t0fb.FoodBridgeProfile?>,
          _is.getType<_iao0rkq3.FoodBridgeProfileValidationException?>,
          _is.getType<_i35rhc3b.FoodBridgeStatisticsException?>,
          _is.getType<_i087bi2s.FoodBridgeUserRole?>,
          _is.getType<_i6jid7dy.FoodBridgeVolunteerView?>,
          _is.getType<_ie85fh9m.NgoVerificationStatus?>,
          _is.getType<_ioc1ynbb.RecipientFoodRequest?>,
          _is.getType<_i7psr0pg.RecipientFoodRequestStatus?>,
          _is.getType<_ie599zrd.RecipientFoodRequestView?>,
          _is.getType<_i5ihfo3a.RecipientFoodValidationException?>,
          _is.getType<_iv22tn3e.VolunteerDeliveryRequestView?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<List<_iuag23w2.FoodRecoveryAdminDecisionView>>,
          _is.getType<List<_igryriyc.FoodRecoveryAdminOfferView>>,
          _is.getType<List<_izoc9zk2.FoodDonation>>,
          _is.getType<List<_ioggbfbf.FoodDonationRequestView>>,
          _is.getType<List<_ivs18x9u.FoodBridgeVolunteerView>>,
          _is.getType<List<_iopdao10.VolunteerDeliveryRequestView>>,
          _is.getType<List<_iplkerqe.FoodRecoveryAdminReportView>>,
          _is.getType<List<_i26rh4hv.FoodRecoveryPartnerView>>,
          _is.getType<List<int>>,
          _is.getType<List<_iin9pw9g.FoodRecoveryCaseView>>,
          _is.getType<List<_ihy8husj.FoodRecoveryUserReportView>>,
          _is.getType<List<_ifl7bxog.FoodRecoveryPartnerOfferView>>,
          _is.getType<List<_ipmmos30.FoodBridgeNgoReviewItem>>,
          _is.getType<List<_iahto1wu.FoodDonationListing>>,
          _is.getType<List<_i4nybqjd.RecipientFoodRequestView>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'food_donation',
      dartName: 'FoodDonation',
      schema: 'public',
      module: 'foodbridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'donorProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'foodName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodCategory',
        ),
        _isp.ColumnDefinition(
          name: 'foodType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodType',
        ),
        _isp.ColumnDefinition(
          name: 'quantity',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'remainingQuantity',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'quantityUnit',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodQuantityUnit',
        ),
        _isp.ColumnDefinition(
          name: 'peopleServed',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'preparationAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'pickupAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupInstructions',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'safetyDeclarationAccepted',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodDonationStatus',
          columnDefault: '\'available\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'food_donation_fk_0',
          columns: ['donorProfileId'],
          referenceTable: 'foodbridge_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'food_donation_donor_profile_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'donorProfileId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'food_recovery_admin_decision',
      dartName: 'FoodRecoveryAdminDecision',
      schema: 'public',
      module: 'foodbridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'reportId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'recoveryCaseId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'partnerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'adminAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodRecoveryAdminAction',
        ),
        _isp.ColumnDefinition(
          name: 'decision',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'food_recovery_admin_decision_fk_0',
          columns: ['reportId'],
          referenceTable: 'food_rejection_report',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'food_recovery_admin_decision_fk_1',
          columns: ['recoveryCaseId'],
          referenceTable: 'food_recovery_case',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'food_recovery_admin_decision_fk_2',
          columns: ['partnerId'],
          referenceTable: 'food_recovery_partner',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'food_recovery_admin_decision_report_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reportId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'food_recovery_admin_decision_case_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recoveryCaseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'food_recovery_case',
      dartName: 'FoodRecoveryCase',
      schema: 'public',
      module: 'foodbridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'reportId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'quantity',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'quantityUnit',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodQuantityUnit',
        ),
        _isp.ColumnDefinition(
          name: 'safetyAssessment',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodRecoverySafetyAssessment',
        ),
        _isp.ColumnDefinition(
          name: 'suitabilityNotes',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'collectionAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'collectionInstructions',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodRecoveryCaseStatus',
          columnDefault: '\'awaitingOffers\'',
        ),
        _isp.ColumnDefinition(
          name: 'finalOutcome',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:FoodRecoveryOutcome?',
        ),
        _isp.ColumnDefinition(
          name: 'finalOutcomeNotes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdByAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'food_recovery_case_fk_0',
          columns: ['reportId'],
          referenceTable: 'food_rejection_report',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'food_recovery_case_report_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reportId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'food_recovery_offer',
      dartName: 'FoodRecoveryOffer',
      schema: 'public',
      module: 'foodbridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'recoveryCaseId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'partnerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodRecoveryOfferStatus',
          columnDefault: '\'offered\'',
        ),
        _isp.ColumnDefinition(
          name: 'response',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'offeredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'respondedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'collectedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'collectionNotes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'food_recovery_offer_fk_0',
          columns: ['recoveryCaseId'],
          referenceTable: 'food_recovery_case',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'food_recovery_offer_fk_1',
          columns: ['partnerId'],
          referenceTable: 'food_recovery_partner',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'food_recovery_offer_case_partner_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recoveryCaseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'partnerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'food_recovery_offer_partner_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'partnerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'food_recovery_partner',
      dartName: 'FoodRecoveryPartner',
      schema: 'public',
      module: 'foodbridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'profileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodRecoveryPartnerCategory',
        ),
        _isp.ColumnDefinition(
          name: 'isVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedByAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'food_recovery_partner_fk_0',
          columns: ['profileId'],
          referenceTable: 'foodbridge_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'food_recovery_partner_profile_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'profileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'food_recovery_partner_category_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isVerified',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'food_rejection_report',
      dartName: 'FoodRejectionReport',
      schema: 'public',
      module: 'foodbridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'recipientFoodRequestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'donationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'recipientProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodRejectionReason',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'photoReference',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodRejectionReportStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'food_rejection_report_fk_0',
          columns: ['recipientFoodRequestId'],
          referenceTable: 'recipient_food_request',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'food_rejection_report_fk_1',
          columns: ['donationId'],
          referenceTable: 'food_donation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'food_rejection_report_fk_2',
          columns: ['recipientProfileId'],
          referenceTable: 'foodbridge_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'food_rejection_report_request_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientFoodRequestId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'food_rejection_report_donation_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'donationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'foodbridge_profile',
      dartName: 'FoodBridgeProfile',
      schema: 'public',
      module: 'foodbridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'phoneNumber',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'accountRole',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodBridgeAccountRole',
        ),
        _isp.ColumnDefinition(
          name: 'organizationName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organizationType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodBridgeOrganizationType',
        ),
        _isp.ColumnDefinition(
          name: 'address',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'city',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'postalCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'shareLocationForMatching',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'locationLatitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'locationLongitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'locationSource',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:FoodBridgeLocationSource?',
        ),
        _isp.ColumnDefinition(
          name: 'locationPrecision',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:FoodBridgeLocationPrecision?',
        ),
        _isp.ColumnDefinition(
          name: 'locationUpdatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'ngoVerificationStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:NgoVerificationStatus',
          columnDefault: '\'notApplicable\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'foodbridge_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'foodbridge_profile_auth_user_id_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'recipient_food_request',
      dartName: 'RecipientFoodRequest',
      schema: 'public',
      module: 'foodbridge',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'donationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'recipientProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'assignedVolunteerProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'requestedQuantity',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'quantityUnit',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FoodQuantityUnit',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RecipientFoodRequestStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryOtp',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryOtpAttempts',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'pendingRequestKey',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'recipient_food_request_fk_0',
          columns: ['donationId'],
          referenceTable: 'food_donation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recipient_food_request_fk_1',
          columns: ['recipientProfileId'],
          referenceTable: 'foodbridge_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recipient_food_request_fk_2',
          columns: ['assignedVolunteerProfileId'],
          referenceTable: 'foodbridge_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'recipient_food_request__deliveryOtp__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryOtp',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'recipient_food_request__pendingRequestKey__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'pendingRequestKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'recipient_food_request_recipient_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientProfileId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'recipient_food_request_donation_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'donationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_i0rwqcbk.FoodCategory?>()) {
      return (data != null ? _i0rwqcbk.FoodCategory.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iv3jph9f.FoodDonation?>()) {
      return (data != null ? _iv3jph9f.FoodDonation.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0gvooj4.FoodDonationListing?>()) {
      return (data != null
              ? _i0gvooj4.FoodDonationListing.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iv33yjhl.FoodDonationRequestView?>()) {
      return (data != null
              ? _iv33yjhl.FoodDonationRequestView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ia2y01g6.FoodDonationSortOrder?>()) {
      return (data != null
              ? _ia2y01g6.FoodDonationSortOrder.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_id0ulct5.FoodDonationStatus?>()) {
      return (data != null ? _id0ulct5.FoodDonationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iebg0v5e.FoodDonationValidationException?>()) {
      return (data != null
              ? _iebg0v5e.FoodDonationValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_id217jds.FoodQuantityUnit?>()) {
      return (data != null ? _id217jds.FoodQuantityUnit.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihbrs98z.FoodRecoveryAdminAction?>()) {
      return (data != null
              ? _ihbrs98z.FoodRecoveryAdminAction.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihv2mrze.FoodRecoveryAdminDecision?>()) {
      return (data != null
              ? _ihv2mrze.FoodRecoveryAdminDecision.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iuag23w2.FoodRecoveryAdminDecisionView?>()) {
      return (data != null
              ? _iuag23w2.FoodRecoveryAdminDecisionView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_igryriyc.FoodRecoveryAdminOfferView?>()) {
      return (data != null
              ? _igryriyc.FoodRecoveryAdminOfferView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iyga4ek1.FoodRecoveryAdminReportView?>()) {
      return (data != null
              ? _iyga4ek1.FoodRecoveryAdminReportView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idehiqy7.FoodRecoveryCase?>()) {
      return (data != null ? _idehiqy7.FoodRecoveryCase.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4kc2uqc.FoodRecoveryCaseStatus?>()) {
      return (data != null
              ? _i4kc2uqc.FoodRecoveryCaseStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i1nqjc44.FoodRecoveryCaseView?>()) {
      return (data != null
              ? _i1nqjc44.FoodRecoveryCaseView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iisdufp6.FoodRecoveryOffer?>()) {
      return (data != null ? _iisdufp6.FoodRecoveryOffer.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icnsqikn.FoodRecoveryOfferStatus?>()) {
      return (data != null
              ? _icnsqikn.FoodRecoveryOfferStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i374e6il.FoodRecoveryOutcome?>()) {
      return (data != null
              ? _i374e6il.FoodRecoveryOutcome.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ieog39mo.FoodRecoveryPartner?>()) {
      return (data != null
              ? _ieog39mo.FoodRecoveryPartner.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_imvddp76.FoodRecoveryPartnerCategory?>()) {
      return (data != null
              ? _imvddp76.FoodRecoveryPartnerCategory.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_io7eici4.FoodRecoveryPartnerOfferView?>()) {
      return (data != null
              ? _io7eici4.FoodRecoveryPartnerOfferView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ilrz6r7t.FoodRecoveryPartnerView?>()) {
      return (data != null
              ? _ilrz6r7t.FoodRecoveryPartnerView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6wyrr37.FoodRecoverySafetyAssessment?>()) {
      return (data != null
              ? _i6wyrr37.FoodRecoverySafetyAssessment.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itpyrcfp.FoodRecoveryUserReportView?>()) {
      return (data != null
              ? _itpyrcfp.FoodRecoveryUserReportView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixiyblaz.FoodRecoveryValidationException?>()) {
      return (data != null
              ? _ixiyblaz.FoodRecoveryValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i559d2qv.FoodRejectionReason?>()) {
      return (data != null
              ? _i559d2qv.FoodRejectionReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibxkbxbi.FoodRejectionReport?>()) {
      return (data != null
              ? _ibxkbxbi.FoodRejectionReport.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqqgj1rq.FoodRejectionReportStatus?>()) {
      return (data != null
              ? _iqqgj1rq.FoodRejectionReportStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i557mu6v.FoodType?>()) {
      return (data != null ? _i557mu6v.FoodType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibbp6llk.FoodBridgeAccountRole?>()) {
      return (data != null
              ? _ibbp6llk.FoodBridgeAccountRole.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2zuh26v.FoodBridgeAdminStatistics?>()) {
      return (data != null
              ? _i2zuh26v.FoodBridgeAdminStatistics.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6umb8ap.FoodBridgeDeliveryNotification?>()) {
      return (data != null
              ? _i6umb8ap.FoodBridgeDeliveryNotification.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i55pi679.FoodBridgeImpactStatistics?>()) {
      return (data != null
              ? _i55pi679.FoodBridgeImpactStatistics.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8wcud58.FoodBridgeLocationPrecision?>()) {
      return (data != null
              ? _i8wcud58.FoodBridgeLocationPrecision.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i5db4mmh.FoodBridgeLocationSource?>()) {
      return (data != null
              ? _i5db4mmh.FoodBridgeLocationSource.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_imb21v8y.FoodBridgeNgoReviewItem?>()) {
      return (data != null
              ? _imb21v8y.FoodBridgeNgoReviewItem.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iw4jj2vn.FoodBridgeOrganizationType?>()) {
      return (data != null
              ? _iw4jj2vn.FoodBridgeOrganizationType.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i974t0fb.FoodBridgeProfile?>()) {
      return (data != null ? _i974t0fb.FoodBridgeProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iao0rkq3.FoodBridgeProfileValidationException?>()) {
      return (data != null
              ? _iao0rkq3.FoodBridgeProfileValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i35rhc3b.FoodBridgeStatisticsException?>()) {
      return (data != null
              ? _i35rhc3b.FoodBridgeStatisticsException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i087bi2s.FoodBridgeUserRole?>()) {
      return (data != null ? _i087bi2s.FoodBridgeUserRole.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6jid7dy.FoodBridgeVolunteerView?>()) {
      return (data != null
              ? _i6jid7dy.FoodBridgeVolunteerView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ie85fh9m.NgoVerificationStatus?>()) {
      return (data != null
              ? _ie85fh9m.NgoVerificationStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ioc1ynbb.RecipientFoodRequest?>()) {
      return (data != null
              ? _ioc1ynbb.RecipientFoodRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7psr0pg.RecipientFoodRequestStatus?>()) {
      return (data != null
              ? _i7psr0pg.RecipientFoodRequestStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ie599zrd.RecipientFoodRequestView?>()) {
      return (data != null
              ? _ie599zrd.RecipientFoodRequestView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i5ihfo3a.RecipientFoodValidationException?>()) {
      return (data != null
              ? _i5ihfo3a.RecipientFoodValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iv22tn3e.VolunteerDeliveryRequestView?>()) {
      return (data != null
              ? _iv22tn3e.VolunteerDeliveryRequestView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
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
    if (t == List<_izoc9zk2.FoodDonation>) {
      return (data as List)
              .map((e) => deserialize<_izoc9zk2.FoodDonation>(e))
              .toList()
          as T;
    }
    if (t == List<_ioggbfbf.FoodDonationRequestView>) {
      return (data as List)
              .map((e) => deserialize<_ioggbfbf.FoodDonationRequestView>(e))
              .toList()
          as T;
    }
    if (t == List<_ivs18x9u.FoodBridgeVolunteerView>) {
      return (data as List)
              .map((e) => deserialize<_ivs18x9u.FoodBridgeVolunteerView>(e))
              .toList()
          as T;
    }
    if (t == List<_iopdao10.VolunteerDeliveryRequestView>) {
      return (data as List)
              .map(
                (e) => deserialize<_iopdao10.VolunteerDeliveryRequestView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_iplkerqe.FoodRecoveryAdminReportView>) {
      return (data as List)
              .map((e) => deserialize<_iplkerqe.FoodRecoveryAdminReportView>(e))
              .toList()
          as T;
    }
    if (t == List<_i26rh4hv.FoodRecoveryPartnerView>) {
      return (data as List)
              .map((e) => deserialize<_i26rh4hv.FoodRecoveryPartnerView>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_iin9pw9g.FoodRecoveryCaseView>) {
      return (data as List)
              .map((e) => deserialize<_iin9pw9g.FoodRecoveryCaseView>(e))
              .toList()
          as T;
    }
    if (t == List<_ihy8husj.FoodRecoveryUserReportView>) {
      return (data as List)
              .map((e) => deserialize<_ihy8husj.FoodRecoveryUserReportView>(e))
              .toList()
          as T;
    }
    if (t == List<_ifl7bxog.FoodRecoveryPartnerOfferView>) {
      return (data as List)
              .map(
                (e) => deserialize<_ifl7bxog.FoodRecoveryPartnerOfferView>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_ipmmos30.FoodBridgeNgoReviewItem>) {
      return (data as List)
              .map((e) => deserialize<_ipmmos30.FoodBridgeNgoReviewItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iahto1wu.FoodDonationListing>) {
      return (data as List)
              .map((e) => deserialize<_iahto1wu.FoodDonationListing>(e))
              .toList()
          as T;
    }
    if (t == List<_i4nybqjd.RecipientFoodRequestView>) {
      return (data as List)
              .map((e) => deserialize<_i4nybqjd.RecipientFoodRequestView>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('foodbridge', this);
    _iacs.Protocol().registerHostProtocol('foodbridge', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iv3jph9f.FoodDonation:
        return _iv3jph9f.FoodDonation.t;
      case _ihv2mrze.FoodRecoveryAdminDecision:
        return _ihv2mrze.FoodRecoveryAdminDecision.t;
      case _idehiqy7.FoodRecoveryCase:
        return _idehiqy7.FoodRecoveryCase.t;
      case _iisdufp6.FoodRecoveryOffer:
        return _iisdufp6.FoodRecoveryOffer.t;
      case _ieog39mo.FoodRecoveryPartner:
        return _ieog39mo.FoodRecoveryPartner.t;
      case _ibxkbxbi.FoodRejectionReport:
        return _ibxkbxbi.FoodRejectionReport.t;
      case _i974t0fb.FoodBridgeProfile:
        return _i974t0fb.FoodBridgeProfile.t;
      case _ioc1ynbb.RecipientFoodRequest:
        return _ioc1ynbb.RecipientFoodRequest.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
