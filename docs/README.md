# my_first_app

**Author:** Tantoh Perevet Chuye
**Course:** Introduction to Mobile Application Development
**Labs:** Lab 1 (From zero to a running app on Git) and Lab 2 (Dart and your first screens)
**Repository:** https://github.com/mrperevet/my_first_app

A Flutter app built step by step during the course. It started as the default counter app in Lab 1 and became a small profile-list app in Lab 2, using the widgets of Chapter 2.

## What the app does

- Shows a list of profile cards (avatar, name and role) in a `Scaffold` with an `AppBar`.
- Uses `ListView.builder` to build the cards from a list of data.
- Includes a static main screen for the team project, with a header, the profile list and an "About Our Project" card.

## How to run

1. Install Flutter and check it with `flutter doctor`.
2. Clone the repository:
   ```
   git clone https://github.com/mrperevet/my_first_app.git
   cd my_first_app
   ```
3. Get the packages: `flutter pub get`
4. Run the app in Chrome (lighter than an emulator): `flutter run -d chrome`
5. In the terminal, press **r** for hot reload and **q** to quit.

## Project structure

```
my_first_app/
├── lib/
│   └── main.dart        # MyApp, ProfileListPage, ProfileCard, AboutCard
├── docs/
│   ├── dart.md                # Lab 2 DartPad exercises 1 to 4 (code, output, explanation)
│   ├── overflow-error.png     # Lab 2 step 7 screenshot
│   ├── inspector.png          # Lab 2 step 8 screenshot
│   └── Lab2_Screenshots.pdf   # both screenshots in one PDF
└── README.md
```

## Lab 2: Dart and your first screens

| Step | Task | Where |
|---|---|---|
| 1 | `price` function with named and required parameters, three calls | `docs/dart.md` |
| 2 | `findTown` returning `String?`, printed safely with `??` | `docs/dart.md` |
| 3 | List of five prices with `where`, `map` and `fold` | `docs/dart.md` |
| 4 | `Product` class (`const` constructor, getter, `describe()`) and an `async` function | `docs/dart.md` |
| 5 | `ProfileCard` typed in `my_first_app`, seed colour changed | `lib/main.dart` |
| 6 | List of three items with `ListView.builder` in a `Scaffold` with an `AppBar` | `lib/main.dart` |
| 7 | Row overflow caused on purpose, then fixed with `Expanded` | screenshot below |
| 8 | Flutter Inspector: size and constraints of a widget | screenshot below |
| 9 | Team: static main screen built with the widgets of this chapter | `lib/main.dart` |

### Step 7: Layout debugging

A long text inside a `Row` without `Expanded` gave this error: *A RenderFlex overflowed by 142 pixels on the right.* The relevant error-causing widget was `Row`. The fix was to wrap the text `Column` in `Expanded`, so the text wraps instead of overflowing.

![Overflow error](docs/overflow-error.png)

### Step 8: Flutter Inspector

Selected widget: `Card` (inside `ProfileCard`).

- **size:** `Size(380.0, 98.0)`
- **constraints:** `BoxConstraints(w=380.0, 0.0<=h<=Infinity)`

The parent gives the card a fixed width of 380 and lets its height be anything, and the card chooses its own height (98) from its content.

![Flutter Inspector](docs/inspector.png)

## Git history

The work was committed in small steps with messages that describe each change, for example:

- Add ProfileCard and show profiles with `ListView.builder`
- Demonstrate Row overflow error
- Fix Row overflow by wrapping text in `Expanded`
- Use `ListView.builder` and build static team main screen
- Add Lab 2 docs: dart.md, screenshots and README

## What I learned and what blocked me

In this lab I practised Dart basics in DartPad: named and required parameters, null safety with `?` and `??`, the collection methods `where`, `map` and `fold`, a class with a `const` constructor and a getter, and `async`/`await`. In `my_first_app` I built a `ProfileCard`, changed the seed colour, and displayed a list of three items with `ListView.builder` inside a `Scaffold` with an `AppBar`. I caused a `Row` overflow on purpose, read the error, and fixed it with `Expanded`. With the Flutter Inspector I learned that a parent gives constraints to a widget, and the widget then decides its own size inside them.

What blocked me: Android Studio and the Android emulator made my computer very slow, so I ran the app in Chrome with `flutter run -d chrome`, which was much lighter. In DartPad, clicking New erased my previous code, so I saved each exercise in my notes and copied them into `docs/dart.md`. The Inspector also needed the app to run in debug mode before it would open.
