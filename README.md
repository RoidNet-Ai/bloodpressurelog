# bloodpressurelog

Blood pressure log with the seven-day home protocol, proper measuring technique and the numbers explained, in English and Arabic.

- Package: `com.roidnet.bloodpressurelog`
- Name: Blood Pressure Log / سجل ضغط الدم
- Content: 48 guide entries in English and Arabic, 8 sections, 0 programme weeks, 8 log fields.
- Languages: English and Arabic, full RTL, Latin digits.
- Storage: on device only (shared_preferences). No account, no network calls, no analytics, no ads.

## Checks

```
flutter pub get
flutter analyze
flutter test
```

`test/owner_rules_guard_test.dart` is the fleet guard. `test/content_test.dart` fails when a section or entry is thin, when Arabic is missing, or when the sources and disclaimer are not there.

## Sources

- NICE NG136: Hypertension in adults: https://www.nice.org.uk/guidance/ng136
- American Heart Association: high blood pressure: https://www.heart.org/en/health-topics/high-blood-pressure
- NHS: High blood pressure: https://www.nhs.uk/conditions/high-blood-pressure-hypertension/
- WHO: physical activity guidelines: https://www.who.int/publications/i/item/9789240015128

## Status

Built, analysed and tested locally. Not uploaded to Google Play or the App Store, not signed with his keys, not published. Store copy is in `docs/store-copy.md`.
