# PC Store Theme - Design Guide

## 🎨 Design Philosophy

This redesign transforms the e-commerce app into a **modern PC store**, inspired by tech, gaming, and modern electronics brands.

---

## Color Palette

### Primary Colors (Tech-Inspired)
```dart
kDeepBlue        #0A192F  // Rich, dark blue for primary surfaces
kCyberSilver     #BCC6D5  // Light gray for accents and text
kNeonGreen       #64FFDA  // Bright green for highlights and CTAs
kCharcoal        #8892B0  // Softer gray for body text
kLightGray       #1E2A3A  // For card backgrounds and surfaces
kErrorRed        #FF5252  // Standard error color
```

---

## Typography

**Primary Font:** **Poppins** (via Google Fonts)
- Modern, geometric, and highly readable.
- Perfect for a tech store seeking a clean and professional look.

### Text Hierarchy
- **Headline Large:** 32px, Weight 600
- **Headline Medium:** 24px, Weight 600
- **Title Large:** 20px, Weight 600
- **Body Large:** 16px, Weight 400
- **Body Medium:** 14px, Weight 400

---

## Design Elements

### 1. **Rounded Corners**
- Cards: 20px border radius
- Buttons: 16px border radius
- Input fields: 16px border radius
- Category chips: 24px border radius (pill-shaped)

### 2. **Soft Shadows**
- Cards: elevation 3-4 with 8% black opacity
- Floating elements: subtle shadow with 2-4px offset

### 3. **Generous Spacing**
- Grid spacing: 20-24px between products
- Section padding: 24-40px
- Internal component padding: 16-20px

---

## Key UI Components

### Home Screen Layout

#### 1. **App Bar**
- Dark background (kDeepBlue)
- Clean icons for a modern look

#### 2. **Hero Section**
- Gradient background from `kLightGray` to `kDeepBlue`
- Large, bold headline: "Build Your Dream PC"
- Subheadline: "High-performance parts for every build"
- Decorative accent line in `kNeonGreen`

#### 3. **Category Filter**
- Horizontal scroll of pill-shaped chips
- Selected state: filled with `kNeonGreen`
- Unselected: surface color with a `kCyberSilver` border
- Categories: All, Laptop, PC Computer

#### 4. **Product Grid**
- Responsive: 2 cols (mobile), 3 cols (tablet), 4 cols (desktop)
- Generous spacing between cards (20px horizontal, 24px vertical)

---

## Files Modified

1. **`lib/main.dart`**
   - Updated color palette constants
   - Comprehensive theme configuration

2. **`lib/screens/home_screen.dart`**
   - Updated hero section and categories
   - Updated colors to use the new theme

3. **`lib/screens/edit_product_screen.dart`**
    - Updated to use theme colors instead of hardcoded values

---

**Design completed:** November 8, 2025  
**Designer:** AI Assistant (Professional Flutter UI/UX Designer)  
**Theme:** PC Store  
**Inspiration:** Tech, Gaming, Modern Electronics
