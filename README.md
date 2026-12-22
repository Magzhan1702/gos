# French Dessert Collector - короткая версия (UI + переходы), БЕЗ общих файлов

## Запуск
1. flutter create --org kz.worldskills --project-name a1xx .   (a1xx -> свой номер, например a101)
2. Заменить pubspec.yaml, папки lib/ и assets/ содержимым архива.
3. flutter pub get, затем flutter run
4. APK: flutter build apk --release

## Файлы lib/ (6 штук)
main.dart, home_page.dart, username_page.dart, game_page.dart, game_over_page.dart, rankings_page.dart

## Схема переходов
Home -> Username -> Game -> Game Over -> Rankings -> (Tap To Retry) -> Username
Game: Pause -> Continue / Restart (диалог) / Quit (диалог) -> Home

## Два перехода (всего!)
Navigator.push(context, MaterialPageRoute(builder: (_) => Страница()))             - открыть сверху
Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => Страница()))  - открыть вместо текущей

## Одинаковые куски на каждой странице (выучить один раз)
Фон:   Container(decoration: BoxDecoration(image: DecorationImage(image: AssetImage('assets/images/bg.jpg'), fit: BoxFit.cover)))
Земля: bottomNavigationBar: Image.asset('assets/images/bottom_bg.png', height: 28, fit: BoxFit.fill)
Кнопка: GestureDetector(onTap: ..., child: Container(decoration: BoxDecoration(image: ...title_bg.png), child: Text(...)))
