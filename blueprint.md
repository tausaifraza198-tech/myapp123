# Project Blueprint

## Overview

This document outlines the plan for creating a trading assistant app called "AI King." The app provides simulated trading signals, detailed information about its advanced AI capabilities, allows users to toggle the signals on and off, and supports voice commands.

## Style, Design, and Features

*   **App Title:** "AI King"
*   **Theme:** A dynamic and professional theme suitable for a trading app.
*   **Screens:**
    *   **Main Screen:** Displays the trading signal and provides navigation. Includes an on/off switch for the signals and a voice control button.
    *   **Details Screen:** Shows a comprehensive description of AI King's features and capabilities.
*   **UI Components:**
    *   **On/Off Switch:** A toggle switch to enable or disable the trading signals.
    *   **Live Trading Chart:** A simulated live chart that updates in real-time.
    *   **Dynamic Signal:** A prominent display showing the current trading signal with corresponding colors.
    *   **Interactive Buttons:** 
        *   A "Next Signal" button (disabled when signals are off).
        *   A "Details" button to navigate to the details screen.
    *   **Voice Control Button:** An icon button to activate voice commands.
*   **State Management:** Uses a `StatefulWidget` to manage the trading signal, the on/off state, and the chart data.
*   **Navigation:** Uses `Navigator` for basic screen transitions.
*   **Voice Control:** Uses the `speech_to_text` package to recognize and process voice commands.
*   **Charting:** Uses the `fl_chart` package to display the live chart.

## Current Plan

### 1. Implement Live Chart

*   **Add Charting Library:** Add the `fl_chart` package to `pubspec.yaml`.
*   **Create Chart Widget:** Create a new widget that uses `fl_chart` to display a line chart.
*   **Simulate Live Data:** Implement a mechanism to generate and update the chart data periodically, creating a live effect.
*   **Integrate Chart:** Replace the existing `Image.network` widget with the new live chart widget.

### 2. Code Quality

*   Format the code using `dart format .`.
*   Analyze the code for any issues with `flutter analyze`.
