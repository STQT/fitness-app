import '../domain/models/coach_model.dart';

/// Coaches repository
/// Provides coaches data
class CoachesRepository {
  CoachesRepository._();

  static List<CoachModel> getCoaches() {
    return [
      const CoachModel(
        id: '1',
        name: 'Гаухар Жумагалиева',
        specialty: 'Тренер',
        rating: 5.0,
      ),
      const CoachModel(
        id: '2',
        name: 'Ару Жаркынбек',
        specialty: 'Тренер',
        rating: 5.0,
      ),
      const CoachModel(
        id: '3',
        name: 'Дильназ Жауынбай',
        specialty: 'Тренер',
        rating: 5.0,
      ),
      const CoachModel(
        id: '4',
        name: 'Динура Баймишева',
        specialty: 'Тренер',
        rating: 5.0,
      ),
      const CoachModel(
        id: '5',
        name: 'Айгерим Сагидуллина',
        specialty: 'Тренер',
        rating: 5.0,
      ),
      const CoachModel(
        id: '6',
        name: 'Айнур Темирова',
        specialty: 'Тренер',
        rating: 0.0,
      ),
    ];
  }
}

