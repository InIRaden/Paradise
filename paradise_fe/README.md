# 🛡️ GuardianAI - Modern Parental Control App

> **Protecting with Care** - AI-powered parental control app dengan modern UI/UX design

## 📱 Overview

GuardianAI adalah aplikasi mobile (Android-first) yang dirancang untuk membantu orang tua memantau dan melindungi anak-anak mereka dari konten berbahaya di internet. Aplikasi ini fokus pada **UI/UX modern** dengan pendekatan **mental wellbeing** yang ramah dan tidak intimidatif.

## ✨ Features

### Screens
1. **Splash Screen** - Animasi intro yang smooth dengan gradient background
2. **Onboarding** (3 slides) - Pengenalan fitur dengan ilustrasi modern
3. **Home/Dashboard** - Overview proteksi dengan stats cards & chart
4. **Risk Overview** - Visualisasi risiko dengan donut & line chart
5. **Activity History** - List aktivitas dengan filter berdasarkan risk level
6. **Insights & Guidance** - Rekomendasi & tips parenting positif
7. **Profile & Settings** - Pengaturan akun & preferensi (termasuk dark mode)

### UI Components
- ✅ **RiskBadge** - Badge untuk menampilkan level risiko (Low/Medium/High)
- ✅ **StatCard** - Card untuk statistik di dashboard
- ✅ **ActivityCard** - Card untuk list aktivitas dengan timestamp
- ✅ **InsightCard** - Card untuk insight & rekomendasi

### Design System
- 🎨 **Modern Color Palette** - Soft blue & green untuk mental wellbeing
- 📝 **Typography** - Inter font dengan hierarchy yang jelas
- 🌓 **Dark Mode Support** - Full light & dark theme
- 📐 **Consistent Spacing** - Token-based spacing system
- 🔲 **Rounded Corners** - 12-16px radius untuk tampilan modern
- 💫 **Subtle Shadows** - Low elevation untuk depth yang lembut

## 🎨 Design Philosophy

### Visual Style
- ✅ Modern minimalistic
- ✅ Clean layout dengan whitespace lega
- ✅ Card-based design
- ✅ Soft, non-intimidating colors
- ✅ Mental health-friendly UI

### Colors
- **Primary**: Soft Blue (#6B9BD1)
- **Secondary**: Soft Green (#81C784)
- **Background**: Light (#F8F9FA) / Dark (#1A1D1F)
- **Risk Colors**: 
  - Low: Green (#81C784)
  - Medium: Yellow (#FFD54F)
  - High: Red (#FF8A80)

### Typography
- **Font Family**: Inter (via Google Fonts)
- **Display**: 32-24px, Bold
- **Headline**: 22-16px, SemiBold
- **Body**: 16-12px, Regular
- **Label**: 14-10px, Medium

## 🚀 Getting Started

### Prerequisites
```bash
Flutter SDK: ^3.9.0
Dart SDK: ^3.9.0
```

### Installation

1. **Clone repository**
```bash
cd paradise_fe
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run app**
```bash
flutter run
```

## 📦 Dependencies

```yaml
# UI & Design
google_fonts: ^6.1.0        # Inter font
flutter_svg: ^2.0.9         # SVG support

# State Management
provider: ^6.1.1            # Simple state management

# Animations & UI
animations: ^2.0.11         # Smooth transitions
smooth_page_indicator: ^1.1.0  # Onboarding dots

# Charts
fl_chart: ^0.66.0           # Beautiful charts

# Utils
intl: ^0.19.0              # Date formatting
```

## 📁 Project Structure

```
lib/
├── config/
│   └── app_theme.dart          # Theme, colors, typography, spacing
├── constants/
│   └── dummy_data.dart         # Dummy data untuk demo
├── providers/
│   └── theme_provider.dart     # Theme state management
├── widgets/
│   ├── risk_badge.dart         # Risk level badge component
│   ├── stat_card.dart          # Statistics card component
│   ├── activity_card.dart      # Activity list item component
│   └── insight_card.dart       # Insight/recommendation card
├── screens/
│   ├── splash_screen.dart      # Splash screen dengan animasi
│   ├── onboarding_screen.dart  # 3-slide onboarding
│   ├── main_screen.dart        # Bottom navigation container
│   ├── home_screen.dart        # Dashboard/home
│   ├── risk_overview_screen.dart  # Risk analysis & charts
│   ├── activity_screen.dart    # Activity history dengan filter
│   ├── insight_screen.dart     # Insights & guidance
│   └── profile_screen.dart     # Profile & settings
└── main.dart                   # App entry point
```

## 🎯 UI Highlights

### Navigation
- **Custom Bottom Navigation** dengan 5 menu:
  - 🏠 Home
  - 🛡️ Risk
  - 📋 Activity
  - 💡 Insights
  - 👤 Profile
- Active state dengan background & icon yang berubah
- Smooth animation pada transitions

### Charts & Visualizations
- **Bar Chart** - Weekly activity di Home
- **Donut Chart** - Risk distribution di Risk Overview
- **Line Chart** - 30-day risk trend
- Semua menggunakan `fl_chart` dengan styling custom

### Interactions
- **Tap actions** pada cards
- **Filter chips** untuk activity list
- **Modal bottom sheet** untuk detail
- **Dialogs** untuk insights
- **Switch toggles** untuk settings

### Animations
- **Fade & Scale** pada splash screen
- **Page transitions** yang smooth
- **Active state animations** di bottom nav
- Semua micro-interactions halus dan tidak berlebihan

## 🌓 Dark Mode

Dark mode dapat diaktifkan dari **Profile > Settings > Dark Mode toggle**.

Theme akan otomatis berganti dengan smooth transition, termasuk:
- Background colors
- Surface colors
- Text colors
- Card colors
- Chart colors

## 📊 Dummy Data

Semua data dalam aplikasi adalah **dummy/mock data** untuk keperluan presentasi dan demo. Data meliputi:

- Dashboard statistics (detections, risk score, dll)
- Risk overview data (low/medium/high percentages)
- Recent activities (6 sample activities)
- Insights & recommendations (4 sample insights)
- Weekly & monthly chart data
- User profile information

## 🎓 Untuk Presentasi PKM/Pitching

### Kelebihan UI/UX:
1. ✅ **Modern & Clean** - Tidak terlihat jadul atau kaku
2. ✅ **Mental Wellbeing Friendly** - Warna soft, tidak mengintimidasi
3. ✅ **Informative** - Data visualization yang jelas
4. ✅ **User-Friendly** - Navigasi intuitif, easy to use
5. ✅ **Professional** - Siap untuk demo & pitching
6. ✅ **Dark Mode** - Modern feature yang diminati user
7. ✅ **Responsive Feedback** - Smooth animations & interactions

### Cara Demo:
1. Mulai dari **Splash** → **Onboarding** (swipe 3 halaman)
2. Tunjukkan **Home Dashboard** dengan stats & chart
3. Navigate ke **Risk Overview** untuk show data visualization
4. Buka **Activity** dan demo filter functionality
5. Show **Insights** untuk mental wellbeing approach
6. Demo **Dark Mode** di Profile settings
7. Explain design philosophy & user-centric approach

## 🚧 Catatan Pengembangan

### Fokus Saat Ini: UI/UX Only
- ✅ Visual design & layout
- ✅ Navigation & routing
- ✅ Dummy data display
- ✅ Theme switching

### Not Implemented (Sesuai Scope):
- ❌ Backend integration
- ❌ Authentication logic
- ❌ AI/ML detection
- ❌ Real database
- ❌ Camera/permissions
- ❌ Real-time monitoring

## 👥 Target Audience

- **Primary**: Orang tua dengan anak usia 8-15 tahun
- **Secondary**: Guardian/wali yang peduli keamanan digital

## 🎨 Design References

Design mengadaptasi best practices dari:
- Modern mental health apps (Headspace, Calm style)
- Parental control apps (dengan approach yang lebih friendly)
- Material Design 3 guidelines
- Mental wellbeing color psychology

## 📝 License

Project ini dibuat untuk keperluan PKM dan presentasi aplikasi GuardianAI.

## 🙋 Support

Untuk pertanyaan atau diskusi mengenai UI/UX design, silakan hubungi tim development.

---

**Made with ❤️ for safer digital parenting**
