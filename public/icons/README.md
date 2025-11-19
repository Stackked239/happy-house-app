# PWA Icons

This directory contains the icons for the Progressive Web App.

## Required Icon Sizes

The following icon sizes are needed for optimal PWA support:

- **72x72** - Small icon
- **96x96** - Medium icon
- **128x128** - Medium-large icon
- **144x144** - Large icon
- **152x152** - Apple touch icon (iPad)
- **192x192** - Standard Android icon
- **384x384** - Large Android icon
- **512x512** - Extra large icon (splash screens)

## Icon Requirements

1. **Format**: PNG format with transparency
2. **Content**: Should contain your app logo/branding
3. **Safe Zone**: Keep important content within 80% of the icon area
4. **Background**: Can be transparent or use your brand color (#6366f1)

## Maskable Icons

For Android adaptive icons, you need maskable versions:
- **192x192-maskable.png**
- **512x512-maskable.png**

Maskable icons should have:
- Important content in the center 40% (safe zone)
- Full bleed to edges (no transparency in corners)
- Background color that matches your theme

## How to Generate Icons

### Option 1: Using an online tool
1. Go to https://realfavicongenerator.net/ or https://www.pwabuilder.com/imageGenerator
2. Upload your source logo (at least 512x512 PNG)
3. Generate all required sizes
4. Download and place in this directory

### Option 2: Using a design tool
1. Create icons in Figma, Sketch, or Photoshop
2. Export at all required sizes
3. Ensure proper padding and safe zones
4. Save as PNG with transparency (where appropriate)

### Option 3: Using ImageMagick (command line)
```bash
# Install ImageMagick first
brew install imagemagick  # macOS
sudo apt-get install imagemagick  # Linux

# Generate icons from a source 512x512 image
convert icon-source.png -resize 72x72 icon-72x72.png
convert icon-source.png -resize 96x96 icon-96x96.png
convert icon-source.png -resize 128x128 icon-128x128.png
convert icon-source.png -resize 144x144 icon-144x144.png
convert icon-source.png -resize 152x152 icon-152x152.png
convert icon-source.png -resize 192x192 icon-192x192.png
convert icon-source.png -resize 384x384 icon-384x384.png
convert icon-source.png -resize 512x512 icon-512x512.png
```

## Current Status

**ICONS NEEDED**: Please generate and add the required icon files to this directory.

Until proper icons are generated, the PWA will use the default Vite logo as a fallback. For the best user experience, create proper icons using one of the methods above.

## Testing

After adding icons:
1. Run `npm run build`
2. Test the PWA in Chrome DevTools > Application > Manifest
3. Verify all icons are loading correctly
4. Test install prompt on mobile device
5. Check icon appearance on home screen after installation
