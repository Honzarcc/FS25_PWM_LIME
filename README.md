# Liquid Lime Sprayer - FS25 Mod

**Reduce tank consumption, maintain perfect pH correction!**

## Overview

This mod automatically reduces liquid lime consumption from your sprayer tank to just **30%** while ensuring your fields still receive **100% pH correction**. Perfect for realistic and economical gameplay in Farming Simulator 25.

**⚠️ Important: This mod only works in MANUAL MODE. Make sure to disable automatic application before using the lime or using helpers.**

## Proof It Works

### Before Spraying
![Before spraying - field needs pH correction](Before_with_partial_testing.png)

### After Spraying  
![After spraying - perfect pH correction with only 30% tank usage](After.png)

As you can see, the soil receives full pH correction while using significantly less lime from your tank!

## Features

- **Automatic Operation**: Works with ALL sprayers across your entire save game
- **30% Tank Usage**: Use only 30% of normal lime - save 70% on refill costs!
- **100% pH Correction**: Your soil still gets perfectly corrected pH values
- **No Configuration**: Just install and play - no settings needed
- **PWM Equipment Detection**: Automatically detects Pulse Width Modulation equipment
- **Precision Farming Compatible**: Works seamlessly with Precision Farming mod
- **Debug Display**: Shows real-time tank usage and pH correction percentages

## How It Works

The mod intelligently intercepts the sprayer usage calculation:
1. The base game applies 100% lime to the pH map (soil gets perfect correction)
2. The mod reduces only the tank consumption to 30%
3. Result: Perfect soil pH with 70% cost savings!

## Installation

1. Download the latest release
2. Extract the ZIP file
3. Place `FS25_LiquidLime` folder into your FS25 mods folder:
   - **Windows**: `Documents/My Games/FarmingSimulator2025/mods/`
   - **Mac**: `~/Library/Application Support/FarmingSimulator2025/mods/`
4. Launch the game and ensure the mod is active

## Compatibility

- ✅ Works with all vanilla sprayers (PWM being checked)
- ✅ Works with modded sprayers (that use standard Sprayer specialization)
- ✅ Multiplayer compatible
- ✅ Save game safe (can be added/removed anytime)

## Usage

**⚠️ MANUAL MODE ONLY**: This mod only functions when you're driving the sprayer manually. Helpers and AI workers are not supported.

1. Fill your sprayer with LIME or LIQUIDLIME
2. **Drive manually** - disable any helpers or auto-drive
3. Start spraying as normal
4. Watch the debug overlay (upper left) showing:
   - Tank Usage: 30%
   - pH Map: 100%
5. Enjoy reduced costs with perfect soil correction!

## Technical Details

- **Version**: 3.0.0
- **Code**: 148 lines of Lua
- **Hardcoded**: 30% tank usage (no user configuration needed)
- **Method**: Smart interception of `getSprayerUsage` function
- **Performance**: Minimal impact - single multiplication per usage calculation

## FAQ

**Q: Does this work with helpers/AI workers?**  
A: **NO** - This mod only works in manual mode. You must drive the sprayer yourself. Helpers, Courseplay, and AutoDrive are not supported.

**Q: Will this affect my soil pH map?**  
A: No! Your soil receives 100% lime application - only tank consumption is reduced.

**Q: Can I change the 30% value?**  
A: Currently hardcoded at 30%. Open `scripts/LiquidLimeSprayer.lua` and change `LiquidLimeSprayer.USAGE_PERCENT = 30` to your desired value (e.g., 50 for 50%).

**Q: Does this work with liquid fertilizer or herbicides?**  
A: No, only works with LIME and LIQUIDLIME fill types.

## Version History

### v3.0.0 (Current)
- Simplified to hardcoded 30% usage
- Removed all UI/settings/keyboard controls
- Reduced code from 957 to 148 lines
- Automatic operation for all sprayers
- Perfect pH map correction guaranteed

### v2.0.0
- Added shop configuration system (5-100%)
- Removed automatic mode
- Removed Isaria sensor integration

### v1.0.0
- Initial release with auto/manual modes
- PWM nozzle control
- Isaria sensor integration

## Support

- **Issues**: Report bugs via [GitHub Issues](https://github.com/Honzarcc/FS25_LiquidLime/issues)
- **Questions**: Check existing issues or create a new one

## Credits

- **Author**: Honzarcc
- **Engine**: Giants Engine (Farming Simulator 25)
- **LiquidLime**: Fearless

## License

This mod is provided as-is for personal use in Farming Simulator 25. 

---

**Enjoy efficient lime spreading and happy farming! 🚜🌾**
