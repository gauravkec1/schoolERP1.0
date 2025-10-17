
# School ERP Dashboard - Blueprint

## Overview

This document outlines the plan and implementation details for creating a static Flutter desktop page for a School ERP Dashboard.

## Style, Design, and Features

### V1: Static Front Page

- **Task:** Create a static Flutter desktop page for a School ERP Dashboard front end.
- **UI Layout:**
    - **Theme:** Material 3
    - **Layout:** A `Row` for the sidebar and main area. The main area contains a `Column` for the top bar and main content.
    - **Left Navigation Bar:** Fixed width, dark background (`0xFF1E1E2C`), white text.
    - **Top App Bar:** Dark background (`0xFF2A2A40`), white text, title, and current date/time.
    - **Main Content Area:** Light grey background with welcome text.

### V2: Dynamic Sidebar Navigation

- **Task:** Convert the static dashboard into a dynamic layout where clicking a menu item on the left updates the main content area.
- **State Management:** Used a `StatefulWidget` to manage the selected menu state.
- **Dynamic Content:** When a user clicks a sidebar item, the selected item is highlighted, and the main content area shows a placeholder widget for the selected module.
- **UI Enhancements:**
    - Used `AnimatedContainer` for a smooth background change on selection.
    - Added a fade transition for the main content area when it changes.

## Current Plan

### Task: Add Submodules Inside Student Management System

Extend the existing School ERP Dashboard by adding a "Student Management System" module with multiple submodules inside it.

### Requirements:

1.  **Submodules:**
    *   **Student Database:** Display a list of all students with basic filters.
    *   **Student Enquiry:** Show enquiry records.
    *   **Student Admission:** Admission form layout.
    *   **Student Attendance:** Attendance grid.
    *   **Student Marks & Results:** Table for marks and results.
2.  **UI/UX:**
    *   A horizontal tab bar will appear on top of the Student Management page with the submodules.
    *   The default active tab will be "Student Database".
    *   `AnimatedSwitcher` or `PageView` will be used for smooth transitions.

### Folder Structure Update:

```
lib/
├── src/
│   ├── ui/
│   │   ├── dashboard/
│   │   │   ├── modules/
│   │   │   │   ├── student_management/
│   │   │   │   │   ├── student_management.dart
│   │   │   │   │   ├── student_database.dart
│   │   │   │   │   ├── student_enquiry.dart
│   │   │   │   │   ├── student_admission.dart
│   │   │   │   │   ├── student_attendance.dart
│   │   │   │   │   └── student_marks.dart
```

### Implementation Steps:

1.  **Create Submodule Widgets:** Create separate widgets for each submodule in the `student_management` directory.
2.  **Refactor `student_management.dart`:** Convert it to a `StatefulWidget` and use a `DefaultTabController` with a `TabBar` and `TabBarView` to manage the submodules.
3.  **Populate Submodule UI:** Implement the static UI for each submodule using `DataTable`, `ListView`, and `Card` widgets.
