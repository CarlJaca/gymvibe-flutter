# Gym Vibe Davao — Audit & Implementation Plan

## Phase 1: Audit Findings (read-only)

### Architecture
- Flutter + Provider (ChangeNotifier), 15 providers, named routes (AppRoutes), Firebase Auth/Firestore/Storage/App Check, offline persistence disabled. Hybrid data: bundled 15-gym JSON (GymRepository) + Firestore supplementary.
- 3 roles: user, gym owner, super admin with route guards (RoleGuard, SuperAdminGuard).
- Tests: only gym_data_test.dart (dataset validation) + widget smoke test. No service/provider tests.

### Key Issues Identified

1. **Jaccard Similarity (recommendation_service.dart)**: Single-set Jaccard over mixed prefixed attributes (goal:, facility:, budget:, trainer:, distance:, gymtype:). "Any Distance"/"Any"/"No Preference" handled by removing those prefixes from both sets — distorts union/intersection and can inflate scores. Budget is bucketed into price tiers (reasonable). But category-level scores not exposed; matched/unmatched lists derived against original prefs inconsistently (distance matching uses separate branch). Empty-set handling returns 0.0 when both empty (ok) but when one empty, intersection/union = 0/n = 0 (ok). No division-by-zero guard beyond empty+empty. Preferred schedule and membership type are NOT part of attribute set at all — confirmed gap. User prefs are a flat List<String> with no structured 8-category model.

2. **Preferences (gym_preferences_screen)**: Need to inspect; storage likely flat list. No structured preference dataset with 8 categories persisted separately. Preferred schedule & membership type reported missing from matching.

3. **GPS/Maps**: Uses flutter_map + latlong2 (not Google Maps) despite prompt. Coordinates in dataset with accuracy tags. Need verify distance calc (geolocator) and 0.0 km handling.

4. **Booking/Payment**: Firestore bookings collection; statuses. Need inspect bookings_provider & booking screens. Promo code modal exists (promo_code_modal.dart) — must remove promo code requirement and auto-apply promotions.

5. **Reviews**: addReview in GymProvider recalculates rating in-memory + Firestore. Need verify eligibility (attendance), duplicate prevention, booking linkage.

6. **Owner data isolation**: Security rules use ownerId checks; need verify.

7. **Firestore rules**: catch-all super admin; need audit for owner scoping.

8. **Storage rules**: booking_payments path user-scoped.

### Files to inspect deeper (next)
- lib/screens/preferences/gym_preferences_screen.dart
- lib/providers/bookings_provider.dart
- lib/models/booking_model.dart, gym_model.dart
- lib/screens/booking/*, owner/owner_booking_payments_screen.dart
- lib/screens/explore/compare_gyms_screen.dart
- lib/services/storage_service.dart
- firestore.rules, storage.rules

## Phase 2: Proposed Implementation Plan (priority order)

P1 — Correctness & security
- Audit/fix Firestore & Storage rules for owner isolation, payment proof privacy, review ownership.
- Verify GPS coordinates, distance calc, 0.0 km handling, unverified pin labeling.

P2 — Preferences & Jaccard
- Introduce structured 8-category preference model; persist to Firestore users/{uid}.preferences.
- Add preferred schedule & membership type to gym attribute set and matching.
- Normalize values (lowercase/trim), standardize category enums.
- Expose per-category scores + overall Jaccard; ensure same logic on recommendation & comparison screens.
- Add empty/missing handling; no division by zero.

P3 — Booking & payment
- Confirm booking lifecycle states; separate payment status.
- Centralized booking history (my_bookings already exists).
- Manual payment flow; owner verification; duplicate approval prevention.
- Booking consumption/attendance tracking (owner_attendance_tracking_screen exists).
- Review eligibility gated on verified attendance.

P4 — Promotions
- Remove promo code modal/requirement; auto-apply eligible promotions; snapshot prices on booking.

P5 — Reviews & support
- Marketplace-style review form with category ratings + photos; duplicate prevention; rating recalc.
- Application inquiry/support (help_support_screen exists) + admin management.

P6 — UI/UX & tests
- Loading/empty/error states; overflow fixes; flutter analyze; unit tests for Jaccard; integration tests.

## Phase 3: Approval Checkpoint
STOP. Awaiting explicit approval before modifying any files. No file changes made.
