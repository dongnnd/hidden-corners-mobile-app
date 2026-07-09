---
name: Hidden Corners
colors:
  surface: '#fdf8f7'
  surface-dim: '#ddd9d8'
  surface-bright: '#fdf8f7'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f7f3f1'
  surface-container: '#f1edec'
  surface-container-high: '#ebe7e6'
  surface-container-highest: '#e6e2e0'
  on-surface: '#1c1b1b'
  on-surface-variant: '#4a463f'
  inverse-surface: '#31302f'
  inverse-on-surface: '#f4f0ee'
  outline: '#7b776e'
  outline-variant: '#ccc6bc'
  surface-tint: '#615e59'
  primary: '#615e59'
  on-primary: '#ffffff'
  primary-container: '#fff9f2'
  on-primary-container: '#76726d'
  inverse-primary: '#cbc6bf'
  secondary: '#9b4430'
  on-secondary: '#ffffff'
  secondary-container: '#fd9077'
  on-secondary-container: '#752817'
  tertiary: '#496800'
  on-tertiary: '#ffffff'
  tertiary-container: '#f3ffd5'
  on-tertiary-container: '#5b7d11'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#e7e2db'
  primary-fixed-dim: '#cbc6bf'
  on-primary-fixed: '#1d1b17'
  on-primary-fixed-variant: '#494642'
  secondary-fixed: '#ffdad2'
  secondary-fixed-dim: '#ffb4a3'
  on-secondary-fixed: '#3d0600'
  on-secondary-fixed-variant: '#7c2d1b'
  tertiary-fixed: '#c8f17a'
  tertiary-fixed-dim: '#add461'
  on-tertiary-fixed: '#131f00'
  on-tertiary-fixed-variant: '#364e00'
  background: '#fdf8f7'
  on-background: '#1c1b1b'
  surface-variant: '#e6e2e0'
typography:
  display-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 32px
    fontWeight: '800'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  headline-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 20px
    fontWeight: '700'
    lineHeight: 28px
  body-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 18px
    fontWeight: '500'
    lineHeight: 26px
  body-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '500'
    lineHeight: 24px
  label-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '700'
    lineHeight: 20px
    letterSpacing: 0.05em
  label-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '700'
    lineHeight: 16px
    letterSpacing: 0.05em
  button-text:
    fontFamily: Plus Jakarta Sans
    fontSize: 18px
    fontWeight: '800'
    lineHeight: 24px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 4px
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  gutter: 16px
  safe-area: 20px
---

## Brand & Style

The design system is centered on the concept of "Cozy Premium." It targets players seeking a meditative, high-quality escape. The visual language is refined and inviting, avoiding the loud, frantic aesthetics typical of hyper-casual games in favor of a polished, illustrative experience.

The style is a blend of **Modern Minimalism** and **Tactile/Skeuomorphic** elements. While the layouts remain clean and functional, individual components possess a subtle physical depth—reminiscent of high-end stationery or hand-crafted wooden toys. The emotional response should be one of "effortless discovery" and "warm accomplishment."

## Colors

This design system utilizes a palette of organic, earthy tones to reinforce the cozy atmosphere.

- **Primary & Surfaces:** Warm Cream (#FFF9F2) serves as the primary canvas for large backgrounds, while Soft Beige (#F5E6D3) is used for container surfaces and inset elements to create subtle contrast.
- **Action & Feedback:** Muted Terracotta (#E67E66) is the signature color for critical calls to action. Forest Green (#6B8E23) signifies progress, success, and nature-themed UI elements.
- **Premium:** Gold (#D4AF37) is reserved strictly for high-value rewards, premium currency, and "perfect" completion states.
- **Typography:** Dark Charcoal (#333333) ensures high legibility against the light background, while Warm Brown (#8B5E3C) is used for secondary labels and decorative borders.

## Typography

The design system uses **Plus Jakarta Sans** for its friendly, rounded geometry and modern clarity. It strikes the perfect balance between professional polish and approachable warmth.

- **Headlines:** Use Bold or ExtraBold weights. Large headers should have a slight negative letter spacing to feel "tighter" and more illustrative.
- **Labels:** Button and HUD labels use uppercase with generous letter spacing (0.05em) to improve readability at small sizes on mobile screens.
- **Hierarchy:** Ensure a clear distinction between the "World" (story/narrative text) and the "UI" (buttons/counters) by using varying weights rather than many different font sizes.

## Layout & Spacing

The design system follows a **Fixed Grid** approach for menus and a **Safe Area** model for the in-game HUD.

- **HUD Placement:** Counters (coins, stars) are anchored to the top corners with a 20px safe-area margin. 
- **Grids:** Use a 4-column grid for mobile portrait views. Level cards and collection items should follow a consistent gutter of 16px.
- **Touch Targets:** All interactive elements must maintain a minimum touch target of 44x44px, though 56px is preferred for primary navigation to enhance the "cozy/easy" feel.

## Elevation & Depth

Visual hierarchy in this design system is achieved through **Tonal Layering** and **Soft Ambient Shadows**.

- **Surfaces:** The background is the Warm Cream base. Overlays (Modals, Bottom Sheets) use the Soft Beige surface with a subtle 1px inner highlight (lighter cream) on the top edge to simulate thickness.
- **Shadows:** Use extra-diffused, low-opacity shadows tinted with the Warm Brown (#8B5E3C) rather than pure black. This keeps the depth feeling soft and natural.
- **Buttons:** Interactive elements use a "squishy" physical depth—a subtle 2-4px bottom shadow that disappears on press to provide tactile feedback.

## Shapes

The shape language is consistently **Rounded**, avoiding sharp corners entirely to maintain a gentle, friendly aesthetic.

- **Standard Elements:** 0.5rem (8px) for small chips and list items.
- **Large Containers:** 1.5rem (24px) for Level Cards, Chapter Cards, and Modals.
- **Buttons:** Full pill-shape for Primary CTA and Reward buttons to distinguish them as highly interactive.

## Components

### Game HUD
- **Resource Pills:** Use a semi-transparent Soft Beige background with a solid icon (Coin, Star) protruding slightly from the left edge.
- **Hint Counter:** A circular Terracotta button with a white magnifying glass icon and a small badge for the count.

### Buttons
- **Primary CTA:** Terracotta background, white text, pill-shaped. Uses a 4px "drop" shadow in a darker shade of terracotta.
- **Secondary:** Warm Brown outline or Soft Beige fill with Warm Brown text.
- **Premium Gold:** A gradient button from Gold (#D4AF37) to a lighter shimmer. Used for "Buy Now" or "Unlock Story."
- **Rewarded Ad:** Secondary style with a small "Play" or "Video" icon suffix.

### Cards
- **Chapter Cards:** Large, 24px rounded corners. Feature a full-bleed illustrative thumbnail with a bottom-aligned beige label area.
- **Level Cards:** Square aspect ratio. Display the level number and 1-3 stars. Locked levels feature a 40% opacity beige overlay and a central lock icon.
- **Collection Cards:** Simple beige containers with a soft inner shadow to make the collected object "pop."

### Overlays & Progress
- **Bottom Sheets:** Used for quick settings or item descriptions. Features a "handle" icon in Warm Brown.
- **Reward Pop-ups:** High-contrast layout using the Gold accent. Confetti/particle effects should use the palette colors (Terracotta, Green, Gold).
- **Progress Bars:** Use a dual-layered track. The background is a muted beige-brown; the fill is a soft Forest Green gradient. High-tier progress (e.g., Chapter Completion) uses a Gold gradient.