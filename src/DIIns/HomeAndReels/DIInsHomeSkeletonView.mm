// ============================================================================
//  DIInsHomeSkeletonView.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeSkeletonView : UIView
//  Layout    : Binary Class @ 0x887e38 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 9 methods, 1 helper/hook funcs
//  Class Refs: CABasicAnimation, CAMediaTimingFunction, CAShapeLayer, CATransaction, UIBezierPath, UIColor
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3f5c30..0x3f5c80] // Refs: UIColor
DYVal hook_or_fn_0x3f5c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v4, v5;
    if (!(arg0 & 1)) goto label_0x3f5c6c;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    goto label_0x3f5c78;

label_0x3f5c6c: ;
    r2 = DYMsg(v0, @selector(whiteColor));

label_0x3f5c78: ;
    return v0;
}

#pragma mark - @implementation DIInsHomeSkeletonView

@implementation DIInsHomeSkeletonView

// [0x3f5848..0x3f58c4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeSkeletonView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3f58b8;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r4 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsHomeSkeletonView *)(id)DYVal(r1))->_shapeLayer = r4;
    r5 = DYMsg(r1, @selector(layer));
    r6 = DYMsg(r5, @selector(addSublayer:), ((DIInsHomeSkeletonView *)(id)DYVal(r1))->_shapeLayer);
    r7 = DYMsg(r1, @selector(refreshTheme));
    r8 = DYMsg(r1, @selector(startPulse));

label_0x3f58b8: ;
    return r1;
}

// [0x3f58c4..0x3f5934]
- (void)refreshTheme {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x3f5004(self);
    r2 = hook_or_fn_0x3f5c30(r1);
    r3 = DYMsg(self, @selector(setBackgroundColor:), r2);
    r4 = hook_or_fn_0x3f5774(r1, r2);
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(self, @selector(shapeLayer));
    r7 = DYMsg(r6, @selector(setFillColor:), r5);
    return;
}

// [0x3f5934..0x3f5a08]
- (void)startPulse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(shapeLayer));
    r2 = DYMsg(r1, @selector(removeAnimationForKey:), @"di_ins_pulse");
    r3 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"opacity");
    r4 = DYMsg(r3, @selector(setFromValue:), @(1.0));
    r5 = DYMsg(r3, @selector(setToValue:), @(0.52));
    r6 = DYMsg(r3, @selector(setDuration:), @(0.52));
    r7 = DYMsg(r3, @selector(setAutoreverses:), 1);
    r8 = DYMsg(r3, @selector(setRepeatCount:), 1);
    r9 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r10 = DYMsg(r3, @selector(setTimingFunction:), r9);
    r11 = DYMsg(self, @selector(shapeLayer));
    r12 = DYMsg(r11, @selector(addAnimation:forKey:), r3, @"di_ins_pulse");
    return;
}

// [0x3f5a08..0x3f5bd4]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeSkeletonView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    if (d8 > 80) goto label_0x3f5bcc;
    r6 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r7 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r8 = DYMsg(self, @selector(bounds));
    r9 = DYMsg(self, @selector(shapeLayer));
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(d0, 120, d2, d3));
    r11 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r12 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r13 = DYMsg(r11, @selector(appendPath:), r12);
    r14 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), r12, v3);
    r15 = DYMsg(r11, @selector(appendPath:), r14);
    r16 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRect:), r14);
    r17 = DYMsg(r11, @selector(appendPath:), r16);
    r18 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), r16, v3);
    r19 = DYMsg(r11, @selector(appendPath:), r18);
    r20 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), r18, v3);
    r21 = DYMsg(r11, @selector(appendPath:), r20);
    r22 = DYMsg(r11, @selector(CGPath));
    r23 = DYMsg(self, @selector(shapeLayer));
    r24 = DYMsg(r23, @selector(setPath:), r22);
    r25 = DYMsg(objc_getClass("CATransaction"), @selector(commit));

label_0x3f5bcc: ;
    return;
}

// [0x3f5bd4..0x3f5be0]
- (id)shapeLayer {
    return self->_shapeLayer;
}

// [0x3f5be0..0x3f5c0c]
- (void)setShapeLayer:(id)shapeLayer {
    self->_shapeLayer = shapeLayer;
    return;
}

// [0x3f5c0c..0x3f5c18]
- (double)topInset {
    return self->_topInset;
}

// [0x3f5c18..0x3f5c24]
- (void)setTopInset:(double)topInset {
    self->_topInset = topInset;
    return;
}


@end
