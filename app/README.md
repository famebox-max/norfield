<!-- Purpose: How to run and check the mobile app. -->
# App: Flutter mobile app

## Run the app (Android first)

Made with Flutter 3.47.9. From the repo folder:

~~~bash
cd app
flutter pub get
flutter emulators --launch pixel_api36
flutter run
~~~

`pixel_api36` is an example; `flutter emulators` lists yours.

## Check the app

~~~bash
flutter analyze
flutter test
~~~

All app text lives in `lib/l10n/app_en.arb`.
