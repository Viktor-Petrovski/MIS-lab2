# lab2 – Рецепти (TheMealDB)

Flutter апликација за рецепти што ги користи податоците од
[TheMealDB](https://www.themealdb.com/api.php).

## Што може

- **Категории** – картички со име, слика и краток опис за секоја категорија,
  со пребарување по име (`categories.php`).
- **Јадења од категорија** – grid со слика и име на секое јадење
  (`filter.php?c={category}`), со пребарување во избраната категорија
  (`search.php?s={query}`, резултатите се филтрираат по категорија).
- **Детален рецепт** – слика, име, категорија и потекло, состојки со мерки,
  инструкции и YouTube линк ако постои (`lookup.php?i={id}`).
- **Рандом рецепт на денот** – копче во AppBar на почетниот екран
  (`random.php`).

## Структура

```
lib/
├── main.dart            # MaterialApp и рутите: /, /meals, /details, /random
├── models/              # MealCategory, Meal, Ingredient (+ fromJson)
├── services/            # ApiService – сите повици кон TheMealDB
├── screens/             # home (категории), meals (јадења), details (рецепт)
└── widgets/             # картички, поле за пребарување, приказ на рецепт…
```

## Стартување

```
flutter pub get
flutter run
```
