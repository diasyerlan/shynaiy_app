// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get splashTagline => 'Настоящие моменты. Без фильтров.';

  @override
  String get onbSkip => 'Пропустить';

  @override
  String get onbNext => 'Далее';

  @override
  String get onbGetStarted => 'Начать';

  @override
  String get onbSlide1Title => 'Поймай момент';

  @override
  String get onbSlide1Sub =>
      'Делись своим миром в реальном времени — двойной снимок: фон и селфи в одно касание.';

  @override
  String get onbSlide2Title => 'Без фильтров, просто ты';

  @override
  String get onbSlide2Sub =>
      'Необработанные моменты. Друзья видят настоящего тебя каждый день.';

  @override
  String get onbSlide3Title => 'Будь в курсе';

  @override
  String get onbSlide3Sub =>
      'Смотри, что делают друзья прямо сейчас — не вчера, не на прошлой неделе.';

  @override
  String get authTagline => 'Настоящие моменты.\nБез фильтров.';

  @override
  String get authContinueApple => 'Войти через Apple';

  @override
  String get authContinueGoogle => 'Войти через Google';

  @override
  String get authOr => 'или';

  @override
  String get authContinueEmail => 'Войти через Email';

  @override
  String get authSignIn => 'Войти';

  @override
  String get authSignInPrompt => 'Введите email и пароль для продолжения.';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authPassword => 'Пароль';

  @override
  String get authContinue => 'Продолжить';

  @override
  String get authTerms =>
      'Продолжая, вы соглашаетесь с Условиями использования и Политикой конфиденциальности.';
}
