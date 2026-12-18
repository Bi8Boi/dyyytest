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
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x42749c..0x427530] // Refs: UIView
DYVal hook_or_fn_0x42749c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v5, v6;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x28, &local_0x0, v5, v6);
    return arg0[0x20];
}

// [0x427530..0x42755c]
DYVal hook_or_fn_0x427530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x42755c..0x427560]
DYVal hook_or_fn_0x42755c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x427560..0x4275b4] // GlobalBlock struct @ 0x74c468 | Refs: UIColor
DYVal __global_block_invoke_0x427560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x427584;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x4275ac;

label_0x427584: ;
    r3 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x4275ac: ;
    return v0;
}

// [0x427f10..0x427f3c]
DYVal hook_or_fn_0x427f10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r2 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    return r2;
}

// [0x427f3c..0x427fa0]
DYVal hook_or_fn_0x427f3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(pulseHaloView));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    r4 = DYMsg(arg0[0x20], @selector(pulseHaloView));
    r5 = DYMsg(r4, @selector(setAlpha:), 0.0);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIconicNoteBubbleView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x4277ac;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    ((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_cornerRadiusPt = 0x4030000000000000;
    ((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_bodyHeight = 0x4040800000000000;
    r5 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_pulseHaloView = r5;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_pulseHaloView, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_pulseHaloView, @selector(layer));
    r9 = DYMsg(r8, @selector(setBorderWidth:), 2);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r6, v3, v4, v5);
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_pulseHaloView, @selector(layer));
    r13 = DYMsg(r12, @selector(setBorderColor:), r11);
    r14 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_pulseHaloView, @selector(setAlpha:), 0.0);
    r15 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_pulseHaloView, @selector(setUserInteractionEnabled:), 0);
    r16 = DYMsg(r1, @selector(addSubview:), ((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_pulseHaloView);
    r17 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_bodyAndNubLayer = r17;
    r18 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_bodyAndNubLayer, @selector(setShadowColor:), r19);
    r21 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_bodyAndNubLayer, @selector(setShadowOpacity:), r19);
    r22 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_bodyAndNubLayer, @selector(setShadowRadius:), r19);
    r23 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_bodyAndNubLayer, @selector(setShadowOffset:), r19);
    r24 = DYMsg(r1, @selector(layer));
    r25 = DYMsg(r24, @selector(addSublayer:), ((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_bodyAndNubLayer);
    r26 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_smallDotLayer = r26;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_smallDotLayer, @selector(setShadowColor:), r28);
    r30 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_smallDotLayer, @selector(setShadowOpacity:), r28);
    r31 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_smallDotLayer, @selector(setShadowRadius:), r28);
    r32 = DYMsg(((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_smallDotLayer, @selector(setShadowOffset:), r28);
    r33 = DYMsg(r1, @selector(layer));
    r34 = DYMsg(r33, @selector(addSublayer:), ((DIInsIconicNoteBubbleView *)(id)DYVal(r1))->_smallDotLayer);

label_0x4277ac: ;
    return r1;
}

// [0x4277b8..0x42790c]
- (void)applyFillColor:(id)applyFillColor dark:(BOOL)dark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0;
    r1 = DYMsg(applyFillColor, @selector(CGColor));
    r2 = DYMsg(self, @selector(bodyAndNubLayer));
    r3 = DYMsg(r2, @selector(setFillColor:), r1);
    r4 = DYMsg(applyFillColor, @selector(CGColor));
    r5 = DYMsg(self, @selector(smallDotLayer));
    r6 = DYMsg(r5, @selector(setFillColor:), r4);
    r7 = DYMsg(self, @selector(bodyAndNubLayer));
    r8 = DYMsg(r7, @selector(setShadowOpacity:), r4);
    r9 = DYMsg(self, @selector(smallDotLayer));
    r10 = DYMsg(r9, @selector(setShadowOpacity:), r4);
    if (!dark) goto label_0x4278ac;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r4, dark);
    goto label_0x4278c0;

label_0x4278ac: ;
    r12 = DYMsg(v0, @selector(clearColor));
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(self, @selector(bodyAndNubLayer));
    r15 = DYMsg(r14, @selector(setStrokeColor:), r13);
    r16 = DYMsg(self, @selector(bodyAndNubLayer));
    r17 = DYMsg(r16, @selector(setLineWidth:), r13);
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
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30);
    r3 = DYMsg(self, @selector(bodyHeight));
    r4 = DYMsg(self, @selector(cornerRadiusPt));
    if (d12 <= 40) goto label_0x427960;
    return;

label_0x427960: ;
    r5 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r6 = DYMsg(r5, @selector(moveToPoint:), v2);
    r7 = DYMsg(r5, @selector(addLineToPoint:), v2);
    r8 = DYMsg(r5, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r9 = DYMsg(r5, @selector(addLineToPoint:), 1);
    r10 = DYMsg(r5, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r11 = DYMsg(r5, @selector(addLineToPoint:), 1);
    r12 = DYMsg(r5, @selector(addCurveToPoint:controlPoint1:controlPoint2:), 1, v3, v4);
    r13 = DYMsg(r5, @selector(addCurveToPoint:controlPoint1:controlPoint2:), 1, v3, v4);
    if (d13 <= d8) goto label_0x427aa0;
    r14 = DYMsg(r5, @selector(addLineToPoint:), 1);

label_0x427aa0: ;
    r15 = DYMsg(r5, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r16 = DYMsg(r5, @selector(addLineToPoint:), 1);
    r17 = DYMsg(r5, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r18 = DYMsg(r5, @selector(closePath));
    r19 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r20 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r21 = DYMsg(self, @selector(bounds));
    r22 = DYMsg(self, @selector(bodyAndNubLayer));
    r23 = DYMsg(r22, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r24 = DYMsg(r5, @selector(CGPath));
    r25 = DYMsg(self, @selector(bodyAndNubLayer));
    r26 = DYMsg(r25, @selector(setPath:), r24);
    r27 = DYMsg(r5, @selector(CGPath));
    r28 = DYMsg(self, @selector(bodyAndNubLayer));
    r29 = DYMsg(r28, @selector(setShadowPath:), r27);
    r30 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), r27);
    r31 = DYMsg(self, @selector(bounds));
    r32 = DYMsg(self, @selector(smallDotLayer));
    r33 = DYMsg(r32, @selector(setFrame:), CGRectMake((d15 + 0.8), (d2 + 2), 6, 6));
    r34 = DYMsg(r30, @selector(CGPath));
    r35 = DYMsg(self, @selector(smallDotLayer));
    r36 = DYMsg(r35, @selector(setPath:), r34);
    r37 = DYMsg(r30, @selector(CGPath));
    r38 = DYMsg(self, @selector(smallDotLayer));
    r39 = DYMsg(r38, @selector(setShadowPath:), r37);
    r40 = DYMsg(self, @selector(pulseHaloView));
    r41 = DYMsg(r40, @selector(setFrame:), CGRectMake(0.0, 0.0, 6, 6));
    r42 = DYMsg(self, @selector(pulseHaloView));
    r43 = DYMsg(r42, @selector(layer));
    r44 = DYMsg(r43, @selector(setCornerRadius:), 0.0);
    r45 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return;
}

// [0x427c64..0x427c94]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIconicNoteBubbleView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(rebuildPaths));
    return;
}

// [0x427c94..0x427e08]
- (void)playShareSuccessBounceAnimation {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x58;
    DYVal v29, v5, v6, v7;
    r1 = DYCallSDK(CGAffineTransformMakeScale, self);
    r2 = DYCallSDK(CGAffineTransformMakeTranslation, r1);
    r3 = DYCallSDK(CGAffineTransformConcat, (v29 - 0x70), (v29 - 0xa0));
    r4 = DYMsg(self, @selector(setTransform:), (v29 - 0x70));
    r5 = DYMsg(self, @selector(setAlpha:), 0.0);
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x58, 0, v5, v6, v7, 0x5c0000);
    r7 = DYCallSDK(CGAffineTransformMakeScale, r6, (v29 - 0xa0), 2, &local_0x58);
    r8 = DYMsg(self, @selector(pulseHaloView));
    r9 = DYMsg(r8, @selector(setTransform:), (v29 - 0x70));
    r10 = DYMsg(self, @selector(pulseHaloView));
    r11 = DYMsg(r10, @selector(setAlpha:), 0.65);
    r12 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20000, &local_0x0, 0, v5, v6);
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


@end
