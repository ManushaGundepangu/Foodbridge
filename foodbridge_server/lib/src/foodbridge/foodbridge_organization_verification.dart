import '../generated/protocol.dart';

bool requiresOrganizationVerification(
  FoodBridgeAccountRole accountRole,
  FoodBridgeOrganizationType organizationType,
) {
  return switch ((accountRole, organizationType)) {
    (
      FoodBridgeAccountRole.recipient,
      FoodBridgeOrganizationType.ngo,
    ) ||
    (
      FoodBridgeAccountRole.donor,
      FoodBridgeOrganizationType.weddingFunctionHall,
    ) => true,
    _ => false,
  };
}
