# My Test App

A simple Flutter application demonstrating basic mobile app functionality including user authentication, navigation, and CRUD-like list management.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


## 📖 Overview

My Test App is a beginner-friendly Flutter application created to demonstrate:

- User Login
- Screen Navigation
- Displaying a List
- Adding Items
- Deleting Items

The application is designed for learning Flutter, practicing UI automation testing, and understanding basic state management.

---

## 🎯 Objectives

The application allows users to:

- Login using predefined credentials.
- View a list of items.
- Add new items.
- Delete existing items.
- Display an error message for invalid login attempts.

---

## 👥 Target Users

- Flutter Beginners
- Software Developers
- QA Engineers
- Students
- Mobile Application Testers

---

# Features

## 🔐 Login

Users must authenticate using predefined credentials.

### Test Credentials

| Email | Password |
|--------|----------|
| test@example.com | 123456 |

### Successful Login

- Navigate to the Items page.

### Failed Login

Display:

```
Invalid email or password
```

---

## 📋 Item List

After logging in successfully, users will see a list initialized with five items.

```
Item 1
Item 2
Item 3
Item 4
Item 5
```

---

## ➕ Add Item

Users can add a new item by entering text into the input field and pressing **Add**.

### Rules

- Empty input is ignored.
- New item is appended to the bottom of the list.
- Input field is cleared after adding.

Example

Before

```
Item 1
Item 2
Item 3
```

Input

```
Apple
```

After

```
Item 1
Item 2
Item 3
Apple
```

---

## 🗑 Delete Item

Each list item contains a delete button.

When pressed:

- The selected item is removed immediately.
- The list refreshes automatically.

---

# Screens

## Login Screen

Components

- Email TextField
- Password TextField
- Login Button
- Error Message

Widget Keys

| Widget | Key |
|---------|-----|
| Email Field | email_field |
| Password Field | password_field |
| Login Button | login_button |
| Error Text | error_text |

---

## Items Screen

Components

- New Item TextField
- Add Button
- ListView
- Delete Button

Widget Keys

| Widget | Key |
|---------|-----|
| New Item Field | new_item_field |
| Add Button | add_item_button |
| Item Tile | item_i |
| Delete Button | delete_button_i |

---

# User Flow

```text
App Start
    │
    ▼
Login Screen
    │
    ▼
Enter Email + Password
    │
    ▼
Credentials Valid?
   │          │
 Yes         No
  │           │
  ▼           ▼
Items Page  Error Message
    │
    ▼
View Item List
    │
 ┌──┴─────────┐
 │            │
 ▼            ▼
Add Item   Delete Item
 │            │
 └────Refresh List────┘
```

---

# Business Rules

## Login

- Email comparison is exact after trimming whitespace.
- Password comparison is exact.
- No account lock.
- No login attempt limit.

## Items

- Empty items cannot be added.
- Duplicate items are allowed.
- Items exist only during the current application session.
- Deleted items are removed immediately.

---

# Functional Requirements

### Login

- User enters email and password.
- System validates credentials.
- Navigate to Items page if valid.
- Display error message if invalid.

### Display Items

- Show default five items.

### Add Item

- Add new item to the list.
- Ignore empty input.

### Delete Item

- Remove selected item from the list.

---

# Non-functional Requirements

| Requirement | Description |
|------------|-------------|
| Framework | Flutter |
| Language | Dart |
| UI | Material Design |
| Navigation | MaterialPageRoute |
| Storage | In-memory only |
| Internet | Not Required |

---

# Project Structure

```
lib/
└── main.dart
```

---

# Running the Project

### Clone Repository

```bash
git clone <repository-url>
```

### Install Dependencies

```bash
flutter pub get
```

### Run Application

```bash
flutter run
```

---

# Testing Credentials

| Email | Password |
|--------|----------|
| test@example.com | 123456 |

---

# Future Improvements

- User Registration
- Logout
- Password Recovery
- API Authentication
- Local Database (Hive / SQLite)
- Cloud Synchronization
- Search Items
- Edit Items
- State Management (Provider, Riverpod, BLoC)
- Unit Testing
- Widget Testing
- Integration Testing
- Dark Mode

---

# Acceptance Criteria

| ID | Requirement | Expected Result |
|----|-------------|----------------|
| AC-01 | Valid Login | Navigate to Items page |
| AC-02 | Invalid Login | Display error message |
| AC-03 | Initial Items | Display five default items |
| AC-04 | Add Item | Item appears in list |
| AC-05 | Empty Input | No item added |
| AC-06 | Delete Item | Item removed immediately |

---

# License

This project is intended for educational and demonstration purposes.