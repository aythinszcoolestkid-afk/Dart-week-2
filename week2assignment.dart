// DART-WEEK-2: Online Shopping Cart System

void main() {
  // Initial list of item prices in the cart
  List<double> prices = [5.99, 15.49, 25.00, 8.75, 40.00];

  print("Original Prices: \$${prices}");

  // 🔸 Anonymous Function to filter out items below $10
  List<double> filteredPrices = prices.where((price) => price >= 10).toList();
  print("Filtered Prices (>= \$10): \$${filteredPrices}");

  // 🔸 Higher-Order Function to apply discount
  List<double> discountedPrices = applyDiscount(filteredPrices, (price) {
    double discountRate = 0.10; // 10% discount
    return price - (price * discountRate);
  });
  print("Prices after 10% Discount: \$${discountedPrices}");

  // 🔸 Calculate total (with optional tax)
  double totalWithTax = calculateTotal(discountedPrices, taxRate: 0.08); // 8% tax
  print("Total after Tax: \$${totalWithTax.toStringAsFixed(2)}");

  // 🔸 Recursive Function for factorial-based special discount
  int itemCount = discountedPrices.length;
  int factorialDiscountPercent = calculateFactorialDiscount(itemCount);
  print("Factorial Discount (${itemCount}!): $factorialDiscountPercent%");

  // Apply factorial discount to total
  double finalTotal = totalWithTax - (totalWithTax * (factorialDiscountPercent / 100));
  print("Final Total after Factorial Discount: \$${finalTotal.toStringAsFixed(2)}");
}

/// 🔹 Standard Function
/// Calculates the total price of items with optional tax.
double calculateTotal(List<double> prices, {double taxRate = 0.0}) {
  double subtotal = prices.reduce((a, b) => a + b);
  double tax = subtotal * taxRate;
  return subtotal + tax;
}

/// 🔹 Higher-Order Function
/// Applies a discount function to each item in the list.
List<double> applyDiscount(List<double> prices, double Function(double) discountFunction) {
  return prices.map(discountFunction).toList();
}

/// 🔹 Recursive Function
/// Calculates the factorial discount percentage (e.g., 4! = 24%).
int calculateFactorialDiscount(int n) {
  if (n <= 1) return 1;
  return n * calculateFactorialDiscount(n - 1);
}
