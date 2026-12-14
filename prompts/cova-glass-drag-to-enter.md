# COVA: Glass "Drag to Enter" Onboarding: Build Prompt

Paste everything inside the code block into Claude Code, Cursor or another coding agent, opened in the COVA app repo.

```
ROLE
You are a senior mobile engineer and motion designer who specializes in gesture-driven interfaces and real-time shaders (Flutter fragment shaders, Skia RuntimeEffect, Metal). You build interactions that run at the display's full refresh rate and feel physical.

OBJECTIVE
Build COVA's entry screen: a liquid-glass orb the user drags upward to open sign-in / sign-up. The drag itself is the animation. Every element on screen is a pure function of one drag value, so the whole scene moves as one piece, follows the finger with zero lag, settles with springs, and undoes itself in exact reverse when dragged back down.

STEP 0: DETECT THE STACK BEFORE WRITING CODE
Inspect the repo and build in its framework:
- Flutter (preferred, proven for this effect): GestureDetector / pan callbacks, a single AnimationController driven directly by drag, SpringSimulation for release, FragmentProgram (.frag shader) for the glass, CustomPainter for particles.
- React Native / Expo: react-native-gesture-handler + Reanimated 3 (shared values on the UI thread) + @shopify/react-native-skia RuntimeEffect for the glass shader.
- SwiftUI (iOS 17+): DragGesture + .layerEffect / .distortionEffect with a Metal shader, spring animations.
Tell me which stack you found and the libraries you will add before adding them.

BRAND (COVA)
- Background: night violet gradient, #130A25 at the top to #070310 at the bottom, with a soft #34245E glow low in the frame.
- Accent violet #9E4EFB (key words, CTA text, rim tint). Glow #8E45D1. Lavender highlight #9E6DDD. Glass fill tint #6E4EAD at low opacity.
- Text white. Headline: heavy geometric sans, one key word in the accent violet. Small letterspaced label line in uppercase (e.g. TRAVEL • FINANCE • LIFESTYLE).
- Mark: COVA's four-pointed star. Use the existing asset in the repo; do not draw a new logo.
- Copy rules: plain words, no em dashes, no hype, no claims COVA cannot back up.

THE SINGLE SOURCE OF TRUTH
Define p = clamp(dragDistanceUp / travelDistance, 0, 1), where travelDistance ≈ 70% of screen height.
p is set directly from the finger on every frame while dragging. Nothing animates on its own timer during a drag. Every property below is interpolated from p (with easing curves applied to p, never to time).

STATES AND MAPPING
State 0: Rest (p = 0)
- A glass dome sits half below the bottom edge, centered, about 110% of screen width in diameter, so only its top arc shows.
- Above it, centered: headline [COPY A] and, inside the dome's visible arc, a small label "SWIPE UP TO ENTER" in letterspaced caps at 50% white.
- Idle hint: the dome breathes (scale 1.00 → 1.015, 2.4 s loop) and the label pulses opacity. Stop both the instant a touch begins.

State 1: Grab (touch down on the dome)
- On touch down, the dome lifts into a full sphere (diameter ≈ 42% of screen width) centered under the finger over 180 ms with a critically damped spring. After that, the orb's center = finger position exactly, every frame. No smoothing, no lerp, no lag.
- Light haptic on grab.

State 2: Lens (0 < p < 1)
- The orb refracts what is behind it. Render the background and text layer to a texture and sample it in the glass shader:
  - Treat the orb as a sphere height field; compute the surface normal per pixel; offset the sample UV along the normal for refraction (strength ~0.35), plus 1.3–1.6× magnification toward the center.
  - Chromatic dispersion at the rim: sample R, G and B with slightly different refraction strengths (e.g. 0.96, 1.00, 1.04) so a rainbow fringe appears only near the edge, where the normal is steep. Clean and undistorted in the middle.
  - Fresnel rim light in lavender #9E6DDD, one soft specular highlight top-left, a faint inner shadow at the bottom, a subtle #9E4EFB tint at low opacity.
- Text behind the orb must visibly bend and magnify inside it as it passes. That is the hero moment.
- Headline crossfade driven by p: [COPY A] fades and drifts up from p 0.25 → 0.55; [COPY B] (headline + subline) fades in from p 0.45 → 0.75.

State 3: Stretch (velocity)
- Squash and stretch from finger velocity: scale the orb along the velocity vector by up to 1 + min(speed/2500, 0.15) and compress the perpendicular axis to preserve area. Rotate the deformation to the velocity direction. Ease the deformation back to a perfect circle with a spring (stiffness ~300, damping ~20) when the finger slows, so it wobbles slightly like liquid, never like a rubber sheet.

State 4: Release / Open (p crosses the commit point)
- Commit when p ≥ 0.78, or on release when upward fling velocity > 900 px/s and p ≥ 0.35. Otherwise spring back to rest.
- On commit:
  - The orb shrinks to a small glass dot (~28 px) parked above the headline, with a spring that slightly overshoots.
  - The headline settles to [COPY B].
  - Auth buttons slide up from below with a 60 ms stagger: "Continue with Apple" (solid white, black text), "Continue with Google" (white outline), "Continue with email" (text button). Use the platform-approved Apple and Google button styles and logos.
  - Burst: about 40 particles pour out of the dot and drift upward, piling softly against the top of the screen. Particles are small glass orbs in the COVA violets (#9E4EFB, #8E45D1, #9E6DDD, #6E4EAD) and a few thin-line icons inside glass circles from COVA's pillars: map pin, wallet, coin, globe, house, clock. Simple physics: upward pull, slight random spread, soft circle-to-circle collisions, wall bounce with damping. Cap at 60 bodies.
  - Medium haptic at commit, success haptic when the buttons land.

State 5: Reverse
- The user can grab the dot and drag it back down. p decreases and everything undoes in exact reverse order: buttons slide out, headline returns to [COPY A], the dot regrows into the orb, the orb sinks back into the dome.
- The particles are sucked back into the dot as p drops below 0.78 and are fully gone by 0.6.
- Releasing below the commit point springs back to rest; above it springs to open.

RELEASE PHYSICS
- On finger up, hand the current p and velocity to a spring (stiffness ~220, damping ratio ~0.82) targeting 0 or 1. The spring drives p, so every element settles together. Never stop dead, never use linear tweens on release.

ACCESSIBILITY AND FALLBACKS
- Reduced motion on: no drag required. Show the dome as a button labeled "Enter COVA"; tapping it crossfades to the open state in 250 ms; no particles; static glass, no dispersion.
- Screen readers: the dome is a button, "Enter COVA. Double tap to open sign in." The auth buttons get proper labels.
- Tapping the dome without dragging also opens it (animates p to 1 with the release spring).
- Minimum 44×44 pt touch targets; WCAG AA contrast for all text on the violet background.

PERFORMANCE
- Hold 60 fps minimum, 120 fps on ProMotion devices. Profile on a mid-range Android phone too.
- Precompile / warm up the shader at app start so the first frame doesn't hitch.
- During the drag, update only shader uniforms and transforms. Do not rebuild the widget/view tree per frame.
- Rasterize the text layer the orb samples once per headline state, not every frame.
- If the device can't sustain frame rate, fall back to a blurred-glass orb without refraction.

COPY (placeholders for my approval. Use exactly these until I change them)
- [COPY A]: "Your money, anywhere." with "anywhere" in #9E4EFB
- [COPY B]: headline "Welcome to COVA." Subline: "Know what things really cost, wherever you are."
- Label line above the headline in state 4: TRAVEL • FINANCE • LIFESTYLE
- If COVA is still waitlist-only at build time, make the email option "Join the waitlist" and keep Apple / Google as sign-in for invited users. Ask me which before shipping.

DELIVERABLES
1. The entry screen as a self-contained component with a single `onAuthenticated` / navigation callback; wire the three buttons to the existing auth service if one exists, otherwise to stubbed handlers with TODOs.
2. The glass shader file, commented: refraction, magnification, dispersion, Fresnel, specular.
3. A debug overlay toggle showing p, velocity and FPS.
4. A short README section: where the tuning constants live (travel distance, commit point, spring values, refraction strength, dispersion, particle count) so I can tune feel without reading the code.

ACCEPTANCE CHECK (do these before telling me it's done)
- The orb center is exactly under the finger at all times during a drag.
- Text behind the orb visibly bends and magnifies, with a rainbow fringe only at the rim.
- Fast drags stretch the orb; it springs back to round.
- Release below the commit point returns to rest; above it opens; flings work.
- Dragging back down reverses everything in order, including the particles.
- Reduced-motion and screen-reader paths work.
- Run it on a device or simulator and report measured frame rate. If you could not run it, say so plainly instead of claiming it works.

DON'T
- Don't copy another app's copy, logo, colors or assets. This is COVA's own design.
- Don't drive anything from timers during the drag.
- Don't invent features, numbers or claims in the UI copy.
```

## Notes

- Built from the reference screen recording (a Flutter login animation; its code view shows a `.frag` glass shader). The interaction pattern is reused; the reference app's name, copy and colors are not.
- Brand values come from the COVA brand look in the video playbook (set 2026-12-10).
- The copy lines are suggestions, not approved COVA messaging. Change them in the COPY block before running.
