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
    r1 = [arg0[0x20] highlightBg];
    r2 = [(id)r1 setAlpha:0.0];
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
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGContextScaleCTM, r1, arg1, v30, arg3);
    r3 = [arg0[0x20] CGColor];
    r4 = DY_SDK_CALL(CGContextSetStrokeColorWithColor, r1, r3, v30, arg3);
    r5 = [arg0[0x20] CGColor];
    r6 = DY_SDK_CALL(CGContextSetFillColorWithColor, r1, r5, v30, arg3);
    r7 = DY_SDK_CALL(CGContextSetLineCap, r1, 1, v30, arg3);
    r8 = DY_SDK_CALL(CGContextSetLineJoin, r1, 1, v30, arg3);
    r9 = DY_SDK_CALL(CGContextSetLineWidth, r1, 1, v30, arg3);
    r10 = [arg0[0x28] isEqualToString:@"block"];
    if (!r10) goto label_0x433d9c;
    r11 = DY_SDK_CALL(CGContextStrokeEllipseInRect, r1, 1, @"block", arg3);
    r12 = DY_SDK_CALL(CGContextMoveToPoint, r1, 1, @"block", arg3);

label_0x433d90: ;
    r13 = DY_SDK_CALL(CGContextAddLineToPoint);
    r14 = DY_SDK_CALL(CGContextStrokePath, r1);
    goto label_0x433ff4;

label_0x433d9c: ;
    r15 = [arg0[0x28] isEqualToString:@"report"];
    if (!r15) goto label_0x433e10;
    r16 = DY_SDK_CALL(CGContextStrokeEllipseInRect, r1, @"report");
    r17 = DY_SDK_CALL(CGContextMoveToPoint, r1, @"report");
    r18 = DY_SDK_CALL(CGContextAddLineToPoint, r1, @"report");
    r19 = DY_SDK_CALL(CGContextStrokePath, r1, @"report");
    r20 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, @"report");
    goto label_0x433ff4;

label_0x433e10: ;
    r21 = [arg0[0x28] isEqualToString:@"share"];
    if (!r21) goto label_0x433ebc;
    r22 = [UIBezierPath bezierPath];
    r23 = [(id)r22 moveToPoint:@"share"];
    r24 = [(id)r22 addLineToPoint:@"share"];
    r25 = [(id)r22 addLineToPoint:@"share"];
    r26 = [(id)r22 addLineToPoint:@"share"];
    r27 = [(id)r22 closePath];
    r28 = [(id)r22 setLineWidth:@"share"];
    r29 = [(id)r22 setLineJoinStyle:1];
    r30 = [(id)r22 stroke];
    r31 = DY_SDK_CALL(CGContextMoveToPoint, r1, 1);
    goto label_0x433fe4;

label_0x433ebc: ;
    r32 = [r22[0x28] isEqualToString:@"dm"];
    if (!r32) goto label_0x433f40;
    r33 = [UIBezierPath bezierPathWithRoundedRect:@"dm" cornerRadius:v3];
    r34 = [(id)r33 setLineWidth:@"dm"];
    r35 = [(id)r33 stroke];
    r36 = DY_SDK_CALL(CGContextMoveToPoint, r1, @"dm");
    r37 = DY_SDK_CALL(CGContextAddLineToPoint, r1, @"dm");
    goto label_0x433fe4;

label_0x433f40: ;
    r38 = [r33[0x28] isEqualToString:@"eye_slash"];
    if (!r38) goto label_0x434000;
    r39 = [UIBezierPath bezierPath];
    r40 = [(id)r39 moveToPoint:@"eye_slash"];
    r41 = [(id)r39 addQuadCurveToPoint:@"eye_slash" controlPoint:v3];
    r42 = [(id)r39 addQuadCurveToPoint:@"eye_slash" controlPoint:v3];
    r43 = [(id)r39 setLineWidth:@"eye_slash"];
    r44 = [(id)r39 stroke];
    r45 = DY_SDK_CALL(CGContextStrokeEllipseInRect, r1, @"eye_slash");
    r46 = DY_SDK_CALL(CGContextMoveToPoint, r1, @"eye_slash");

label_0x433fe4: ;
    r47 = DY_SDK_CALL(CGContextAddLineToPoint);
    r48 = DY_SDK_CALL(CGContextStrokePath, r1);

label_0x433ff0: ;

label_0x433ff4: ;
    return arg1;

label_0x434000: ;
    r49 = [r39[0x28] isEqualToString:@"link"];
    if (!r49) goto label_0x434074;
    r50 = [UIBezierPath bezierPathWithRoundedRect:@"link" cornerRadius:v3];
    r51 = [UIBezierPath bezierPathWithRoundedRect:@"link" cornerRadius:v3];
    r52 = [(id)r50 setLineWidth:@"link"];
    r53 = [(id)r51 setLineWidth:@"link"];
    r54 = [(id)r50 stroke];
    r55 = [(id)r51 stroke];

label_0x43406c: ;
    goto label_0x433ff0;

label_0x434074: ;
    r56 = [r51[0x28] isEqualToString:@"unfollow"];
    if (!r56) goto label_0x434128;
    r57 = DY_SDK_CALL(CGContextStrokeEllipseInRect, r50, @"unfollow");
    r58 = [UIBezierPath bezierPath];
    r59 = [(id)r58 moveToPoint:@"unfollow"];
    r60 = [(id)r58 addCurveToPoint:@"unfollow" controlPoint1:v3 controlPoint2:v4];
    r61 = [(id)r58 setLineWidth:@"unfollow"];
    r62 = [(id)r58 stroke];
    r63 = DY_SDK_CALL(CGContextMoveToPoint, r50, @"unfollow");
    goto label_0x433f38;

label_0x434128: ;
    r64 = [r58[0x28] isEqualToString:@"star"];
    if (!r64) goto label_0x4341e8;
    r65 = [UIBezierPath bezierPath];

label_0x434188: ;
    if (0 == 5) goto label_0x4342cc;
    r66 = ___sincos_stret();
    r67 = ___sincos_stret(r66);
    if (!0) goto label_0x4341c8;
    r68 = [(id)r65 addLineToPoint:v2];
    goto label_0x4341cc;

label_0x4341c8: ;
    r69 = [(id)v0 moveToPoint:v2];

label_0x4341cc: ;
    r70 = [(id)r65 addLineToPoint:v2];
    goto label_0x434188;

label_0x4341e8: ;
    r71 = [(0 + 1)[0x28] isEqualToString:@"bell"];
    if (!r71) goto label_0x4342e8;
    r72 = [UIBezierPath bezierPath];
    r73 = [(id)r72 moveToPoint:@"bell"];
    r74 = [(id)r72 addLineToPoint:@"bell"];
    r75 = [(id)r72 addArcWithCenter:0 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r76 = [(id)r72 addLineToPoint:0];
    r77 = [(id)r72 addLineToPoint:0];
    r78 = [(id)r72 addLineToPoint:0];
    r79 = [(id)r72 closePath];
    r80 = [(id)r72 setLineWidth:0];
    r81 = [(id)r72 stroke];
    r82 = DY_SDK_CALL(CGContextMoveToPoint, r65, 0);
    r83 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, r65, 0);
    goto label_0x433fe8;
    r84 = [(id)r65 closePath];
    r85 = [(id)r65 setLineWidth:0];
    r86 = [(id)r65 setLineJoinStyle:1];
    r87 = [(id)r65 stroke];
    goto label_0x43406c;

label_0x4342e8: ;
    r88 = DY_SDK_CALL(CGContextStrokeEllipseInRect, r65);
    r89 = DY_SDK_CALL(CGContextFillEllipseInRect, r65);
    r90 = DY_SDK_CALL(CGContextMoveToPoint, r65);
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
    r1 = [super initWithFrame:CGRectMake(entry, dark, d2, d3)];
    if (!r1) goto label_0x4337f4;
    r1->_entry = entry;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIView new];
    r1->_highlightBg = r4;
    if (!dark) goto label_0x433470;
    r5 = [UIColor colorWithWhite:r2 alpha:dark];
    goto label_0x43349c;

label_0x433470: ;
    r6 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x43349c: ;
    r7 = [r1->_highlightBg setBackgroundColor:v0];
    r8 = [r1->_highlightBg layer];
    r9 = [(id)r8 setCornerRadius:16];
    r10 = [r1->_highlightBg layer];
    r11 = [(id)r10 setCornerCurve:(*kCACornerCurveContinuous)];
    r12 = [r1->_highlightBg setAlpha:0.0];
    r13 = [r1->_highlightBg setUserInteractionEnabled:0];
    r14 = [(id)r1 addSubview:r1->_highlightBg];
    r15 = [entry destructive];
    if (!r15) goto label_0x43352c;
    if (!(dark & 1)) goto label_0x43354c;
    goto label_0x433580;

label_0x43352c: ;
    if (!(dark & 1)) goto label_0x433568;
    r16 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x433590;

label_0x43354c: ;
    goto label_0x433580;

label_0x433568: ;

label_0x433580: ;
    r17 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x433590: ;
    r18 = [entry iconKind];
    r19 = [UIGraphicsImageRendererFormat preferredFormat];
    r20 = UIScreen.mainScreen;
    r21 = [(id)r20 scale];
    r22 = [(id)r19 setScale:v2];
    r23 = [(id)r19 setOpaque:0];
    r24 = [[UIGraphicsImageRenderer alloc] initWithSize:r19 format:v3];
    r25 = [(id)r24 imageWithActions:&local_0x40];
    r26 = [(id)r25 imageWithRenderingMode:1];
    r27 = [[UIImageView alloc] initWithImage:r26];
    r1->_iconView = r27;
    r28 = [r1->_iconView setContentMode:1];
    r29 = [r1->_iconView setUserInteractionEnabled:0];
    r30 = [(id)r1 addSubview:r1->_iconView];
    r31 = [UILabel new];
    r1->_titleLabel = r31;
    r32 = [entry title];
    r33 = [r1->_titleLabel setText:r32];
    r34 = [UIFont systemFontOfSize:r32 weight:v3];
    r35 = [r1->_titleLabel setFont:r34];
    r36 = [r1->_titleLabel setTextColor:v0];
    r37 = [r1->_titleLabel setLineBreakMode:4];
    r38 = [r1->_titleLabel setUserInteractionEnabled:0];
    r39 = [(id)r1 addSubview:r1->_titleLabel];
    r40 = [entry isSwitch];
    if (!r40) goto label_0x4337e0;
    r41 = [UISwitch new];
    r1->_toggleSwitch = r41;
    r42 = [entry switchOn];
    r43 = [r1->_toggleSwitch setOn:r42];
    r44 = DY_SDK_CALL(CGAffineTransformMakeScale, r43, r42);
    r45 = [r1->_toggleSwitch setTransform:&local_0x40];
    r46 = [UIColor colorWithRed:&local_0x40 green:v3 blue:v4 alpha:v5];
    r47 = [r1->_toggleSwitch setOnTintColor:r46];
    r48 = [r1->_toggleSwitch addTarget:r1 action:@selector(handleSwitchChanged) forControlEvents:0x1000];
    r49 = [(id)r1 addSubview:r1->_toggleSwitch];

label_0x4337e0: ;
    r50 = [(id)r1 addTarget:r1 action:@selector(handleTap) forControlEvents:64];
    return r1;

label_0x4337f4: ;
    return (id)DYVal();
}

// [0x433804..0x43386c]
- (void)setHighlighted:(BOOL)highlighted {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v3;
    r1 = [super setHighlighted:highlighted];
    r2 = [UIView animateWithDuration:&local_0x0 animations:v3];
    return;
}

// [0x43386c..0x4339d4]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self highlightBg];
    r7 = [(id)r6 setFrame:CGRectMake(8, 4, d2, d3)];
    r8 = [self iconView];
    r9 = [(id)r8 setFrame:CGRectMake(20, 4, 24, 24)];
    r10 = [self toggleSwitch];
    r11 = [self titleLabel];
    r12 = [(id)r11 setFrame:CGRectMake(56, 0.0, 24, 24)];
    r13 = [self toggleSwitch];
    if (!r13) goto label_0x4339cc;
    r14 = [self toggleSwitch];
    r15 = [(id)r14 bounds];
    r16 = [self toggleSwitch];
    r17 = [(id)r16 setCenter:v2];

label_0x4339cc: ;
    return;
}

// [0x4339d4..0x433a98]
- (void)handleTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v2;
    r1 = [self toggleSwitch];
    if (!r1) goto label_0x433a48;
    r2 = [self toggleSwitch];
    r3 = [self toggleSwitch];
    r4 = [(id)r3 isOn];
    r5 = [(id)r2 setOn:v2 animated:1];
    [self handleSwitchChanged];
    return;

label_0x433a48: ;
    r6 = [(id)v0 onPick];
    if (!r6) goto label_0x433a90;
    r7 = [self onPick];
    r8 = [self entry];
    (r7[0x10])(r7, r8);
    return;
    return;

label_0x433a90: ;
    return;
}

// [0x433a98..0x433b34]
- (void)handleSwitchChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self toggleSwitch];
    r2 = [(id)r1 isOn];
    r3 = [self entry];
    r4 = [(id)r3 setSwitchOn:r2];
    r5 = [self onPick];
    if (!r5) goto label_0x433b2c;
    r6 = [self onPick];
    r7 = [self entry];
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

// [0x433c64..0x433c9c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
