import '../domain/models/class_model.dart';

/// Classes repository
/// Provides gym classes data
class ClassesRepository {
  ClassesRepository._();

  static List<ClassModel> getClasses() {
    return [
      const ClassModel(
        id: '1',
        title: 'AIR strong',
        time: '08:15-09:10',
        date: 'Сегодня',
        coachName: 'Роза Жалмагамбетова',
        coachRating: 5.0,
        availableSpots: 3,
        type: ClassType.airStrong,
        description: 'Чувствуете, что тело просит чего-то, что задействует все мышцы, но при этом приятно расслабляет?\n\nПопробуйте AIR strong - это уникальное сочетание силы, гибкости и баланса. Улучшается координация, включаются в работу самые глубокие мышцы.',
        benefits: [
          'Тренировка состоит из разминки, основной части силовой проработки и заключительного релакса.',
        ],
        contraindications: [
          'беременность',
          'болезни сердца',
          'высокое или низкое давление',
          'травмы головы',
        ],
        images: [],
      ),
      const ClassModel(
        id: '2',
        title: 'Здоровая спина',
        time: '09:30-10:25',
        date: 'Сегодня',
        coachName: 'Ару Жаркынбек',
        coachRating: 5.0,
        availableSpots: 5,
        type: ClassType.healthySpine,
        description: 'Специальная программа для укрепления мышц спины и улучшения осанки.',
        benefits: [
          'Укрепление мышц спины',
          'Улучшение осанки',
          'Снятие напряжения',
        ],
        contraindications: [
          'острые боли в спине',
          'грыжи в стадии обострения',
        ],
        images: [],
      ),
      const ClassModel(
        id: '3',
        title: 'Bootcamp (ягодицы & пресс)',
        time: '11:00-11:55',
        date: 'Сегодня',
        coachName: 'Мадина Каби',
        coachRating: 5.0,
        availableSpots: 8,
        type: ClassType.bootcamp,
        description: 'Интенсивная тренировка для проработки ягодиц и пресса.',
        benefits: [
          'Интенсивная проработка целевых зон',
          'Жиросжигание',
          'Укрепление мышц',
        ],
        contraindications: [
          'беременность',
          'проблемы с суставами',
        ],
        images: [],
      ),
      const ClassModel(
        id: '4',
        title: 'Stretching Mix',
        time: '12:00-12:55',
        date: 'Сегодня',
        coachName: 'Мадина Каби',
        coachRating: 5.0,
        availableSpots: 10,
        type: ClassType.stretching,
        description: 'Растяжка для развития гибкости и расслабления.',
        benefits: [
          'Развитие гибкости',
          'Расслабление мышц',
          'Улучшение подвижности',
        ],
        contraindications: [
          'травмы связок',
          'острые боли',
        ],
        images: [],
      ),
      const ClassModel(
        id: '5',
        title: 'Pilates MAT',
        time: '14:00-14:55',
        date: 'Сегодня',
        coachName: 'Гаухар Жумагалиева',
        coachRating: 5.0,
        availableSpots: 5,
        type: ClassType.pilates,
        description: 'Пилатес на коврике для укрепления всего тела.',
        benefits: [
          'Укрепление кора',
          'Улучшение баланса',
          'Развитие силы',
        ],
        contraindications: [
          'беременность',
          'острые боли',
        ],
        images: [],
      ),
    ];
  }

  static List<String> getClassTypes() {
    return [
      'Йога для беременных',
      'Хатха йога',
      'FLY Йога',
      'HIGH HEELS',
      'Восточные танцы',
      'Pilates MAT',
      'Stretching Mix',
    ];
  }

  static List<String> getTimeSlots() {
    return ['Утро', 'День', 'Вечер'];
  }

  static String getTimeSlotDescription(String slot) {
    switch (slot) {
      case 'Утро':
        return '7:00-12:00';
      case 'День':
        return '12:00-17:00';
      case 'Вечер':
        return '17:00-23:00';
      default:
        return '';
    }
  }
}

