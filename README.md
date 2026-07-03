# flutter_janner (Split Expenses)

Flutter app for splitting shared expenses among a fixed group of people. Anyone logs an expense with who paid; app tallies each person's balance against the even split of the total.

## Tech stack

- **Flutter** / Dart (SDK `^3.12.1`)
- **flutter_riverpod** `^2.6.1` — state management
- **go_router** `^16.2.1` — routing/navigation
- **intl** `^0.20.2` — formatting (currency)
- **cupertino_icons** `^1.0.8` — iOS-style icons
- **flutter_lints** `^6.0.0` (dev) — lint rules

## Project structure

```
lib/
  main.dart                       # entry point, wraps app in ProviderScope
  app.dart                        # SplitExpensesApp (MaterialApp.router)
  core/
    router/app_router.dart        # GoRouter routes: "/" and "/add"
    constants/people.dart         # fixed list of participants (Ana, Carlos, Juan, María)
    utils/currency_formatter.dart # currency formatting helper
  features/
    expenses/
      models/expense.dart         # Expense model (id, title, amount, paidBy)
      providers/expense_provider.dart # Riverpod Notifier holding List<Expense>
      services/balance_calculator.dart # computes per-person balance vs. even split
      screens/
        expenses_page.dart        # home: balances + expense list, FAB to add
        add_expense_page.dart     # form: title, amount, who paid
      widgets/
        balance_card.dart
        expense_tile.dart
        empty_state.dart

test/
  widget_test.dart

android/, ios/                    # platform runner projects
```

Routing: `/` → `ExpensesPage` (list + balances), `/add` → `AddExpensePage` (form to add an expense).

State: `expenseProvider` (`NotifierProvider<ExpenseNotifier, List<Expense>>`) holds all expenses in memory — no persistence yet. `BalanceCalculator` splits the total evenly across everyone in `core/constants/people.dart` and returns each person's balance (amount paid minus their even share).

## Getting started

Requires the Flutter SDK installed and on `PATH`.

```bash
flutter pub get        # install dependencies
flutter run             # run on a connected device/emulator
```

Other useful commands:

```bash
flutter analyze                          # static analysis
flutter test                             # run all tests
flutter test test/widget_test.dart       # run a single test file
flutter build apk|ios|windows|...        # platform build
```

Para esta aplicación elegí Riverpod porque el proyecto es pequeño y solo necesita compartir el estado de la lista de gastos entre dos pantallas. Me pareció una opción más simple y con menos configuración que BLoC, pero lo suficientemente escalable si la aplicación creciera en el futuro. También decidí mantener el estado del formulario como estado local, ya que solo se utiliza mientras el usuario está ingresando la información. En cuanto al cálculo del balance, preferí separarlo en una clase independiente para no mezclar la lógica de negocio con la interfaz. De esta forma la pantalla solo se encarga de mostrar la información y el cálculo queda centralizado, haciendo el código más limpio, fácil de mantener y reutilizable.
