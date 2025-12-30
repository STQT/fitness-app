/// Subscription model
/// Represents a gym subscription/membership
class SubscriptionModel {
  final String id;
  final String title;
  final String subtitle;
  final int price;
  final String duration;
  final int visits;
  final SubscriptionType type;

  const SubscriptionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.duration,
    required this.visits,
    required this.type,
  });
}

enum SubscriptionType {
  standard,
  highlighted,
  special,
}

