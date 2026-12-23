# UCL Fixtures

A Flutter app for football fans: create an account, see upcoming UEFA Champions
League matches and save the ones you do not want to miss.

## Main features
- Register, login and logout
- Upcoming matches with team crests, date and local kickoff time
- "Big teams only" filter
- Save favorite matches per user

## Database
- **Firebase Authentication** (Email/Password) for user accounts.
- **Cloud Firestore** for favorites, stored in `users/{userId}/favorites/{matchId}`.
- `firestore.rules` lets each user read and write only their own favorites.

## API
ESPN public scoreboard (unofficial and undocumented, no token needed):

`GET https://site.api.espn.com/apis/site/v2/sports/soccer/uefa.champions/scoreboard`

The JSON response is turned into `FootballMatch` objects.

## Project structure
| Path | Purpose |
|---|---|
| `lib/models` | `Entity` base class and `FootballMatch` |
| `lib/services` | API, authentication and favorites logic |
| `lib/screens` | Login/register screen and matches screen |
| `lib/widgets` | `MatchCard` |

## Object oriented programming
- **Inheritance:** `FootballMatch` extends the abstract `Entity` class.
- **Polymorphism:** `FootballMatch` overrides `toMap()`.
- **Encapsulation:** service classes keep Firebase and HTTP details private.

## Run

**Requirements:** a recent stable Flutter SDK (Dart 3.13 or newer), Git, an
internet connection, and Microsoft Edge or Chrome. Android also needs the
Android SDK with an emulator or a phone with USB debugging.

1. Get the code and open its folder:
   ```
   git clone https://github.com/FrozenAlwy/ucl-fixtures.git
   cd ucl-fixtures
   ```
2. Install the packages:
   ```
   flutter pub get
   ```
3. Run on the web:
   ```
   flutter run -d edge
   ```
   (use `-d chrome` for Chrome)
4. Or run on Android: start an emulator or connect a phone, then
   ```
   flutter devices
   flutter run -d DEVICE_ID
   ```
   Replace `DEVICE_ID` with the id shown by `flutter devices`.

The Firebase configuration is in `lib/firebase_options.dart`, so no extra setup
is needed. To use your own Firebase project, replace that file, enable
Email/Password sign-in, create a Firestore database and publish `firestore.rules`.
