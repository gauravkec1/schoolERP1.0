
# Project Blueprint

## Overview

This document outlines the style, design, and features of the Flutter ERP application. It serves as a single source of truth for the project's current state and future development plans.

## Style and Design

*   **Theme:** Modern ERP theme with a clean and professional look.
*   **Color Palette:**
    *   Primary Color: Blue
    *   Accent Color: Green
    *   Background Color: #f9f9f9 (light gray)
    *   Form Container: White
*   **Typography:** Consistent font usage across the application.
*   **UI Components:**
    *   Soft borders and rounded corners.
    *   Consistent padding and spacing.
    *   Use of icons to enhance user experience.
    *   Responsive design for both web and mobile.

## Implemented Features

### Student Management
*   **Student Database:** A comprehensive list of all students with view, edit, delete, and search functionalities.
*   **Student Enquiry:** A module to manage student inquiries.

## Current Task: New Student Admission Form

### Plan

1.  **Create the Student Admission Form:**
    *   Create a new file `lib/src/ui/dashboard/modules/student_management/student_admission.dart`.
    *   Develop the UI for the form with the following sections using expandable cards:
        *   Student Details
        *   Parent Details
        *   Previous School Info
        *   Other Information
    *   Implement all the required data fields with appropriate input widgets (text fields, dropdowns, radio buttons, date pickers, etc.).
    *   Add "Save Student", "View All Admissions", and "Reset Form" buttons.

2.  **Integrate the New Form:**
    *   Add a "Student Admission" entry to the sidebar navigation in `lib/src/ui/dashboard/sidebar.dart`.
    *   When a student is saved, the data should be reflected in the "Student Database" list.

3.  **Code Quality and Review:**
    *   Ensure the code is well-formatted and follows Flutter best practices.
    *   Run `flutter analyze` to check for any issues.
    *   Review the implementation to ensure it meets all requirements.
