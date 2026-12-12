# Book Borrowing Tracker

## Project Overview

A flutter app to track books where you can browse, search, borrow, and return them. It has a history list and more.

- Problem being addressed: students tend to forget which books they borrowed and the date they are due, so books get returned late
- Intended users: students. There is no login and no admin part
- Purpose of the application: to help students keep track of the books they borrow, see the due dates, and return them on time

## Project Objectives

- let students browse and search the book list easily
- let students borrow and return books and see the due date
- show if a book is available, due soon, or overdue
- keep a history of the books they borrowed and returned
- save the data in Firebase so it stays even after closing or refreshing the app

## Developer Information

- Student Name: Ashira Jay N. Deriquito
- Course: CSIT284 Platform-based Development (Mobile)
- Section: G02
- Work Station: 11

## Features

- shows a list of 10 books with their pictures
- search books by title or author
- filter books by all, available, or borrowed
- borrow a book and return it
- i made it from the students point of view only.
- shows the due date (7 days after you borrow)
- shows if a book is available, due soon, or overdue
- keeps a history of the books you borrowed and returned, even after you refresh
- you can delete a history record
- you can tap a book to see its details like the genre, synopsis, due date, and how many times it was borrowed

## Firebase

I used Firebase Realtime Database to save the data.
- Create: saves a history record when you borrow or return a book
- Read: loads the books and the history
- Update: changes the book to borrowed or available
- Delete: removes a history record

## Technology Stack

- Flutter
- Dart
- Firebase Realtime Database
- http package (to connect to Firebase)
- Git and GitHub

## Installation and Setup Instructions

1. Clone the repository
```
git clone https://github.com/Oniroi0/CSIT284-Capstone-Deriquito.git
```
2. Go to the Flutter project folder
```
cd CSIT284-Capstone-Deriquito/capstone_deriquito
```
3. Get the packages
```
flutter pub get
```
4. Connect to Firebase. The app uses the database link in `lib/data/firebase_url.dart`. To use your own, create a Realtime Database in Firebase, set the read and write rules to true, and replace the link in that file.
5. Run the app
```
flutter run -d chrome
```

The first time the app runs, it uploads the 10 starting books to Firebase by itself.

## Screenshots

Home screen

![Home Screen](screenshots/homescreen.png)

Search and filter

![Search and Filter](screenshots/searchfilter.png)

A borrowed book with its due date

![Borrowed Book](screenshots/borrowed.png)

Book details screen

![Book Details](screenshots/detailscreen.png)

Borrowing history

![History](screenshots/history.png)

## Application Architecture

Folders:
```
lib/
  data/      starting books, genres, Firebase link
  models/    Book, Genre, HistoryEntry
  screens/   home screen, book details screen
  widgets/   book card, book cover
  colors.dart
  main.dart
```

Navigation flow: Home screen -> tap a book -> Book details screen -> back

Database structure in Firebase:
```
books/
  a to j/      title, author, genre, description, imageUrl, isBorrowed, dueDate
history/
  (auto id)/   title, action, time
```

State management: i used setState, no extra package.

## Color Scheme

- Bottle Green #0F372B
- Bone #EFE7DA
- Vermilion #E8392B

## Known Limitations

- no login, so the borrowing is not connected to a specific student
- no admin part, so books can only be changed in the Firebase console
- the Firebase rules are open for testing, so anyone with the link can read and write
- the book pictures come from online links, so they need internet and some may not load
- the history list only shows the latest 10 records

## Future Improvements

- student login so every student has their own loans
- an admin part to add, edit, and remove books
- reminders before the due date
- more book info like ratings and favorites

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
