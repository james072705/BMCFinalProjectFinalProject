# PC Store Theme - Quick Visual Reference

## 🎨 Color Swatches

```
┌─────────────────────────────────────────────────────┐
│ PRIMARY PALETTE                                     │
├─────────────────────────────────────────────────────┤
│ ███ Deep Blue       #0A192F  - Background/Primary  │
│ ███ Cyber Silver    #BCC6D5  - Text/Accents        │
│ ███ Neon Green      #64FFDA  - Highlights/CTAs     │
│ ███ Charcoal        #8892B0  - Body text           │
│ ███ Light Gray      #1E2A3A  - Cards/Surfaces      │
│ ███ Error Red       #FF5252  - Errors              │
└─────────────────────────────────────────────────────┘
```

## 📐 Spacing System

All spacing uses multiples of 4px for consistency:

```
4px, 8px, 12px, 16px, 20px, 24px, 32px, 40px
```

## 🔤 Typography Scale

```
POPPINS FONT FAMILY
├─ 32px / W600 / -0.5 letter → Headlines (Hero)
├─ 24px / W600 / 0.0 letter → Section Titles
├─ 20px / W600 / 0.5 letter → Page Headers
├─ 17px / W700 / 0.3 letter → Product Prices
├─ 16px / W600 / 0.2 letter → Product Names
├─ 16px / W400 / 0.0 letter → Body Text
├─ 14px / W500 / 0.3 letter → Labels, Captions
└─ 12px / W600 / 1.2 letter → Badges, Tags
```

## 🔘 Border Radius Guide

```
Component              Radius
──────────────────────────────────────────────
Cards                  20px
Buttons                16px
Input Fields           16px
Category Chips         24px
```

## 📱 Responsive Breakpoints

```
Screen Size          Columns
──────────────────────────────────────────────────────
< 800px (Mobile)        2
800-1200px (Tablet)     3
> 1200px (Desktop)      4
```

## 🎨 Component Styles

### App Bar
```
Background:   Deep Blue (#0A192F)
Foreground:   Cyber Silver (#BCC6D5)
Elevation:    1
```

### Product Card
```
Background:   Light Gray (#1E2A3A)
Radius:       20px
Elevation:    3
```

### Buttons (Elevated)
```
Background:   Neon Green (#64FFDA)
Text:         Deep Blue (#0A192F)
Padding:      16px × 32px
Radius:       16px
```

### Category Chips
```
Selected:
  - Background: Neon Green (#64FFDA)
  - Text: Deep Blue (#0A192F)

Unselected:
  - Background: Light Gray (#1E2A3A)
  - Border: 1.5px Cyber Silver (#BCC6D5)
  - Text: Cyber Silver (#BCC6D5)
```

## 🎯 Icon Usage

```
Style:        Outlined
Size:         24px (standard), 48-64px (empty states)
Color:        Cyber Silver (#BCC6D5) or contextual

Common Icons:
├─ shopping_bag_outlined
├─ receipt_long_outlined
├─ dashboard_outlined
├─ person_outline
├─ computer_outlined
└─ forum_outlined
```

## 🏷️ Text Hierarchy Example

```
┌──────────────────────────────────────────────┐
│  Build Your Dream PC              ← 32px/W600│
│  High-performance parts for every...  ← 16px │
│  ▬▬▬▬                              ← 3px line│
├──────────────────────────────────────────────┤
│  [All] [Laptop] [PC Computer]     ← 14px/W600│
├──────────────────────────────────────────────┤
│  ┌────────────┐  ┌────────────┐            │
│  │   IMAGE    │  │   IMAGE    │            │
│  │            │  │            │            │
│  ├────────────┤  ├────────────┤            │
│  │ Name  16px │  │ Name  16px │ ← W600     │
│  │ ₱1,999 17px│  │ ₱1,999 17px│ ← W700     │
│  └────────────┘  └────────────┘            │
└──────────────────────────────────────────────┘
```

---

**Quick Reference Card Created:** November 8, 2025
**For:** PC Store E-Commerce Theme
**Framework:** Flutter (Material 3 + Google Fonts)
