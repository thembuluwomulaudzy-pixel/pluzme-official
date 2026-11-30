# Architecture rules
- Keep the home-page tools immediately after its introduction and before the conversation; this gives dedicated workflows direct access without changing their behavior.
- Keep display accessibility preferences local to the device and apply them at the app root so all routes inherit them.
- Use browser-native speech services for turn-based conversation; never listen while speech playback is active, and stop on permission errors or unmount.
- Camera and sign-language media need explicit consent; only user-triggered still frames go to the sign-interpret function, nothing is stored, and never infer disability, severity, or identity from appearance.