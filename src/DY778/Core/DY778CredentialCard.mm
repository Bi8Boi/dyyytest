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
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!arg0) goto label_0x2141b4;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2141b4;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r3) goto label_0x2141e4;
    r4 = DYMsg(r3, @selector(numberOfArguments));
    if (r4 != ((arg3 == 0) ? 2 : (2 + 1))) goto label_0x2141e4;
    r5 = DYMsg(r3, @selector(methodReturnType));
    if ((*DYVal(r5)) != 64) goto label_0x2141e4;
    if (!arg3) goto label_0x2141bc;
    r6 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r6)) != 64) goto label_0x2141e4;
    r7 = DYMsg(arg0, r1, arg2);
    goto label_0x2141cc;

label_0x2141b4: ;
    goto label_0x2141ec;
    r8 = DYMsg(arg0, 0, v2);

label_0x2141cc: ;
    goto label_0x2141e8;
    if (w1 != 1) goto label_0x214204;
    r9 = DYCallSDK(objc_begin_catch);
    r10 = DYCallSDK(objc_end_catch, r9);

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
    r1 = DYCallSDK(dispatch_queue_create, "com.dy778.profile-cache", 0, arg2, arg3);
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x214318;
    r2 = hook_or_fn_0x213450(arg1, arg1, arg2, v30);
    r3 = DYMsg(r2, @selector(componentsJoinedByString:), @"|");
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be36, @"%@|%@", v30);
    r6 = DYMsg(r5, @selector(binding));
    r7 = DYMsg(r6, @selector(isEqual:), r4);
    if (!r7) goto label_0x214364;
    r8 = DYMsg(r5, @selector(loaded));
    if ((r8 & 1)) goto label_0x214310;
    r9 = DYMsg(r5, @selector(loading));
    if (!r9) goto label_0x21442c;
    goto label_0x2144b0;
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x18, r4, v30);
    goto label_0x2144bc;

label_0x214368: ;
    r11 = DYMsg(r5, @selector(binding));
    r12 = DYMsg(r11, @selector(isEqual:), r4);
    if (!(r12 & 1)) goto label_0x21438c;
    goto label_0x214490;

label_0x21438c: ;
    r13 = DYMsg(r5, @selector(binding));
    r14 = DYMsg(r5, @selector(stringByAppendingString:), @"|");
    r15 = DYMsg(r13, @selector(hasPrefix:), r14);
    r16 = DYMsg(objc_getClass("DY778AvatarBindingState"), @selector(new));
    r17 = DYMsg(r16, @selector(setBinding:), r4);
    r18 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be36, r16, 1);
    if ((r15 & 1)) goto label_0x214490;
    r19 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be37, r16, 1);
    if (!r19) goto label_0x214464;
    if (g_data_0x88e1d8 != -1) goto label_0x2144d4;

label_0x21441c: ;
    goto label_0x214484;

label_0x21442c: ;
    r20 = DYMsg(g_data_0x88e1d0, @selector(nextAttempt));
    r21 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r22 = DYMsg(r21, @selector(timeIntervalSince1970));
    if (d8 <= d9) goto label_0x214368;
    goto label_0x2144b0;

label_0x214464: ;
    r23 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.crop.circle.fill");
    r24 = DYMsg(arg0, @selector(setImage:), r23);
    r25 = DYMsg(r2, @selector(count));
    if (!r25) goto label_0x2144ac;
    r26 = DYMsg(r16, @selector(setLoading:), 1);
    r27 = hook_or_fn_0x2144fc(arg0, r2, 0, r16);

label_0x2144ac: ;

label_0x2144bc: ;
    return arg0;

label_0x2144d4: ;
    r28 = DYCallSDK(dispatch_once, 0x88e1d8, __global_block_0x2146c4);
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be36, arg2, arg3);
    if (r1 != arg3) goto label_0x21460c;
    r2 = DYMsg(arg1, @selector(count));
    if (arg2 >= r2) goto label_0x2145e0;
    *&local_0x48 = /* weak */ arg0;
    r3 = DYMsg(objc_getClass("DY778AvatarCache"), @selector(shared));
    r4 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), arg2);
    r5 = DYMsg(r3, @selector(load:completion:), r4, &local_0x8);
    goto label_0x21460c;
    r6 = DYMsg(arg3, @selector(setLoading:), 0);
    r7 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r8 = DYMsg(r7, @selector(timeIntervalSince1970));
    r9 = DYMsg(arg3, @selector(setNextAttempt:), 0);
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
    r1 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x30), 0x88be36, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x2146b4;
    if (!arg1) goto label_0x2146a0;
    r2 = DYMsg(*(arg0 + 0x30), @selector(setImage:), arg1);
    r3 = DYMsg(arg0[0x20], @selector(setLoaded:), 1);
    r4 = DYMsg(arg0[0x20], @selector(setLoading:), 0);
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
    r1 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), arg2);
    r2 = DYMsg(r1, @selector(imageWithActions:), __global_block_0x21472c);
    r3 = DYMsg(r2, @selector(imageWithRenderingMode:), 1);
    g_data_0x88e1d0 = r3;
    return r1;
}

// [0x21472c..0x2147c0] // GlobalBlock struct @ 0x7437e0 | Refs: NSDictionary, UIFont
DYVal __global_block_invoke_0x21472c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 36);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r3 = DYMsg(@"🤡", @selector(sizeWithAttributes:), r2);
    r4 = DYMsg(@"🤡", @selector(drawAtPoint:withAttributes:), r2, &local_0x8);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2147bc;
    return r2;

label_0x2147bc: ;
    return (DYVal)DYVal();
}

// [0x2147c0..0x214848] // Refs: NSArray
DYVal hook_or_fn_0x2147c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x214814;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    goto label_0x214818;
    r3 = hook_or_fn_0x214234(arg0, NSArray0__struct, arg2, 1);
    if (!r1) goto label_0x214828;
    if (stack_chk_guard != stack_chk_guard) goto label_0x214844;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778CredentialCard")), @selector(initWithFrame:), CGRectMake(title, detail, d2, d3));
    if (!r1) goto label_0x2152a4;
    r2 = DYMsg(r1, @selector(setAccessibilityViewIsModal:), 1);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, detail);
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    ((DY778CredentialCard *)(id)DYVal(r1))->_card = r5;
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r7 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), 22);
    r10 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r12 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(setContentInsetAdjustmentBehavior:), 2);
    r13 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r14 = DYMsg(r1, @selector(addSubview:), ((DY778CredentialCard *)(id)DYVal(r1))->_card);
    r15 = DYMsg(objc_getClass("UIView"), @selector(new));
    r16 = DYMsg(objc_getClass("UIColor"), @selector(systemGreenColor));
    r17 = DYMsg(r16, @selector(colorWithAlphaComponent:), ((DY778CredentialCard *)(id)DYVal(r1))->_card);
    r18 = DYMsg(r15, @selector(setBackgroundColor:), r17);
    r19 = DYMsg(r15, @selector(layer));
    r20 = DYMsg(r19, @selector(setCornerRadius:), 22);
    r21 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DY778CredentialCard *)(id)DYVal(r1))->_check = r21;
    r22 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_check, @selector(setFillColor:), 0);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(systemGreenColor));
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_check, @selector(setStrokeColor:), r24);
    r26 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_check, @selector(setLineWidth:), r24);
    r27 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_check, @selector(setLineCap:), DYVal(kCALineCapRound));
    r28 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_check, @selector(setLineJoin:), DYVal(kCALineJoinRound));
    r29 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r30 = DYMsg(r29, @selector(moveToPoint:), DYVal(kCALineJoinRound));
    r31 = DYMsg(r29, @selector(addLineToPoint:), DYVal(kCALineJoinRound));
    r32 = DYMsg(r29, @selector(addLineToPoint:), DYVal(kCALineJoinRound));
    r33 = DYMsg(r29, @selector(CGPath));
    r34 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_check, @selector(setPath:), r33);
    r35 = DYMsg(r15, @selector(layer));
    r36 = DYMsg(r35, @selector(addSublayer:), ((DY778CredentialCard *)(id)DYVal(r1))->_check);
    r37 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778CredentialCard *)(id)DYVal(r1))->_title = r37;
    r38 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_title, @selector(setText:), title);
    r39 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleHeadline));
    r40 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_title, @selector(setFont:), r39);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r42 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_title, @selector(setTextColor:), r41);
    r43 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_title, @selector(setTextAlignment:), 1);
    r44 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_title, @selector(setNumberOfLines:), 0);
    r45 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_title, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r46 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_title, @selector(accessibilityTraits));
    r47 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_title, @selector(setAccessibilityTraits:), 1);
    r48 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r49 = DYMsg(r48, @selector(setText:), detail);
    r50 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleFootnote));
    r51 = DYMsg(r48, @selector(setFont:), r50);
    r52 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r53 = DYMsg(r48, @selector(setTextColor:), r52);
    r54 = DYMsg(r48, @selector(setTextAlignment:), 1);
    r55 = DYMsg(r48, @selector(setNumberOfLines:), 0);
    r56 = DYMsg(r48, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r57 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DY778CredentialCard *)(id)DYVal(r1))->_saveButton = r57;
    r58 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_saveButton, @selector(setTitle:forState:), @"保存", 0);
    r59 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r60 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_saveButton, @selector(setBackgroundColor:), r59);
    r61 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r62 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_saveButton, @selector(setTitleColor:forState:), r61, 0);
    r63 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_saveButton, @selector(layer));
    r64 = DYMsg(r63, @selector(setCornerRadius:), 22);
    r65 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleHeadline));
    r66 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_saveButton, @selector(titleLabel));
    r67 = DYMsg(r66, @selector(setFont:), r65);
    r68 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_saveButton, @selector(addTarget:action:forControlEvents:), r1, @selector(save), 64);
    r69 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 4);
    r70 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), r69);
    r71 = DYMsg(r70, @selector(setAxis:), 1);
    r72 = DYMsg(r70, @selector(setAlignment:), 3);
    r73 = DYMsg(r70, @selector(setSpacing:), 3);
    r74 = DYMsg(r70, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r75 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(addSubview:), r70);
    r76 = DYMsg(r1, @selector(safeAreaLayoutGuide));
    r77 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(contentLayoutGuide));
    r78 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(widthAnchor));
    r79 = DYMsg(r78, @selector(constraintEqualToConstant:), r70);
    r80 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(heightAnchor));
    r81 = DYMsg(r70, @selector(heightAnchor));
    r82 = DYMsg(r80, @selector(constraintEqualToAnchor:constant:), r81, 4);
    r83 = DYMsg(r82, @selector(setPriority:), r81);
    r84 = DYMsg(r79, @selector(setPriority:), r81);
    r85 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(centerXAnchor));
    r86 = DYMsg(r76, @selector(centerXAnchor));
    r87 = DYMsg(r85, @selector(constraintEqualToAnchor:), r86);
    r88 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(centerYAnchor));
    r89 = DYMsg(r76, @selector(centerYAnchor));
    r90 = DYMsg(r88, @selector(constraintEqualToAnchor:), r89);
    r91 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(widthAnchor));
    r92 = DYMsg(r76, @selector(widthAnchor));
    r93 = DYMsg(r91, @selector(constraintLessThanOrEqualToAnchor:constant:), r92, 4);
    r94 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(heightAnchor));
    r95 = DYMsg(r76, @selector(heightAnchor));
    r96 = DYMsg(r94, @selector(constraintLessThanOrEqualToAnchor:constant:), r95, 4);
    r97 = DYMsg(r70, @selector(leadingAnchor));
    r98 = DYMsg(r77, @selector(leadingAnchor));
    r99 = DYMsg(r97, @selector(constraintEqualToAnchor:constant:), r98, 4);
    r100 = DYMsg(r70, @selector(trailingAnchor));
    r101 = DYMsg(r77, @selector(trailingAnchor));
    r102 = DYMsg(r100, @selector(constraintEqualToAnchor:constant:), r101, 4);
    r103 = DYMsg(r70, @selector(topAnchor));
    r104 = DYMsg(r77, @selector(topAnchor));
    r105 = DYMsg(r103, @selector(constraintEqualToAnchor:constant:), r104, 4);
    r106 = DYMsg(r70, @selector(bottomAnchor));
    r107 = DYMsg(r77, @selector(bottomAnchor));
    r108 = DYMsg(r106, @selector(constraintEqualToAnchor:constant:), r107, 4);
    r109 = DYMsg(r70, @selector(widthAnchor));
    r110 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_card, @selector(frameLayoutGuide));
    r111 = DYMsg(r110, @selector(widthAnchor));
    r112 = DYMsg(r109, @selector(constraintEqualToAnchor:constant:), r111, 4);
    r113 = DYMsg(r15, @selector(widthAnchor));
    r114 = DYMsg(r113, @selector(constraintEqualToConstant:), r111);
    r115 = DYMsg(r15, @selector(heightAnchor));
    r116 = DYMsg(r115, @selector(constraintEqualToConstant:), r111);
    r117 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_title, @selector(widthAnchor));
    r118 = DYMsg(r70, @selector(widthAnchor));
    r119 = DYMsg(r117, @selector(constraintEqualToAnchor:), r118);
    r120 = DYMsg(r48, @selector(widthAnchor));
    r121 = DYMsg(r70, @selector(widthAnchor));
    r122 = DYMsg(r120, @selector(constraintEqualToAnchor:), r121);
    r123 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_saveButton, @selector(widthAnchor));
    r124 = DYMsg(r70, @selector(widthAnchor));
    r125 = DYMsg(r123, @selector(constraintEqualToAnchor:), r124);
    r126 = DYMsg(((DY778CredentialCard *)(id)DYVal(r1))->_saveButton, @selector(heightAnchor));
    r127 = DYMsg(r126, @selector(constraintGreaterThanOrEqualToConstant:), r124);
    r128 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x188, 17);
    r129 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r128);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2152c8;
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
    r1 = DYMsg(showIn, @selector(endEditing:), 1);
    r2 = DYMsg(self, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r3 = DYMsg(showIn, @selector(addSubview:), self);
    r4 = DYMsg(self, @selector(leadingAnchor));
    r5 = DYMsg(showIn, @selector(leadingAnchor));
    r6 = DYMsg(r4, @selector(constraintEqualToAnchor:), r5);
    r7 = DYMsg(self, @selector(trailingAnchor));
    r8 = DYMsg(showIn, @selector(trailingAnchor));
    r9 = DYMsg(r7, @selector(constraintEqualToAnchor:), r8);
    r10 = DYMsg(self, @selector(topAnchor));
    r11 = DYMsg(showIn, @selector(topAnchor));
    r12 = DYMsg(r10, @selector(constraintEqualToAnchor:), r11);
    r13 = DYMsg(self, @selector(bottomAnchor));
    r14 = DYMsg(showIn, @selector(bottomAnchor));
    r15 = DYMsg(r13, @selector(constraintEqualToAnchor:), r14);
    r16 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 4);
    r17 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r16);
    r18 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r4, v30, r16, 4);
    if ((r18 & 1)) goto label_0x215504;
    r19 = DYCallSDK(CGAffineTransformMakeScale, r18, v30, r16, 4);
    r20 = DYMsg(self->_card, @selector(setTransform:), &local_0x50);
    r21 = DYMsg(self, @selector(setAlpha:), 0.0);
    r22 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x28, 4);
    r23 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"strokeEnd");
    r24 = DYMsg(r23, @selector(setFromValue:), 0x801540);
    r25 = DYMsg(r23, @selector(setToValue:), @(9007199261256542));
    r26 = DYMsg(r23, @selector(setDuration:), @(9007199261256542));
    r27 = DYMsg(self->_check, @selector(addAnimation:forKey:), r23, @"draw");

label_0x215504: ;
    r28 = DYMsg(objc_getClass("UINotificationFeedbackGenerator"), @selector(new));
    r29 = DYMsg(r28, @selector(notificationOccurred:), 0);
    r30 = DYCallSDK(UIAccessibilityPostNotification, DYVal(UIAccessibilityScreenChangedNotification), self->_title, 0);
    if (stack_chk_guard != 0) goto label_0x215548;
    return;

label_0x215548: ;
    return;
}

// [0x21554c..0x2155b8]
- (void)save {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(saveButton));
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x2155a4;
    r3 = DYMsg(self, @selector(confirm));
    if (!r3) goto label_0x2155b0;
    r4 = DYMsg(self, @selector(confirm));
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


@end
