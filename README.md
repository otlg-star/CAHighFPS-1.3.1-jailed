# CAHighFPS 1.3.1-jailed1

A jailed build of [CAHighFPS](https://github.com/PoomSmart/CAHighFPS) 1.3.1 by PoomSmart (MIT license) that forces apps to run at the highest FPS the display supports.

## How is this different from the original?

The original uses a whitelist (AltList/preferences) to pick which apps are enabled. This jailed build removes the whitelist check entirely: inject the dylib into an app and the hooks are enabled in that app, with no configuration needed. The only exception is SpringBoard (`com.apple.springboard`), which is always excluded.

## Usage

- **Jailed (TrollFools):** inject the tweak dylib into the target app with TrollFools, then launch the app — the hooks enable themselves.
- **Jailbroken:** install the `.deb` package as usual (Cydia Substrate). Note that with no whitelist, this build applies to every app Substrate loads the tweak into, except SpringBoard.

## What do the hooks do?

- `CADisplayLink`: `setFrameInterval:` is forced to `1`, `setPreferredFramesPerSecond:` is forced to `0` (the display maximum), and `setPreferredFrameRateRange:` is forced to `(30, max, max)`, where `max` is `UIScreen.maximumFramesPerSecond`.
- `CAMetalLayer`: `maximumDrawableCount` is forced to `2`.
- Metal present: `CAMetalDrawable presentAfterMinimumDuration:` and `MTLCommandBuffer presentDrawable:afterMinimumDuration:` are forced to `1/maxFPS`.

In short, every frame-rate limit that goes through the display link or Metal present is pushed up to the display's maximum FPS.

## Limitations

- The ceiling is the display's ceiling: on a 60Hz panel the maximum is 60 FPS. This tweak cannot exceed the hardware limit.
- If a game/app locks its frame rate through its own mechanism outside the display link/Metal present path (e.g. an internal timer or fixed-timestep update logic), the tweak will have no effect on that lock.

## Tested

Version 1.3.1-jailed1 was built and tested successfully by injecting it into PvZ Heroes with TrollFools: FPS reached the display maximum.

## License

MIT — see [LICENSE](LICENSE). Original author: PoomSmart.
