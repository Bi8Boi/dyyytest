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
    r1 = DYMsg(*(arg0 + 0x20), @selector(setLoadedCoverImage:), arg1);
    r2 = DYMsg(*(arg0 + 0x20), @selector(ambientImageView));
    r3 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), r2, 0x500002, &local_0x0, 0, v6);
    r4 = DYMsg(*(arg0 + 0x20), @selector(evaluateLuminanceForImage:isFallback:), arg1, 0);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailBackdropView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x180214;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    ((TKKSUserDetailBackdropView *)(id)DYVal(r1))->_detailStyle = 1;
    ((TKKSUserDetailBackdropView *)(id)DYVal(r1))->_lastSafeTop = 0x404b000000000000;
    r4 = DYMsg(r1, @selector(setupLayers));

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
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, 0.09, 1));
    self->_ambientImageView = r4;
    r5 = DYMsg(self->_ambientImageView, @selector(setContentMode:), 2);
    r6 = DYMsg(self->_ambientImageView, @selector(setClipsToBounds:), 1);
    r7 = DYMsg(self->_ambientImageView, @selector(setAlpha:), 0.72);
    r8 = DYMsg(self->_ambientImageView, @selector(setAutoresizingMask:), 18);
    r9 = DYMsg(self, @selector(addSubview:), self->_ambientImageView);
    r10 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 16);
    r11 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r10);
    self->_ambientBlurView = r11;
    r12 = DYMsg(self, @selector(bounds));
    r13 = DYMsg(self->_ambientBlurView, @selector(setFrame:), CGRectMake(0.72, d1, 0.09, 1));
    r14 = DYMsg(self->_ambientBlurView, @selector(setAutoresizingMask:), 18);
    r15 = DYMsg(self, @selector(addSubview:), self->_ambientBlurView);
    r16 = DYMsg(self, @selector(bounds));
    r17 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.72, d1, 0.09, 1));
    self->_ambientScrimView = r17;
    r18 = DYMsg(self->_ambientScrimView, @selector(setAutoresizingMask:), 18);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 18, v3, v4, v5);
    r20 = DYMsg(self->_ambientScrimView, @selector(setBackgroundColor:), r19);
    r21 = DYMsg(self, @selector(addSubview:), self->_ambientScrimView);
    r22 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.72, d1, 0.1, 0.36));
    self->_heroContainerView = r22;
    r23 = DYMsg(self->_heroContainerView, @selector(setClipsToBounds:), 1);
    r24 = DYMsg(self, @selector(addSubview:), self->_heroContainerView);
    r25 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.72, d1, 0.1, 0.36));
    self->_heroCoverImageView = r25;
    r26 = DYMsg(self->_heroCoverImageView, @selector(setContentMode:), 2);
    r27 = DYMsg(self->_heroCoverImageView, @selector(setClipsToBounds:), 1);
    r28 = DYMsg(self->_heroContainerView, @selector(addSubview:), self->_heroCoverImageView);
    r29 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_heroMaskLayer = r29;
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_heroCoverImageView, v3);
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_heroCoverImageView, v3);
    r33 = DYMsg(r32, @selector(CGColor));
    r34 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_heroCoverImageView, v3);
    r35 = DYMsg(r34, @selector(CGColor));
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_heroCoverImageView, v3);
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_heroCoverImageView, v3);
    r39 = DYMsg(r38, @selector(CGColor));
    r40 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 5);
    r41 = DYMsg(self->_heroMaskLayer, @selector(setColors:), r40);
    r42 = DYMsg(self->_heroMaskLayer, @selector(setLocations:), @[@(0.0), @(0.38), @(0.64), @(0.84), @(1.0)]);
    r43 = DYMsg(self->_heroMaskLayer, @selector(setStartPoint:), @[@(0.0), @(0.38), @(0.64), @(0.84), @(1.0)]);
    r44 = DYMsg(self->_heroMaskLayer, @selector(setEndPoint:), @[@(0.0), @(0.38), @(0.64), @(0.84), @(1.0)]);
    r45 = DYMsg(self->_heroContainerView, @selector(layer));
    r46 = DYMsg(r45, @selector(setMask:), self->_heroMaskLayer);
    r47 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_heroLegibilityLayer = r47;
    r48 = DYMsg(self->_heroLegibilityLayer, @selector(setStartPoint:), self->_heroMaskLayer);
    r49 = DYMsg(self->_heroLegibilityLayer, @selector(setEndPoint:), self->_heroMaskLayer);
    r50 = DYMsg(self, @selector(layer));
    r51 = DYMsg(r50, @selector(addSublayer:), self->_heroLegibilityLayer);
    r52 = DYMsg(self, @selector(applyFallbackAura));
    if (stack_chk_guard != stack_chk_guard) goto label_0x180540;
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(traitCollection));
    r3 = DYMsg(r1, @selector(isDarkActiveForTraitCollection:), r2);
    r4 = DYCallSDK(UIGraphicsBeginImageContextWithOptions, 1, v30, r2);
    r5 = DYCallSDK(UIGraphicsGetCurrentContext, r4, v30, r2);
    r6 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r5, v30, r2);
    if (!(r3 & 1)) goto label_0x180640;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r2, v3, v4, v5);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r2, v3, v4, v5);
    r10 = DYMsg(r9, @selector(CGColor));
    goto label_0x1806c0;

label_0x180640: ;
    r11 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r14 = DYMsg(r13, @selector(CGColor));

label_0x1806c0: ;
    r15 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 3);
    r18 = DYCallSDK(CGGradientCreateWithColors, r6, r17, &local_0x0, 3);
    r19 = DYCallSDK(CGContextDrawLinearGradient, r5, r18, 0, 3);
    r20 = DYCallSDK(CGGradientRelease, r18, r18, 0, 3);
    r21 = DYCallSDK(CGColorSpaceRelease, r6, r18, 0, 3);
    r22 = DYCallSDK(UIGraphicsGetImageFromCurrentImageContext, r21, r18, 0, 3);
    r23 = DYCallSDK(UIGraphicsEndImageContext, r22, r18, 0, 3);
    r24 = DYMsg(self->_ambientImageView, @selector(setImage:), r22);
    r25 = DYMsg(self->_heroCoverImageView, @selector(setImage:), r22);
    r26 = DYMsg(self, @selector(evaluateLuminanceForImage:isFallback:), r22, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x180780;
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
    r1 = DYMsg(v0, @selector(setNeedsLayout));
    DYMsg(v0, @selector(updateScrollOffset:safeAreaTop:), v2, v3);
    return;
}

// [0x1807c0..0x1807fc]
- (double)baseHeroHeightForSafeTop:(double)baseHeroHeightForSafeTop {
    double ftmp1 = 0.0;
    ftmp1 = (baseHeroHeightForSafeTop + DYVal(0x610ee0)[((self->_detailStyle == 3) ? DYVal(8 ) : DYVal(0))]);
    return ftmp1;
}

// [0x1807fc..0x180838]
- (void)layoutSubviews {
    DYVal r1, r2;
    DYVal v2, v3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailBackdropView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(layoutHeroForOffset:safeTop:), v2, v3);
    return;
}

// [0x180838..0x1809f0]
- (void)layoutHeroForOffset:(double)layoutHeroForOffset safeTop:(double)safeTop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r13, r14, tmp12;
    DYVal v2;
    double d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    if (d2 <= 10) goto label_0x180868;
    return;

label_0x180868: ;
    r2 = DYMsg(self, @selector(baseHeroHeightForSafeTop:), v2);
    r3 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r2);
    if (d12 <= 0.0) goto label_0x1808b0;
    goto label_0x180928;

label_0x1808b0: ;
    if (d12 <= -220) goto label_0x180924;
    if (self->_detailStyle != 3) goto label_0x180924;

label_0x180924: ;

label_0x180928: ;
    r4 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r5 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r6 = DYMsg(self->_heroContainerView, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r7 = DYMsg(self->_heroContainerView, @selector(bounds));
    r8 = DYMsg(self->_heroCoverImageView, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r9 = DYMsg(self->_heroContainerView, @selector(setAlpha:), 0.0);
    r10 = DYMsg(self->_heroContainerView, @selector(bounds));
    r11 = DYMsg(self->_heroMaskLayer, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    tmp12 = ((self->_detailStyle == 2) ? @[@(0.0), @(0.34), @(0.6), @(0.82), @(1.0)] : @[@(0.0), @(0.4), @(0.66), @(0.86), @(1.0)]);
    r13 = DYMsg(self->_heroMaskLayer, @selector(setLocations:), ((self->_detailStyle == 3) ? @[@(0.0), @(0.46), @(0.7), @(0.88), @(1.0)] : tmp12));
    r14 = DYMsg(self->_heroLegibilityLayer, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return;
}

// [0x1809f0..0x180a20]
- (void)updateScrollOffset:(double)updateScrollOffset safeAreaTop:(double)safeAreaTop {
    DYVal v0, v2, v3;
    self->_currentScrollOffset = updateScrollOffset;
    if (safeAreaTop <= 10) goto label_0x180a18;
    self->_lastSafeTop = safeAreaTop;
    DYMsg(self, @selector(layoutHeroForOffset:safeTop:), updateScrollOffset, safeAreaTop);
    return;

label_0x180a18: ;
    DYMsg(v0, @selector(layoutHeroForOffset:safeTop:), v2, v3);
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
    r1 = DYMsg(self->_heroCoverImageView, @selector(setImage:), applyDirectCoverImage);
    r2 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), self->_ambientImageView, 0x500002, &local_0x0, 0, v6);
    r3 = DYMsg(self, @selector(evaluateLuminanceForImage:isFallback:), applyDirectCoverImage, 0);
    return;

label_0x180adc: ;
    return;
}

// [0x180ae8..0x180c44]
- (void)applyCoverURL:(id)applyCoverURL fallbackAvatarURL:(id)fallbackAvatarURL {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self->_appliedImageURL, @selector(isEqualToString:), @"__direct_native_banner__");
    if (!r1) goto label_0x180b38;
    if (!self->_loadedCoverImage) goto label_0x180b38;
    r2 = DYMsg(applyCoverURL, @selector(length));
    if (!r2) goto label_0x180c20;
    r3 = DYMsg(applyCoverURL, @selector(length));
    if (r3) goto label_0x180b50;
    r4 = DYMsg(fallbackAvatarURL, @selector(length));
    if (!r4) goto label_0x180c04;
    if (!fallbackAvatarURL) goto label_0x180c04;
    r5 = DYMsg(self->_appliedImageURL, @selector(isEqualToString:), fallbackAvatarURL);
    if (!r5) goto label_0x180b70;
    if (self->_loadedCoverImage) goto label_0x180c1c;
    r6 = DYMsg(fallbackAvatarURL, @selector(copy));
    self->_appliedImageURL = r6;
    *&local_0x28 = /* weak */ self;
    r7 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r8 = DYMsg(r7, @selector(loadURL:placeholder:title:intoImageView:completion:), fallbackAvatarURL, self->_loadedCoverImage, @"", self->_heroCoverImageView, &local_0x0);
    goto label_0x180c1c;

label_0x180c04: ;
    if (self->_heroCoverImageView[self->_loadedCoverImage[0x768]]) goto label_0x180c18;
    r9 = DYMsg(self->_heroCoverImageView, @selector(applyFallbackAura));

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
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(appearanceMode));
    if (r4 == 1) goto label_0x180cc0;

label_0x180cc0: ;
    if (d8 >= 0.66) goto label_0x180cf0;
    goto label_0x180cf4;

label_0x180cf0: ;

label_0x180cf4: ;
    if (!(d9 != 0.58)) goto label_0x180e8c;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r6 = DYMsg(self, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(self->_ambientImageView, @selector(setAlpha:), 0.62);
    r8 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 11);
    r9 = DYMsg(self->_ambientBlurView, @selector(setEffect:), r8);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r8, v3, v4, v5);
    r11 = DYMsg(self->_ambientScrimView, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r10, v3);
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r10, v3);
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r10, v3, v4, v5);
    r17 = DYMsg(r16, @selector(CGColor));
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r10, v3, v4, v5);
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 4);
    goto label_0x181040;

label_0x180e8c: ;
    r21 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r22 = DYMsg(self, @selector(setBackgroundColor:), r21);
    r23 = DYMsg(self->_ambientImageView, @selector(setAlpha:), 0.78);
    r24 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 16);
    r25 = DYMsg(self->_ambientBlurView, @selector(setEffect:), r24);
    if (!(r12 & 1)) goto label_0x180f18;
    goto label_0x180f34;

label_0x180f18: ;

label_0x180f34: ;
    r26 = DYMsg(r18[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r27 = DYMsg(self->_ambientScrimView, @selector(setBackgroundColor:), r26);
    r28 = DYMsg(r18[0xbb0], @selector(colorWithRed:green:blue:alpha:), r26, v3, v4, v5);
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(r18[0xbb0], @selector(colorWithRed:green:blue:alpha:), r26, v3, v4, v5);
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(r18[0xbb0], @selector(colorWithRed:green:blue:alpha:), r26, v3, v4, v5);
    r33 = DYMsg(r32, @selector(CGColor));
    r34 = DYMsg(r18[0xbb0], @selector(colorWithRed:green:blue:alpha:), r26, v3, v4, v5);
    r35 = DYMsg(r34, @selector(CGColor));
    r36 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);

label_0x181040: ;
    r37 = DYMsg(self->_heroLegibilityLayer, @selector(setColors:), r36);
    r38 = DYMsg(self->_heroLegibilityLayer, @selector(setLocations:), @[@(0.0), @(0.3), @(0.76), @(1.0)]);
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
    r39 = DYMsg(self, @selector(onBackdropLuminanceChanged));
    if (!r39) goto label_0x181108;
    r40 = DYMsg(self, @selector(onBackdropLuminanceChanged));
    r41 = (r40[0x10])(r40, (d9 != 0.58), 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x181118;
    return;

label_0x181118: ;

label_0x181108: ;
    return;
}

// [0x18111c..0x181138]
- (void)refreshAppearance {
    DYVal v0;
    if (!self->_loadedCoverImage) goto label_0x181134;
    DYMsg(self, @selector(evaluateLuminanceForImage:isFallback:), self->_loadedCoverImage, 0);
    return;

label_0x181134: ;
    DYMsg(v0, @selector(applyFallbackAura));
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


@end
