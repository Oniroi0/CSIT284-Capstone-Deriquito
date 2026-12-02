# Book Borrowing Tracker

Ashira Jay N. Deriquito
Work Station #11

## Description

A flutter app to track books where you can browse, search, borrow, and return them. It has a history list and more.

## What can it do

- shows a list of 10 books with their pictures
- search books by title or author
- filter books by all, available, or borrowed
- borrow a book and return it
- i made it from the students point of view only.
- shows the due date (7 days after you borrow)
- shows if a book is available, due soon, or overdue
- keeps a history of the books you borrowed and returned, even after you refresh
- you can tap a book to see its details like the genre, synopsis, and due date
 
## Firebase

I used Firebase Realtime Database to save the data.
- Create: saves a history record when you borrow or return a book
- Read: loads the books and the history
- Update: changes the book to borrowed or available
- Delete: removes a history record
 
## Made with

- Flutter
- Firebase Realtime Database
- Git and GitHub
 
## Color Scheme

- Bottle Green #0F372B
- Bone #EFE7DA
- Vermilion #E8392B

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
