// ============================================================================
//  DIInsIconicNoteBubbleView.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsIconicNoteBubbleView : UIView
//  Layout    : Binary Class @ 0x8883d8 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 16 methods, 7 helper/hook funcs
//  Class Refs: CAShapeLayer, CATransaction, UIBezierPath, UIColor, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x427478..0x42749c]
DYVal hook_or_fn_0x427478(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x42749c..0x427530] // Refs: UIView
DYVal hook_or_fn_0x42749c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v5, v6;
    r1 = [UIView animateWithDuration:0x10000 delay:&local_0x28 options:&local_0x0 animations:v5 completion:v6];
    return arg0[0x20];
}

// [0x427530..0x42755c]
DYVal hook_or_fn_0x427530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] setTransform:&local_0x0];
    return r3;
}

// [0x42755c..0x427560]
DYVal hook_or_fn_0x42755c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x427560..0x4275b4] // GlobalBlock struct @ 0x74c468 | Refs: UIColor
DYVal __global_block_invoke_0x427560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x427584;
    r2 = [UIColor whiteColor];
    goto label_0x4275ac;

label_0x427584: ;
    r3 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x4275ac: ;
    return v0;
}

// [0x427f10..0x427f3c]
DYVal hook_or_fn_0x427f10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    r2 = [arg0[0x20] setAlpha:1];
    return r2;
}

// [0x427f3c..0x427fa0]
DYVal hook_or_fn_0x427f3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] pulseHaloView];
    r3 = [(id)r2 setTransform:&local_0x0];
    r4 = [arg0[0x20] pulseHaloView];
    r5 = [(id)r4 setAlpha:0.0];
    return r4;
}

#pragma mark - @implementation DIInsIconicNoteBubbleView

@implementation DIInsIconicNoteBubbleView

// [0x4275b4..0x4277b8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x4277ac;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r1->_cornerRadiusPt = 0x4030000000000000;
    r1->_bodyHeight = 0x4040800000000000;
    r5 = [UIView new];
    r1->_pulseHaloView = r5;
    r6 = [UIColor clearColor];
    r7 = [r1->_pulseHaloView setBackgroundColor:r6];
    r8 = [r1->_pulseHaloView layer];
    r9 = [(id)r8 setBorderWidth:2];
    r10 = [UIColor colorWithRed:r6 green:v3 blue:v4 alpha:v5];
    r11 = [(id)r10 CGColor];
    r12 = [r1->_pulseHaloView layer];
    r13 = [(id)r12 setBorderColor:r11];
    r14 = [r1->_pulseHaloView setAlpha:0.0];
    r15 = [r1->_pulseHaloView setUserInteractionEnabled:0];
    r16 = [(id)r1 addSubview:r1->_pulseHaloView];
    r17 = CAShapeLayer.layer;
    r1->_bodyAndNubLayer = r17;
    r18 = [UIColor blackColor];
    r19 = [(id)r18 CGColor];
    r20 = [r1->_bodyAndNubLayer setShadowColor:r19];
    r21 = [r1->_bodyAndNubLayer setShadowOpacity:r19];
    r22 = [r1->_bodyAndNubLayer setShadowRadius:r19];
    r23 = [r1->_bodyAndNubLayer setShadowOffset:r19];
    r24 = [(id)r1 layer];
    r25 = [(id)r24 addSublayer:r1->_bodyAndNubLayer];
    r26 = CAShapeLayer.layer;
    r1->_smallDotLayer = r26;
    r27 = [UIColor blackColor];
    r28 = [(id)r27 CGColor];
    r29 = [r1->_smallDotLayer setShadowColor:r28];
    r30 = [r1->_smallDotLayer setShadowOpacity:r28];
    r31 = [r1->_smallDotLayer setShadowRadius:r28];
    r32 = [r1->_smallDotLayer setShadowOffset:r28];
    r33 = [(id)r1 layer];
    r34 = [(id)r33 addSublayer:r1->_smallDotLayer];

label_0x4277ac: ;
    return r1;
}

// [0x4277b8..0x42790c]
- (void)applyFillColor:(id)applyFillColor dark:(BOOL)dark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0;
    r1 = [applyFillColor CGColor];
    r2 = [self bodyAndNubLayer];
    r3 = [(id)r2 setFillColor:r1];
    r4 = [applyFillColor CGColor];
    r5 = [self smallDotLayer];
    r6 = [(id)r5 setFillColor:r4];
    r7 = [self bodyAndNubLayer];
    r8 = [(id)r7 setShadowOpacity:r4];
    r9 = [self smallDotLayer];
    r10 = [(id)r9 setShadowOpacity:r4];
    if (!dark) goto label_0x4278ac;
    r11 = [UIColor colorWithWhite:r4 alpha:dark];
    goto label_0x4278c0;

label_0x4278ac: ;
    r12 = [(id)v0 clearColor];
    r13 = [(id)r12 CGColor];
    r14 = [self bodyAndNubLayer];
    r15 = [(id)r14 setStrokeColor:r13];
    r16 = [self bodyAndNubLayer];
    r17 = [(id)r16 setLineWidth:r13];
    return;

label_0x4278c0: ;
    return;
}

// [0x42790c..0x427c64]
- (void)rebuildPaths {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal v2, v3, v30, v4, v5, v6;
    double d1 = 0.0, d12 = 0.0, d13 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30);
    r3 = [self bodyHeight];
    r4 = [self cornerRadiusPt];
    if (d12 <= 40) goto label_0x427960;
    return;

label_0x427960: ;
    r5 = [UIBezierPath bezierPath];
    r6 = [(id)r5 moveToPoint:v2];
    r7 = [(id)r5 addLineToPoint:v2];
    r8 = [(id)r5 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r9 = [(id)r5 addLineToPoint:1];
    r10 = [(id)r5 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r11 = [(id)r5 addLineToPoint:1];
    r12 = [(id)r5 addCurveToPoint:1 controlPoint1:v3 controlPoint2:v4];
    r13 = [(id)r5 addCurveToPoint:1 controlPoint1:v3 controlPoint2:v4];
    if (d13 <= d8) goto label_0x427aa0;
    r14 = [(id)r5 addLineToPoint:1];

label_0x427aa0: ;
    r15 = [(id)r5 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r16 = [(id)r5 addLineToPoint:1];
    r17 = [(id)r5 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r18 = [(id)r5 closePath];
    r19 = [CATransaction begin];
    r20 = [CATransaction setDisableActions:1];
    r21 = [self bounds];
    r22 = [self bodyAndNubLayer];
    r23 = [(id)r22 setFrame:CGRectMake(0.0, d1, d2, d3)];
    r24 = [(id)r5 CGPath];
    r25 = [self bodyAndNubLayer];
    r26 = [(id)r25 setPath:r24];
    r27 = [(id)r5 CGPath];
    r28 = [self bodyAndNubLayer];
    r29 = [(id)r28 setShadowPath:r27];
    r30 = [UIBezierPath bezierPathWithOvalInRect:r27];
    r31 = [self bounds];
    r32 = [self smallDotLayer];
    r33 = [(id)r32 setFrame:CGRectMake((d15 + 0.8), (d2 + 2), 6, 6)];
    r34 = [(id)r30 CGPath];
    r35 = [self smallDotLayer];
    r36 = [(id)r35 setPath:r34];
    r37 = [(id)r30 CGPath];
    r38 = [self smallDotLayer];
    r39 = [(id)r38 setShadowPath:r37];
    r40 = [self pulseHaloView];
    r41 = [(id)r40 setFrame:CGRectMake(0.0, 0.0, 6, 6)];
    r42 = [self pulseHaloView];
    r43 = [(id)r42 layer];
    r44 = [(id)r43 setCornerRadius:0.0];
    r45 = [CATransaction commit];
    return;
}

// [0x427c64..0x427c94]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = [super layoutSubviews];
    r2 = [self rebuildPaths];
    return;
}

// [0x427c94..0x427e08]
- (void)playShareSuccessBounceAnimation {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x58;
    DYVal v29, v5, v6, v7;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, self);
    r2 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r1);
    r3 = DY_SDK_CALL(CGAffineTransformConcat, (v29 - 0x70), (v29 - 0xa0));
    r4 = [self setTransform:(v29 - 0x70)];
    r5 = [self setAlpha:0.0];
    r6 = [UIView animateWithDuration:2 delay:&local_0x58 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    r7 = DY_SDK_CALL(CGAffineTransformMakeScale, r6, (v29 - 0xa0), 2, &local_0x58);
    r8 = [self pulseHaloView];
    r9 = [(id)r8 setTransform:(v29 - 0x70)];
    r10 = [self pulseHaloView];
    r11 = [(id)r10 setAlpha:0.65];
    r12 = [UIView animateWithDuration:0x20000 delay:&local_0x0 options:0 animations:v5 completion:v6];
    return;
}

// [0x427e08..0x427e14]
- (id)bodyAndNubLayer {
    return self->_bodyAndNubLayer;
}

// [0x427e14..0x427e40]
- (void)setBodyAndNubLayer:(id)bodyAndNubLayer {
    self->_bodyAndNubLayer = bodyAndNubLayer;
    return;
}

// [0x427e40..0x427e4c]
- (id)smallDotLayer {
    return self->_smallDotLayer;
}

// [0x427e4c..0x427e78]
- (void)setSmallDotLayer:(id)smallDotLayer {
    self->_smallDotLayer = smallDotLayer;
    return;
}

// [0x427e78..0x427e84]
- (id)pulseHaloView {
    return self->_pulseHaloView;
}

// [0x427e84..0x427eb0]
- (void)setPulseHaloView:(id)pulseHaloView {
    self->_pulseHaloView = pulseHaloView;
    return;
}

// [0x427eb0..0x427ebc]
- (double)bodyHeight {
    return self->_bodyHeight;
}

// [0x427ebc..0x427ec8]
- (void)setBodyHeight:(double)bodyHeight {
    self->_bodyHeight = bodyHeight;
    return;
}

// [0x427ec8..0x427ed4]
- (double)cornerRadiusPt {
    return self->_cornerRadiusPt;
}

// [0x427ed4..0x427ee0]
- (void)setCornerRadiusPt:(double)cornerRadiusPt {
    self->_cornerRadiusPt = cornerRadiusPt;
    return;
}

// [0x427ee0..0x427f10]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
