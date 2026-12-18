// ============================================================================
//  DY778LiveCapsule.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveCapsule : UIView
//  Layout    : Binary Class @ 0x886060 | Instance Size: 40 bytes
//  Members   : 5 ivars, 5 properties, 16 methods, 2 helper/hook funcs
//  Pref Keys : DYInsDanmakuGradientColors
//  Class Refs: NSMethodSignature, NSString, NSUserDefaults, UIColor, UIFont, UIImage, UIImageSymbolConfiguration, UIImageView (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2e1a1c..0x2e1b50] // Refs: NSMethodSignature
DYVal hook_or_fn_0x2e1a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, @selector(initWithRoomID:), arg2, arg3);
    r2 = DYCallSDK(class_getInstanceMethod, arg0, @selector(fetchRoomInfoWithRoomID:completion:), arg2, arg3);
    if (!r1) goto label_0x2e1b44;
    if (!r2) goto label_0x2e1b44;
    r3 = DYCallSDK(method_getTypeEncoding, r1, @selector(fetchRoomInfoWithRoomID:completion:), arg2, arg3);
    r4 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r3);
    r5 = DYCallSDK(method_getTypeEncoding, r2, @selector(fetchRoomInfoWithRoomID:completion:), r3, arg3);
    r6 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r5);
    r7 = DYMsg(r4, @selector(numberOfArguments));
    if (r7 != 3) goto label_0x2e1b38;
    r8 = DYMsg(r4, @selector(methodReturnType));
    if ((*DYVal(r8)) != 64) goto label_0x2e1b38;
    if (r8[0x1]) goto label_0x2e1b38;
    r9 = DYMsg(r4, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r9)) != 64) goto label_0x2e1b38;
    if (r9[0x1]) goto label_0x2e1b38;
    r10 = DYMsg(r6, @selector(numberOfArguments));
    if (r10 != 4) goto label_0x2e1b38;
    r11 = DYMsg(r6, @selector(methodReturnType));
    if ((*DYVal(r11)) != 0x76) goto label_0x2e1b38;
    if (r11[0x1]) goto label_0x2e1b38;
    r12 = DYMsg(r6, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r12)) != 64) goto label_0x2e1b38;
    if (r12[0x1]) goto label_0x2e1b38;
    r13 = DYMsg(r6, @selector(getArgumentTypeAtIndex:), 3);
    if ((*DYVal(r13)) != 64) goto label_0x2e1b38;
    if (r13[0x1] != 63) goto label_0x2e1b38;
    goto label_0x2e1b3c;

label_0x2e1b38: ;

label_0x2e1b44: ;
    return 0;

label_0x2e1b3c: ;
    return (DYVal)DYVal();
}

// [0x2e1bd0..0x2e1d0c] // GlobalBlock struct @ 0x7466b8 | Keys: DYInsDanmakuGradientColors | Refs: NSUserDefaults
DYVal __global_block_invoke_0x2e1bd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x38;
    DYVal v30;
    r1 = hook_or_fn_0x2e1d0c(v30, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(stringForKey:), @"DYInsDanmakuGradientColors");
    r4 = hook_or_fn_0x4c010c(@"DYInsDanmakuGradientColors", @"渐变颜色", 26, @"input");
    r5 = DYMsg(r3, @selector(length));
    r6 = DYMsg(r4, @selector(setDetail:), ((r5 == 0) ? DYVal(@"默认渐变" ) : DYVal(r3)));
    *&local_0x38 = /* weak */ r4;
    r7 = DYMsg(r4, @selector(setCellTappedBlock:), &local_0x0);
    r8 = hook_or_fn_0x2e1d60(r4, &local_0x38, &local_0x0, @"input");
    return r4;
    r9 = __Unwind_Resume(r4, &local_0x38, &local_0x0, @"input");
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveCapsule

@implementation DY778LiveCapsule

// [0x2e10f8..0x2e12c4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveCapsule")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x2e12b8;
    ((DY778LiveCapsule *)(id)DYVal(r1))->_appearanceScale = 0x3ff0000000000000;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r4 = DYMsg(r3, @selector(colorWithAlphaComponent:), 0);
    r5 = DYMsg(r1, @selector(setBackgroundColor:), r4);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerRadius:), 14);
    r8 = DYMsg(r1, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r10 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778LiveCapsule *)(id)DYVal(r1))->_label = r10;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r12 = DYMsg(((DY778LiveCapsule *)(id)DYVal(r1))->_label, @selector(setTextColor:), r11);
    r13 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r11, v3);
    r14 = DYMsg(((DY778LiveCapsule *)(id)DYVal(r1))->_label, @selector(setFont:), r13);
    r15 = DYMsg(((DY778LiveCapsule *)(id)DYVal(r1))->_label, @selector(setTextAlignment:), 1);
    r16 = DYMsg(((DY778LiveCapsule *)(id)DYVal(r1))->_label, @selector(setNumberOfLines:), 1);
    r17 = DYMsg(((DY778LiveCapsule *)(id)DYVal(r1))->_label, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r18 = DYMsg(((DY778LiveCapsule *)(id)DYVal(r1))->_label, @selector(setMinimumScaleFactor:), 1);
    r19 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r20 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"person.2.fill", r19);
    r21 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r20);
    ((DY778LiveCapsule *)(id)DYVal(r1))->_symbol = r21;
    r22 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r23 = DYMsg(((DY778LiveCapsule *)(id)DYVal(r1))->_symbol, @selector(setTintColor:), r22);
    r24 = DYMsg(((DY778LiveCapsule *)(id)DYVal(r1))->_symbol, @selector(setContentMode:), 1);
    r25 = DYMsg(r1, @selector(addSubview:), ((DY778LiveCapsule *)(id)DYVal(r1))->_symbol);
    r26 = DYMsg(r1, @selector(addSubview:), ((DY778LiveCapsule *)(id)DYVal(r1))->_label);
    r27 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);

label_0x2e12b8: ;
    return r1;
}

// [0x2e12c4..0x2e1460]
- (void)setAppearanceScale:(double)appearanceScale {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2, v3, v8;
    double d8 = 0.0;
    if (self->_appearanceScale != d8) goto label_0x2e1314;
    return;

label_0x2e1314: ;
    v0[v8] = d8;
    r1 = DYMsg(v0, @selector(label));
    r2 = DYMsg(r1, @selector(font));
    r3 = DYMsg(v0, @selector(compact));
    if (!(r3 & 1)) goto label_0x2e1350;
    goto label_0x2e138c;

label_0x2e1350: ;
    r4 = DYMsg(v0, @selector(label));
    r5 = DYMsg(r4, @selector(font));
    r6 = DYMsg(r5, @selector(pointSize));

label_0x2e138c: ;
    r7 = DYMsg(r2, @selector(fontWithSize:), v2);
    r8 = DYMsg(v0, @selector(label));
    r9 = DYMsg(r8, @selector(setFont:), r7);
    if ((r3 & 1)) goto label_0x2e13c4;
    r10 = DYMsg(v0, @selector(clock));
    r11 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r12 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r10 != 0) ? DYVal(@"clock" ) : DYVal(@"person.2.fill")), r11);
    r13 = DYMsg(v0, @selector(symbol));
    r14 = DYMsg(r13, @selector(setImage:), r12);
    r15 = DYMsg(v0, @selector(invalidateIntrinsicContentSize));
    DYMsg(v0, @selector(setNeedsLayout));
    return;

label_0x2e13c4: ;
    return;
}

// [0x2e1460..0x2e1588]
- (void)setCompact:(BOOL)compact {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0, v2, v3, v8, w2;
    if (self->_compact != compact) goto label_0x2e1478;
    return;

label_0x2e1478: ;
    v0[v8] = w2;
    if (!(v2 & 1)) goto label_0x2e14b8;
    goto label_0x2e14d8;

label_0x2e14b8: ;
    r1 = DYMsg(v0, @selector(appearanceScale));
    r2 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), v2, v3);
    r3 = DYMsg(v0, @selector(label));
    r4 = DYMsg(r3, @selector(setFont:), r2);
    r5 = DYMsg(v0, @selector(label));
    r6 = DYMsg(r5, @selector(setMinimumScaleFactor:), r2);
    r7 = DYMsg(v0, @selector(symbol));
    r8 = DYMsg(r7, @selector(setHidden:), v2);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r10 = DYMsg(r9, @selector(colorWithAlphaComponent:), v2);
    r11 = DYMsg(v0, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(v0, @selector(invalidateIntrinsicContentSize));
    DYMsg(v0, @selector(setNeedsLayout));
    return;

label_0x2e14d8: ;
    return;
}

// [0x2e1588..0x2e1628]
- (void)setViewerCountString:(id)viewerCountString {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(label));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(r2, @selector(isEqualToString:), viewerCountString);
    if ((r3 & 1)) goto label_0x2e161c;
    r4 = DYMsg(self, @selector(label));
    r5 = DYMsg(r4, @selector(setText:), viewerCountString);
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"在线人数 %@");
    r7 = DYMsg(self, @selector(setAccessibilityLabel:), r6);
    r8 = DYMsg(self, @selector(invalidateIntrinsicContentSize));
    r9 = DYMsg(self, @selector(setNeedsLayout));

label_0x2e161c: ;
    return;
}

// [0x2e1628..0x2e1750]
- (void)setElapsedString:(id)elapsedString {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v3;
    r1 = DYMsg(self, @selector(clock));
    if ((r1 & 1)) goto label_0x2e16c8;
    r2 = DYMsg(self, @selector(setClock:), 1);
    r3 = DYMsg(self, @selector(appearanceScale));
    r4 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r5 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"clock", r4);
    r6 = DYMsg(self, @selector(symbol));
    r7 = DYMsg(r6, @selector(setImage:), r5);

label_0x2e16c8: ;
    r8 = DYMsg(self, @selector(label));
    r9 = DYMsg(r8, @selector(text));
    r10 = DYMsg(r9, @selector(isEqualToString:), elapsedString);
    if ((r10 & 1)) goto label_0x2e1744;
    r11 = DYMsg(self, @selector(label));
    r12 = DYMsg(r11, @selector(setText:), elapsedString);
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"开播时长 %@");
    r14 = DYMsg(self, @selector(setAccessibilityLabel:), r13);
    r15 = DYMsg(self, @selector(invalidateIntrinsicContentSize));
    r16 = DYMsg(self, @selector(setNeedsLayout));

label_0x2e1744: ;
    return;
}

// [0x2e1750..0x2e1840]
- (CGSize)intrinsicContentSize {
    DYVal r1, r2, r3, r4, tmp5;
    DYVal v10, v2;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(self, @selector(appearanceScale));
    r2 = DYMsg(self, @selector(label));
    r3 = DYMsg(r2, @selector(sizeThatFits:), v2);
    r4 = DYMsg(self, @selector(compact));
    if (!r4) goto label_0x2e17b8;
    goto label_0x2e1838;
    tmp5 = ((v10 != 0x7ff0000000000000) ? ((0x5c0000 >= 0) ? 0 : ((v10 - 1) < 4503599627370495)) : (0 + 1));

label_0x2e1838: ;
    return CGSizeMake(d0, d1);

label_0x2e17b8: ;
    return (CGSize)DYVal();
}

// [0x2e1840..0x2e1954]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveCapsule")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(compact));
    if (!r2) goto label_0x2e1894;
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectInset, r3, @selector(layoutSubviews));
    goto label_0x2e1908;

label_0x2e1894: ;
    r5 = DYMsg(self, @selector(appearanceScale));
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYMsg(self, @selector(symbol));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(12, 0.5, d2, d3));
    r9 = DYMsg(self, @selector(bounds));
    r10 = DYMsg(self, @selector(bounds));

label_0x2e1908: ;
    r11 = DYMsg(self, @selector(label));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r13 = DYMsg(self, @selector(bounds));
    r14 = DYMsg(self, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), 0.5);
    return;
}

// [0x2e1954..0x2e1960]
- (id)label {
    return self->_label;
}

// [0x2e1960..0x2e198c]
- (void)setLabel:(id)label {
    self->_label = label;
    return;
}

// [0x2e198c..0x2e1998]
- (id)symbol {
    return self->_symbol;
}

// [0x2e1998..0x2e19c4]
- (void)setSymbol:(id)symbol {
    self->_symbol = symbol;
    return;
}

// [0x2e19c4..0x2e19d0]
- (BOOL)clock {
    return self->_clock;
}

// [0x2e19d0..0x2e19dc]
- (void)setClock:(BOOL)clock {
    self->_clock = clock;
    return;
}

// [0x2e19dc..0x2e19e8]
- (BOOL)compact {
    return self->_compact;
}

// [0x2e19e8..0x2e19f4]
- (double)appearanceScale {
    return self->_appearanceScale;
}


@end
