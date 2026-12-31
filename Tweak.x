// CAHighFPS 1.3.1-jailed1
// Jailed build based on CAHighFPS 1.3.1 by PoomSmart (MIT).
// No whitelist / AltList / preference check: the hooks are always
// enabled in whatever app this dylib is injected into (e.g. via
// TrollFools), except SpringBoard.

#import <Metal/Metal.h>
#import <QuartzCore/QuartzCore.h>
#import <UIKit/UIKit.h>

#ifndef __IPHONE_15_0
typedef struct {
    NSInteger minimum;
    NSInteger preferred;
    NSInteger maximum;
} CAFrameRateRange;
#endif

static NSInteger CAHighFPSMaximumFramesPerSecond(void) {
    return UIScreen.mainScreen.maximumFramesPerSecond;
}

%hook CADisplayLink

- (void)setFrameInterval:(NSInteger)frameInterval {
    %orig(1);
}

- (void)setPreferredFramesPerSecond:(NSInteger)preferredFramesPerSecond {
    %orig(0);
}

- (void)setPreferredFrameRateRange:(CAFrameRateRange)preferredFrameRateRange {
    NSInteger maxFPS = CAHighFPSMaximumFramesPerSecond();
    %orig(CAFrameRateRangeMake(30, maxFPS, maxFPS));
}

%end

%hook CAMetalLayer

- (void)setMaximumDrawableCount:(NSUInteger)maximumDrawableCount {
    %orig(2);
}

%end

%hook CAMetalDrawable

- (void)presentAfterMinimumDuration:(CFTimeInterval)duration {
    %orig(1.0 / CAHighFPSMaximumFramesPerSecond());
}

%end

%hook MTLCommandBuffer

- (void)presentDrawable:(id<MTLDrawable>)drawable afterMinimumDuration:(CFTimeInterval)duration {
    %orig(drawable, 1.0 / CAHighFPSMaximumFramesPerSecond());
}

%end

%ctor {
    if ([NSBundle.mainBundle.bundleIdentifier isEqualToString:@"com.apple.springboard"]) return;
    %init;
}
