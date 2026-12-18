// ============================================================================
//  TKKSOrbitalRimGlowView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSOrbitalRimGlowView : UIView
//  Layout    : Binary Class @ 0x888f90 | Instance Size: 104 bytes
//  Members   : 13 ivars, 13 properties, 38 methods, 3 helper/hook funcs
//  Pref Keys : tkks.orbital.spin
//  Class Refs: CABasicAnimation, CAGradientLayer, CALayer, CAMediaTimingFunction, CAShapeLayer, CATransaction, NSArray, NSMutableArray (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x13c084..0x13c0ac]
DYVal hook_or_fn_0x13c084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setEffect:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x13c0ac..0x13c0e0] // Refs: TKKSRuntime
DYVal hook_or_fn_0x13c0ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[Glass] Native iOS 26 UIGlassEffect active (mode=%ld)");
    return r1;
}

// [0x13c0e0..0x13c140] // Refs: UIColor
DYVal hook_or_fn_0x13c0e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x13c124;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    goto label_0x13c138;

label_0x13c124: ;
    r3 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x13c138: ;
    return v0;
}

#pragma mark - @implementation TKKSOrbitalRimGlowView

@implementation TKKSOrbitalRimGlowView

// [0x13afd8..0x13b0c0]
- (id)initWithCornerRadius:(double)cornerRadius {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSOrbitalRimGlowView")), @selector(initWithFrame:), CGRectMake(cornerRadius, d1, d2, d3));
    if (!r1) goto label_0x13b0a8;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    ((TKKSOrbitalRimGlowView *)(id)DYVal(r1))->_cornerRadius = d8;
    ((TKKSOrbitalRimGlowView *)(id)DYVal(r1))->_speedMultiplier = 0x3ff0000000000000;
    ((TKKSOrbitalRimGlowView *)(id)DYVal(r1))->_glowEnabled = 1;
    ((TKKSOrbitalRimGlowView *)(id)DYVal(r1))->_appliedAnimDuration = 0;
    ((TKKSOrbitalRimGlowView *)(id)DYVal(r1))->_themeZone = 8;
    r6 = DYMsg(r1, @selector(setupGlowLayers));
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(addObserver:selector:name:object:), r1, @selector(themeDidChange:), @"TKKSConfigDidChangeNotification", 0);
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(r9, @selector(addObserver:selector:name:object:), r1, @selector(handleAppBecomeActive), DYVal(UIApplicationDidBecomeActiveNotification), 0);

label_0x13b0a8: ;
    return r1;
}

// [0x13b0c0..0x13b10c]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSOrbitalRimGlowView")), @selector(dealloc));
    return;
}

// [0x13b10c..0x13b34c]
- (void)setupGlowLayers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal v2;
    r1 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    self->_bloomHostLayer = r1;
    r2 = DYMsg(self->_bloomHostLayer, @selector(setOpacity:), v2);
    r3 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_bloomGradientLayer = r3;
    r4 = DYMsg(self->_bloomGradientLayer, @selector(setType:), DYVal(kCAGradientLayerConic));
    r5 = DYMsg(self->_bloomGradientLayer, @selector(setStartPoint:), DYVal(kCAGradientLayerConic));
    r6 = DYMsg(self->_bloomGradientLayer, @selector(setEndPoint:), DYVal(kCAGradientLayerConic));
    r7 = DYMsg(self->_bloomHostLayer, @selector(addSublayer:), self->_bloomGradientLayer);
    r8 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    self->_bloomMaskLayer = r8;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(self->_bloomMaskLayer, @selector(setFillColor:), r10);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(self->_bloomMaskLayer, @selector(setStrokeColor:), r13);
    r15 = DYMsg(self->_bloomMaskLayer, @selector(setLineWidth:), r13);
    r16 = DYMsg(self->_bloomHostLayer, @selector(setMask:), self->_bloomMaskLayer);
    r17 = DYMsg(self, @selector(layer));
    r18 = DYMsg(r17, @selector(addSublayer:), self->_bloomHostLayer);
    r19 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    self->_rimHostLayer = r19;
    r20 = DYMsg(self->_rimHostLayer, @selector(setOpacity:), self->_bloomHostLayer);
    r21 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_rimGradientLayer = r21;
    r22 = DYMsg(self->_rimGradientLayer, @selector(setType:), DYVal(kCAGradientLayerConic));
    r23 = DYMsg(self->_rimGradientLayer, @selector(setStartPoint:), DYVal(kCAGradientLayerConic));
    r24 = DYMsg(self->_rimGradientLayer, @selector(setEndPoint:), DYVal(kCAGradientLayerConic));
    r25 = DYMsg(self->_rimHostLayer, @selector(addSublayer:), self->_rimGradientLayer);
    r26 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    self->_rimMaskLayer = r26;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(self->_rimMaskLayer, @selector(setFillColor:), r28);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(self->_rimMaskLayer, @selector(setStrokeColor:), r31);
    r33 = DYMsg(self->_rimMaskLayer, @selector(setLineWidth:), r31);
    r34 = DYMsg(self->_rimHostLayer, @selector(setMask:), self->_rimMaskLayer);
    r35 = DYMsg(self, @selector(layer));
    r36 = DYMsg(r35, @selector(addSublayer:), self->_rimHostLayer);
    DYMsg(self, @selector(applyPalette));
    return;
}

// [0x13b34c..0x13b3c0]
- (id)resolvedRimTheme {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if (self->_themeZone > 7) goto label_0x13b3a0;
    r2 = DYMsg(r1, @selector(textColorForZone:), self->_themeZone);
    goto label_0x13b3b0;

label_0x13b3a0: ;
    r3 = DYMsg(r1, @selector(customTextColor));
    return r3;

label_0x13b3b0: ;
    return (id)DYVal();
}

// [0x13b3c0..0x13b3e0]
- (void)setThemeZone:(NSInteger)themeZone {
    DYVal v0, v2, v8;
    if (self->_themeZone != themeZone) goto label_0x13b3d8;
    return;

label_0x13b3d8: ;
    v0[v8] = v2;
    DYMsg(v0, @selector(applyPalette));
    return;
}

// [0x13b3e0..0x13b430]
- (void)themeDidChange:(id)themeDidChange {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(resolvedRimTheme));
    if (r1 == self->_appliedTheme) goto label_0x13b424;
    r2 = DYMsg(r1, @selector(isEqual:), self->_appliedTheme);
    if ((r2 & 1)) goto label_0x13b424;
    r3 = DYMsg(self, @selector(applyPalette));

label_0x13b424: ;
    return;
}

// [0x13b430..0x13b94c]
- (void)applyPalette {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r51, r52, r53, r54, tmp50;
    DYVal local_0x20, local_0x68, local_0xe8;
    DYVal stack_chk_guard, v2, v29, v3, v4, v5, v8;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r2 = DYMsg(r1, @selector(CGColor));
    if (self->_lightBackdrop != 1) goto label_0x13b624;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r14 = DYMsg(r13, @selector(CGColor));
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb8), 9);
    goto label_0x13b7e0;

label_0x13b624: ;
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r27 = DYMsg(r26, @selector(CGColor));
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r33 = DYMsg(r32, @selector(CGColor));
    r34 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r35 = DYMsg(r34, @selector(CGColor));
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xe8, 10);
    r39 = DYMsg(self->_bloomHostLayer, @selector(setOpacity:), &local_0xe8);
    r40 = DYMsg(self, @selector(resolvedRimTheme));
    self->_appliedTheme = r40;
    if (!self->_appliedTheme) goto label_0x13b8dc;
    r41 = DYMsg(r38, @selector(count));
    r42 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r41);
    r43 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x68, 16);
    if (!r43) goto label_0x13b8d0;

label_0x13b878: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x13b888;
    r44 = DYCallSDK(objc_enumerationMutation, r38);

label_0x13b888: ;
    r45 = DYCallSDK(CGColorGetAlpha, v8[0]);
    r46 = DYMsg(self->_appliedTheme, @selector(colorWithAlphaComponent:), v2);
    r47 = DYMsg(r46, @selector(CGColor));
    r48 = DYMsg(r42, @selector(addObject:), r47);
    if ((0 + 1) < r43) goto label_0x13b87c;
    r49 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x68, 16);
    if (r49) goto label_0x13b878;
    goto label_0x13b8e0;

label_0x13b8dc: ;

label_0x13b8e0: ;
    tmp50 = ((self->_lightBackdrop != 0) ? @[@(0.0), @(0.09), @(0.19), @(0.27), @(0.36), @(0.54), @(0.66), @(0.76), @(0.88)] : @[@(0.0), @(0.08), @(0.16), @(0.24), @(0.29), @(0.36), @(0.55), @(0.66), @(0.76), @(0.88)]);
    r51 = DYMsg(self->_bloomGradientLayer, @selector(setColors:), r38);
    r52 = DYMsg(self->_bloomGradientLayer, @selector(setLocations:), tmp50);
    r53 = DYMsg(self->_rimGradientLayer, @selector(setColors:), r38);
    r54 = DYMsg(self->_rimGradientLayer, @selector(setLocations:), tmp50);
    if (stack_chk_guard != @[@(0.0), @(0.08), @(0.16), @(0.24), @(0.29), @(0.36), @(0.55), @(0.66), @(0.76), @(0.88)]) goto label_0x13b948;
    return;

label_0x13b948: ;

label_0x13b7e0: ;
label_0x13b87c: ;
label_0x13b8d0: ;
    return;
}

// [0x13b94c..0x13b9c0]
- (void)syncWithEnabled:(BOOL)enabled speed:(double)speed lightBackdrop:(BOOL)lightBackdrop {
    DYVal r1, r2;
    self->_lightBackdrop = speed;
    self->_glowEnabled = enabled;
    self->_speedMultiplier = enabled;
    r1 = DYMsg(self, @selector(setHidden:), enabled);
    if (self->_lightBackdrop == speed) goto label_0x13b9ac;
    r2 = DYMsg(self, @selector(applyPalette));
    DYMsg(self, @selector(updateSpinAnimationForceRestart:), 0);
    return;

label_0x13b9ac: ;
    return;
}

// [0x13b9c0..0x13b9ec]
- (void)setCornerRadius:(double)cornerRadius {
    DYVal v0, v8;
    double d0 = 0.0;
    if (self->_cornerRadius <= 0.1) goto label_0x13b9e4;
    return;

label_0x13b9e4: ;
    v0[v8] = d0;
    DYMsg(v0, @selector(setNeedsLayout));
    return;
}

// [0x13b9ec..0x13ba0c]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal v0, v8, w2;
    if (self->_lightBackdrop != lightBackdrop) goto label_0x13ba04;
    return;

label_0x13ba04: ;
    v0[v8] = w2;
    DYMsg(v0, @selector(applyPalette));
    return;
}

// [0x13ba0c..0x13ba3c]
- (void)setGlowEnabled:(BOOL)glowEnabled {
    DYVal r1;
    self->_glowEnabled = glowEnabled;
    r1 = DYMsg(self, @selector(setHidden:), glowEnabled);
    DYMsg(self, @selector(updateSpinAnimationForceRestart:), 0);
    return;
}

// [0x13ba3c..0x13ba6c]
- (void)setSpeedMultiplier:(double)speedMultiplier {
    self->_speedMultiplier = speedMultiplier;
    DYMsg(self, @selector(updateSpinAnimationForceRestart:), 0);
    return;
}

// [0x13ba6c..0x13bab0]
- (void)handleAppBecomeActive {
    DYVal r1;
    if (self->_glowEnabled != 1) goto label_0x13baa8;
    r1 = DYMsg(self, @selector(window));
    if (!r1) goto label_0x13baa8;
    DYMsg(self, @selector(updateSpinAnimationForceRestart:), 1);
    return;

label_0x13baa8: ;
    return;
}

// [0x13bab0..0x13bb04]
- (void)didMoveToWindow {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSOrbitalRimGlowView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    r3 = DYMsg(self, @selector(updateSpinAnimationForceRestart:), (r2 != 0));
    return;
}

// [0x13bb04..0x13bcc0] // Keys: tkks.orbital.spin
- (void)updateSpinAnimationForceRestart:(BOOL)updateSpinAnimationForceRestart {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30, v8;
    double d8 = 0.0;
    if (self->_glowEnabled != 1) goto label_0x13bb54;
    r1 = DYMsg(self, @selector(isHidden));
    if ((r1 & 1)) goto label_0x13bb54;
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x13bb54;
    r3 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r2, v30, updateSpinAnimationForceRestart);
    if (!r3) goto label_0x13bb90;

label_0x13bb54: ;
    r4 = DYMsg(self->_bloomGradientLayer, @selector(removeAnimationForKey:), @"tkks.orbital.spin");
    r5 = DYMsg(self->_rimGradientLayer, @selector(removeAnimationForKey:), @"tkks.orbital.spin");
    self->_appliedAnimDuration = 0;

label_0x13bb88: ;
    return;

label_0x13bb90: ;
    r6 = DYMsg(self->_rimGradientLayer, @selector(animationForKey:), @"tkks.orbital.spin");
    if ((@"tkks.orbital.spin" & 1)) goto label_0x13bc00;
    if (!r6) goto label_0x13bc00;
    if (self->_appliedAnimDuration > 0.02) goto label_0x13bb88;

label_0x13bc00: ;
    self[v8] = d8;
    r7 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.rotation.z");
    r8 = DYMsg(r7, @selector(setFromValue:), @(0.0));
    r9 = DYMsg(r7, @selector(setToValue:), @(6.283185307179586));
    r10 = DYMsg(r7, @selector(setDuration:), @(6.283185307179586));
    r11 = DYMsg(r7, @selector(setRepeatCount:), @(6.283185307179586));
    r12 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionLinear));
    r13 = DYMsg(r7, @selector(setTimingFunction:), r12);
    r14 = DYMsg(r7, @selector(setRemovedOnCompletion:), 0);
    r15 = DYMsg(self->_bloomGradientLayer, @selector(removeAnimationForKey:), @"tkks.orbital.spin");
    r16 = DYMsg(self->_rimGradientLayer, @selector(removeAnimationForKey:), @"tkks.orbital.spin");
    r17 = DYMsg(self->_bloomGradientLayer, @selector(addAnimation:forKey:), r7, @"tkks.orbital.spin");
    r18 = DYMsg(self->_rimGradientLayer, @selector(addAnimation:forKey:), r7, @"tkks.orbital.spin");
    return;
}

// [0x13bcc0..0x13be6c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSOrbitalRimGlowView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    if (d2 > 12) goto label_0x13be64;
    r3 = DYCallSDK(hypot, r2, @selector(layoutSubviews));
    r4 = DYCallSDK(CGRectGetMidX, r3, @selector(layoutSubviews));
    r5 = DYCallSDK(CGRectGetMidY, r4, @selector(layoutSubviews));
    r6 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r7 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r8 = DYMsg(self->_bloomHostLayer, @selector(setFrame:), CGRectMake(12, 24, d2, d3));
    r9 = DYMsg(self->_bloomGradientLayer, @selector(setBounds:), 1);
    r10 = DYMsg(self->_bloomGradientLayer, @selector(setPosition:), 1);
    r11 = DYMsg(self->_bloomMaskLayer, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r12 = DYCallSDK(CGRectInset, r11, @selector(layoutSubviews), 1);
    r13 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), 1, v3);
    r14 = DYMsg(r13, @selector(CGPath));
    r15 = DYMsg(self->_bloomMaskLayer, @selector(setPath:), r14);
    r16 = DYMsg(self->_rimHostLayer, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r17 = DYMsg(self->_rimGradientLayer, @selector(setBounds:), r14);
    r18 = DYMsg(self->_rimGradientLayer, @selector(setPosition:), r14);
    r19 = DYMsg(self->_rimMaskLayer, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r20 = DYCallSDK(CGRectInset, r19, @selector(layoutSubviews), r14);
    r21 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), r14, v3);
    r22 = DYMsg(r21, @selector(CGPath));
    r23 = DYMsg(self->_rimMaskLayer, @selector(setPath:), r22);
    r24 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r25 = DYMsg(self, @selector(updateSpinAnimationForceRestart:), 0);

label_0x13be64: ;
    return;
}

// [0x13be6c..0x13be78]
- (double)cornerRadius {
    return self->_cornerRadius;
}

// [0x13be78..0x13be84]
- (BOOL)lightBackdrop {
    return self->_lightBackdrop;
}

// [0x13be84..0x13be90]
- (BOOL)glowEnabled {
    return self->_glowEnabled;
}

// [0x13be90..0x13be9c]
- (NSInteger)themeZone {
    return self->_themeZone;
}

// [0x13be9c..0x13bea8]
- (double)speedMultiplier {
    return self->_speedMultiplier;
}

// [0x13bea8..0x13beb4]
- (id)appliedTheme {
    return self->_appliedTheme;
}

// [0x13beb4..0x13bee0]
- (void)setAppliedTheme:(id)appliedTheme {
    self->_appliedTheme = appliedTheme;
    return;
}

// [0x13bee0..0x13beec]
- (id)bloomHostLayer {
    return self->_bloomHostLayer;
}

// [0x13beec..0x13bf18]
- (void)setBloomHostLayer:(id)bloomHostLayer {
    self->_bloomHostLayer = bloomHostLayer;
    return;
}

// [0x13bf18..0x13bf24]
- (id)bloomGradientLayer {
    return self->_bloomGradientLayer;
}

// [0x13bf24..0x13bf50]
- (void)setBloomGradientLayer:(id)bloomGradientLayer {
    self->_bloomGradientLayer = bloomGradientLayer;
    return;
}

// [0x13bf50..0x13bf5c]
- (id)bloomMaskLayer {
    return self->_bloomMaskLayer;
}

// [0x13bf5c..0x13bf88]
- (void)setBloomMaskLayer:(id)bloomMaskLayer {
    self->_bloomMaskLayer = bloomMaskLayer;
    return;
}

// [0x13bf88..0x13bf94]
- (id)rimHostLayer {
    return self->_rimHostLayer;
}

// [0x13bf94..0x13bfc0]
- (void)setRimHostLayer:(id)rimHostLayer {
    self->_rimHostLayer = rimHostLayer;
    return;
}

// [0x13bfc0..0x13bfcc]
- (id)rimGradientLayer {
    return self->_rimGradientLayer;
}

// [0x13bfcc..0x13bff8]
- (void)setRimGradientLayer:(id)rimGradientLayer {
    self->_rimGradientLayer = rimGradientLayer;
    return;
}

// [0x13bff8..0x13c004]
- (id)rimMaskLayer {
    return self->_rimMaskLayer;
}

// [0x13c004..0x13c030]
- (void)setRimMaskLayer:(id)rimMaskLayer {
    self->_rimMaskLayer = rimMaskLayer;
    return;
}

// [0x13c030..0x13c03c]
- (double)appliedAnimDuration {
    return self->_appliedAnimDuration;
}

// [0x13c03c..0x13c048]
- (void)setAppliedAnimDuration:(double)appliedAnimDuration {
    self->_appliedAnimDuration = appliedAnimDuration;
    return;
}


@end
