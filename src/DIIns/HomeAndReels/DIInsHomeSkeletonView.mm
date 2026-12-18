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
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    goto label_0x3f5c78;

label_0x3f5c6c: ;
    r2 = [(id)v0 whiteColor];

label_0x3f5c78: ;
    return v0;
}

#pragma mark - @implementation DIInsHomeSkeletonView

@implementation DIInsHomeSkeletonView

// [0x3f5848..0x3f58c4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3f58b8;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 setClipsToBounds:1];
    r4 = CAShapeLayer.layer;
    r1->_shapeLayer = r4;
    r5 = [(id)r1 layer];
    r6 = [(id)r5 addSublayer:r1->_shapeLayer];
    r7 = [(id)r1 refreshTheme];
    r8 = [(id)r1 startPulse];

label_0x3f58b8: ;
    return r1;
}

// [0x3f58c4..0x3f5934]
- (void)refreshTheme {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x3f5004(self);
    r2 = hook_or_fn_0x3f5c30(r1);
    r3 = [self setBackgroundColor:r2];
    r4 = hook_or_fn_0x3f5774(r1, r2);
    r5 = [(id)r4 CGColor];
    r6 = [self shapeLayer];
    r7 = [(id)r6 setFillColor:r5];
    return;
}

// [0x3f5934..0x3f5a08]
- (void)startPulse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self shapeLayer];
    r2 = [(id)r1 removeAnimationForKey:@"di_ins_pulse"];
    r3 = [CABasicAnimation animationWithKeyPath:@"opacity"];
    r4 = [(id)r3 setFromValue:@(1.0)];
    r5 = [(id)r3 setToValue:@(0.52)];
    r6 = [(id)r3 setDuration:@(0.52)];
    r7 = [(id)r3 setAutoreverses:1];
    r8 = [(id)r3 setRepeatCount:1];
    r9 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r10 = [(id)r3 setTimingFunction:r9];
    r11 = [self shapeLayer];
    r12 = [(id)r11 addAnimation:r3 forKey:@"di_ins_pulse"];
    return;
}

// [0x3f5a08..0x3f5bd4]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    if (d8 > 80) goto label_0x3f5bcc;
    r6 = [CATransaction begin];
    r7 = [CATransaction setDisableActions:1];
    r8 = [self bounds];
    r9 = [self shapeLayer];
    r10 = [(id)r9 setFrame:CGRectMake(d0, 120, d2, d3)];
    r11 = [UIBezierPath bezierPath];
    r12 = [UIBezierPath bezierPathWithOvalInRect:1];
    r13 = [(id)r11 appendPath:r12];
    r14 = [UIBezierPath bezierPathWithRoundedRect:r12 cornerRadius:v3];
    r15 = [(id)r11 appendPath:r14];
    r16 = [UIBezierPath bezierPathWithRect:r14];
    r17 = [(id)r11 appendPath:r16];
    r18 = [UIBezierPath bezierPathWithRoundedRect:r16 cornerRadius:v3];
    r19 = [(id)r11 appendPath:r18];
    r20 = [UIBezierPath bezierPathWithRoundedRect:r18 cornerRadius:v3];
    r21 = [(id)r11 appendPath:r20];
    r22 = [(id)r11 CGPath];
    r23 = [self shapeLayer];
    r24 = [(id)r23 setPath:r22];
    r25 = [CATransaction commit];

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

// [0x3f5c24..0x3f5c30]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
