double normalizeFoodQuantity(double quantity) =>
    double.parse(quantity.toStringAsFixed(6));

double remainingFoodQuantity(double available, double allocated) {
  final remaining = normalizeFoodQuantity(available - allocated);
  return remaining <= 0 ? 0 : remaining;
}
