# Project Blueprint

## Overview

This document outlines the plan for creating a trading assistant app called "AI King." The app provides simulated trading signals, detailed information about its advanced AI capabilities, and allows users to toggle the signals on and off.

## Style, Design, and Features

*   **App Title:** "AI King"
*   **Theme:** A dynamic and professional theme suitable for a trading app.
*   **Screens:**
    *   **Main Screen:** Displays the trading signal and provides navigation. Includes an on/off switch for the signals.
    *   **Details Screen:** Shows a comprehensive description of AI King's features and capabilities.
*   **UI Components:**
    *   **On/Off Switch:** A toggle switch to enable or disable the trading signals.
    *   **Trading Chart Placeholder:** A visual placeholder for a trading chart.
    *   **Dynamic Signal:** A prominent display showing the current trading signal with corresponding colors.
    *   **Interactive Buttons:** 
        *   A "Next Signal" button (disabled when signals are off).
        *   A "Details" button to navigate to the details screen.
*   **State Management:** Uses a `StatefulWidget` to manage the trading signal and the on/off state.
*   **Navigation:** Uses `Navigator` for basic screen transitions.

## Current Plan

### 1. Add On/Off Switch for Trading Signals

*   **Update `lib/main.dart`:**
    *   Introduce a boolean state variable `_signalsEnabled` to track the switch's state.
    *   Add a `Switch` widget to the UI to control this state.
    *   Conditionally display the trading signal and enable the "Next Signal" button based on the value of `_signalsEnabled`.
    *   When the switch is off, the signal text will be hidden, and the button will be disabled.

### 2. Code Quality

*   Format the code using `dart format .`.
*   Analyze the code for any issues with `flutter analyze`.
