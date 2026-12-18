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
    r1 = [(id)*(arg0 + 0x28) setEffect:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x13c0ac..0x13c0e0] // Refs: TKKSRuntime
DYVal hook_or_fn_0x13c0ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [TKKSRuntime log:@"[Glass] Native iOS 26 UIGlassEffect active (mode=%ld)"];
    return r1;
}

// [0x13c0e0..0x13c140] // Refs: UIColor
DYVal hook_or_fn_0x13c0e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x13c124;
    r2 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    goto label_0x13c138;

label_0x13c124: ;
    r3 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x13c138: ;
    return v0;
}

#pragma mark - @implementation TKKSOrbitalRimGlowView

@implementation TKKSOrbitalRimGlowView

// [0x13afd8..0x13b0c0]
- (id)initWithCornerRadius:(double)cornerRadius {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super initWithFrame:CGRectMake(cornerRadius, d1, d2, d3)];
    if (!r1) goto label_0x13b0a8;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 setClipsToBounds:0];
    r1->_cornerRadius = d8;
    r1->_speedMultiplier = 0x3ff0000000000000;
    r1->_glowEnabled = 1;
    r1->_appliedAnimDuration = 0;
    r1->_themeZone = 8;
    r6 = [(id)r1 setupGlowLayers];
    r7 = NSNotificationCenter.defaultCenter;
    r8 = [(id)r7 addObserver:r1 selector:@selector(themeDidChange:) name:@"TKKSConfigDidChangeNotification" object:0];
    r9 = NSNotificationCenter.defaultCenter;
    r10 = [(id)r9 addObserver:r1 selector:@selector(handleAppBecomeActive) name:(*UIApplicationDidBecomeActiveNotification) object:0];

label_0x13b0a8: ;
    return r1;
}

// [0x13b0c0..0x13b10c]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x13b10c..0x13b34c]
- (void)setupGlowLayers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal v2;
    r1 = CALayer.layer;
    self->_bloomHostLayer = r1;
    r2 = [self->_bloomHostLayer setOpacity:v2];
    r3 = CAGradientLayer.layer;
    self->_bloomGradientLayer = r3;
    r4 = [self->_bloomGradientLayer setType:(*kCAGradientLayerConic)];
    r5 = [self->_bloomGradientLayer setStartPoint:(*kCAGradientLayerConic)];
    r6 = [self->_bloomGradientLayer setEndPoint:(*kCAGradientLayerConic)];
    r7 = [self->_bloomHostLayer addSublayer:self->_bloomGradientLayer];
    r8 = CAShapeLayer.layer;
    self->_bloomMaskLayer = r8;
    r9 = [UIColor clearColor];
    r10 = [(id)r9 CGColor];
    r11 = [self->_bloomMaskLayer setFillColor:r10];
    r12 = [UIColor whiteColor];
    r13 = [(id)r12 CGColor];
    r14 = [self->_bloomMaskLayer setStrokeColor:r13];
    r15 = [self->_bloomMaskLayer setLineWidth:r13];
    r16 = [self->_bloomHostLayer setMask:self->_bloomMaskLayer];
    r17 = [self layer];
    r18 = [(id)r17 addSublayer:self->_bloomHostLayer];
    r19 = CALayer.layer;
    self->_rimHostLayer = r19;
    r20 = [self->_rimHostLayer setOpacity:self->_bloomHostLayer];
    r21 = CAGradientLayer.layer;
    self->_rimGradientLayer = r21;
    r22 = [self->_rimGradientLayer setType:(*kCAGradientLayerConic)];
    r23 = [self->_rimGradientLayer setStartPoint:(*kCAGradientLayerConic)];
    r24 = [self->_rimGradientLayer setEndPoint:(*kCAGradientLayerConic)];
    r25 = [self->_rimHostLayer addSublayer:self->_rimGradientLayer];
    r26 = CAShapeLayer.layer;
    self->_rimMaskLayer = r26;
    r27 = [UIColor clearColor];
    r28 = [(id)r27 CGColor];
    r29 = [self->_rimMaskLayer setFillColor:r28];
    r30 = [UIColor whiteColor];
    r31 = [(id)r30 CGColor];
    r32 = [self->_rimMaskLayer setStrokeColor:r31];
    r33 = [self->_rimMaskLayer setLineWidth:r31];
    r34 = [self->_rimHostLayer setMask:self->_rimMaskLayer];
    r35 = [self layer];
    r36 = [(id)r35 addSublayer:self->_rimHostLayer];
    [self applyPalette];
    return;
}

// [0x13b34c..0x13b3c0]
- (id)resolvedRimTheme {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    if (self->_themeZone hi 7) goto label_0x13b3a0;
    r2 = [(id)r1 textColorForZone:self->_themeZone];
    goto label_0x13b3b0;

label_0x13b3a0: ;
    r3 = [(id)r1 customTextColor];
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
    [(id)v0 applyPalette];
    return;
}

// [0x13b3e0..0x13b430]
- (void)themeDidChange:(id)themeDidChange {
    DYVal r1, r2, r3;
    r1 = [self resolvedRimTheme];
    if (r1 == self->_appliedTheme) goto label_0x13b424;
    r2 = [(id)r1 isEqual:self->_appliedTheme];
    if ((r2 & 1)) goto label_0x13b424;
    r3 = [self applyPalette];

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
    r1 = [UIColor colorWithWhite:v2 alpha:v3];
    r2 = [(id)r1 CGColor];
    if (self->_lightBackdrop != 1) goto label_0x13b624;
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r4 = [(id)r3 CGColor];
    r5 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r6 = [(id)r5 CGColor];
    r7 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r8 = [(id)r7 CGColor];
    r9 = [UIColor colorWithWhite:v2 alpha:v3];
    r10 = [(id)r9 CGColor];
    r11 = [UIColor colorWithWhite:v2 alpha:v3];
    r12 = [(id)r11 CGColor];
    r13 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r14 = [(id)r13 CGColor];
    r15 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r16 = [(id)r15 CGColor];
    r17 = [UIColor colorWithWhite:v2 alpha:v3];
    r18 = [(id)r17 CGColor];
    r19 = [NSArray arrayWithObjects:(v29 - 0xb8) count:9];
    goto label_0x13b7e0;

label_0x13b624: ;
    r20 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r21 = [(id)r20 CGColor];
    r22 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r23 = [(id)r22 CGColor];
    r24 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r25 = [(id)r24 CGColor];
    r26 = [UIColor colorWithWhite:v2 alpha:v3];
    r27 = [(id)r26 CGColor];
    r28 = [UIColor colorWithWhite:v2 alpha:v3];
    r29 = [(id)r28 CGColor];
    r30 = [UIColor colorWithWhite:v2 alpha:v3];
    r31 = [(id)r30 CGColor];
    r32 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r33 = [(id)r32 CGColor];
    r34 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r35 = [(id)r34 CGColor];
    r36 = [UIColor colorWithWhite:v2 alpha:v3];
    r37 = [(id)r36 CGColor];
    r38 = [NSArray arrayWithObjects:&local_0xe8 count:10];
    r39 = [self->_bloomHostLayer setOpacity:&local_0xe8];
    r40 = [self resolvedRimTheme];
    self->_appliedTheme = r40;
    if (!self->_appliedTheme) goto label_0x13b8dc;
    r41 = [(id)r38 count];
    r42 = [NSMutableArray arrayWithCapacity:r41];
    r43 = [(id)r38 countByEnumeratingWithState:&local_0x20 objects:&local_0x68 count:16];
    if (!r43) goto label_0x13b8d0;

label_0x13b878: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x13b888;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x13b888: ;
    r45 = DY_SDK_CALL(CGColorGetAlpha, v8[0]);
    r46 = [self->_appliedTheme colorWithAlphaComponent:v2];
    r47 = [(id)r46 CGColor];
    r48 = [(id)r42 addObject:r47];
    if ((0 + 1) < r43) goto label_0x13b87c;
    r49 = [(id)r38 countByEnumeratingWithState:&local_0x20 objects:&local_0x68 count:16];
    if (r49) goto label_0x13b878;
    goto label_0x13b8e0;

label_0x13b8dc: ;

label_0x13b8e0: ;
    tmp50 = ((self->_lightBackdrop != 0) ? @[@(0.0), @(0.09), @(0.19), @(0.27), @(0.36), @(0.54), @(0.66), @(0.76), @(0.88)] : @[@(0.0), @(0.08), @(0.16), @(0.24), @(0.29), @(0.36), @(0.55), @(0.66), @(0.76), @(0.88)]);
    r51 = [self->_bloomGradientLayer setColors:r38];
    r52 = [self->_bloomGradientLayer setLocations:tmp50];
    r53 = [self->_rimGradientLayer setColors:r38];
    r54 = [self->_rimGradientLayer setLocations:tmp50];
    if ((*stack_chk_guard) != @[@(0.0), @(0.08), @(0.16), @(0.24), @(0.29), @(0.36), @(0.55), @(0.66), @(0.76), @(0.88)]) goto label_0x13b948;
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
    r1 = [self setHidden:enabled];
    if (self->_lightBackdrop == speed) goto label_0x13b9ac;
    r2 = [self applyPalette];
    [self updateSpinAnimationForceRestart:0];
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
    [(id)v0 setNeedsLayout];
    return;
}

// [0x13b9ec..0x13ba0c]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal v0, v8, w2;
    if (self->_lightBackdrop != lightBackdrop) goto label_0x13ba04;
    return;

label_0x13ba04: ;
    v0[v8] = w2;
    [(id)v0 applyPalette];
    return;
}

// [0x13ba0c..0x13ba3c]
- (void)setGlowEnabled:(BOOL)glowEnabled {
    DYVal r1;
    self->_glowEnabled = glowEnabled;
    r1 = [self setHidden:glowEnabled];
    [self updateSpinAnimationForceRestart:0];
    return;
}

// [0x13ba3c..0x13ba6c]
- (void)setSpeedMultiplier:(double)speedMultiplier {
    self->_speedMultiplier = speedMultiplier;
    [self updateSpinAnimationForceRestart:0];
    return;
}

// [0x13ba6c..0x13bab0]
- (void)handleAppBecomeActive {
    DYVal r1;
    if (self->_glowEnabled != 1) goto label_0x13baa8;
    r1 = [self window];
    if (!r1) goto label_0x13baa8;
    [self updateSpinAnimationForceRestart:1];
    return;

label_0x13baa8: ;
    return;
}

// [0x13bab0..0x13bb04]
- (void)didMoveToWindow {
    DYVal r1, r2, r3;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    r3 = [self updateSpinAnimationForceRestart:(r2 != 0)];
    return;
}

// [0x13bb04..0x13bcc0] // Keys: tkks.orbital.spin
- (void)updateSpinAnimationForceRestart:(BOOL)updateSpinAnimationForceRestart {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30, v8;
    double d8 = 0.0;
    if (self->_glowEnabled != 1) goto label_0x13bb54;
    r1 = [self isHidden];
    if ((r1 & 1)) goto label_0x13bb54;
    r2 = [self window];
    if (!r2) goto label_0x13bb54;
    r3 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r2, v30, updateSpinAnimationForceRestart);
    if (!r3) goto label_0x13bb90;

label_0x13bb54: ;
    r4 = [self->_bloomGradientLayer removeAnimationForKey:@"tkks.orbital.spin"];
    r5 = [self->_rimGradientLayer removeAnimationForKey:@"tkks.orbital.spin"];
    self->_appliedAnimDuration = 0;

label_0x13bb88: ;
    return;

label_0x13bb90: ;
    r6 = [self->_rimGradientLayer animationForKey:@"tkks.orbital.spin"];
    if ((@"tkks.orbital.spin" & 1)) goto label_0x13bc00;
    if (!r6) goto label_0x13bc00;
    if (self->_appliedAnimDuration > 0.02) goto label_0x13bb88;

label_0x13bc00: ;
    self[v8] = d8;
    r7 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r8 = [(id)r7 setFromValue:@(0.0)];
    r9 = [(id)r7 setToValue:@(6.283185307179586)];
    r10 = [(id)r7 setDuration:@(6.283185307179586)];
    r11 = [(id)r7 setRepeatCount:@(6.283185307179586)];
    r12 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionLinear)];
    r13 = [(id)r7 setTimingFunction:r12];
    r14 = [(id)r7 setRemovedOnCompletion:0];
    r15 = [self->_bloomGradientLayer removeAnimationForKey:@"tkks.orbital.spin"];
    r16 = [self->_rimGradientLayer removeAnimationForKey:@"tkks.orbital.spin"];
    r17 = [self->_bloomGradientLayer addAnimation:r7 forKey:@"tkks.orbital.spin"];
    r18 = [self->_rimGradientLayer addAnimation:r7 forKey:@"tkks.orbital.spin"];
    return;
}

// [0x13bcc0..0x13be6c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3;
    double d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    if (d2 > 12) goto label_0x13be64;
    r3 = DY_SDK_CALL(hypot, r2, @selector(layoutSubviews));
    r4 = DY_SDK_CALL(CGRectGetMidX, r3, @selector(layoutSubviews));
    r5 = DY_SDK_CALL(CGRectGetMidY, r4, @selector(layoutSubviews));
    r6 = [CATransaction begin];
    r7 = [CATransaction setDisableActions:1];
    r8 = [self->_bloomHostLayer setFrame:CGRectMake(12, 24, d2, d3)];
    r9 = [self->_bloomGradientLayer setBounds:1];
    r10 = [self->_bloomGradientLayer setPosition:1];
    r11 = [self->_bloomMaskLayer setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r12 = DY_SDK_CALL(CGRectInset, r11, @selector(layoutSubviews), 1);
    r13 = [UIBezierPath bezierPathWithRoundedRect:1 cornerRadius:v3];
    r14 = [(id)r13 CGPath];
    r15 = [self->_bloomMaskLayer setPath:r14];
    r16 = [self->_rimHostLayer setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r17 = [self->_rimGradientLayer setBounds:r14];
    r18 = [self->_rimGradientLayer setPosition:r14];
    r19 = [self->_rimMaskLayer setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r20 = DY_SDK_CALL(CGRectInset, r19, @selector(layoutSubviews), r14);
    r21 = [UIBezierPath bezierPathWithRoundedRect:r14 cornerRadius:v3];
    r22 = [(id)r21 CGPath];
    r23 = [self->_rimMaskLayer setPath:r22];
    r24 = [CATransaction commit];
    r25 = [self updateSpinAnimationForceRestart:0];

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

// [0x13c048..0x13c084]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
