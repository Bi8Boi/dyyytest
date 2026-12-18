// ============================================================================
//  DIInsFauxLiquidGlassView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsFauxLiquidGlassView : UIView
//  Layout    : Binary Class @ 0x888a68 | Instance Size: 64 bytes
//  Members   : 9 ivars, 9 properties, 24 methods, 0 helper/hook funcs
//  Class Refs: CAGradientLayer, CALayer, CAShapeLayer, CATransaction, NSArray, UIBezierPath, UIColor
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIInsFauxLiquidGlassView

@implementation DIInsFauxLiquidGlassView

// [0x450bb4..0x450e10]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsFauxLiquidGlassView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x450e04;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r6 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_bodyWashLayer = r6;
    r7 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_bodyWashLayer, @selector(setStartPoint:), 1);
    r8 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_bodyWashLayer, @selector(setEndPoint:), 1);
    r9 = DYMsg(r1, @selector(layer));
    r10 = DYMsg(r9, @selector(addSublayer:), ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_bodyWashLayer);
    r11 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_specularLayer = r11;
    r12 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_specularLayer, @selector(setStartPoint:), ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_bodyWashLayer);
    r13 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_specularLayer, @selector(setEndPoint:), ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_bodyWashLayer);
    r14 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_specularLayer, @selector(setLocations:), @[@(0.0), @(0.32), @(0.62), @(0.88), @(1.0)]);
    r15 = DYMsg(r1, @selector(layer));
    r16 = DYMsg(r15, @selector(addSublayer:), ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_specularLayer);
    r17 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimGradLayer = r17;
    r18 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimGradLayer, @selector(setStartPoint:), ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_specularLayer);
    r19 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimGradLayer, @selector(setEndPoint:), ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_specularLayer);
    r20 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimGradLayer, @selector(setLocations:), @[@(0.0), @(0.35), @(0.68), @(1.0)]);
    r21 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimMaskLayer = r21;
    r22 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimMaskLayer, @selector(setFillColor:), r23);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r26 = DYMsg(r25, @selector(CGColor));
    r27 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimMaskLayer, @selector(setStrokeColor:), r26);
    r28 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimMaskLayer, @selector(setLineWidth:), r26);
    r29 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimGradLayer, @selector(setMask:), ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimMaskLayer);
    r30 = DYMsg(r1, @selector(layer));
    r31 = DYMsg(r30, @selector(addSublayer:), ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimGradLayer);
    r32 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_pressFlashLayer = r32;
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_rimGradLayer, v3);
    r34 = DYMsg(r33, @selector(CGColor));
    r35 = DYMsg(((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_pressFlashLayer, @selector(setBackgroundColor:), r34);
    r36 = DYMsg(r1, @selector(layer));
    r37 = DYMsg(r36, @selector(addSublayer:), ((DIInsFauxLiquidGlassView *)(id)DYVal(r1))->_pressFlashLayer);

label_0x450e04: ;
    return r1;
}

// [0x450e10..0x4516d0]
- (void)configureDark:(BOOL)configureDark clearStyle:(BOOL)clearStyle cornerRadius:(double)cornerRadius highlight:(BOOL)highlight {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0x20, local_0x50, local_0x80, local_0xa8, local_0xd8;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5;
    self->_darkMode = configureDark;
    self->_clearMode = clearStyle;
    self->_highlightMode = cornerRadius;
    self->_glassRadius = configureDark;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    if (!cornerRadius) goto label_0x451128;
    if (!configureDark) goto label_0x451290;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, clearStyle, cornerRadius, highlight);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, clearStyle, cornerRadius, highlight);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb0), 2);
    r8 = DYMsg(self->_bodyWashLayer, @selector(setColors:), r7);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r7, 2);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r7, 2);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r7, 2);
    r14 = DYMsg(r13, @selector(CGColor));
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r7, 2);
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r7, 2);
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd8, 5);
    r20 = DYMsg(self->_specularLayer, @selector(setColors:), r19);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r19, 5);
    r22 = DYMsg(r21, @selector(CGColor));
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r19, 5);
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r19, 5);
    r26 = DYMsg(r25, @selector(CGColor));
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r19, 5);
    r28 = DYMsg(r27, @selector(CGColor));
    goto label_0x451508;

label_0x451128: ;
    if (!r23) goto label_0x451524;
    r29 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r30 = DYMsg(r29, @selector(CGColor));
    r31 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r32 = DYMsg(r31, @selector(CGColor));
    r33 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 2);
    r34 = DYMsg(self->_bodyWashLayer, @selector(setColors:), r33);
    r35 = DYMsg(self->_specularLayer, @selector(setColors:), 0);
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r39 = DYMsg(r38, @selector(CGColor));
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r41 = DYMsg(r40, @selector(CGColor));
    r42 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r43 = DYMsg(r42, @selector(CGColor));
    goto label_0x451674;

label_0x451290: ;
    r44 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r45 = DYMsg(r44, @selector(CGColor));
    r46 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r47 = DYMsg(r46, @selector(CGColor));
    r48 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa8, 2);
    r49 = DYMsg(self->_bodyWashLayer, @selector(setColors:), r48);
    r50 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r48, 2);
    r51 = DYMsg(r50, @selector(CGColor));
    r52 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r48, 2);
    r53 = DYMsg(r52, @selector(CGColor));
    r54 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r48, 2);
    r55 = DYMsg(r54, @selector(CGColor));
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r48, 2);
    r57 = DYMsg(r56, @selector(CGColor));
    r58 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r48, 2);
    r59 = DYMsg(r58, @selector(CGColor));
    r60 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 5);
    r61 = DYMsg(self->_specularLayer, @selector(setColors:), r60);
    r62 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r60, 5);
    r63 = DYMsg(r62, @selector(CGColor));
    r64 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r60, 5);
    r65 = DYMsg(r64, @selector(CGColor));
    r66 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r60, 5);
    r67 = DYMsg(r66, @selector(CGColor));
    r68 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r60, 5);
    r69 = DYMsg(r68, @selector(CGColor));

label_0x451508: ;
    r70 = DYMsg(v0, @selector(arrayWithObjects:count:), v2, 4);
    goto label_0x451688;

label_0x451524: ;
    r71 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r72 = DYMsg(r71, @selector(CGColor));
    r73 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r74 = DYMsg(r73, @selector(CGColor));
    r75 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 2);
    r76 = DYMsg(self->_bodyWashLayer, @selector(setColors:), r75);
    r77 = DYMsg(self->_specularLayer, @selector(setColors:), 0);
    r78 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r79 = DYMsg(r78, @selector(CGColor));
    r80 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r81 = DYMsg(r80, @selector(CGColor));
    r82 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r83 = DYMsg(r82, @selector(CGColor));
    r84 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r85 = DYMsg(r84, @selector(CGColor));

label_0x451674: ;
    r86 = DYMsg(v0, @selector(arrayWithObjects:count:), v2, 4);

label_0x451688: ;
    r87 = DYMsg(self->_rimGradLayer, @selector(setColors:), r86);
    r88 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r89 = DYMsg(self, @selector(syncLayerFrames));
    if (stack_chk_guard != 0) goto label_0x4516cc;
    return;

label_0x4516cc: ;
    return;
}

// [0x4516d0..0x45181c]
- (void)syncLayerFrames {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v3, v30;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30);
    if (d0 > 2) goto label_0x451708;
    r3 = DYCallSDK(CGRectGetHeight, r2, v30);
    if (d0 <= 2) goto label_0x451710;

label_0x451708: ;
    return;
    r4 = DYCallSDK(CGRectGetWidth);
    r5 = DYCallSDK(CGRectGetHeight, r4);
    r6 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r7 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r8 = DYMsg(self, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), (d0 * 0.5));
    r10 = DYMsg(self, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r12 = DYMsg(self->_bodyWashLayer, @selector(setFrame:), CGRectMake((d0 * 0.5), self->_glassRadius, d2, d3));
    r13 = DYMsg(self->_specularLayer, @selector(setFrame:), CGRectMake((d0 * 0.5), self->_glassRadius, d2, d3));
    r14 = DYMsg(self->_rimGradLayer, @selector(setFrame:), CGRectMake((d0 * 0.5), self->_glassRadius, d2, d3));
    r15 = DYMsg(self->_pressFlashLayer, @selector(setFrame:), CGRectMake((d0 * 0.5), self->_glassRadius, d2, d3));
    r16 = DYCallSDK(CGRectInset, r15, DYVal(kCACornerCurveContinuous));
    r17 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), DYVal(kCACornerCurveContinuous), v3);
    r18 = DYMsg(r17, @selector(CGPath));
    r19 = DYMsg(self->_rimMaskLayer, @selector(setPath:), r18);
    DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return;

label_0x451710: ;
    return;
}

// [0x45181c..0x4518c8]
- (void)setPressed:(BOOL)pressed {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v2, v3;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setAnimationDuration:), pressed);
    if (!pressed) goto label_0x45188c;

label_0x45188c: ;
    r3 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYMsg(self->_pressFlashLayer, @selector(setBackgroundColor:), r4);
    DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return;
}

// [0x4518c8..0x451904]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsFauxLiquidGlassView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(syncLayerFrames));
    return;
}

// [0x451904..0x451910]
- (id)bodyWashLayer {
    return self->_bodyWashLayer;
}

// [0x451910..0x45193c]
- (void)setBodyWashLayer:(id)bodyWashLayer {
    self->_bodyWashLayer = bodyWashLayer;
    return;
}

// [0x45193c..0x451948]
- (id)specularLayer {
    return self->_specularLayer;
}

// [0x451948..0x451974]
- (void)setSpecularLayer:(id)specularLayer {
    self->_specularLayer = specularLayer;
    return;
}

// [0x451974..0x451980]
- (id)rimGradLayer {
    return self->_rimGradLayer;
}

// [0x451980..0x4519ac]
- (void)setRimGradLayer:(id)rimGradLayer {
    self->_rimGradLayer = rimGradLayer;
    return;
}

// [0x4519ac..0x4519b8]
- (id)rimMaskLayer {
    return self->_rimMaskLayer;
}

// [0x4519b8..0x4519e4]
- (void)setRimMaskLayer:(id)rimMaskLayer {
    self->_rimMaskLayer = rimMaskLayer;
    return;
}

// [0x4519e4..0x4519f0]
- (id)pressFlashLayer {
    return self->_pressFlashLayer;
}

// [0x4519f0..0x451a1c]
- (void)setPressFlashLayer:(id)pressFlashLayer {
    self->_pressFlashLayer = pressFlashLayer;
    return;
}

// [0x451a1c..0x451a28]
- (BOOL)darkMode {
    return self->_darkMode;
}

// [0x451a28..0x451a34]
- (void)setDarkMode:(BOOL)darkMode {
    self->_darkMode = darkMode;
    return;
}

// [0x451a34..0x451a40]
- (BOOL)clearMode {
    return self->_clearMode;
}

// [0x451a40..0x451a4c]
- (void)setClearMode:(BOOL)clearMode {
    self->_clearMode = clearMode;
    return;
}

// [0x451a4c..0x451a58]
- (BOOL)highlightMode {
    return self->_highlightMode;
}

// [0x451a58..0x451a64]
- (void)setHighlightMode:(BOOL)highlightMode {
    self->_highlightMode = highlightMode;
    return;
}

// [0x451a64..0x451a70]
- (double)glassRadius {
    return self->_glassRadius;
}

// [0x451a70..0x451a7c]
- (void)setGlassRadius:(double)glassRadius {
    self->_glassRadius = glassRadius;
    return;
}


@end
