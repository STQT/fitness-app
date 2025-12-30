import 'package:flutter/material.dart';
import '../domain/models/onboarding_page_model.dart';
import '../presentation/widgets/illustrations/notifications_illustration.dart';
import '../presentation/widgets/illustrations/profile_illustration.dart';
import '../presentation/widgets/illustrations/schedule_illustration.dart';
import '../presentation/widgets/illustrations/shop_illustration.dart';
import '../presentation/widgets/illustrations/certificates_illustration.dart';

/// Onboarding data repository
/// Implements Repository pattern and Dependency Inversion Principle
class OnboardingData {
  OnboardingData._();

  static List<OnboardingPageModel> get pages => [
        OnboardingPageModel(
          title: 'Уведомления',
          description:
              'Получай напоминания о предстоящих тренировках и информацию о записях и покупках',
          icon: Icons.notifications_outlined,
          illustration: const NotificationsIllustration(),
        ),
        OnboardingPageModel(
          title: 'Личный кабинет',
          description:
              'Удобно и понятно — все покупки и записи в одном месте',
          icon: Icons.person_outline,
          illustration: const ProfileIllustration(),
        ),
        OnboardingPageModel(
          title: 'Расписание',
          description:
              'Всегда актуальное расписание занятий и возможность онлайн-записи',
          icon: Icons.calendar_today_outlined,
          illustration: const ScheduleIllustration(),
        ),
        OnboardingPageModel(
          title: 'Магазин',
          description:
              'Все услуги, абонементы, оплата по подписке и подарочные сертификаты',
          icon: Icons.shopping_bag_outlined,
          illustration: const ShopIllustration(),
        ),
        OnboardingPageModel(
          title: 'Сертификаты',
          description:
              'Собери свой дизайн и отправляй подарочный сертификат онлайн себе или другу',
          icon: Icons.card_giftcard_outlined,
          illustration: const CertificatesIllustration(),
        ),
      ];
}

