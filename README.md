# BusTicket App

A Flutter bus ticketing application with a clean, paper-like black and white UI design.

## Features

### ✅ Completed
- **Login Screen**: Clean authentication interface with email/password inputs and guest access
- **Bottom Navigation**: Home, Tickets, Profile, and Settings tabs
- **Paper-like Design System**: Black and white theme with newspaper-inspired typography
- **Custom UI Components**: Buttons, input fields, cards, and other reusable components
- **Home Screen**: Bus search functionality with date picker and location selection
- **Profile Screen**: User profile management interface
- **Settings Screen**: App preferences and configuration options
- **Tickets Screen**: Placeholder for user tickets

### 🎨 Design System
- **Theme**: Paper-like black and white design with subtle grays
- **Typography**: Georgia font for headings, system font for body text
- **Colors**: 
  - Paper White (#FFFFFD)
  - Ink Black (#1A1A1A)
  - Charcoal Gray (#2D2D2D)
  - Light Gray (#F5F5F5)
  - Medium Gray (#E0E0E0)
  - Shadow Gray (#BDBDBD)

### 📁 Project Structure
```
lib/
├── main.dart                 # App entry point
├── themes/
│   └── app_theme.dart       # Paper-like theme configuration
├── screens/
│   ├── login_screen.dart    # Authentication screen
│   ├── main_screen.dart     # Bottom navigation wrapper
│   ├── home_screen.dart     # Bus search and popular routes
│   ├── tickets_screen.dart  # User tickets (mockup)
│   ├── profile_screen.dart  # User profile management
│   └── settings_screen.dart # App settings and preferences
└── widgets/
    ├── paper_button.dart    # Custom button components
    ├── paper_input.dart     # Custom input field components
    └── paper_components.dart # Cards, containers, and other UI components
```

### 🚀 Getting Started

1. **Install Dependencies**
   ```bash
   flutter pub get
   ```

2. **Run the App**
   ```bash
   flutter run
   ```

3. **Build for Release**
   ```bash
   flutter build apk        # For Android
   flutter build ios        # For iOS
   ```

### 🎯 UI Components

#### PaperButton
Custom button component with multiple variants:
- `PaperButtonType.primary` - Filled black button
- `PaperButtonType.secondary` - White button with border
- `PaperButtonType.outline` - Outlined button
- `PaperButtonType.text` - Text-only button

#### PaperInput
Custom input field component with support for:
- Email, password, text, number, and phone input types
- Custom validation
- Prefix and suffix icons
- Paper-like styling

#### PaperComponents
Additional UI components:
- `PaperCard` - Elevated card with shadow
- `PaperContainer` - Container with paper-like styling
- `PaperListTile` - Custom list item
- `PaperChip` - Selectable chip component
- `PaperBadge` - Notification badge

### 📱 Screens

#### Login Screen
- Email and password authentication
- Form validation
- Guest access option
- Loading states

#### Home Screen
- Bus search form with from/to locations
- Date picker for travel date
- Quick action cards
- Popular routes display
- Location picker modal

#### Profile Screen
- User information display
- Profile management options
- Travel history access
- Payment methods

#### Settings Screen
- App preferences (notifications, location)
- Language and currency selection
- About and legal information
- App version display

### 🔧 Technical Notes

- Built with Flutter 3.x
- Material Design 3 with custom theming
- Responsive design principles
- Clean architecture with organized file structure
- Custom components for consistent UI/UX

### 📝 Next Steps

The app structure is complete with mockup functionality. To make it production-ready, you would need to:

1. **Backend Integration**
   - User authentication API
   - Bus search and booking API
   - Payment processing
   - User profile management

2. **Data Management**
   - State management (Provider, Riverpod, or Bloc)
   - Local storage for user preferences
   - Caching for offline functionality

3. **Additional Features**
   - Push notifications
   - Maps integration
   - Real-time tracking
   - Multi-language support

### 🎨 Design Philosophy

The app follows a paper-like, newspaper-inspired design system:
- High contrast black and white color scheme
- Clean typography with readable fonts
- Subtle shadows and borders for depth
- Minimalist approach with focus on functionality
- Consistent spacing and component sizing

### 🗺️ Milestones (UI-only, no backend)

#### Milestone 1 — Core Booking Experience
- Advanced search filters: price slider, time window, operators, amenities, bus type; applied filter chips and clear-all
- Multi-day date picker: cheapest-day badges (mock); sticky selected date bar
- Results list polish: inline badges (refundable, express), sorting dropdown, sticky summary bar
- Bus details: reviews block (list + star breakdown), operator profile sheet, “similar buses” carousel
- Seat selection: floating legend, seat type tags (window/aisle/extra), quick actions (best seats, bulk selection), price overlays

#### Milestone 2 — Checkout & Tickets
- Checkout: promo code input (apply state), fare breakdown card (base/taxes/fees/discount), collapsible billing address section
- Payment methods vault (UI): saved methods list, add/edit/remove; brand icons
- Ticket details: QR placeholder, share/print, trip timeline (Booked → Departed → Completed), map placeholder, “Add to calendar” mock success

#### Milestone 3 — Profile & Settings
- Profile editing: avatar placeholder, name/email/phone with validation
- Preferences: currency, language, time format, seat preference, theme mode
- Documents: ID upload placeholders with status chips (Pending/Verified/Rejected)
- Loyalty (mock): points balance, tier progress bar, reward carousel

#### Milestone 4 — Notifications & Support
- Notifications center: tabs (All/Trips/Promotions/System), unread badges, swipe-to-archive
- In-app banners: promo ribbons and advisories (dismissible)
- Help Center: searchable FAQ, categories, empty states
- Chat UI (mock): conversation list, chat thread with quick replies (send disabled)

#### Milestone 5 — Accessibility, i18n & States
- Accessibility pass: large text support, min tap targets, semantic labels
- RTL support pass: proper mirroring for Arabic/Hebrew
- High-contrast theme variant (UI-only)
- Offline/error states: uniform skeletons, empty screens, inline error banners, retry bars

#### Milestone 6 — Polish & Micro-interactions
- Page transitions and micro-animations (chip select, button press, loaders)
- Optional Lottie hooks for success/empty/loading
- Perceived performance: consistent shimmer patterns, list placeholders, reduced layout shifts
