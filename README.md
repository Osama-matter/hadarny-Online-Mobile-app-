# Hadarny Online: Mobile App

A Flutter attendance app for students (حضّرني أونلاين). This repo holds the mobile side of an attendance system I first built as a web application. Right now it has two screens: a login screen and the student home screen.

<p align="center">
  <img src="screenshots/01-login.png" width="230" alt="Login screen"/>
  <img src="screenshots/04-home-top.png" width="230" alt="Home screen"/>
  <img src="screenshots/06-drawer.png" width="230" alt="Side drawer"/>
</p>

## The story behind it

I was already working on an attendance system as a web application, made for educational centers where someone has to keep track of which students actually showed up to each session. Later, my Mobile Application Development course asked for a mobile project. I didn't want to pick something unrelated just to finish the requirement, so I took the same idea and started building its mobile side.

This is the first step. It covers the interface only: the screens a student sees when they open the app. The connection to the real backend comes next.

## What it does today

**Login screen**
- Username or phone number and password fields.
- An eye icon that shows and hides the password.
- A message when a field is empty, and another one when the details are wrong.
- On success it opens the home screen.

**Home screen**
- Top bar with the side menu, notification and connection icons, and the app logo.
- Student card with name, email and academic year.
- Quick actions: scan a QR code and self-registration.
- Student services grid: attendance rate, QR attendance for lectures, scheduled self-registration, curriculum and books, grades report, and group centers.
- Bottom navigation with a round QR button in the middle.
- Side drawer with a Log out option that goes back to the login screen.

## What doesn't work yet

The home screen shows sample data written inside the app, and most buttons are not connected to anything yet. The working parts are the login, the password eye icon, the side menu with Log out, and the bottom bar selection. There is no backend in this version, so nothing is saved. The login check is hard-coded so the demo has something to validate.

## Screenshots

<p align="center">
  <img src="screenshots/01-login.png" width="230" alt="Empty login screen"/>
  <img src="screenshots/02-login-typed.png" width="230" alt="Login with details typed, password hidden"/>
  <img src="screenshots/03-login-password-visible.png" width="230" alt="Login with the password visible"/>
</p>
<p align="center">
  <img src="screenshots/04-home-top.png" width="230" alt="Home screen, top"/>
  <img src="screenshots/05-home-scrolled.png" width="230" alt="Home screen, scrolled down"/>
  <img src="screenshots/06-drawer.png" width="230" alt="Side drawer"/>
</p>

## Built with

- Flutter and Dart
- Material widgets (Scaffold, Column, Row, Stack, Container, TextField, Drawer, BottomNavigationBar and more)
- `StatefulWidget` and `setState` for the password toggle and the selected tab
- `Navigator` to move between the two screens
- `TextEditingController` to read the login fields
- `Directionality` so the app runs right-to-left for Arabic

I tested it on an Android emulator and on an Android phone. I haven't tried it on iOS.

## Project structure

```
lib/
  main.dart            app entry point, starts at the login screen
  screens/
    login_page.dart    login screen and its validation
    home_page.dart     student home screen
assets/
  images/              logo files
```

## Run it

1. Install [Flutter](https://docs.flutter.dev/get-started/install).
2. Clone the repo and open the folder:
   ```bash
   git clone https://github.com/Osama-matter/hadarny-Online-Mobile-app-.git
   cd hadarny-Online-Mobile-app-
   ```
3. Get the packages and run:
   ```bash
   flutter pub get
   flutter run
   ```
4. Log in with these demo details:

   | Username | Password |
   |---|---|
   | `admin` | `123456` |

## What's next

- Connect the app to my .NET backend: replace the hard-coded login with a real login request and load the student's data and attendance rate from the API.
- Use the phone camera for real QR scanning.
- Make the rest of the buttons and services work.

I haven't done the Flutter side of the API connection yet. Learning how to call an API from Flutter and keep the login token on the phone is the next thing on my list.

## Author

Osama Ahmed El-Sayed Mattar ([@Osama-matter](https://github.com/Osama-matter)).
Built for the Mobile Application Development course, El-Shorouk Academy, Computer Science Department, 2026/2027.
