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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778PKNumber")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x2e39c0;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setIsAccessibilityElement:), 0);
    r4 = DYMsg(r1, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r5 = DYMsg(r1, @selector(setMinimumScaleFactor:), 1);
    r6 = DYMsg(r1, @selector(setTextAlignment:), 1);

label_0x2e39c0: ;
    return r1;
}

// [0x2e39cc..0x2e3a00]
- (void)restore {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(replaced));
    r2 = DYMsg(r1, @selector(setHidden:), 0);
    DYMsg(self, @selector(setReplaced:), 0);
    return;
}

// [0x2e3a00..0x2e3a74]
- (void)display:(id)display {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(measured));
    if (display <= 0.0) goto label_0x2e3a44;
    r2 = DYMsg(self, @selector(text));
    r3 = DYMsg(r2, @selector(isEqual:), display);
    if ((r3 & 1)) goto label_0x2e3a68;
    r4 = DYMsg(self, @selector(setText:), display);
    r5 = DYMsg(self, @selector(sizeThatFits:), display);
    r6 = DYMsg(self, @selector(setMeasured:), display);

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
    r1 = DYMsg(self, @selector(replaced));
    if (!place) goto label_0x2e3c4c;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), place);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x2e3c3c;
    if (0 >= 24) goto label_0x2e3c3c;
    r4 = DYMsg(r2, @selector(lastObject));
    r5 = DYMsg(r2, @selector(removeLastObject));
    r6 = DYMsg(r4, @selector(isHidden));
    if (!r6) goto label_0x2e3b44;
    if (r4 != r1) goto label_0x2e3c18;
    r7 = DYMsg(r4, @selector(alpha));
    if (place > 0.02) goto label_0x2e3c18;
    r8 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"LynxTextView"), place, bar);
    if (!(r8 & 1)) goto label_0x2e3b84;
    r9 = DYMsg(r4, @selector(bounds));
    r10 = DYMsg(r4, @selector(convertRect:toView:), bar, bar);
    if (!right) goto label_0x2e3bac;
    r11 = DYMsg(bar, @selector(bounds));
    r12 = DYCallSDK(CGRectGetMaxX, r11, DYCallSDK(NSClassFromString, @"LynxTextView"), bar, bar);
    r13 = DYCallSDK(CGRectGetMaxX, r12, DYCallSDK(NSClassFromString, @"LynxTextView"), bar, bar);
    goto label_0x2e3bc0;

label_0x2e3b84: ;
    r14 = DYMsg(r4, @selector(subviews));
    r15 = DYMsg(r2, @selector(addObjectsFromArray:), r14);
    goto label_0x2e3c18;
    r16 = DYCallSDK(CGRectGetMinX, r14, r14);
    r17 = DYMsg(bar, @selector(bounds));
    r18 = DYCallSDK(CGRectGetMinX, r17, r14);

label_0x2e3bc0: ;
    if ((d12 - d0) < d14) goto label_0x2e3c18;
    r19 = DYMsg(bar, @selector(bounds));
    if ((d12 - d0) hi (d2 * d15)) goto label_0x2e3c18;
    r20 = DYCallSDK(CGRectGetMidY, r19);
    r21 = DYMsg(bar, @selector(bounds));
    r22 = DYCallSDK(CGRectGetMidY, r21);
    if ((d2 * d15) > 4) goto label_0x2e3c18;
    if ((d12 - d0) > (d2 * d15)) goto label_0x2e3c24;
    if (((r4 != r1) ? 0 : ((d12 - d0) == (d2 * d15)))) goto label_0x2e3c24;
    goto label_0x2e3b0c;

label_0x2e3c24: ;
    goto label_0x2e3ba0;
    goto label_0x2e3c50;

label_0x2e3c4c: ;
    r23 = DYMsg(bar, @selector(bounds));
    r24 = DYMsg(((0 == 0) ? DYVal(place ) : DYVal(0)), @selector(bounds));
    r25 = DYMsg(((0 == 0) ? DYVal(place ) : DYVal(0)), @selector(convertRect:toView:), bar, v3);
    r26 = DYMsg(self, @selector(replaced));
    if (!r26) goto label_0x2e3cc4;
    r27 = DYMsg(self, @selector(replaced));
    if (0 == r27) goto label_0x2e3cc4;
    r28 = DYMsg(self, @selector(restore));
    r29 = DYMsg(self, @selector(setHidden:), 0);
    r30 = DYMsg(self, @selector(measured));
    r31 = DYMsg(self, @selector(font));
    r32 = DYMsg(r31, @selector(lineHeight));
    if (!0) goto label_0x2e3d38;
    r33 = DYCallSDK(CGRectGetMaxX, r31, 0);
    r34 = DYCallSDK(CGRectGetMaxX, r33, 0);
    if (0) goto label_0x2e3d54;
    goto label_0x2e3d68;

label_0x2e3d38: ;
    r35 = DYCallSDK(CGRectGetMinX);
    r36 = DYCallSDK(CGRectGetMinX, r35);
    if (!0) goto label_0x2e3d68;

label_0x2e3d54: ;
    if (d0 <= 0.0) goto label_0x2e3d90;

label_0x2e3d68: ;
    if (!0) goto label_0x2e3d7c;
    r37 = DYCallSDK(CGRectGetMaxX);
    goto label_0x2e3d88;

label_0x2e3d7c: ;
    r38 = DYCallSDK(CGRectGetMinX);

label_0x2e3d88: ;
    if (!0) goto label_0x2e3e18;
    r39 = DYCallSDK(CGRectGetMidY);

label_0x2e3da0: ;
    r40 = DYMsg(self, @selector(setTextAlignment:), ((0 != 0) ? DYVal(2 ) : DYVal(0)));
    r41 = DYMsg(self, @selector(setFrame:), CGRectMake(-0.5, d1, d2, d3));
    if (!0) goto label_0x2e3de8;
    r42 = DYMsg(0, @selector(isHidden));
    if ((r42 & 1)) goto label_0x2e3de8;
    r43 = DYMsg(self, @selector(setReplaced:), 0);
    r44 = DYMsg(0, @selector(setHidden:), 1);

label_0x2e3de8: ;
    return (d12 + d8);

label_0x2e3e18: ;
    r45 = DYCallSDK(CGRectGetMidY);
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


@end
