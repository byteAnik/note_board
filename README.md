# Notice 101

A one-screen notice board for students, built with Flutter. Unread notices stand out. Tapping a notice opens it in place and marks it read at once. If the save fails, the notice becomes unread again and a snackbar offers Retry.

All data is mock data. There is no server and there are no API keys.

## How to run

Built with Flutter 3.41.1 (Dart 3.11).

```bash
flutter pub get
flutter run
```

Build a release APK:

```bash
flutter build apk --release
```

The APK is saved as `build/app/outputs/flutter-apk/app-release.apk`. It is signed with the debug key, which is fine for testing but not for the Play Store.

Generated files are committed. After changing a model or a provider, regenerate them:

```bash
dart run build_runner build
```

Checks:

```bash
flutter analyze
flutter test
```

## How to see each state

Each state appears only when it really happens. The app has no debug buttons.

| State | How to trigger it |
| --- | --- |
| Loading | Start the app. The mock API takes 5 seconds to answer. |
| Error | Turn off the internet and pull to refresh. Retry works once you are back online. |
| Save failed | Turn off the internet, then open an unread notice or tap **Mark all read**. |
| Empty | In `mock_notice_api.dart`, comment out the two lines inside the `'notices'` list of the GET response, then hot restart. |
| All caught up | Mark everything read and select the **Unread** filter. |

The debug switch from the brief is a run option. It makes the first load or the first save fail once, without turning off the internet:

```bash
flutter run --dart-define=FAIL_NEXT_LOAD=true
flutter run --dart-define=FAIL_NEXT_SAVE=true
```

The ⋮ menu switches between English and Bangla, and between light and dark mode.

## Structure

```
lib/
  core/            Dio client, API response and error handling, router, storage
  util/app_theme/  colours, spacing, text styles, theme mode
  features/note_book/
    data/          mock API (Dio adapter) and repository
    domain/        notice model with fromJson / toJson
    presentation/  controller, screen, widgets
assets/
  mock/            the 12 notices
  translations/    en.json, bn.json
```

A tap travels from the screen to the controller, then the repository, Dio and the mock API. Screens and widgets never import the data layer. Only the controller does.

## Key decisions

- **The mock API is a Dio adapter.** Requests go through the real Dio client, so moving to a real server means removing the adapter and changing the base URL.
- **The mock API owns the read state.** It keeps read flags in memory, so the next GET returns them, and in local storage, so they survive a restart.
- **The error state follows the real connection.** The mock never uses the network, so it looks up `example.com` to find out whether the device is online. The web and macOS builds skip this check.
- **Saves are optimistic.** The controller changes the list first and restores only the affected notices if the save fails. Repeated taps during a save are ignored, and a refresh cannot undo a save that is still running.
- **An opened notice stays in the Unread list until it is closed.** Otherwise it would disappear while the student is reading it.
- **Unread does not depend on colour.** Unread notices have a "New" label and a bolder title.
- **The model's JSON mapping is written by hand.** freezed only adds `copyWith`, `==` and `toString`.
- **The controller holds an `AsyncValue` directly** instead of using an async `build`, because optimistic updates and rollbacks set the list themselves.

## Where the brief left room

- The brief gives 5 notices and asks for 12. Notices `n_006` to `n_012` were written for this project.
- It mentions both a 5-second and a half-second delay. Loading takes 5 seconds and saving takes half a second.
- `published_at` has a time but no date, so cards show "9:45 AM" instead of "2 h ago".

## What was cut

- Swipe to mark read or unread, with undo (bonus).
- Attachment chip (bonus). The mock data has no links.
- Category chips (bonus) cover Exams and Classes, as in the wireframe. General has no chip.

## With more time

- Bundle the fonts. They are downloaded on first use, so a first launch offline shows the system font.
- Keep the current list on screen when a refresh fails, with a message, instead of showing the full error state.
- Add widget tests for opening a notice, rollback and Retry. The current tests cover the controller, the model and the translations.

## Screenshots

Taken in Chrome at phone size (400 x 850).

| Loading | Notices | Opened in place | Save failed |
| --- | --- | --- | --- |
| ![Loading](docs/screenshots/1_loading.png) | ![Notices](docs/screenshots/2_list.png) | ![Opened](docs/screenshots/3_opened.png) | ![Save failed](docs/screenshots/4_save_failed.png) |

| All caught up | Error | Empty | Menu |
| --- | --- | --- | --- |
| ![All caught up](docs/screenshots/5_caught_up.png) | ![Error](docs/screenshots/6_error.png) | ![Empty](docs/screenshots/7_empty.png) | ![Menu](docs/screenshots/8_menu.png) |

| Bangla | Bangla, dark |
| --- | --- |
| ![Bangla](docs/screenshots/9_bangla.png) | ![Bangla, dark](docs/screenshots/10_bangla_dark.png) |

## Screen recording

[Watch the 30-second demo](https://drive.google.com/file/d/1X5Xd2qhDv0oRWosMnk13f1eWhbh5Rcki/view?usp=sharing)


