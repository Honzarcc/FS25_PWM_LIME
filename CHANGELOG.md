# Changelog

All notable changes to Liquid Lime Sprayer mod will be documented in this file.

## [3.0.0] - 2025-11-21

### Changed
- **MAJOR SIMPLIFICATION**: Hardcoded lime usage at 30% - no configuration needed
- Automatic operation for ALL sprayers in save game
- Reduced code from 957 lines to 148 lines (84% reduction)
- pH map correction guaranteed at 100%

### Removed
- All UI/settings/keyboard controls (no longer needed)
- Global game settings system
- Shop configuration system
- Action events and input bindings
- Auto/manual mode switching

### Technical
- Smart interception pattern: base game writes pH map, mod reduces tank consumption only
- PWM equipment detection maintained
- Precision Farming integration preserved
- Debug overlay shows Tank Usage: 30% | pH Map: 100%

## [2.0.0] - 2025-11-20

### Added
- Shop configuration system for usage percentage (5-100%)
- Per-vehicle configuration support

### Changed
- Simplified to manual mode only
- Updated modDesc descriptions in all languages

### Removed
- Automatic mode functionality (~300 lines)
- Isaria sensor integration (~100 lines)
- PWM nozzle control system

## [1.0.0] - 2025-11-19

### Added
- Initial release
- Automatic mode with pH-based lime rate calculation
- Manual mode with fixed application rates
- Isaria sensor integration for advanced pH detection
- PWM nozzle control for precise application
- Precision Farming mod integration
- Multi-language support (EN, DE, CS)
- Comprehensive HUD with real-time information
- Statistics tracking (total applied, area covered)

### Features
- Auto/manual mode switching via keyboard
- Rate adjustment controls (Alt+PgUp/PgDown)
- PWM equipment detection
- Debug overlay display
