// ============================================================================
//  DY778CredentialCard.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778CredentialCard : UIView
//  Layout    : Binary Class @ 0x883d60 | Instance Size: 48 bytes
//  Members   : 5 ivars, 2 properties, 8 methods, 11 helper/hook funcs
//  Class Refs: CABasicAnimation, CAShapeLayer, DAITheme, DY778AvatarBindingState, DY778AvatarCache, NSArray, NSDate, NSDictionary (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2140d8..0x2140dc]
DYVal hook_or_fn_0x2140d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], NSDictionary0__struct, arg0[0x20][0x10], arg3);
}

// [0x2140dc..0x214118]
DYVal hook_or_fn_0x2140dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = hook_or_fn_0x211eb8(arg0[0x20], arg1, arg2, arg3);
    if (!r1) goto label_0x214100;
    goto label_0x214108;

label_0x214100: ;

label_0x214108: ;
    return (v19[0x10])(v19, v19[0x10]);
}

// [0x214118..0x214208]
DYVal hook_or_fn_0x214118(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v2, w1;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!arg0) goto label_0x2141b4;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2141b4;
    r3 = [(id)arg0 methodSignatureForSelector:r1];
    if (!r3) goto label_0x2141e4;
    r4 = [(id)r3 numberOfArguments];
    if (r4 != ((arg3 == 0) ? 2 : (2 + 1))) goto label_0x2141e4;
    r5 = [(id)r3 methodReturnType];
    if ((*r5) != 64) goto label_0x2141e4;
    if (!arg3) goto label_0x2141bc;
    r6 = [(id)r3 getArgumentTypeAtIndex:2];
    if ((*r6) != 64) goto label_0x2141e4;
    r7 = objc_msgSend(arg0, r1, arg2);
    goto label_0x2141cc;

label_0x2141b4: ;
    goto label_0x2141ec;
    r8 = objc_msgSend(arg0, 0, v2);

label_0x2141cc: ;
    goto label_0x2141e8;
    if (w1 != 1) goto label_0x214204;
    r9 = DY_SDK_CALL(objc_begin_catch);
    r10 = DY_SDK_CALL(objc_end_catch, r9);

label_0x2141e4: ;
    return 0;

label_0x214204: ;
    r11 = __Unwind_Resume();

label_0x2141bc: ;
label_0x2141e8: ;
label_0x2141ec: ;
    return (DYVal)DYVal();
}

// [0x214208..0x214234] // GlobalBlock struct @ 0x7437a0
DYVal __global_block_invoke_0x214208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(dispatch_queue_create, "com.dy778.profile-cache", 0, arg2, arg3);
    g_data_0x88e1c0 = r1;
    return g_data_0x88e1c0;
}

// [0x214234..0x2144ec] // Refs: DY778AvatarBindingState, NSDate, NSString, NSThread
DYVal hook_or_fn_0x214234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x18;
    DYVal v30;
    double d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x2144c0;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x214318;
    r2 = hook_or_fn_0x213450(arg1, arg1, arg2, v30);
    r3 = [(id)r2 componentsJoinedByString:@"|"];
    r4 = [NSString stringWithFormat:@"%@|%@"];
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be36, @"%@|%@", v30);
    r6 = [(id)r5 binding];
    r7 = [(id)r6 isEqual:r4];
    if (!r7) goto label_0x214364;
    r8 = [(id)r5 loaded];
    if ((r8 & 1)) goto label_0x214310;
    r9 = [(id)r5 loading];
    if (!r9) goto label_0x21442c;
    goto label_0x2144b0;
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x18, r4, v30);
    goto label_0x2144bc;

label_0x214368: ;
    r11 = [(id)r5 binding];
    r12 = [(id)r11 isEqual:r4];
    if (!(r12 & 1)) goto label_0x21438c;
    goto label_0x214490;

label_0x21438c: ;
    r13 = [(id)r5 binding];
    r14 = [(id)r5 stringByAppendingString:@"|"];
    r15 = [(id)r13 hasPrefix:r14];
    r16 = [DY778AvatarBindingState new];
    r17 = [(id)r16 setBinding:r4];
    r18 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be36, r16, 1);
    if ((r15 & 1)) goto label_0x214490;
    r19 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be37, r16, 1);
    if (!r19) goto label_0x214464;
    if (g_data_0x88e1d8 != -1) goto label_0x2144d4;

label_0x21441c: ;
    goto label_0x214484;

label_0x21442c: ;
    r20 = [(id)g_data_0x88e1d0 nextAttempt];
    r21 = [NSDate date];
    r22 = [(id)r21 timeIntervalSince1970];
    if (d8 <= d9) goto label_0x214368;
    goto label_0x2144b0;

label_0x214464: ;
    r23 = [UIImage systemImageNamed:@"person.crop.circle.fill"];
    r24 = [(id)arg0 setImage:r23];
    r25 = [(id)r2 count];
    if (!r25) goto label_0x2144ac;
    r26 = [(id)r16 setLoading:1];
    r27 = hook_or_fn_0x2144fc(arg0, r2, 0, r16);

label_0x2144ac: ;

label_0x2144bc: ;
    return arg0;

label_0x2144d4: ;
    r28 = DY_SDK_CALL(dispatch_once, 0x88e1d8, __global_block_0x2146c4);
    goto label_0x21441c;

label_0x214310: ;
label_0x214318: ;
label_0x214364: ;
label_0x214484: ;
label_0x214490: ;
label_0x2144b0: ;
label_0x2144c0: ;
    return (DYVal)DYVal();
}

// [0x2144ec..0x2144fc]
DYVal hook_or_fn_0x2144ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x214234(v8, arg1, arg0[0x30], arg3);
}

// [0x2144fc..0x214638] // Refs: DY778AvatarCache, NSDate
DYVal hook_or_fn_0x2144fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x48, local_0x8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be36, arg2, arg3);
    if (r1 != arg3) goto label_0x21460c;
    r2 = [(id)arg1 count];
    if (arg2 >= r2) goto label_0x2145e0;
    *&local_0x48 = /* weak */ arg0;
    r3 = [DY778AvatarCache shared];
    r4 = [(id)arg1 objectAtIndexedSubscript:arg2];
    r5 = [(id)r3 load:r4 completion:&local_0x8];
    goto label_0x21460c;
    r6 = [(id)arg3 setLoading:0];
    r7 = [NSDate date];
    r8 = [(id)r7 timeIntervalSince1970];
    r9 = [(id)arg3 setNextAttempt:0];
    return arg0;
    goto label_0x214630;
    r10 = __Unwind_Resume((&local_0x8 + 0x30), &local_0x48, 0, &local_0x8);

label_0x2145e0: ;
label_0x21460c: ;
label_0x214630: ;
    return (DYVal)DYVal();
}

// [0x214638..0x2146c4]
DYVal hook_or_fn_0x214638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!*(arg0 + 0x30)) goto label_0x2146b4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x30), 0x88be36, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x2146b4;
    if (!arg1) goto label_0x2146a0;
    r2 = [(id)*(arg0 + 0x30) setImage:arg1];
    r3 = [arg0[0x20] setLoaded:1];
    r4 = [arg0[0x20] setLoading:0];
    goto label_0x2146b4;

label_0x2146a0: ;
    r5 = hook_or_fn_0x2144fc(*(arg0 + 0x30), (arg0[0x38] + 1));
    return arg1;

label_0x2146b4: ;
    return (DYVal)DYVal();
}

// [0x2146c4..0x21472c] // GlobalBlock struct @ 0x7437c0 | Refs: UIGraphicsImageRenderer
DYVal __global_block_invoke_0x2146c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [[UIGraphicsImageRenderer alloc] initWithSize:arg2];
    r2 = [(id)r1 imageWithActions:__global_block_0x21472c];
    r3 = [(id)r2 imageWithRenderingMode:1];
    g_data_0x88e1d0 = r3;
    return r1;
}

// [0x21472c..0x2147c0] // GlobalBlock struct @ 0x7437e0 | Refs: NSDictionary, UIFont
DYVal __global_block_invoke_0x21472c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = [UIFont systemFontOfSize:36];
    r2 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r3 = [@"🤡" sizeWithAttributes:r2];
    r4 = [@"🤡" drawAtPoint:r2 withAttributes:&local_0x8];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2147bc;
    return r2;

label_0x2147bc: ;
    return (DYVal)DYVal();
}

// [0x2147c0..0x214848] // Refs: NSArray
DYVal hook_or_fn_0x2147c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x214814;
    r2 = [NSArray arrayWithObjects:&local_0x0 count:1];
    goto label_0x214818;
    r3 = hook_or_fn_0x214234(arg0, NSArray0__struct, arg2, 1);
    if (!r1) goto label_0x214828;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x214844;
    return arg0;

label_0x214844: ;

label_0x214814: ;
label_0x214818: ;
label_0x214828: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778CredentialCard

@implementation DY778CredentialCard

// [0x214848..0x2152cc]
- (id)initWithTitle:(id)title detail:(id)detail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129;
    DYVal local_0x188;
    DYVal stack_chk_guard, v29;
    double d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(title, detail, d2, d3)];
    if (!r1) goto label_0x2152a4;
    r2 = [(id)r1 setAccessibilityViewIsModal:1];
    r3 = [UIColor colorWithWhite:1 alpha:detail];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [UIScrollView new];
    r1->_card = r5;
    r6 = [DAITheme cardBg];
    r7 = [r1->_card setBackgroundColor:r6];
    r8 = [r1->_card layer];
    r9 = [(id)r8 setCornerRadius:22];
    r10 = [r1->_card layer];
    r11 = [(id)r10 setCornerCurve:(*kCACornerCurveContinuous)];
    r12 = [r1->_card setContentInsetAdjustmentBehavior:2];
    r13 = [r1->_card setTranslatesAutoresizingMaskIntoConstraints:0];
    r14 = [(id)r1 addSubview:r1->_card];
    r15 = [UIView new];
    r16 = [UIColor systemGreenColor];
    r17 = [(id)r16 colorWithAlphaComponent:r1->_card];
    r18 = [(id)r15 setBackgroundColor:r17];
    r19 = [(id)r15 layer];
    r20 = [(id)r19 setCornerRadius:22];
    r21 = CAShapeLayer.layer;
    r1->_check = r21;
    r22 = [r1->_check setFillColor:0];
    r23 = [UIColor systemGreenColor];
    r24 = [(id)r23 CGColor];
    r25 = [r1->_check setStrokeColor:r24];
    r26 = [r1->_check setLineWidth:r24];
    r27 = [r1->_check setLineCap:(*kCALineCapRound)];
    r28 = [r1->_check setLineJoin:(*kCALineJoinRound)];
    r29 = [UIBezierPath bezierPath];
    r30 = [(id)r29 moveToPoint:(*kCALineJoinRound)];
    r31 = [(id)r29 addLineToPoint:(*kCALineJoinRound)];
    r32 = [(id)r29 addLineToPoint:(*kCALineJoinRound)];
    r33 = [(id)r29 CGPath];
    r34 = [r1->_check setPath:r33];
    r35 = [(id)r15 layer];
    r36 = [(id)r35 addSublayer:r1->_check];
    r37 = [UILabel new];
    r1->_title = r37;
    r38 = [r1->_title setText:title];
    r39 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleHeadline)];
    r40 = [r1->_title setFont:r39];
    r41 = [UIColor labelColor];
    r42 = [r1->_title setTextColor:r41];
    r43 = [r1->_title setTextAlignment:1];
    r44 = [r1->_title setNumberOfLines:0];
    r45 = [r1->_title setAdjustsFontForContentSizeCategory:1];
    r46 = [r1->_title accessibilityTraits];
    r47 = [r1->_title setAccessibilityTraits:1];
    r48 = [UILabel new];
    r49 = [(id)r48 setText:detail];
    r50 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleFootnote)];
    r51 = [(id)r48 setFont:r50];
    r52 = [UIColor secondaryLabelColor];
    r53 = [(id)r48 setTextColor:r52];
    r54 = [(id)r48 setTextAlignment:1];
    r55 = [(id)r48 setNumberOfLines:0];
    r56 = [(id)r48 setAdjustsFontForContentSizeCategory:1];
    r57 = [UIButton buttonWithType:1];
    r1->_saveButton = r57;
    r58 = [r1->_saveButton setTitle:@"保存" forState:0];
    r59 = [DAITheme monoAccentBg];
    r60 = [r1->_saveButton setBackgroundColor:r59];
    r61 = [DAITheme monoAccentFg];
    r62 = [r1->_saveButton setTitleColor:r61 forState:0];
    r63 = [r1->_saveButton layer];
    r64 = [(id)r63 setCornerRadius:22];
    r65 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleHeadline)];
    r66 = [r1->_saveButton titleLabel];
    r67 = [(id)r66 setFont:r65];
    r68 = [r1->_saveButton addTarget:r1 action:@selector(save) forControlEvents:64];
    r69 = [NSArray arrayWithObjects:(v29 - 0x90) count:4];
    r70 = [[UIStackView alloc] initWithArrangedSubviews:r69];
    r71 = [(id)r70 setAxis:1];
    r72 = [(id)r70 setAlignment:3];
    r73 = [(id)r70 setSpacing:3];
    r74 = [(id)r70 setTranslatesAutoresizingMaskIntoConstraints:0];
    r75 = [r1->_card addSubview:r70];
    r76 = [(id)r1 safeAreaLayoutGuide];
    r77 = [r1->_card contentLayoutGuide];
    r78 = [r1->_card widthAnchor];
    r79 = [(id)r78 constraintEqualToConstant:r70];
    r80 = [r1->_card heightAnchor];
    r81 = [(id)r70 heightAnchor];
    r82 = [(id)r80 constraintEqualToAnchor:r81 constant:4];
    r83 = [(id)r82 setPriority:r81];
    r84 = [(id)r79 setPriority:r81];
    r85 = [r1->_card centerXAnchor];
    r86 = [(id)r76 centerXAnchor];
    r87 = [(id)r85 constraintEqualToAnchor:r86];
    r88 = [r1->_card centerYAnchor];
    r89 = [(id)r76 centerYAnchor];
    r90 = [(id)r88 constraintEqualToAnchor:r89];
    r91 = [r1->_card widthAnchor];
    r92 = [(id)r76 widthAnchor];
    r93 = [(id)r91 constraintLessThanOrEqualToAnchor:r92 constant:4];
    r94 = [r1->_card heightAnchor];
    r95 = [(id)r76 heightAnchor];
    r96 = [(id)r94 constraintLessThanOrEqualToAnchor:r95 constant:4];
    r97 = [(id)r70 leadingAnchor];
    r98 = [(id)r77 leadingAnchor];
    r99 = [(id)r97 constraintEqualToAnchor:r98 constant:4];
    r100 = [(id)r70 trailingAnchor];
    r101 = [(id)r77 trailingAnchor];
    r102 = [(id)r100 constraintEqualToAnchor:r101 constant:4];
    r103 = [(id)r70 topAnchor];
    r104 = [(id)r77 topAnchor];
    r105 = [(id)r103 constraintEqualToAnchor:r104 constant:4];
    r106 = [(id)r70 bottomAnchor];
    r107 = [(id)r77 bottomAnchor];
    r108 = [(id)r106 constraintEqualToAnchor:r107 constant:4];
    r109 = [(id)r70 widthAnchor];
    r110 = [r1->_card frameLayoutGuide];
    r111 = [(id)r110 widthAnchor];
    r112 = [(id)r109 constraintEqualToAnchor:r111 constant:4];
    r113 = [(id)r15 widthAnchor];
    r114 = [(id)r113 constraintEqualToConstant:r111];
    r115 = [(id)r15 heightAnchor];
    r116 = [(id)r115 constraintEqualToConstant:r111];
    r117 = [r1->_title widthAnchor];
    r118 = [(id)r70 widthAnchor];
    r119 = [(id)r117 constraintEqualToAnchor:r118];
    r120 = [(id)r48 widthAnchor];
    r121 = [(id)r70 widthAnchor];
    r122 = [(id)r120 constraintEqualToAnchor:r121];
    r123 = [r1->_saveButton widthAnchor];
    r124 = [(id)r70 widthAnchor];
    r125 = [(id)r123 constraintEqualToAnchor:r124];
    r126 = [r1->_saveButton heightAnchor];
    r127 = [(id)r126 constraintGreaterThanOrEqualToConstant:r124];
    r128 = [NSArray arrayWithObjects:&local_0x188 count:17];
    r129 = [NSLayoutConstraint activateConstraints:r128];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2152c8;
    return r1;

label_0x2152c8: ;

label_0x2152a4: ;
    return (id)DYVal();
}

// [0x2152cc..0x21554c]
- (void)showIn:(id)showIn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x28, local_0x50;
    DYVal stack_chk_guard, v29, v30;
    r1 = [showIn endEditing:1];
    r2 = [self setTranslatesAutoresizingMaskIntoConstraints:0];
    r3 = [showIn addSubview:self];
    r4 = [self leadingAnchor];
    r5 = [showIn leadingAnchor];
    r6 = [(id)r4 constraintEqualToAnchor:r5];
    r7 = [self trailingAnchor];
    r8 = [showIn trailingAnchor];
    r9 = [(id)r7 constraintEqualToAnchor:r8];
    r10 = [self topAnchor];
    r11 = [showIn topAnchor];
    r12 = [(id)r10 constraintEqualToAnchor:r11];
    r13 = [self bottomAnchor];
    r14 = [showIn bottomAnchor];
    r15 = [(id)r13 constraintEqualToAnchor:r14];
    r16 = [NSArray arrayWithObjects:(v29 - 0x80) count:4];
    r17 = [NSLayoutConstraint activateConstraints:r16];
    r18 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r4, v30, r16, 4);
    if ((r18 & 1)) goto label_0x215504;
    r19 = DY_SDK_CALL(CGAffineTransformMakeScale, r18, v30, r16, 4);
    r20 = [self->_card setTransform:&local_0x50];
    r21 = [self setAlpha:0.0];
    r22 = [UIView animateWithDuration:&local_0x28 animations:4];
    r23 = [CABasicAnimation animationWithKeyPath:@"strokeEnd"];
    r24 = [(id)r23 setFromValue:0x801540];
    r25 = [(id)r23 setToValue:@(9007199261256542)];
    r26 = [(id)r23 setDuration:@(9007199261256542)];
    r27 = [self->_check addAnimation:r23 forKey:@"draw"];

label_0x215504: ;
    r28 = [UINotificationFeedbackGenerator new];
    r29 = [(id)r28 notificationOccurred:0];
    r30 = DY_SDK_CALL(UIAccessibilityPostNotification, (*UIAccessibilityScreenChangedNotification), self->_title, 0);
    if ((*stack_chk_guard) != 0) goto label_0x215548;
    return;

label_0x215548: ;
    return;
}

// [0x21554c..0x2155b8]
- (void)save {
    DYVal r1, r2, r3, r4;
    r1 = [self saveButton];
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x2155a4;
    r3 = [self confirm];
    if (!r3) goto label_0x2155b0;
    r4 = [self confirm];
    (r4[0x10])(r4, _cmd);
    return;

label_0x2155a4: ;
    return;

label_0x2155b0: ;
    return;
}

// [0x2155b8..0x2155c4]
- (id)saveButton {
    return self->_saveButton;
}

// [0x2155c4..0x2155f0]
- (void)setSaveButton:(id)saveButton {
    self->_saveButton = saveButton;
    return;
}

// [0x2155f0..0x2155fc]
- (id /* block */)confirm {
    return self->_confirm;
}

// [0x2155fc..0x215608]
- (void)setConfirm:(id /* block */)confirm {
    self->_confirm = confirm;
    return;
}

// [0x215608..0x21563c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
