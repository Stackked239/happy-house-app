# PWA Implementation Guide

This document describes the Progressive Web App (PWA) implementation for Happy House Cleaning Scheduler.

## Overview

The Happy House app is now a fully functional Progressive Web App that can be installed on devices and works offline.

## Features Implemented

### 1. Web App Manifest (`/public/manifest.json`)
- App metadata (name, description, theme colors)
- Icon configuration for all device sizes
- Display mode set to "standalone" for native-like experience
- Shortcuts for quick access to main features
- Categories and platform-specific settings

**Theme Colors:**
- Primary: `#6366f1` (Indigo)
- Background: `#f8fafc` (Light gray-blue)

### 2. Service Worker (`/public/service-worker.js`)

#### Caching Strategies:

**Cache-First (Static Assets & Images)**
- HTML, CSS, JavaScript files
- Fonts and icons
- Images and avatars
- Best for: Assets that don't change frequently

**Network-First (API Calls)**
- Supabase API requests
- Dynamic data fetching
- Fallback to cache when offline
- Best for: Data that needs to be fresh

**Offline Fallback**
- Custom offline page for navigation
- Graceful degradation when offline
- Helpful messaging about available features

#### Cache Management:
- Version-based cache naming (`v1.0.0`)
- Automatic cleanup of old caches
- Size limits (50 dynamic, 30 images)
- TTL of 24 hours for cached responses

### 3. Offline Page (`/public/offline.html`)
- Modern gradient design matching app aesthetic
- Lists available offline features
- Auto-retry when connection restored
- Animated status indicator

### 4. Install Prompt Component (`/src/components/pwa/InstallPrompt.tsx`)
- Beautiful bottom sheet design
- Lists benefits of installation
- "Install" and "Not Now" actions
- Dismissal memory (7 days)
- Gradient background with theme colors

### 5. PWA Hook (`/src/hooks/usePWA.ts`)
- Detects install availability
- Handles `beforeinstallprompt` event
- Manages install state and dismissal
- Provides install/dismiss functions

## File Structure

```
public/
├── manifest.json           # Web app manifest
├── service-worker.js       # Service worker with caching
├── offline.html           # Offline fallback page
└── icons/                 # App icons (need to be generated)
    ├── icon-72x72.png
    ├── icon-96x96.png
    ├── icon-128x128.png
    ├── icon-144x144.png
    ├── icon-152x152.png
    ├── icon-192x192.png
    ├── icon-384x384.png
    ├── icon-512x512.png
    ├── icon-192x192-maskable.png
    └── icon-512x512-maskable.png

src/
├── components/
│   └── pwa/
│       └── InstallPrompt.tsx   # Install prompt UI
└── hooks/
    └── usePWA.ts               # PWA logic hook

index.html                      # Updated with PWA meta tags
main.tsx                        # Service worker registration
App.tsx                         # InstallPrompt integration
vite.config.ts                  # Build optimization
```

## Installation

The PWA is automatically configured. No additional dependencies needed.

## Testing

### Local Development

1. **Build the app:**
   ```bash
   npm run build
   ```

2. **Serve the production build:**
   ```bash
   npm run preview
   ```

3. **Test in Chrome DevTools:**
   - Open DevTools (F12)
   - Go to Application tab
   - Check Manifest section
   - Check Service Workers section
   - Use "Add to home screen" to test install

### Testing Offline Mode

1. Open DevTools > Network tab
2. Check "Offline" checkbox
3. Navigate around the app
4. Verify cached content loads
5. Verify offline page appears for uncached routes

### Testing Install Prompt

1. Open app in Chrome (desktop or mobile)
2. Wait for install prompt to appear (bottom of screen)
3. Click "Install App"
4. Verify app installs to home screen
5. Open installed app and verify standalone mode

## Browser Support

### Desktop
- ✅ Chrome 45+
- ✅ Edge 17+
- ✅ Safari 11.1+ (limited)
- ⚠️ Firefox (install prompt not supported)

### Mobile
- ✅ Chrome Android 40+
- ✅ Safari iOS 11.3+
- ✅ Samsung Internet 4+
- ✅ Edge Mobile

## Deployment

### Vercel Configuration

Add to `vercel.json`:

```json
{
  "headers": [
    {
      "source": "/service-worker.js",
      "headers": [
        {
          "key": "Cache-Control",
          "value": "public, max-age=0, must-revalidate"
        },
        {
          "key": "Service-Worker-Allowed",
          "value": "/"
        }
      ]
    },
    {
      "source": "/manifest.json",
      "headers": [
        {
          "key": "Content-Type",
          "value": "application/manifest+json"
        }
      ]
    }
  ]
}
```

### HTTPS Requirement

PWA requires HTTPS in production. Vercel provides this automatically.

## Icon Generation (IMPORTANT)

**You need to generate PWA icons before deploying.** See `/public/icons/README.md` for instructions.

### Quick Icon Generation:

1. **Using PWA Builder:**
   - Go to https://www.pwabuilder.com/imageGenerator
   - Upload your logo (512x512 minimum)
   - Download generated icons
   - Place in `/public/icons/`

2. **Using Real Favicon Generator:**
   - Go to https://realfavicongenerator.net/
   - Upload your logo
   - Configure settings
   - Download and extract to `/public/icons/`

## Monitoring & Debugging

### Service Worker Status

Check service worker status in browser console:
```javascript
navigator.serviceWorker.getRegistrations().then(registrations => {
  console.log('Service Workers:', registrations)
})
```

### Clear Cache (for testing)

```javascript
// Clear all caches
caches.keys().then(names => {
  names.forEach(name => caches.delete(name))
})

// Unregister service worker
navigator.serviceWorker.getRegistrations().then(registrations => {
  registrations.forEach(reg => reg.unregister())
})
```

### Chrome DevTools

- **Application > Manifest**: Verify manifest is loaded correctly
- **Application > Service Workers**: Check SW status and update
- **Application > Cache Storage**: Inspect cached resources
- **Lighthouse**: Run PWA audit for score and recommendations

## Lighthouse PWA Checklist

The implementation should pass these Lighthouse PWA criteria:

- ✅ Registers a service worker
- ✅ Responds with 200 when offline
- ✅ Contains a web app manifest
- ✅ Configured for a custom splash screen
- ✅ Sets theme-color meta tag
- ✅ Provides valid apple-touch-icon
- ✅ Viewport is mobile-optimized
- ⚠️ Icons exist (need to generate)

## Future Enhancements

### Background Sync
Add background sync for task completions when offline:

```javascript
// In service worker
self.addEventListener('sync', (event) => {
  if (event.tag === 'sync-tasks') {
    event.waitUntil(syncPendingTasks())
  }
})
```

### Push Notifications
Add push notifications for task reminders:

```javascript
// Request notification permission
Notification.requestPermission().then(permission => {
  if (permission === 'granted') {
    // Subscribe to push notifications
  }
})
```

### App Shortcuts
Add more shortcuts to manifest for quick access to specific features:

```json
{
  "shortcuts": [
    {
      "name": "Add Task",
      "url": "/tasks/new",
      "icons": [{"src": "/icons/add-task.png", "sizes": "96x96"}]
    }
  ]
}
```

## Troubleshooting

### Install Prompt Not Showing

1. Check service worker is registered
2. Verify manifest is loaded (DevTools > Application > Manifest)
3. Ensure HTTPS (required in production)
4. Check browser compatibility
5. Clear cache and hard reload
6. Verify you haven't dismissed it recently (7-day expiry)

### Service Worker Not Updating

1. Service workers cache aggressively
2. Use "Update on reload" in DevTools during development
3. Implement version checking in production
4. Use `registration.update()` to force check

### Offline Mode Not Working

1. Check service worker is active
2. Verify caching strategies in DevTools > Application > Cache Storage
3. Check network requests are being intercepted
4. Verify offline.html is cached

### Icons Not Loading

1. Generate and place icons in `/public/icons/`
2. Verify icon paths in manifest.json
3. Check icons are served correctly (DevTools > Network)
4. Clear cache after adding icons
5. Test with Lighthouse

## Resources

- [MDN PWA Guide](https://developer.mozilla.org/en-US/docs/Web/Progressive_web_apps)
- [Web.dev PWA](https://web.dev/progressive-web-apps/)
- [Service Worker API](https://developer.mozilla.org/en-US/docs/Web/API/Service_Worker_API)
- [Web App Manifest](https://developer.mozilla.org/en-US/docs/Web/Manifest)
- [PWA Builder](https://www.pwabuilder.com/)

## Support

For issues or questions about the PWA implementation, check:
1. Browser console for errors
2. Chrome DevTools Application tab
3. Lighthouse PWA audit results
4. This documentation

## License

Same as Happy House Cleaning Scheduler application.
