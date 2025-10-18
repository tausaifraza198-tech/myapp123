# AI King Trading Companion

## Overview

AI King is an intelligent, voice-controlled trading assistant designed to analyze real-time financial market data, predict trends, and execute trades automatically or semi-automatically under user supervision. The system works on both mobile and PC, providing a secure and fast experience for users who want to maximize profit through data-driven AI decision-making.

### Key Features:

*   **Real-Time Market Analysis:** AI King connects to multiple verified market APIs and satellites to receive ultra-fast updates, fetching real-time candle data, global buy/sell signals, order book depth, news, and sentiment data. Using satellite connectivity, AI King ensures that trading data reaches it faster than any standard internet-based platform.
*   **Advanced Trading Knowledge:** AI King studies every candle’s length, timing, and pattern and compares them with thousands of trading books, expert guides, and historical data from 2015 onward. It uses this vast knowledge to understand whether the market is moving upward or downward and decides when to buy, sell, or wait.
*   **Continuous Learning:** The system is capable of continuous learning by reading new trading books and applying the logic of top traders and financial experts, allowing it to evolve and increase its accuracy from 90% up to 100% over time.
*   **Voice-Controlled Interaction:** The user interacts with AI King through voice commands such as “AI King, buy BTC now,” or “AI King, stop trading,” and the AI responds in a human-like tone. A secure ON/OFF system is built in—when the user says “AI King off,” the system immediately shuts down, but when the user says “AI King on,” it only activates after manual confirmation within the app, ensuring total safety.
*   **Investment Control:** The user sets an amount limit, and AI King will never exceed that limit. Every decision follows a strict workflow: first, it receives satellite and market data, then it studies candle charts, checks relevant news, compares all indicators, and if everything aligns, it executes a buy or sell order instantly. If not, it waits for confirmation to reduce risk.
*   **Platform Integration:** AI King intelligently connects with verified trading platforms like Groww, Zerodha, and other market APIs to fetch real-time financial data.
*   **Hybrid Approach:** Before making any decision, AI King compares live data, candle patterns, and historical market behavior from multiple trusted sources. If the market trend looks stable and profitable, AI King automatically applies the correct strategy—either buy or sell—based on precise calculations.
*   **Dual Intelligence System:** AI King operates on a dual intelligence system that combines advanced market analysis with multilingual voice interaction. While one module continuously observes real-time market data, the second module communicates naturally with the user in any preferred language.

## Current Plan

### Trading Bot Implementation

*   **`AiKingService` Update:** I have enhanced the `AiKingService` to act as the brains of the trading bot. It can now execute simulated trades and provide voice alerts for its actions.
*   **UI Enhancements:** The main screen now displays the bot's status and includes a toggle to turn it on and off.
*   **`TradingKnowledgeService`:** I have created a new service to provide the AI with a simulated knowledge base of trading concepts and technical analysis.
*   **Enhanced AI Logic:** The `AiKingService` now uses the `TradingKnowledgeService` to make more sophisticated trading decisions, considering technical indicators and chart patterns.

### App Description Update

*   I have updated the app's description on the "Details" screen to include the following sections:
    *   About AI King
    *   Voice Command and Conversational AI
    *   Dual Intelligence System
    *   Firebase Platform Support
