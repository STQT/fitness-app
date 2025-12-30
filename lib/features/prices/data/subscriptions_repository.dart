import '../domain/models/subscription_model.dart';

/// Subscriptions repository
/// Provides subscription data following Repository pattern
class SubscriptionsRepository {
  SubscriptionsRepository._();

  static List<SubscriptionModel> getSubscriptions() {
    return [
      const SubscriptionModel(
        id: '1',
        title: 'Старт к себе (1 направлен...',
        subtitle: '12 посещений',
        price: 28800,
        duration: '1 месяц',
        visits: 12,
        type: SubscriptionType.standard,
      ),
      const SubscriptionModel(
        id: '2',
        title: 'Старт к себе (все направл...',
        subtitle: '12 посещений',
        price: 36600,
        duration: '1 месяц',
        visits: 12,
        type: SubscriptionType.standard,
      ),
      const SubscriptionModel(
        id: '3',
        title: 'Детский абонемент 12 зан...',
        subtitle: '12 посещений',
        price: 29800,
        duration: '1 месяц',
        visits: 12,
        type: SubscriptionType.highlighted,
      ),
    ];
  }

  static List<String> getCategories() {
    return [
      'Абонементы',
      'Beauty услуги',
      'Аренда',
      'Инд...',
    ];
  }
}

