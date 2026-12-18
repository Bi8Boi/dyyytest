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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x450e04;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 setClipsToBounds:1];
    r6 = CAGradientLayer.layer;
    r1->_bodyWashLayer = r6;
    r7 = [r1->_bodyWashLayer setStartPoint:1];
    r8 = [r1->_bodyWashLayer setEndPoint:1];
    r9 = [(id)r1 layer];
    r10 = [(id)r9 addSublayer:r1->_bodyWashLayer];
    r11 = CAGradientLayer.layer;
    r1->_specularLayer = r11;
    r12 = [r1->_specularLayer setStartPoint:r1->_bodyWashLayer];
    r13 = [r1->_specularLayer setEndPoint:r1->_bodyWashLayer];
    r14 = [r1->_specularLayer setLocations:@[@(0.0), @(0.32), @(0.62), @(0.88), @(1.0)]];
    r15 = [(id)r1 layer];
    r16 = [(id)r15 addSublayer:r1->_specularLayer];
    r17 = CAGradientLayer.layer;
    r1->_rimGradLayer = r17;
    r18 = [r1->_rimGradLayer setStartPoint:r1->_specularLayer];
    r19 = [r1->_rimGradLayer setEndPoint:r1->_specularLayer];
    r20 = [r1->_rimGradLayer setLocations:@[@(0.0), @(0.35), @(0.68), @(1.0)]];
    r21 = CAShapeLayer.layer;
    r1->_rimMaskLayer = r21;
    r22 = [UIColor clearColor];
    r23 = [(id)r22 CGColor];
    r24 = [r1->_rimMaskLayer setFillColor:r23];
    r25 = [UIColor whiteColor];
    r26 = [(id)r25 CGColor];
    r27 = [r1->_rimMaskLayer setStrokeColor:r26];
    r28 = [r1->_rimMaskLayer setLineWidth:r26];
    r29 = [r1->_rimGradLayer setMask:r1->_rimMaskLayer];
    r30 = [(id)r1 layer];
    r31 = [(id)r30 addSublayer:r1->_rimGradLayer];
    r32 = CALayer.layer;
    r1->_pressFlashLayer = r32;
    r33 = [UIColor colorWithWhite:r1->_rimGradLayer alpha:v3];
    r34 = [(id)r33 CGColor];
    r35 = [r1->_pressFlashLayer setBackgroundColor:r34];
    r36 = [(id)r1 layer];
    r37 = [(id)r36 addSublayer:r1->_pressFlashLayer];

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
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    if (!cornerRadius) goto label_0x451128;
    if (!configureDark) goto label_0x451290;
    r3 = [UIColor colorWithRed:1 green:clearStyle blue:cornerRadius alpha:highlight];
    r4 = [(id)r3 CGColor];
    r5 = [UIColor colorWithRed:1 green:clearStyle blue:cornerRadius alpha:highlight];
    r6 = [(id)r5 CGColor];
    r7 = [NSArray arrayWithObjects:(v29 - 0xb0) count:2];
    r8 = [self->_bodyWashLayer setColors:r7];
    r9 = [UIColor colorWithWhite:r7 alpha:2];
    r10 = [(id)r9 CGColor];
    r11 = [UIColor colorWithWhite:r7 alpha:2];
    r12 = [(id)r11 CGColor];
    r13 = [UIColor colorWithWhite:r7 alpha:2];
    r14 = [(id)r13 CGColor];
    r15 = [UIColor colorWithWhite:r7 alpha:2];
    r16 = [(id)r15 CGColor];
    r17 = [UIColor colorWithWhite:r7 alpha:2];
    r18 = [(id)r17 CGColor];
    r19 = [NSArray arrayWithObjects:&local_0xd8 count:5];
    r20 = [self->_specularLayer setColors:r19];
    r21 = [UIColor colorWithWhite:r19 alpha:5];
    r22 = [(id)r21 CGColor];
    r23 = [UIColor colorWithWhite:r19 alpha:5];
    r24 = [(id)r23 CGColor];
    r25 = [UIColor colorWithWhite:r19 alpha:5];
    r26 = [(id)r25 CGColor];
    r27 = [UIColor colorWithWhite:r19 alpha:5];
    r28 = [(id)r27 CGColor];
    goto label_0x451508;

label_0x451128: ;
    if (!r23) goto label_0x451524;
    r29 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r30 = [(id)r29 CGColor];
    r31 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r32 = [(id)r31 CGColor];
    r33 = [NSArray arrayWithObjects:&local_0x50 count:2];
    r34 = [self->_bodyWashLayer setColors:r33];
    r35 = [self->_specularLayer setColors:0];
    r36 = [UIColor colorWithWhite:0 alpha:2];
    r37 = [(id)r36 CGColor];
    r38 = [UIColor colorWithWhite:0 alpha:2];
    r39 = [(id)r38 CGColor];
    r40 = [UIColor colorWithWhite:0 alpha:2];
    r41 = [(id)r40 CGColor];
    r42 = [UIColor colorWithWhite:0 alpha:2];
    r43 = [(id)r42 CGColor];
    goto label_0x451674;

label_0x451290: ;
    r44 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r45 = [(id)r44 CGColor];
    r46 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r47 = [(id)r46 CGColor];
    r48 = [NSArray arrayWithObjects:&local_0xa8 count:2];
    r49 = [self->_bodyWashLayer setColors:r48];
    r50 = [UIColor colorWithWhite:r48 alpha:2];
    r51 = [(id)r50 CGColor];
    r52 = [UIColor colorWithWhite:r48 alpha:2];
    r53 = [(id)r52 CGColor];
    r54 = [UIColor colorWithWhite:r48 alpha:2];
    r55 = [(id)r54 CGColor];
    r56 = [UIColor colorWithWhite:r48 alpha:2];
    r57 = [(id)r56 CGColor];
    r58 = [UIColor colorWithWhite:r48 alpha:2];
    r59 = [(id)r58 CGColor];
    r60 = [NSArray arrayWithObjects:&local_0x80 count:5];
    r61 = [self->_specularLayer setColors:r60];
    r62 = [UIColor colorWithWhite:r60 alpha:5];
    r63 = [(id)r62 CGColor];
    r64 = [UIColor colorWithWhite:r60 alpha:5];
    r65 = [(id)r64 CGColor];
    r66 = [UIColor colorWithWhite:r60 alpha:5];
    r67 = [(id)r66 CGColor];
    r68 = [UIColor colorWithWhite:r60 alpha:5];
    r69 = [(id)r68 CGColor];

label_0x451508: ;
    r70 = [(id)v0 arrayWithObjects:v2 count:4];
    goto label_0x451688;

label_0x451524: ;
    r71 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r72 = [(id)r71 CGColor];
    r73 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r74 = [(id)r73 CGColor];
    r75 = [NSArray arrayWithObjects:&local_0x20 count:2];
    r76 = [self->_bodyWashLayer setColors:r75];
    r77 = [self->_specularLayer setColors:0];
    r78 = [UIColor colorWithWhite:0 alpha:2];
    r79 = [(id)r78 CGColor];
    r80 = [UIColor colorWithWhite:0 alpha:2];
    r81 = [(id)r80 CGColor];
    r82 = [UIColor colorWithWhite:0 alpha:2];
    r83 = [(id)r82 CGColor];
    r84 = [UIColor colorWithWhite:0 alpha:2];
    r85 = [(id)r84 CGColor];

label_0x451674: ;
    r86 = [(id)v0 arrayWithObjects:v2 count:4];

label_0x451688: ;
    r87 = [self->_rimGradLayer setColors:r86];
    r88 = [CATransaction commit];
    r89 = [self syncLayerFrames];
    if ((*stack_chk_guard) != 0) goto label_0x4516cc;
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
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30);
    if (d0 > 2) goto label_0x451708;
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, v30);
    if (d0 <= 2) goto label_0x451710;

label_0x451708: ;
    return;
    r4 = DY_SDK_CALL(CGRectGetWidth);
    r5 = DY_SDK_CALL(CGRectGetHeight, r4);
    r6 = [CATransaction begin];
    r7 = [CATransaction setDisableActions:1];
    r8 = [self layer];
    r9 = [(id)r8 setCornerRadius:(d0 * 0.5)];
    r10 = [self layer];
    r11 = [(id)r10 setCornerCurve:(*kCACornerCurveContinuous)];
    r12 = [self->_bodyWashLayer setFrame:CGRectMake((d0 * 0.5), self->_glassRadius, d2, d3)];
    r13 = [self->_specularLayer setFrame:CGRectMake((d0 * 0.5), self->_glassRadius, d2, d3)];
    r14 = [self->_rimGradLayer setFrame:CGRectMake((d0 * 0.5), self->_glassRadius, d2, d3)];
    r15 = [self->_pressFlashLayer setFrame:CGRectMake((d0 * 0.5), self->_glassRadius, d2, d3)];
    r16 = DY_SDK_CALL(CGRectInset, r15, (*kCACornerCurveContinuous));
    r17 = [UIBezierPath bezierPathWithRoundedRect:(*kCACornerCurveContinuous) cornerRadius:v3];
    r18 = [(id)r17 CGPath];
    r19 = [self->_rimMaskLayer setPath:r18];
    [CATransaction commit];
    return;

label_0x451710: ;
    return;
}

// [0x45181c..0x4518c8]
- (void)setPressed:(BOOL)pressed {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v2, v3;
    r1 = [CATransaction begin];
    r2 = [CATransaction setAnimationDuration:pressed];
    if (!pressed) goto label_0x45188c;

label_0x45188c: ;
    r3 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r4 = [(id)r3 CGColor];
    r5 = [self->_pressFlashLayer setBackgroundColor:r4];
    [CATransaction commit];
    return;
}

// [0x4518c8..0x451904]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = [super layoutSubviews];
    r2 = [self syncLayerFrames];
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

// [0x451a7c..0x451ab0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
