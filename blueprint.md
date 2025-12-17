
# AI-Powered Task and Habit Planner

## Overview

This Flutter application is a comprehensive productivity tool designed to help users organize their tasks, track their habits, and maintain a healthy work-life balance. It leverages AI to provide personalized daily plans and offers a suite of features for task management, habit tracking, and mood monitoring.

## Style and Design

The application follows Material Design 3 principles, with a focus on a clean, modern, and visually appealing user interface.

*   **Theming:**
    *   **Color Scheme:** A color scheme generated from a seed color (`Colors.deepPurple`) using `ColorScheme.fromSeed` for a consistent and harmonious look.
    *   **Typography:** Custom fonts from `google_fonts` (`Oswald`, `Roboto`, `Open Sans`) are used for different text styles to create a clear visual hierarchy.
    *   **Dark/Light Mode:** The app supports both light and dark themes, with a theme toggle in the settings.
*   **Components:**
    *   **App Bar:** Styled with a distinct background color and a bold title font.
    *   **Buttons:** `ElevatedButton`s have a custom style with rounded corners and a consistent color scheme.
    *   **Cards:** `Card` widgets with elevation are used to create a sense of depth and to group related information.

## Features

*   **Splash Screen:**
    *   A simple splash screen that displays the app logo and name for a few seconds before navigating to the onboarding screen.
*   **Onboarding:**
    *   A multi-page onboarding experience using a `PageView` to introduce the app's features.
    *   Navigates to the home screen after the user completes the onboarding.
*   **AI Daily Plan:**
    *   Generates a personalized daily plan with a button click.
    *   Displays the plan in a clear and readable format.
*   **Task Management:**
    *   A dedicated screen for managing tasks.
    *   (Coming soon) Add, edit, and delete tasks.
*   **Habit Tracker:**
    *   A screen for tracking daily habits.
    *   (Coming soon) Add, edit, and delete habits.
*   **Mood Tracking:**
    *   A screen for tracking daily moods.
    *   (Coming soon) Select and save mood for the day.
*   **Analytics:**
    *   A screen to visualize task completion rates and habit streaks.
    *   Uses `fl_chart` for creating pie and line charts.
*   **Settings:**
    *   A screen for customizing app settings, including a theme toggle.

## Current Plan

*   **Task:** Create a new Flutter application with the following features:
    *   AI daily plan screen
    *   Task management screen
    *   Habit tracker screen
    *   Mood tracking screen
    *   Analytics screen
    *   Settings screen
*   **Steps:**
    *   [x] Initialize a new Flutter project.
    *   [x] Create the folder structure for the application.
    *   [x] Create placeholder model classes for `Task`, `Habit`, and `Mood`.
    *   [x] Create placeholder screen widgets for each feature.
    *   [x] Add `go_router`, `provider`, `fl_chart`, `intl`, and `google_fonts` dependencies.
    *   [x] Create the `AppRouter` class to define the app's navigation.
    *   [x] Create the `ThemeProvider` to manage the app's theme.
    *   [x] Update `main.dart` to use the router and theme provider.
    *   [x] Create a `blueprint.md` file to document the project.
    *   [x] Create the `SplashScreen` widget.
    *   [x] Update the `AppRouter` to show the splash screen first.
    *   [x] Create the `OnboardingScreen` widget.
    *   [x] Update the `AppRouter` to include the onboarding route.
    *   [x] Update the `SplashScreen` to navigate to the onboarding screen.
    *   [x] Implement the onboarding screen with a `PageView`.
    *   [x] Update the `blueprint.md` file.
