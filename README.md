# marketwatch

A new Flutter project.

// Mini Market Terminal – Real-Time Ticker Dashboard (Flutter)
// Objective
// Build a lightweight Flutter application that simulates a real-time market watchlist — displaying continuously updating prices for a list of instruments (e.g., stocks,).
// The focus is on:
// Real-time streaming (via WebSocket or simulated stream)
// Efficient state management (BLoC / Cubit / Riverpod)
// Modular architecture
// Smooth UI updates and performance handling
// Core Requirements
// 1. UI Layout
// A responsive list/grid showing at least 10 instruments (e.g., INFY, RELIANCE, SBIN, etc.).
// Each row should display:
// Symbol name
// Last traded price
// % change (color-coded — green for positive, red for negative)
// Optional: highlight a row briefly when the price updates (e.g., fade or pulse animation).
// 2. Data Simulation / Stream
// Use either a local WebSocket server or a Stream.periodic() simulation that pushes random price updates every 1–2 seconds per instrument.
// Each update changes the price randomly within ±1%.
// 3. Architecture
// Use BLoC / Cubit for managing data and UI state.
// Apply clean layering:
// Data layer – ticker service emitting stream updates
// Domain layer – business logic (price update computation)
// UI layer – displays state reactively
// 4. Performance Optimization
// Ensure minimal UI rebuilds when data updates.
// Use const widgets and keyed lists where applicable.
// Demonstrate understanding of Equatable or ValueNotifier usage.
// 5. Optional Enhancements (Bonus Points)
// Add a chart view (sparkline or small line chart per row using fl_chart or syncfusion_flutter_charts).
// Implement a “Pause Stream” toggle to stop/start updates.
// Log update latency or render delay in debug console.
// Display a summary widget (e.g., top gainer/loser).
// Technical Expectations
// Flutter 3.19+
// Null safety enabled
// State management via BLoC/Cubit or Riverpod
// Well-structured folders (data/, domain/, presentation/)
// Commented and readable code
// Uses mock data (no backend dependency)
