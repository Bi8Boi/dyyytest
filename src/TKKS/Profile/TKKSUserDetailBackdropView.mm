// ============================================================================
//  TKKSUserDetailBackdropView.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSUserDetailBackdropView : UIView
//  Layout    : Binary Class @ 0x882d48 | Instance Size: 120 bytes
//  Members   : 16 ivars, 16 properties, 44 methods, 1 helper/hook funcs
//  Class Refs: CAGradientLayer, CATransaction, NSArray, TKKSConfig, TKKSImageLoader, UIBlurEffect, UIColor, UIImageView (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1813fc..0x181494] // Refs: UIView
DYVal hook_or_fn_0x1813fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v6;
    if (!arg1) goto label_0x181484;
    if (!*(arg0 + 0x20)) goto label_0x181484;
    r1 = [(id)*(arg0 + 0x20) setLoadedCoverImage:arg1];
    r2 = [(id)*(arg0 + 0x20) ambientImageView];
    r3 = [UIView transitionWithView:r2 duration:0x500002 options:&local_0x0 animations:0 completion:v6];
    r4 = [(id)*(arg0 + 0x20) evaluateLuminanceForImage:arg1 isFallback:0];
    return arg1;

label_0x181484: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSUserDetailBackdropView

@implementation TKKSUserDetailBackdropView

// [0x1801c4..0x180220]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x180214;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 setClipsToBounds:1];
    r1->_detailStyle = 1;
    r1->_lastSafeTop = 0x404b000000000000;
    r4 = [(id)r1 setupLayers];

label_0x180214: ;
    return r1;
}

// [0x180220..0x180544]
- (void)setupLayers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x0;
    DYVal stack_chk_guard, v2, v3, v4, v5;
    double d0 = 0.0, d1 = 0.0;
    r1 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r2 = [self setBackgroundColor:r1];
    r3 = [self bounds];
    r4 = [[UIImageView alloc] initWithFrame:CGRectMake(d0, d1, 0.09, 1)];
    self->_ambientImageView = r4;
    r5 = [self->_ambientImageView setContentMode:2];
    r6 = [self->_ambientImageView setClipsToBounds:1];
    r7 = [self->_ambientImageView setAlpha:0.72];
    r8 = [self->_ambientImageView setAutoresizingMask:18];
    r9 = [self addSubview:self->_ambientImageView];
    r10 = [UIBlurEffect effectWithStyle:16];
    r11 = [[UIVisualEffectView alloc] initWithEffect:r10];
    self->_ambientBlurView = r11;
    r12 = [self bounds];
    r13 = [self->_ambientBlurView setFrame:CGRectMake(0.72, d1, 0.09, 1)];
    r14 = [self->_ambientBlurView setAutoresizingMask:18];
    r15 = [self addSubview:self->_ambientBlurView];
    r16 = [self bounds];
    r17 = [[UIView alloc] initWithFrame:CGRectMake(0.72, d1, 0.09, 1)];
    self->_ambientScrimView = r17;
    r18 = [self->_ambientScrimView setAutoresizingMask:18];
    r19 = [UIColor colorWithRed:18 green:v3 blue:v4 alpha:v5];
    r20 = [self->_ambientScrimView setBackgroundColor:r19];
    r21 = [self addSubview:self->_ambientScrimView];
    r22 = [[UIView alloc] initWithFrame:CGRectMake(0.72, d1, 0.1, 0.36)];
    self->_heroContainerView = r22;
    r23 = [self->_heroContainerView setClipsToBounds:1];
    r24 = [self addSubview:self->_heroContainerView];
    r25 = [[UIImageView alloc] initWithFrame:CGRectMake(0.72, d1, 0.1, 0.36)];
    self->_heroCoverImageView = r25;
    r26 = [self->_heroCoverImageView setContentMode:2];
    r27 = [self->_heroCoverImageView setClipsToBounds:1];
    r28 = [self->_heroContainerView addSubview:self->_heroCoverImageView];
    r29 = CAGradientLayer.layer;
    self->_heroMaskLayer = r29;
    r30 = [UIColor colorWithWhite:self->_heroCoverImageView alpha:v3];
    r31 = [(id)r30 CGColor];
    r32 = [UIColor colorWithWhite:self->_heroCoverImageView alpha:v3];
    r33 = [(id)r32 CGColor];
    r34 = [UIColor colorWithWhite:self->_heroCoverImageView alpha:v3];
    r35 = [(id)r34 CGColor];
    r36 = [UIColor colorWithWhite:self->_heroCoverImageView alpha:v3];
    r37 = [(id)r36 CGColor];
    r38 = [UIColor colorWithWhite:self->_heroCoverImageView alpha:v3];
    r39 = [(id)r38 CGColor];
    r40 = [NSArray arrayWithObjects:&local_0x0 count:5];
    r41 = [self->_heroMaskLayer setColors:r40];
    r42 = [self->_heroMaskLayer setLocations:@[@(0.0), @(0.38), @(0.64), @(0.84), @(1.0)]];
    r43 = [self->_heroMaskLayer setStartPoint:@[@(0.0), @(0.38), @(0.64), @(0.84), @(1.0)]];
    r44 = [self->_heroMaskLayer setEndPoint:@[@(0.0), @(0.38), @(0.64), @(0.84), @(1.0)]];
    r45 = [self->_heroContainerView layer];
    r46 = [(id)r45 setMask:self->_heroMaskLayer];
    r47 = CAGradientLayer.layer;
    self->_heroLegibilityLayer = r47;
    r48 = [self->_heroLegibilityLayer setStartPoint:self->_heroMaskLayer];
    r49 = [self->_heroLegibilityLayer setEndPoint:self->_heroMaskLayer];
    r50 = [self layer];
    r51 = [(id)r50 addSublayer:self->_heroLegibilityLayer];
    r52 = [self applyFallbackAura];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x180540;
    return;

label_0x180540: ;
    return;
}

// [0x180544..0x180784]
- (void)applyFallbackAura {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x20;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v5;
    r1 = [TKKSConfig shared];
    r2 = [self traitCollection];
    r3 = [(id)r1 isDarkActiveForTraitCollection:r2];
    r4 = DY_SDK_CALL(UIGraphicsBeginImageContextWithOptions, 1, v30, r2);
    r5 = DY_SDK_CALL(UIGraphicsGetCurrentContext, r4, v30, r2);
    r6 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r5, v30, r2);
    if (!(r3 & 1)) goto label_0x180640;
    r7 = [UIColor colorWithRed:r2 green:v3 blue:v4 alpha:v5];
    r8 = [(id)r7 CGColor];
    r9 = [UIColor colorWithRed:r2 green:v3 blue:v4 alpha:v5];
    r10 = [(id)r9 CGColor];
    goto label_0x1806c0;

label_0x180640: ;
    r11 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r12 = [(id)r11 CGColor];
    r13 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r14 = [(id)r13 CGColor];

label_0x1806c0: ;
    r15 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r16 = [(id)r15 CGColor];
    r17 = [NSArray arrayWithObjects:&local_0x20 count:3];
    r18 = DY_SDK_CALL(CGGradientCreateWithColors, r6, r17, &local_0x0, 3);
    r19 = DY_SDK_CALL(CGContextDrawLinearGradient, r5, r18, 0, 3);
    r20 = DY_SDK_CALL(CGGradientRelease, r18, r18, 0, 3);
    r21 = DY_SDK_CALL(CGColorSpaceRelease, r6, r18, 0, 3);
    r22 = DY_SDK_CALL(UIGraphicsGetImageFromCurrentImageContext, r21, r18, 0, 3);
    r23 = DY_SDK_CALL(UIGraphicsEndImageContext, r22, r18, 0, 3);
    r24 = [self->_ambientImageView setImage:r22];
    r25 = [self->_heroCoverImageView setImage:r22];
    r26 = [self evaluateLuminanceForImage:r22 isFallback:1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x180780;
    return;

label_0x180780: ;
    return;
}

// [0x180784..0x1807c0]
- (void)setDetailStyle:(NSInteger)detailStyle {
    DYVal r1;
    DYVal v0, v2, v3, v8;
    if (self->_detailStyle != detailStyle) goto label_0x18079c;
    return;

label_0x18079c: ;
    v0[v8] = v2;
    r1 = [(id)v0 setNeedsLayout];
    [(id)v0 updateScrollOffset:v2 safeAreaTop:v3];
    return;
}

// [0x1807c0..0x1807fc]
- (double)baseHeroHeightForSafeTop:(double)baseHeroHeightForSafeTop {
    double ftmp1 = 0.0;
    ftmp1 = (baseHeroHeightForSafeTop + 0x610ee0[((self->_detailStyle == 3) ? 8 : 0)]);
    return ftmp1;
}

// [0x1807fc..0x180838]
- (void)layoutSubviews {
    DYVal r1, r2;
    DYVal v2, v3;
    r1 = [super layoutSubviews];
    r2 = [self layoutHeroForOffset:v2 safeTop:v3];
    return;
}

// [0x180838..0x1809f0]
- (void)layoutHeroForOffset:(double)layoutHeroForOffset safeTop:(double)safeTop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r13, r14, tmp12;
    DYVal v2;
    double d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self bounds];
    if (d2 <= 10) goto label_0x180868;
    return;

label_0x180868: ;
    r2 = [self baseHeroHeightForSafeTop:v2];
    r3 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r2);
    if (d12 <= 0.0) goto label_0x1808b0;
    goto label_0x180928;

label_0x1808b0: ;
    if (d12 <= -220) goto label_0x180924;
    if (self->_detailStyle != 3) goto label_0x180924;

label_0x180924: ;

label_0x180928: ;
    r4 = [CATransaction begin];
    r5 = [CATransaction setDisableActions:1];
    r6 = [self->_heroContainerView setFrame:CGRectMake(0.0, d1, d2, d3)];
    r7 = [self->_heroContainerView bounds];
    r8 = [self->_heroCoverImageView setFrame:CGRectMake(0.0, d1, d2, d3)];
    r9 = [self->_heroContainerView setAlpha:0.0];
    r10 = [self->_heroContainerView bounds];
    r11 = [self->_heroMaskLayer setFrame:CGRectMake(0.0, d1, d2, d3)];
    tmp12 = ((self->_detailStyle == 2) ? @[@(0.0), @(0.34), @(0.6), @(0.82), @(1.0)] : @[@(0.0), @(0.4), @(0.66), @(0.86), @(1.0)]);
    r13 = [self->_heroMaskLayer setLocations:((self->_detailStyle == 3) ? @[@(0.0), @(0.46), @(0.7), @(0.88), @(1.0)] : tmp12)];
    r14 = [self->_heroLegibilityLayer setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    [CATransaction commit];
    return;
}

// [0x1809f0..0x180a20]
- (void)updateScrollOffset:(double)updateScrollOffset safeAreaTop:(double)safeAreaTop {
    DYVal v0, v2, v3;
    self->_currentScrollOffset = updateScrollOffset;
    if (safeAreaTop <= 10) goto label_0x180a18;
    self->_lastSafeTop = safeAreaTop;
    [self layoutHeroForOffset:updateScrollOffset safeTop:safeAreaTop];
    return;

label_0x180a18: ;
    [(id)v0 layoutHeroForOffset:v2 safeTop:v3];
    return;
}

// [0x180a20..0x180ae8]
- (void)applyDirectCoverImage:(id)applyDirectCoverImage {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v6;
    if (!applyDirectCoverImage) goto label_0x180adc;
    if (self->_loadedCoverImage == applyDirectCoverImage) goto label_0x180adc;
    self->_loadedCoverImage = applyDirectCoverImage;
    self->_appliedImageURL = @"__direct_native_banner__";
    r1 = [self->_heroCoverImageView setImage:applyDirectCoverImage];
    r2 = [UIView transitionWithView:self->_ambientImageView duration:0x500002 options:&local_0x0 animations:0 completion:v6];
    r3 = [self evaluateLuminanceForImage:applyDirectCoverImage isFallback:0];
    return;

label_0x180adc: ;
    return;
}

// [0x180ae8..0x180c44]
- (void)applyCoverURL:(id)applyCoverURL fallbackAvatarURL:(id)fallbackAvatarURL {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28;
    r1 = [self->_appliedImageURL isEqualToString:@"__direct_native_banner__"];
    if (!r1) goto label_0x180b38;
    if (!self->_loadedCoverImage) goto label_0x180b38;
    r2 = applyCoverURL.length;
    if (!r2) goto label_0x180c20;
    r3 = applyCoverURL.length;
    if (r3) goto label_0x180b50;
    r4 = fallbackAvatarURL.length;
    if (!r4) goto label_0x180c04;
    if (!fallbackAvatarURL) goto label_0x180c04;
    r5 = [self->_appliedImageURL isEqualToString:fallbackAvatarURL];
    if (!r5) goto label_0x180b70;
    if (self->_loadedCoverImage) goto label_0x180c1c;
    r6 = fallbackAvatarURL.copy;
    self->_appliedImageURL = r6;
    *&local_0x28 = /* weak */ self;
    r7 = [TKKSImageLoader shared];
    r8 = [(id)r7 loadURL:fallbackAvatarURL placeholder:self->_loadedCoverImage title:@"" intoImageView:self->_heroCoverImageView completion:&local_0x0];
    goto label_0x180c1c;

label_0x180c04: ;
    if (self->_heroCoverImageView[self->_loadedCoverImage[0x768]]) goto label_0x180c18;
    r9 = [self->_heroCoverImageView applyFallbackAura];

label_0x180c18: ;
    return;
    goto label_0x180c3c;
    r10 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x180b38: ;
label_0x180b50: ;
label_0x180b70: ;
label_0x180c1c: ;
label_0x180c20: ;
label_0x180c3c: ;
    return;
}

// [0x180c44..0x18111c]
- (void)evaluateLuminanceForImage:(id)evaluateLuminanceForImage isFallback:(BOOL)isFallback {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x28, local_0x8;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8, v9;
    double d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x13f624(evaluateLuminanceForImage, 0, evaluateLuminanceForImage, isFallback);
    r2 = hook_or_fn_0x13f624(evaluateLuminanceForImage, 1, evaluateLuminanceForImage, isFallback);
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 appearanceMode];
    if (r4 == 1) goto label_0x180cc0;

label_0x180cc0: ;
    if (d8 >= 0.66) goto label_0x180cf0;
    goto label_0x180cf4;

label_0x180cf0: ;

label_0x180cf4: ;
    if (!(d9 != 0.58)) goto label_0x180e8c;
    r5 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r6 = [self setBackgroundColor:r5];
    r7 = [self->_ambientImageView setAlpha:0.62];
    r8 = [UIBlurEffect effectWithStyle:11];
    r9 = [self->_ambientBlurView setEffect:r8];
    r10 = [UIColor colorWithRed:r8 green:v3 blue:v4 alpha:v5];
    r11 = [self->_ambientScrimView setBackgroundColor:r10];
    r12 = [UIColor colorWithWhite:r10 alpha:v3];
    r13 = [(id)r12 CGColor];
    r14 = [UIColor colorWithWhite:r10 alpha:v3];
    r15 = [(id)r14 CGColor];
    r16 = [UIColor colorWithRed:r10 green:v3 blue:v4 alpha:v5];
    r17 = [(id)r16 CGColor];
    r18 = [UIColor colorWithRed:r10 green:v3 blue:v4 alpha:v5];
    r19 = [(id)r18 CGColor];
    r20 = [NSArray arrayWithObjects:&local_0x28 count:4];
    goto label_0x181040;

label_0x180e8c: ;
    r21 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r22 = [self setBackgroundColor:r21];
    r23 = [self->_ambientImageView setAlpha:0.78];
    r24 = [UIBlurEffect effectWithStyle:16];
    r25 = [self->_ambientBlurView setEffect:r24];
    if (!(r12 & 1)) goto label_0x180f18;
    goto label_0x180f34;

label_0x180f18: ;

label_0x180f34: ;
    r26 = [r18[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r27 = [self->_ambientScrimView setBackgroundColor:r26];
    r28 = [r18[0xbb0] colorWithRed:r26 green:v3 blue:v4 alpha:v5];
    r29 = [(id)r28 CGColor];
    r30 = [r18[0xbb0] colorWithRed:r26 green:v3 blue:v4 alpha:v5];
    r31 = [(id)r30 CGColor];
    r32 = [r18[0xbb0] colorWithRed:r26 green:v3 blue:v4 alpha:v5];
    r33 = [(id)r32 CGColor];
    r34 = [r18[0xbb0] colorWithRed:r26 green:v3 blue:v4 alpha:v5];
    r35 = [(id)r34 CGColor];
    r36 = [NSArray arrayWithObjects:&local_0x8 count:4];

label_0x181040: ;
    r37 = [self->_heroLegibilityLayer setColors:r36];
    r38 = [self->_heroLegibilityLayer setLocations:@[@(0.0), @(0.3), @(0.76), @(1.0)]];
    if (self[v8] != 1) goto label_0x1810b4;
    if (self[v9] != (d9 != 0.58)) goto label_0x1810b4;
    self->_isTopLightBackdrop = 1;
    self[v8] = 1;
    if (self->_isTopLightBackdrop != 1) goto label_0x1810cc;
    goto label_0x181108;

label_0x1810b4: ;
    self[v9] = (d9 != 0.58);
    self->_isTopLightBackdrop = 1;
    self[v8] = 1;

label_0x1810cc: ;
    r39 = [self onBackdropLuminanceChanged];
    if (!r39) goto label_0x181108;
    r40 = [self onBackdropLuminanceChanged];
    r41 = (r40[0x10])(r40, (d9 != 0.58), 1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x181118;
    return;

label_0x181118: ;

label_0x181108: ;
    return;
}

// [0x18111c..0x181138]
- (void)refreshAppearance {
    DYVal v0;
    if (!self->_loadedCoverImage) goto label_0x181134;
    [self evaluateLuminanceForImage:self->_loadedCoverImage isFallback:0];
    return;

label_0x181134: ;
    [(id)v0 applyFallbackAura];
    return;
}

// [0x181138..0x181144]
- (NSInteger)detailStyle {
    return self->_detailStyle;
}

// [0x181144..0x181150]
- (BOOL)isLightBackdrop {
    return self->_isLightBackdrop;
}

// [0x181150..0x18115c]
- (void)setIsLightBackdrop:(BOOL)isLightBackdrop {
    self->_isLightBackdrop = isLightBackdrop;
    return;
}

// [0x18115c..0x181168]
- (BOOL)isTopLightBackdrop {
    return self->_isTopLightBackdrop;
}

// [0x181168..0x181174]
- (void)setIsTopLightBackdrop:(BOOL)isTopLightBackdrop {
    self->_isTopLightBackdrop = isTopLightBackdrop;
    return;
}

// [0x181174..0x181180]
- (id /* block */)onBackdropLuminanceChanged {
    return self->_onBackdropLuminanceChanged;
}

// [0x181180..0x18118c]
- (void)setOnBackdropLuminanceChanged:(id /* block */)onBackdropLuminanceChanged {
    self->_onBackdropLuminanceChanged = onBackdropLuminanceChanged;
    return;
}

// [0x18118c..0x181198]
- (id)ambientImageView {
    return self->_ambientImageView;
}

// [0x181198..0x1811c4]
- (void)setAmbientImageView:(id)ambientImageView {
    self->_ambientImageView = ambientImageView;
    return;
}

// [0x1811c4..0x1811d0]
- (id)ambientBlurView {
    return self->_ambientBlurView;
}

// [0x1811d0..0x1811fc]
- (void)setAmbientBlurView:(id)ambientBlurView {
    self->_ambientBlurView = ambientBlurView;
    return;
}

// [0x1811fc..0x181208]
- (id)ambientScrimView {
    return self->_ambientScrimView;
}

// [0x181208..0x181234]
- (void)setAmbientScrimView:(id)ambientScrimView {
    self->_ambientScrimView = ambientScrimView;
    return;
}

// [0x181234..0x181240]
- (id)heroContainerView {
    return self->_heroContainerView;
}

// [0x181240..0x18126c]
- (void)setHeroContainerView:(id)heroContainerView {
    self->_heroContainerView = heroContainerView;
    return;
}

// [0x18126c..0x181278]
- (id)heroCoverImageView {
    return self->_heroCoverImageView;
}

// [0x181278..0x1812a4]
- (void)setHeroCoverImageView:(id)heroCoverImageView {
    self->_heroCoverImageView = heroCoverImageView;
    return;
}

// [0x1812a4..0x1812b0]
- (id)heroMaskLayer {
    return self->_heroMaskLayer;
}

// [0x1812b0..0x1812dc]
- (void)setHeroMaskLayer:(id)heroMaskLayer {
    self->_heroMaskLayer = heroMaskLayer;
    return;
}

// [0x1812dc..0x1812e8]
- (id)heroLegibilityLayer {
    return self->_heroLegibilityLayer;
}

// [0x1812e8..0x181314]
- (void)setHeroLegibilityLayer:(id)heroLegibilityLayer {
    self->_heroLegibilityLayer = heroLegibilityLayer;
    return;
}

// [0x181314..0x181320]
- (id)appliedImageURL {
    return self->_appliedImageURL;
}

// [0x181320..0x18132c]
- (void)setAppliedImageURL:(id)appliedImageURL {
    self->_appliedImageURL = appliedImageURL;
    return;
}

// [0x18132c..0x181338]
- (id)loadedCoverImage {
    return self->_loadedCoverImage;
}

// [0x181338..0x181364]
- (void)setLoadedCoverImage:(id)loadedCoverImage {
    self->_loadedCoverImage = loadedCoverImage;
    return;
}

// [0x181364..0x181370]
- (BOOL)hasNotifiedLuminance {
    return self->_hasNotifiedLuminance;
}

// [0x181370..0x18137c]
- (void)setHasNotifiedLuminance:(BOOL)hasNotifiedLuminance {
    self->_hasNotifiedLuminance = hasNotifiedLuminance;
    return;
}

// [0x18137c..0x181388]
- (double)currentScrollOffset {
    return self->_currentScrollOffset;
}

// [0x181388..0x181394]
- (void)setCurrentScrollOffset:(double)currentScrollOffset {
    self->_currentScrollOffset = currentScrollOffset;
    return;
}

// [0x181394..0x1813a0]
- (double)lastSafeTop {
    return self->_lastSafeTop;
}

// [0x1813a0..0x1813ac]
- (void)setLastSafeTop:(double)lastSafeTop {
    self->_lastSafeTop = lastSafeTop;
    return;
}

// [0x1813ac..0x1813fc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
