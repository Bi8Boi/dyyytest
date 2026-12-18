// ============================================================================
//  DY778PKNumber.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778PKNumber : UILabel
//  Layout    : Binary Class @ 0x885de0 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 9 methods, 0 helper/hook funcs
//  Class Refs: LynxTextView, NSMutableArray
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778PKNumber

@implementation DY778PKNumber

// [0x2e396c..0x2e39cc]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x2e39c0;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 setIsAccessibilityElement:0];
    r4 = [(id)r1 setAdjustsFontSizeToFitWidth:1];
    r5 = [(id)r1 setMinimumScaleFactor:1];
    r6 = [(id)r1 setTextAlignment:1];

label_0x2e39c0: ;
    return r1;
}

// [0x2e39cc..0x2e3a00]
- (void)restore {
    DYVal r1, r2;
    r1 = [self replaced];
    r2 = [(id)r1 setHidden:0];
    [self setReplaced:0];
    return;
}

// [0x2e3a00..0x2e3a74]
- (void)display:(id)display {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self measured];
    if (display <= 0.0) goto label_0x2e3a44;
    r2 = [self text];
    r3 = [(id)r2 isEqual:display];
    if ((r3 & 1)) goto label_0x2e3a68;
    r4 = [self setText:display];
    r5 = [self sizeThatFits:display];
    r6 = [self setMeasured:display];

label_0x2e3a68: ;
    return;

label_0x2e3a44: ;
    return;
}

// [0x2e3a74..0x2e3e2c]
- (double)place:(id)place bar:(id)bar right:(BOOL)right {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self replaced];
    if (!place) goto label_0x2e3c4c;
    r2 = [NSMutableArray arrayWithObject:place];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x2e3c3c;
    if (0 >= 24) goto label_0x2e3c3c;
    r4 = [(id)r2 lastObject];
    r5 = [(id)r2 removeLastObject];
    r6 = [(id)r4 isHidden];
    if (!r6) goto label_0x2e3b44;
    if (r4 != r1) goto label_0x2e3c18;
    r7 = [(id)r4 alpha];
    if (place > 0.02) goto label_0x2e3c18;
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"LynxTextView"), place, bar);
    if (!(r8 & 1)) goto label_0x2e3b84;
    r9 = [(id)r4 bounds];
    r10 = [(id)r4 convertRect:bar toView:bar];
    if (!right) goto label_0x2e3bac;
    r11 = bar.bounds;
    r12 = DY_SDK_CALL(CGRectGetMaxX, r11, DY_SDK_CALL(NSClassFromString, @"LynxTextView"), bar, bar);
    r13 = DY_SDK_CALL(CGRectGetMaxX, r12, DY_SDK_CALL(NSClassFromString, @"LynxTextView"), bar, bar);
    goto label_0x2e3bc0;

label_0x2e3b84: ;
    r14 = [(id)r4 subviews];
    r15 = [(id)r2 addObjectsFromArray:r14];
    goto label_0x2e3c18;
    r16 = DY_SDK_CALL(CGRectGetMinX, r14, r14);
    r17 = bar.bounds;
    r18 = DY_SDK_CALL(CGRectGetMinX, r17, r14);

label_0x2e3bc0: ;
    if ((d12 - d0) < d14) goto label_0x2e3c18;
    r19 = bar.bounds;
    if ((d12 - d0) hi (d2 * d15)) goto label_0x2e3c18;
    r20 = DY_SDK_CALL(CGRectGetMidY, r19);
    r21 = bar.bounds;
    r22 = DY_SDK_CALL(CGRectGetMidY, r21);
    if ((d2 * d15) hi 4) goto label_0x2e3c18;
    if ((d12 - d0) > (d2 * d15)) goto label_0x2e3c24;
    if (((r4 != r1) ? 0 : ((d12 - d0) == (d2 * d15)))) goto label_0x2e3c24;
    goto label_0x2e3b0c;

label_0x2e3c24: ;
    goto label_0x2e3ba0;
    goto label_0x2e3c50;

label_0x2e3c4c: ;
    r23 = bar.bounds;
    r24 = [((0 == 0) ? place : 0) bounds];
    r25 = [((0 == 0) ? place : 0) convertRect:bar toView:v3];
    r26 = [self replaced];
    if (!r26) goto label_0x2e3cc4;
    r27 = [self replaced];
    if (0 == r27) goto label_0x2e3cc4;
    r28 = [self restore];
    r29 = [self setHidden:0];
    r30 = [self measured];
    r31 = [self font];
    r32 = [(id)r31 lineHeight];
    if (!0) goto label_0x2e3d38;
    r33 = DY_SDK_CALL(CGRectGetMaxX, r31, 0);
    r34 = DY_SDK_CALL(CGRectGetMaxX, r33, 0);
    if (0) goto label_0x2e3d54;
    goto label_0x2e3d68;

label_0x2e3d38: ;
    r35 = DY_SDK_CALL(CGRectGetMinX);
    r36 = DY_SDK_CALL(CGRectGetMinX, r35);
    if (!0) goto label_0x2e3d68;

label_0x2e3d54: ;
    if (d0 <= 0.0) goto label_0x2e3d90;

label_0x2e3d68: ;
    if (!0) goto label_0x2e3d7c;
    r37 = DY_SDK_CALL(CGRectGetMaxX);
    goto label_0x2e3d88;

label_0x2e3d7c: ;
    r38 = DY_SDK_CALL(CGRectGetMinX);

label_0x2e3d88: ;
    if (!0) goto label_0x2e3e18;
    r39 = DY_SDK_CALL(CGRectGetMidY);

label_0x2e3da0: ;
    r40 = [self setTextAlignment:((0 != 0) ? 2 : 0)];
    r41 = [self setFrame:CGRectMake(-0.5, d1, d2, d3)];
    if (!0) goto label_0x2e3de8;
    r42 = [0 isHidden];
    if ((r42 & 1)) goto label_0x2e3de8;
    r43 = [self setReplaced:0];
    r44 = [0 setHidden:1];

label_0x2e3de8: ;
    return (d12 + d8);

label_0x2e3e18: ;
    r45 = DY_SDK_CALL(CGRectGetMidY);
    goto label_0x2e3da0;

label_0x2e3b0c: ;
label_0x2e3b44: ;
label_0x2e3ba0: ;
label_0x2e3bac: ;
label_0x2e3c18: ;
label_0x2e3c3c: ;
label_0x2e3c50: ;
label_0x2e3cc4: ;
label_0x2e3d90: ;
    return (double)DYVal();
}

// [0x2e3e2c..0x2e3e48]
- (id)replaced {
    return self->_replaced;
}

// [0x2e3e48..0x2e3e58]
- (void)setReplaced:(id)replaced {
    self->_replaced = replaced;
    return;
}

// [0x2e3e58..0x2e3e64]
- (double)measured {
    return self->_measured;
}

// [0x2e3e64..0x2e3e70]
- (void)setMeasured:(double)measured {
    self->_measured = measured;
    return;
}

// [0x2e3e70..0x2e3e7c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
