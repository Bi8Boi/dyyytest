// ============================================================================
//  DIInsMoreMenuRowButton.mm
//  Subsystem : DIIns / EnhancedMore
//  Hierarchy : DIInsMoreMenuRowButton : UIControl
//  Layout    : Binary Class @ 0x888608 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 18 methods, 2 helper/hook funcs
//  Class Refs: UIBezierPath, UIColor, UIFont, UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIImageView, UILabel, UIScreen (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x433c9c..0x433cdc]
DYVal hook_or_fn_0x433c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(highlightBg));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    return r1;
}

// [0x433cdc..0x434344] // Refs: UIBezierPath
DYVal hook_or_fn_0x433cdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90;
    DYVal v0, v2, v3, v30, v4, v5, v6;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGContextScaleCTM, r1, arg1, v30, arg3);
    r3 = DYMsg(arg0[0x20], @selector(CGColor));
    r4 = DYCallSDK(CGContextSetStrokeColorWithColor, r1, r3, v30, arg3);
    r5 = DYMsg(arg0[0x20], @selector(CGColor));
    r6 = DYCallSDK(CGContextSetFillColorWithColor, r1, r5, v30, arg3);
    r7 = DYCallSDK(CGContextSetLineCap, r1, 1, v30, arg3);
    r8 = DYCallSDK(CGContextSetLineJoin, r1, 1, v30, arg3);
    r9 = DYCallSDK(CGContextSetLineWidth, r1, 1, v30, arg3);
    r10 = DYMsg(arg0[0x28], @selector(isEqualToString:), @"block");
    if (!r10) goto label_0x433d9c;
    r11 = DYCallSDK(CGContextStrokeEllipseInRect, r1, 1, @"block", arg3);
    r12 = DYCallSDK(CGContextMoveToPoint, r1, 1, @"block", arg3);

label_0x433d90: ;
    r13 = DYCallSDK(CGContextAddLineToPoint);
    r14 = DYCallSDK(CGContextStrokePath, r1);
    goto label_0x433ff4;

label_0x433d9c: ;
    r15 = DYMsg(arg0[0x28], @selector(isEqualToString:), @"report");
    if (!r15) goto label_0x433e10;
    r16 = DYCallSDK(CGContextStrokeEllipseInRect, r1, @"report");
    r17 = DYCallSDK(CGContextMoveToPoint, r1, @"report");
    r18 = DYCallSDK(CGContextAddLineToPoint, r1, @"report");
    r19 = DYCallSDK(CGContextStrokePath, r1, @"report");
    r20 = DYCallSDK(CGContextFillEllipseInRect, r1, @"report");
    goto label_0x433ff4;

label_0x433e10: ;
    r21 = DYMsg(arg0[0x28], @selector(isEqualToString:), @"share");
    if (!r21) goto label_0x433ebc;
    r22 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r23 = DYMsg(r22, @selector(moveToPoint:), @"share");
    r24 = DYMsg(r22, @selector(addLineToPoint:), @"share");
    r25 = DYMsg(r22, @selector(addLineToPoint:), @"share");
    r26 = DYMsg(r22, @selector(addLineToPoint:), @"share");
    r27 = DYMsg(r22, @selector(closePath));
    r28 = DYMsg(r22, @selector(setLineWidth:), @"share");
    r29 = DYMsg(r22, @selector(setLineJoinStyle:), 1);
    r30 = DYMsg(r22, @selector(stroke));
    r31 = DYCallSDK(CGContextMoveToPoint, r1, 1);
    goto label_0x433fe4;

label_0x433ebc: ;
    r32 = DYMsg(r22[0x28], @selector(isEqualToString:), @"dm");
    if (!r32) goto label_0x433f40;
    r33 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), @"dm", v3);
    r34 = DYMsg(r33, @selector(setLineWidth:), @"dm");
    r35 = DYMsg(r33, @selector(stroke));
    r36 = DYCallSDK(CGContextMoveToPoint, r1, @"dm");
    r37 = DYCallSDK(CGContextAddLineToPoint, r1, @"dm");
    goto label_0x433fe4;

label_0x433f40: ;
    r38 = DYMsg(r33[0x28], @selector(isEqualToString:), @"eye_slash");
    if (!r38) goto label_0x434000;
    r39 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r40 = DYMsg(r39, @selector(moveToPoint:), @"eye_slash");
    r41 = DYMsg(r39, @selector(addQuadCurveToPoint:controlPoint:), @"eye_slash", v3);
    r42 = DYMsg(r39, @selector(addQuadCurveToPoint:controlPoint:), @"eye_slash", v3);
    r43 = DYMsg(r39, @selector(setLineWidth:), @"eye_slash");
    r44 = DYMsg(r39, @selector(stroke));
    r45 = DYCallSDK(CGContextStrokeEllipseInRect, r1, @"eye_slash");
    r46 = DYCallSDK(CGContextMoveToPoint, r1, @"eye_slash");

label_0x433fe4: ;
    r47 = DYCallSDK(CGContextAddLineToPoint);
    r48 = DYCallSDK(CGContextStrokePath, r1);

label_0x433ff0: ;

label_0x433ff4: ;
    return arg1;

label_0x434000: ;
    r49 = DYMsg(r39[0x28], @selector(isEqualToString:), @"link");
    if (!r49) goto label_0x434074;
    r50 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), @"link", v3);
    r51 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), @"link", v3);
    r52 = DYMsg(r50, @selector(setLineWidth:), @"link");
    r53 = DYMsg(r51, @selector(setLineWidth:), @"link");
    r54 = DYMsg(r50, @selector(stroke));
    r55 = DYMsg(r51, @selector(stroke));

label_0x43406c: ;
    goto label_0x433ff0;

label_0x434074: ;
    r56 = DYMsg(r51[0x28], @selector(isEqualToString:), @"unfollow");
    if (!r56) goto label_0x434128;
    r57 = DYCallSDK(CGContextStrokeEllipseInRect, r50, @"unfollow");
    r58 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r59 = DYMsg(r58, @selector(moveToPoint:), @"unfollow");
    r60 = DYMsg(r58, @selector(addCurveToPoint:controlPoint1:controlPoint2:), @"unfollow", v3, v4);
    r61 = DYMsg(r58, @selector(setLineWidth:), @"unfollow");
    r62 = DYMsg(r58, @selector(stroke));
    r63 = DYCallSDK(CGContextMoveToPoint, r50, @"unfollow");
    goto label_0x433f38;

label_0x434128: ;
    r64 = DYMsg(r58[0x28], @selector(isEqualToString:), @"star");
    if (!r64) goto label_0x4341e8;
    r65 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));

label_0x434188: ;
    if (0 == 5) goto label_0x4342cc;
    r66 = ___sincos_stret();
    r67 = ___sincos_stret(r66);
    if (!0) goto label_0x4341c8;
    r68 = DYMsg(r65, @selector(addLineToPoint:), v2);
    goto label_0x4341cc;

label_0x4341c8: ;
    r69 = DYMsg(v0, @selector(moveToPoint:), v2);

label_0x4341cc: ;
    r70 = DYMsg(r65, @selector(addLineToPoint:), v2);
    goto label_0x434188;

label_0x4341e8: ;
    r71 = DYMsg((0 + 1)[0x28], @selector(isEqualToString:), @"bell");
    if (!r71) goto label_0x4342e8;
    r72 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r73 = DYMsg(r72, @selector(moveToPoint:), @"bell");
    r74 = DYMsg(r72, @selector(addLineToPoint:), @"bell");
    r75 = DYMsg(r72, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 0, v3, v4, v5, v6);
    r76 = DYMsg(r72, @selector(addLineToPoint:), 0);
    r77 = DYMsg(r72, @selector(addLineToPoint:), 0);
    r78 = DYMsg(r72, @selector(addLineToPoint:), 0);
    r79 = DYMsg(r72, @selector(closePath));
    r80 = DYMsg(r72, @selector(setLineWidth:), 0);
    r81 = DYMsg(r72, @selector(stroke));
    r82 = DYCallSDK(CGContextMoveToPoint, r65, 0);
    r83 = DYCallSDK(CGContextAddQuadCurveToPoint, r65, 0);
    goto label_0x433fe8;
    r84 = DYMsg(r65, @selector(closePath));
    r85 = DYMsg(r65, @selector(setLineWidth:), 0);
    r86 = DYMsg(r65, @selector(setLineJoinStyle:), 1);
    r87 = DYMsg(r65, @selector(stroke));
    goto label_0x43406c;

label_0x4342e8: ;
    r88 = DYCallSDK(CGContextStrokeEllipseInRect, r65);
    r89 = DYCallSDK(CGContextFillEllipseInRect, r65);
    r90 = DYCallSDK(CGContextMoveToPoint, r65);
    goto label_0x433d90;

label_0x433f38: ;
label_0x433fe8: ;
label_0x4342cc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsMoreMenuRowButton

@implementation DIInsMoreMenuRowButton

// [0x4333d4..0x433804]
- (id)initWithEntry:(id)entry dark:(BOOL)dark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x40;
    DYVal v0, v2, v3, v4, v5;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMoreMenuRowButton")), @selector(initWithFrame:), CGRectMake(entry, dark, d2, d3));
    if (!r1) goto label_0x4337f4;
    ((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_entry = entry;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_highlightBg = r4;
    if (!dark) goto label_0x433470;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r2, dark);
    goto label_0x43349c;

label_0x433470: ;
    r6 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x43349c: ;
    r7 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_highlightBg, @selector(setBackgroundColor:), v0);
    r8 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_highlightBg, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), 16);
    r10 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_highlightBg, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r12 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_highlightBg, @selector(setAlpha:), 0.0);
    r13 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_highlightBg, @selector(setUserInteractionEnabled:), 0);
    r14 = DYMsg(r1, @selector(addSubview:), ((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_highlightBg);
    r15 = DYMsg(entry, @selector(destructive));
    if (!r15) goto label_0x43352c;
    if (!(dark & 1)) goto label_0x43354c;
    goto label_0x433580;

label_0x43352c: ;
    if (!(dark & 1)) goto label_0x433568;
    r16 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x433590;

label_0x43354c: ;
    goto label_0x433580;

label_0x433568: ;

label_0x433580: ;
    r17 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x433590: ;
    r18 = DYMsg(entry, @selector(iconKind));
    r19 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r20 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r21 = DYMsg(r20, @selector(scale));
    r22 = DYMsg(r19, @selector(setScale:), v2);
    r23 = DYMsg(r19, @selector(setOpaque:), 0);
    r24 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r19, v3);
    r25 = DYMsg(r24, @selector(imageWithActions:), &local_0x40);
    r26 = DYMsg(r25, @selector(imageWithRenderingMode:), 1);
    r27 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r26);
    ((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_iconView = r27;
    r28 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_iconView, @selector(setContentMode:), 1);
    r29 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_iconView, @selector(setUserInteractionEnabled:), 0);
    r30 = DYMsg(r1, @selector(addSubview:), ((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_iconView);
    r31 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_titleLabel = r31;
    r32 = DYMsg(entry, @selector(title));
    r33 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_titleLabel, @selector(setText:), r32);
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r32, v3);
    r35 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_titleLabel, @selector(setFont:), r34);
    r36 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_titleLabel, @selector(setTextColor:), v0);
    r37 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_titleLabel, @selector(setLineBreakMode:), 4);
    r38 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_titleLabel, @selector(setUserInteractionEnabled:), 0);
    r39 = DYMsg(r1, @selector(addSubview:), ((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_titleLabel);
    r40 = DYMsg(entry, @selector(isSwitch));
    if (!r40) goto label_0x4337e0;
    r41 = DYMsg(objc_getClass("UISwitch"), @selector(new));
    ((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_toggleSwitch = r41;
    r42 = DYMsg(entry, @selector(switchOn));
    r43 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_toggleSwitch, @selector(setOn:), r42);
    r44 = DYCallSDK(CGAffineTransformMakeScale, r43, r42);
    r45 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_toggleSwitch, @selector(setTransform:), &local_0x40);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x40, v3, v4, v5);
    r47 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_toggleSwitch, @selector(setOnTintColor:), r46);
    r48 = DYMsg(((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_toggleSwitch, @selector(addTarget:action:forControlEvents:), r1, @selector(handleSwitchChanged), 0x1000);
    r49 = DYMsg(r1, @selector(addSubview:), ((DIInsMoreMenuRowButton *)(id)DYVal(r1))->_toggleSwitch);

label_0x4337e0: ;
    r50 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), r1, @selector(handleTap), 64);
    return r1;

label_0x4337f4: ;
    return (id)DYVal();
}

// [0x433804..0x43386c]
- (void)setHighlighted:(BOOL)highlighted {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMoreMenuRowButton")), @selector(setHighlighted:), highlighted);
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x0, v3);
    return;
}

// [0x43386c..0x4339d4]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMoreMenuRowButton")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(highlightBg));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(8, 4, d2, d3));
    r8 = DYMsg(self, @selector(iconView));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(20, 4, 24, 24));
    r10 = DYMsg(self, @selector(toggleSwitch));
    r11 = DYMsg(self, @selector(titleLabel));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(56, 0.0, 24, 24));
    r13 = DYMsg(self, @selector(toggleSwitch));
    if (!r13) goto label_0x4339cc;
    r14 = DYMsg(self, @selector(toggleSwitch));
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYMsg(self, @selector(toggleSwitch));
    r17 = DYMsg(r16, @selector(setCenter:), v2);

label_0x4339cc: ;
    return;
}

// [0x4339d4..0x433a98]
- (void)handleTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v2;
    r1 = DYMsg(self, @selector(toggleSwitch));
    if (!r1) goto label_0x433a48;
    r2 = DYMsg(self, @selector(toggleSwitch));
    r3 = DYMsg(self, @selector(toggleSwitch));
    r4 = DYMsg(r3, @selector(isOn));
    r5 = DYMsg(r2, @selector(setOn:animated:), v2, 1);
    DYMsg(self, @selector(handleSwitchChanged));
    return;

label_0x433a48: ;
    r6 = DYMsg(v0, @selector(onPick));
    if (!r6) goto label_0x433a90;
    r7 = DYMsg(self, @selector(onPick));
    r8 = DYMsg(self, @selector(entry));
    (r7[0x10])(r7, r8);
    return;
    return;

label_0x433a90: ;
    return;
}

// [0x433a98..0x433b34]
- (void)handleSwitchChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(toggleSwitch));
    r2 = DYMsg(r1, @selector(isOn));
    r3 = DYMsg(self, @selector(entry));
    r4 = DYMsg(r3, @selector(setSwitchOn:), r2);
    r5 = DYMsg(self, @selector(onPick));
    if (!r5) goto label_0x433b2c;
    r6 = DYMsg(self, @selector(onPick));
    r7 = DYMsg(self, @selector(entry));
    (r6[0x10])(r6, r7, r2);
    return;
    return;

label_0x433b2c: ;
    return;
}

// [0x433b34..0x433b40]
- (id)entry {
    return self->_entry;
}

// [0x433b40..0x433b6c]
- (void)setEntry:(id)entry {
    self->_entry = entry;
    return;
}

// [0x433b6c..0x433b78]
- (id)highlightBg {
    return self->_highlightBg;
}

// [0x433b78..0x433ba4]
- (void)setHighlightBg:(id)highlightBg {
    self->_highlightBg = highlightBg;
    return;
}

// [0x433ba4..0x433bb0]
- (id)iconView {
    return self->_iconView;
}

// [0x433bb0..0x433bdc]
- (void)setIconView:(id)iconView {
    self->_iconView = iconView;
    return;
}

// [0x433bdc..0x433be8]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x433be8..0x433c14]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x433c14..0x433c20]
- (id)toggleSwitch {
    return self->_toggleSwitch;
}

// [0x433c20..0x433c4c]
- (void)setToggleSwitch:(id)toggleSwitch {
    self->_toggleSwitch = toggleSwitch;
    return;
}

// [0x433c4c..0x433c58]
- (id /* block */)onPick {
    return self->_onPick;
}

// [0x433c58..0x433c64]
- (void)setOnPick:(id /* block */)onPick {
    self->_onPick = onPick;
    return;
}


@end
