# Project Blueprint

## Overview

This document outlines the plan for creating a premium trading assistant app called "AI King." The app provides simulated trading signals, detailed information about its advanced AI capabilities, allows users to toggle the signals on and off, and supports voice commands, all wrapped in a sophisticated "VIP" design.

## Style, Design, and Features

*   **App Title:** "AI King"
*   **Theme:** A sophisticated and premium "VIP" theme with a dark background and gold accents.
*   **Screens:**
    *   **Main Screen:** Displays the trading signal and provides navigation. Includes an on/off switch for the signals and a voice control button.
    *   **Details Screen:** Shows a comprehensive description of AI King's features and capabilities, styled with the VIP theme.
*   **UI Components:**
    *   **On/Off Switch:** A toggle switch with gold accents to enable or disable the trading signals.
    *   **Live Trading Chart:** A simulated live chart with a gold line and gradient, updated in real-time.
    *   **Dynamic Signal:** A prominent display showing the current trading signal with corresponding colors (Green for BUY, Red for SELL, Gold for HOLD).
    *   **Interactive Buttons:** Redesigned with a premium look, featuring dark backgrounds, gold text, and a subtle glow effect.
    *   **Voice Control Button:** An icon button to activate voice commands, styled to match the VIP theme.
*   **State Management:** Uses a `StatefulWidget` to manage the trading signal, the on/off state, and the chart data.
*   **Navigation:** Uses `Navigator` for basic screen transitions.
*   **Voice Control:** Uses the `speech_to_text` package to recognize and process voice commands.
*   **Charting:** Uses the `fl_chart` package to display the live chart.

## Current Plan

### 1. Implement VIP Theme

*   **Enhance Theme:** Introduce a new color scheme (dark theme with gold accents) and refined typography in `lib/main.dart`.
*   **Refine UI Components:** Redesign the UI components, including buttons, text, and the chart, to align with the new VIP aesthetic.
*   **Update Chart Style:** Modify `lib/live_chart.dart` to use gold colors for the chart line and gradient.
*   **Style Details Screen:** Update `lib/details_screen.dart` to match the VIP theme.

### 2. Code Quality

*   Format the code using `dart format .`.
*   Analyze the code for any issues with `flutter analyze`.
