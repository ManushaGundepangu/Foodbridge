// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:foodbridge_client/foodbridge_client.dart'
    show FoodBridgeUserRole;

enum FoodBridgeDestinationPage {
  home,
  donateFood,
  findFood,
  recoveryOffers,
  deliveries,
  impact,
  profile,
  admin,
}

class FoodBridgeDestination {
  const FoodBridgeDestination(
    this.label,
    this.icon,
    this.selectedIcon,
    this.page,
  );

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final FoodBridgeDestinationPage page;
}

List<FoodBridgeDestination> foodBridgeDestinationsForRole(
  FoodBridgeUserRole role,
) {
  const impact = FoodBridgeDestination(
    'Impact',
    Icons.eco_outlined,
    Icons.eco,
    FoodBridgeDestinationPage.impact,
  );
  const profile = FoodBridgeDestination(
    'Profile',
    Icons.person_outline,
    Icons.person,
    FoodBridgeDestinationPage.profile,
  );

  return switch (role) {
    FoodBridgeUserRole.donor => [
      const FoodBridgeDestination(
        'Home',
        Icons.home_outlined,
        Icons.home,
        FoodBridgeDestinationPage.home,
      ),
      const FoodBridgeDestination(
        'Donate Food',
        Icons.volunteer_activism_outlined,
        Icons.volunteer_activism,
        FoodBridgeDestinationPage.donateFood,
      ),
      impact,
      profile,
    ],
    FoodBridgeUserRole.recipient => [
      const FoodBridgeDestination(
        'Home',
        Icons.home_outlined,
        Icons.home,
        FoodBridgeDestinationPage.home,
      ),
      const FoodBridgeDestination(
        'Find Food',
        Icons.search_outlined,
        Icons.search,
        FoodBridgeDestinationPage.findFood,
      ),
      impact,
      profile,
    ],
    FoodBridgeUserRole.volunteer => [
      const FoodBridgeDestination(
        'Home',
        Icons.home_outlined,
        Icons.home,
        FoodBridgeDestinationPage.home,
      ),
      const FoodBridgeDestination(
        'Deliveries',
        Icons.local_shipping_outlined,
        Icons.local_shipping,
        FoodBridgeDestinationPage.deliveries,
      ),
      impact,
      profile,
    ],
    FoodBridgeUserRole.partner => [
      const FoodBridgeDestination(
        'Home',
        Icons.home_outlined,
        Icons.home,
        FoodBridgeDestinationPage.home,
      ),
      const FoodBridgeDestination(
        'Recovery offers',
        Icons.recycling_outlined,
        Icons.recycling,
        FoodBridgeDestinationPage.recoveryOffers,
      ),
      impact,
      profile,
    ],
    FoodBridgeUserRole.admin => [
      const FoodBridgeDestination(
        'Admin',
        Icons.admin_panel_settings_outlined,
        Icons.admin_panel_settings,
        FoodBridgeDestinationPage.admin,
      ),
      profile,
    ],
  };
}
