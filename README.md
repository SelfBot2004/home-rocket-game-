# Home Rocket

Original offline Android-first fictional toy rocket workshop and arcade flight sandbox. Inspired by the build–launch–learn loop of rocket-crafting games, but uses original artwork, invented components, simplified game-only physics, independent progression and no third-party game assets. Not real rocket construction or operational guidance.

## First playable prototype
- Touch-first workshop: tap and equip or drag cards onto the workbench. Five categories, 15 imaginary parts and four unlockable challenges.
- Steer using large hold buttons, tap Glide during descent. Optional assistance; safe return and height goals. Rewards unlock parts; progress saved locally, no account.
- Main menu, pause, retry, accessible back path, reduced-motion toggle and one-tap model QA.
- Original procedural canvas visuals, no external fonts or networks. Browser version `web/index.html`; Android native offline WebView shell.
- Target: Galaxy A15 5G portrait with screen cutout/system navigation insets. No physical-device performance claims.

## Tests/build
`node tests/sim.test.js` tests 112 seeded flights and purchase/save/landing/reward logic.
`bash android/build.sh` needs Java 17 and Android platform/build-tools 35.0.0; GitHub Actions builds and verifies the APK. Debug APK is for testing; its signature may change between clean CI builds. No production signing key is committed. No paid dependencies.

The user can operate flight entirely with thumb controls; the game is not a real engineering simulator.
