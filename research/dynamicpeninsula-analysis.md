# Dynamic Peninsula Analysis

**Phase:** 01  
**Agent:** Research  
**Date:** 2026-08-22  
**Confidence:** HIGH (85%)

---

## Overview

Dynamic Peninsula is a jailbreak tweak by Elias Limneos that brings Dynamic Island-like features to notched iPhones. It is a key reference for the Dynamic Notch project.

**Author:** Elias Limneos  
**Repository:** https://limneos.net/dynamicpeninsula/  
**Price:** $3.99  
**Support:** iOS 12.0 - 16.4 (jailbroken devices)

---

## Features

### Supported Animations

| Feature | Description | Status |
|---------|-------------|--------|
| **Calls** | Waveform during phone calls | ✅ Implemented |
| **Timers** | Live counter for active timers | ✅ Implemented |
| **Music/Now Playing** | Waveform and album artwork | ✅ Implemented |
| **Do Not Disturb** | Moon indicator | ✅ Implemented |
| **Screen Recording** | Live recording indicator | ✅ Implemented |
| **Bluetooth Devices** | Device name and battery level | ✅ Implemented |
| **Volume/Mute Switch** | Ringer/silent mode glyph | ✅ Implemented |
| **Battery Charging** | Charging ring animation | ✅ Implemented |
| **Watch Charging** | Watch charging events | ✅ Implemented |
| **System Toggles** | Toggle events | ✅ Implemented |
| **Face ID Alerts** | Face ID detection (iOS 14/15) | ✅ Implemented |
| **Apple Maps Navigation** | Navigation indicators (iOS 14/15) | ✅ Implemented |

---

## Device Compatibility

### Supported Devices (Notched iPhones)

| Device | Chip | Status |
|--------|------|--------|
| iPhone X | A11 | ✅ Supported |
| iPhone XS | A12 | ✅ Supported |
| iPhone XS Max | A12 | ✅ Supported |
| iPhone XR | A12 | ✅ Supported |
| iPhone 11 | A13 | ✅ Supported |
| iPhone 11 Pro | A13 | ✅ Supported |
| iPhone 11 Pro Max | A13 | ✅ Supported |
| iPhone 12 series | A14 | ✅ Supported |
| iPhone 13 series | A15 | ✅ Supported |

### Display Types

- **OLED:** Better visual integration (black merges with notch)
- **LCD:** Visible TrueDepth camera and notch area

---

## Technical Implementation

### Rendering Approach

Dynamic Peninsula renders UI elements around the physical notch:

1. **Compact State:** Small indicators flanking the notch
2. **Expanded State:** Larger UI with animations
3. **Custom Layout:** Designed for wider notch aesthetic

### Key Differences from Dynamic Island

| Aspect | Dynamic Island | Dynamic Peninsula |
|--------|---------------|-------------------|
| Hardware | Pill-shaped cutout | Physical notch |
| Pixels | OLED around camera | Around notch area |
| System | Apple-managed | Tweak-managed |
| API | ActivityKit/WidgetKit | Direct rendering |

---

## Configuration

### Preference Pane

Dynamic Peninsula adds a Settings pane with:

1. **Master Toggle** - Enable/disable entirely
2. **Individual Toggles:**
   - Calls
   - Timers
   - Music
   - Do Not Disturb
   - Screen Recording
   - Bluetooth Devices
   - Volume Switches
   - Battery Charging

### No Respring Required

Changes apply immediately without respring.

---

## Relevance to Dynamic Notch

### What We Can Learn

1. **Animation Patterns:**
   - Charging ring animation
   - Waveform for calls and music
   - Timer counter
   - Bluetooth device indicators

2. **Layout Strategy:**
   - Compact vs expanded states
   - Flanking indicators around notch
   - Smooth transitions

3. **Feature Set:**
   - Music playback
   - Phone calls
   - Timers
   - Charging status
   - Bluetooth connections
   - Do Not Disturb
   - Screen recording

### Key Differences

| Aspect | Dynamic Peninsula | Dynamic Notch |
|--------|-------------------|---------------|
| Platform | Jailbroken iOS 12-16 | Stock iOS 27 (no jailbreak) |
| Exploit | None (jailbreak) | BadQuery sandbox escape |
| Target | All notched iPhones | A13+ devices only |
| System Access | Full (jailbreak) | Limited (sandbox) |

---

## Implementation Considerations

### For Dynamic Notch Project

1. **Animation Style:** Study Dynamic Peninsula's fluid animations
2. **Event Detection:** Learn how it detects system events
3. **Layout Calculations:** Understand notch-relative positioning
4. **Performance:** Note animation smoothness techniques

### Limitations on Stock iOS

- Cannot use jailbreak APIs
- Must rely on public APIs where possible
- Private API usage must be careful (sandbox)
- Animation system may differ

---

## Summary

| Item | Status | Confidence |
|------|--------|------------|
| Feature set documented | VERIFIED | 95% |
| Device compatibility understood | VERIFIED | 90% |
| Animation patterns identified | HIGH | 80% |
| Layout strategy understood | HIGH | 80% |
| Relevance to project assessed | HIGH | 85% |

**Status:** COMPLETE  
**Next:** Create springboard-research.md
