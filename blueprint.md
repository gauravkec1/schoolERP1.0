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

### V3: Modular Sidebar and Resource Management

- **Task:** Add new modules to the sidebar, including "Student Management," "Academic Management," "Finance Management," "Communication," "Staff Management," "Transport Management," "Hostel Management," and "Resource Management."
- **UI/UX:**
    - All new modules are expandable, revealing sub-pages when clicked.
    - A consistent and intuitive folder structure is maintained for all modules.
- **Resource Management Feature:**
    - **Task:** Implement a comprehensive "Resource Management" module with two main sections: "Library Management" and "Inventory Management."
    - **Sub-Modules:**
        - **Library Management:**
            - `Book Database`
            - `Book Issue/Return`
            - `Overdue & Fines`
            - `Library Reports`
        - **Inventory Management:**
            - `Item Database`
            - `Purchase & Stock`
            - `Issue to Department`
            - `Disposal/Write-off`
            - `Inventory Reports`

### V4: Admin Control Module

- **Task:** Create a new collapsible sidebar module named "⚙️ Admin Control" with several submodules.
- **UI/UX:**
  - The "Admin Control" module is an expandable `ExpansionTile` in the sidebar.
  - Clicking a submodule opens a placeholder page in the main dashboard area, displaying the title and a breadcrumb.
  - The UI style is consistent with existing modules.
- **Sub-Modules Implemented:**
  - `User Management`
  - `Role & Permission Control`
  - `Login & Authentication Settings`
  - `System Configuration`
  - `Backup & Restore`
  - `Audit Logs`
  - `Theme & Appearance Settings`
  - `Notification Settings`
  - `Database Maintenance`

### V5: IoT Management Module

- **Task:** Create a new collapsible sidebar module named "🧠 IoT Management" with several submodules.
- **UI/UX:**
  - The "IoT Management" module is an expandable `ExpansionTile` in the sidebar.
  - Clicking a submodule opens a placeholder page in the main dashboard area, displaying the title of the submodule.
  - The UI style is consistent with existing modules.
- **Sub-Modules Implemented:**
    - `Smart Attendance (RFID / Face ID)`
    - `Smart Bell System`
    - `Energy Monitoring`
    - `Air Quality & Temperature`
    - `Smart Lighting & Fan Control`
    - `Security & CCTV Monitoring`
    - `Water Level & Usage Tracking`
    - `Device Maintenance & Alerts`
    - `IoT Analytics Dashboard`

### V6: Corrected and Refined Sidebar Scrolling

- **Task:** Implement a robust, vertically scrollable sidebar to fix layout overflow issues.
- **Implementation:**
    - **Robust Scrolling Structure:** The sidebar's layout was completely rebuilt using a `ScrollConfiguration` > `Scrollbar` > `SingleChildScrollView` > `Column` widget structure. This resolves the overflow issue and ensures the sidebar is always scrollable when its content exceeds the screen height.
    - **Enhanced Scrollbar:** The `Scrollbar` is styled for a professional desktop look, with `thumbVisibility: true`, `thickness: 6`, and a `radius` of 12.
    - **Smooth Scroll Behavior:** The `ScrollConfiguration` enables smooth scrolling via mouse, touch, and trackpad, creating a responsive and intuitive user experience.

## Current Plan

### Task: UI and UX Fully Refined

- **Current Status:** 
    - The sidebar scrolling mechanism has been correctly implemented, resolving all overflow and layout issues.
    - All sidebar modules are fully accessible, and the scrolling behavior is smooth and professional.
- **Next Steps:** The application is stable and ready for the next phase of development. Awaiting further instructions.
