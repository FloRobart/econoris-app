/// Definition centralisee des routes de l'application.
class AppRoutes {
  AppRoutes._();

  /* Home */
  static const String home = '/';

  /* Auth */
  static const String login = '/login';
  static const String codeEntry = '/code_entry';

  /* Servers chosen by the user, instead of the default ones */
  static const String servers = '/servers';

  /* Profile */
  static const String profile = '/profile';

  /* Analysis of the expenses and the incomes by category */
  static const String analysis = '/analysis';

  /* Subscriptions */
  static const String subscriptions = '/subscriptions';

  /* Placeholder */
  static const String placeholder = '/placeholder';
}
