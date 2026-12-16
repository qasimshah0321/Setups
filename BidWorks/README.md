# BidWorks

A Flutter mobile app for a bidding marketplace: post vehicles, electronics, property or services, receive bids, chat with buyers, and pay through escrow.

The UI is built from the Google Stitch project "Bidding Marketplace Platform" (28 screens). The original Stitch HTML exports are in [`design/`](design/).

## Screens

| Module | Screens |
| --- | --- |
| Onboarding & Auth | Splash, Onboarding (3 slides), Sign In, Choose Account Type, Verify OTP, Register (steps 2–5) |
| Home & Discovery | Home, Explore (search + category filter), Listing Detail, Place Bid sheet |
| Post Ad | Category & type, Details & photos, Price & location, Review & publish |
| Orders & Payments | Activity (Orders / My Ads / My Bids / Chats), Order Detail, Checkout, Payment Successful, Escrow Status |
| Chat & Account | Chat Thread, Multi-select delete, Account, Edit Profile, My Reviews, Notifications, Payout Setup |

## Download

**[BidWorks-1.0.0.apk](BidWorks-1.0.0.apk)** (Android, 51.6 MB): copy it to an Android phone and open it to install. Android asks you to allow installs from that source the first time.

This build is signed with Flutter's debug key, so it is for testing and sideloading, not for the Play Store.

## Run

Requires Flutter 3.47 or later.

```sh
flutter pub get
flutter run            # connected Android/iOS device or emulator
flutter run -d chrome  # web preview (shown at phone width)
```

## Project layout

```
lib/
  app/routes.dart        named routes; the flow between screens
  theme/                 colours, type scale, spacing (from the Stitch design tokens)
  data/mock_data.dart    sample listings, orders, bids, chats, reviews
  widgets/               shared buttons, fields, cards, listing cards
  screens/               one folder per module
assets/images/           listing, avatar and onboarding images from Stitch
design/                  Stitch HTML exports used as the reference
```

## Status

UI only. All data is sample data and nothing is sent to a server: sign-in, bids, chat, checkout and payout setup are not connected to a backend or payment provider yet.
