# My Test App

A simple Flutter application demonstrating basic mobile app functionality including user authentication, navigation, logout, and CRUD-like list management. Built with clean widget keys and semantics labels so it can be automated end-to-end with tools like **TestSprite**.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

---

## 📖 Overview

My Test App is a beginner-friendly Flutter application created to demonstrate:

- User Login
- Screen Navigation
- Displaying a List
- Adding Items
- Deleting Items
- User Logout

The application is designed for learning Flutter, practicing UI automation testing (including AI-driven testing tools like TestSprite), and understanding basic state management.

---

## 🎯 Objectives

The application allows users to:

- Login using predefined credentials.
- View a list of items.
- Add new items.
- Delete existing items.
- Display an error message for invalid login attempts.
- Logout and return to the Login screen with the session cleared.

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

## 🚪 Logout

The Items screen has a Logout button in the AppBar (top-right).

When pressed:

- The app clears the login form (email and password fields).
- The user is navigated back to the Login screen.
- The navigation stack is fully cleared, so pressing the device back button from the Login screen will not return to the Items page.
- The in-memory item list (including any added or deleted items) is discarded, since storage is session-only. A fresh login will start with the original five default items.

---

# Screens

## Login Screen

Components

- Email TextField
- Password TextField
- Login Button
- Error Message

Widget Keys

| Widget | Key | Semantics Label |
|---------|-----|------------------|
| Login Screen (Scaffold) | `login_screen` | — |
| App Bar | `app_bar_login` | — |
| Email Field | `email_field` | Email Input |
| Password Field | `password_field` | Password Input |
| Login Button | `login_button` | Login Button |
| Error Text | `error_text` | — |

---

## Items Screen

Components

- App Bar with Logout button
- New Item TextField
- Add Button
- ListView
- Delete Button (per item)

Widget Keys

| Widget | Key | Semantics Label |
|---------|-----|------------------|
| Items Screen (Scaffold) | `items_screen` | — |
| App Bar | `app_bar_items` | — |
| Logout Button | `logout_button` | Logout Button |
| Add Item Row | `add_item_row` | — |
| New Item Field | `new_item_field` | New Item Input |
| Add Button | `add_item_button` | Add Item Button |
| Items List | `items_list` | — |
| Item Tile | `item_tile_i` (e.g. `item_tile_0`) | — |
| Delete Button | `delete_button_i` (e.g. `delete_button_0`) | Delete Item Button i+1 |

> `i` is the zero-based index of the item in the list at build time (e.g. the first item's tile is `item_tile_0` and its delete button is `delete_button_0`).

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
 ┌──┴─────────┬─────────────┐
 │            │             │
 ▼            ▼             ▼
Add Item   Delete Item   Logout
 │            │             │
 └───Refresh List───┘        ▼
                        Back to Login Screen
                        (form cleared, stack reset)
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

## Logout

- Logout is available only from the Items screen.
- Logout clears the email and password fields on the Login screen.
- Logout resets the navigation stack — the Login screen becomes the only screen in history.
- Logging back in always starts with a fresh list of five default items (no persistence between sessions).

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

### Logout

- User taps the Logout button on the Items screen.
- System clears the login form fields.
- System navigates back to the Login screen and clears navigation history.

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

# 🧪 Testing with TestSprite

This app is structured to make automated testing straightforward:

- Every interactive widget (fields, buttons) has a stable `Key` that does not change between builds — use these as primary selectors instead of text or position.
- Every button and input also has a `Semantics` label (see the tables above) — use these as a fallback selector when a testing tool prefers accessibility-tree lookups over widget keys.
- Buttons wrap their icon/label in a `Tooltip` (e.g. "Login", "Add Item", "Delete Item", "Logout") for extra discoverability in tools that read tooltips.

## Suggested Test Scenarios

| ID | Scenario | Steps | Expected Result |
|----|----------|-------|------------------|
| TC-01 | Valid Login | Enter `test@example.com` / `123456`, tap `login_button` | Navigate to Items screen (`items_screen` visible) |
| TC-02 | Invalid Login | Enter wrong email/password, tap `login_button` | `error_text` shows "Invalid email or password" |
| TC-03 | Empty Field Validation | Leave email or password empty, tap `login_button` | Form validation error shown, no navigation |
| TC-04 | Initial Items | Complete valid login | `items_list` shows 5 items ("Item 1"–"Item 5") |
| TC-05 | Add Item | Type text into `new_item_field`, tap `add_item_button` | New item appended to bottom of `items_list`; field cleared |
| TC-06 | Add Empty Item | Leave `new_item_field` empty, tap `add_item_button` | No item added, list unchanged |
| TC-07 | Delete Item | Tap `delete_button_i` for any item | That item is removed immediately from `items_list` |
| TC-08 | Logout | From Items screen, tap `logout_button` | Returns to `login_screen`; email/password fields are empty |
| TC-09 | Logout then Back | After logout, attempt device back navigation | Cannot return to `items_screen` (navigation stack cleared) |
| TC-10 | Re-login After Logout | After logout, login again with valid credentials | Items screen shows the original 5 default items (no leftover add/delete state) |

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
| AC-07 | Logout | Return to Login screen with form cleared and navigation stack reset |

---

# Future Improvements

- User Registration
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
- Logout confirmation dialog

---

# License

This project is intended for educational and demonstration purposes.