// ============================================================================
//  DY778LAJumpPrompt.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAJumpPrompt : UIView
//  Layout    : Binary Class @ 0x885458 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 19 methods, 5 helper/hook funcs
//  Class Refs: DAITheme, DY778LAPillButton, NSArray, NSLayoutConstraint, UIActivityIndicatorView, UIButton, UIColor, UIFont (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2c15b8..0x2c15dc]
DYVal hook_or_fn_0x2c15b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(finishClose));
    return *(arg0 + 0x20);
}

// [0x2c2334..0x2c236c]
DYVal hook_or_fn_0x2c2334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(card));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x2c236c..0x2c24b0] // Refs: DAITheme, NSArray, NSLayoutConstraint, UIColor
DYVal hook_or_fn_0x2c236c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    r2 = DYMsg(r1, @selector(setContentMode:), 2);
    r3 = DYMsg(r1, @selector(layer));
    r4 = DYMsg(r3, @selector(setCornerRadius:), 0.5);
    r5 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r7 = DYMsg(r1, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r9 = DYMsg(r1, @selector(setTintColor:), r8);
    r10 = DYMsg(r1, @selector(widthAnchor));
    r11 = DYMsg(r10, @selector(constraintEqualToConstant:), r8);
    r12 = DYMsg(r1, @selector(heightAnchor));
    r13 = DYMsg(r12, @selector(constraintEqualToConstant:), r8);
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r15 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r14);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2c24ac;
    return r1;

label_0x2c24ac: ;
    return (DYVal)DYVal();
}

// [0x2c24b0..0x2c24e4]
DYVal hook_or_fn_0x2c24b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2a18cc(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    return ((r2 == 0) ? DYVal(0 ) : DYVal(r1));
}

// [0x2c24e4..0x2c280c] // Refs: DAITheme, DY778LAPillButton, UIColor, UIFont
DYVal hook_or_fn_0x2c24e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal v0, v2, v3, v4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("DY778LAPillButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r2 = DYMsg(arg0, @selector(length));
    r3 = DYMsg(r1, @selector(setRoundIcon:), (r2 == 0));
    r4 = DYMsg(r1, @selector(roundIcon));
    r5 = DYMsg(r1, @selector(widthAnchor));
    if (!r4) goto label_0x2c2568;
    r6 = DYMsg(r5, @selector(constraintEqualToConstant:), (r2 == 0));
    goto label_0x2c2574;

label_0x2c2568: ;
    r7 = DYMsg(v0, @selector(constraintGreaterThanOrEqualToConstant:), v2);
    r8 = DYMsg(r1, @selector(setHitWidth:), r7);
    r9 = DYMsg(r1, @selector(heightAnchor));
    r10 = DYMsg(r9, @selector(constraintGreaterThanOrEqualToConstant:), r7);
    r11 = DYMsg(r1, @selector(setHitHeight:), r10);
    r12 = DYMsg(r1, @selector(hitWidth));
    r13 = DYMsg(r12, @selector(setActive:), 1);
    r14 = DYMsg(r1, @selector(hitHeight));
    r15 = DYMsg(r14, @selector(setActive:), 1);
    r16 = DYMsg(r1, @selector(setContentHuggingPriority:forAxis:), 0, v3);
    r17 = DYMsg(objc_getClass("UIView"), @selector(new));
    r18 = DYMsg(r1, @selector(setFill:), r17);
    r19 = DYMsg(r1, @selector(fill));
    r20 = DYMsg(r19, @selector(setUserInteractionEnabled:), 0);
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r22 = DYMsg(r21, @selector(colorWithAlphaComponent:), 0);
    r23 = DYMsg(r1, @selector(fill));
    r24 = DYMsg(r23, @selector(setBackgroundColor:), r22);
    r25 = DYMsg(r1, @selector(fill));
    r26 = DYMsg(r1, @selector(insertSubview:atIndex:), r25, 0);
    r27 = DYMsg(arg0, @selector(length));
    r28 = DYMsg(arg0, @selector(length));
    r29 = DYMsg(r1, @selector(setContentEdgeInsets:), r25);
    r30 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r31 = DYMsg(r1, @selector(setTintColor:), r30);
    r32 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r30, 0);
    r33 = DYMsg(r1, @selector(titleLabel));
    r34 = DYMsg(r33, @selector(setFont:), r32);
    r35 = DYMsg(r1, @selector(setTitle:forState:), arg0, 0);
    r36 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r37 = DYMsg(r1, @selector(setTitleColor:forState:), r36, 0);
    r38 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r39 = DYMsg(r1, @selector(setTitleColor:forState:), r38, 2);
    r40 = DYMsg(arg1, @selector(length));
    if (!r40) goto label_0x2c27a0;
    r41 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, 2);
    r42 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), arg1, r41);
    r43 = DYMsg(r1, @selector(setImage:forState:), r42, 0);
    r44 = DYMsg(arg1, @selector(length));
    if (!r44) goto label_0x2c27c8;
    r45 = DYMsg(arg0, @selector(length));
    if (!r45) goto label_0x2c27c8;
    r46 = DYMsg(r1, @selector(setTitleEdgeInsets:), r42);

label_0x2c27c8: ;
    r47 = DYMsg(r1, @selector(setAccessibilityLabel:), ((arg2 == 0) ? DYVal(arg0 ) : DYVal(arg2)));
    r48 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), arg3, v4, 64);
    r49 = DYMsg(r1, @selector(setContentCompressionResistancePriority:forAxis:), 0, v4);
    return r1;

label_0x2c2574: ;
label_0x2c27a0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAJumpPrompt

@implementation DY778LAJumpPrompt

// [0x2c15dc..0x2c1f3c]
- (id)initWithAnchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106;
    DYVal local_0x178;
    DYVal stack_chk_guard, v29, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAJumpPrompt")), @selector(initWithFrame:), CGRectMake(anchor, d1, d2, d3));
    if (!r1) goto label_0x2c1f1c;
    r2 = DYMsg(r1, @selector(setAccessibilityViewIsModal:), 1);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r6 = DYMsg(r5, @selector(setIsAccessibilityElement:), 0);
    r7 = DYMsg(r5, @selector(addTarget:action:forControlEvents:), r1, @selector(tapCancel), 64);
    r8 = hook_or_fn_0x2c021c(r5, r1, r1, @selector(tapCancel));
    r9 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    r10 = DYMsg(r9, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r12 = DYMsg(r9, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(r9, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerRadius:), 24);
    r15 = DYMsg(r9, @selector(layer));
    r16 = DYMsg(r15, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r17 = DYMsg(r9, @selector(setContentInsetAdjustmentBehavior:), 2);
    r18 = DYMsg(r1, @selector(addSubview:), r9);
    r19 = DYMsg(r1, @selector(setCard:), r9);
    r20 = hook_or_fn_0x2c236c(r19, r1, r9, @selector(tapCancel));
    r21 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r22 = hook_or_fn_0x2a1970(r21, r1, @"avatarURLs", @selector(tapCancel));
    r23 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"key");
    r24 = hook_or_fn_0x214234(r20, r22, r23, @selector(tapCancel));
    r25 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r26 = hook_or_fn_0x2bf874(r25, 0, r23, @selector(tapCancel));
    r27 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"name");
    r28 = hook_or_fn_0x2c24b0(r27, 0, @"name", @selector(tapCancel));
    r29 = DYMsg(r26, @selector(setText:), ((r28 == 0) ? DYVal(@"这位主播" ) : DYVal(r28)));
    r30 = DYMsg(r26, @selector(setNumberOfLines:), 2);
    r31 = DYMsg(r26, @selector(setTextAlignment:), 1);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r33 = hook_or_fn_0x2bf874(r32, 0, 1, @selector(tapCancel));
    ((DY778LAJumpPrompt *)(id)DYVal(r1))->_message = r33;
    r34 = DYMsg(((DY778LAJumpPrompt *)(id)DYVal(r1))->_message, @selector(setNumberOfLines:), 0);
    r35 = DYMsg(((DY778LAJumpPrompt *)(id)DYVal(r1))->_message, @selector(setTextAlignment:), 1);
    r36 = hook_or_fn_0x2c24e4(@"取消", 0, 0, r1);
    r37 = hook_or_fn_0x2c24e4(@"一键跳转", 0, 0, r1);
    ((DY778LAJumpPrompt *)(id)DYVal(r1))->_jump = r37;
    r38 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r39 = DYMsg(((DY778LAJumpPrompt *)(id)DYVal(r1))->_jump, @selector(fill));
    r40 = DYMsg(r39, @selector(setBackgroundColor:), r38);
    r41 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r42 = DYMsg(((DY778LAJumpPrompt *)(id)DYVal(r1))->_jump, @selector(setTitleColor:forState:), r41, 0);
    r43 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 2);
    r44 = hook_or_fn_0x2bf950(r43, 0, (v29 - 0x80), 2);
    r45 = DYMsg(r44, @selector(setDistribution:), 1);
    r46 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 100);
    ((DY778LAJumpPrompt *)(id)DYVal(r1))->_spinner = r46;
    r47 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r48 = DYMsg(((DY778LAJumpPrompt *)(id)DYVal(r1))->_spinner, @selector(setColor:), r47);
    r49 = DYMsg(((DY778LAJumpPrompt *)(id)DYVal(r1))->_spinner, @selector(setHidesWhenStopped:), 1);
    r50 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 5);
    r51 = hook_or_fn_0x2bf950(r50, 1, (v29 - 0xa8), 5);
    r52 = DYMsg(r51, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r53 = DYMsg(r51, @selector(setAlignment:), 3);
    r54 = DYMsg(r9, @selector(addSubview:), r51);
    r55 = DYMsg(r1, @selector(safeAreaLayoutGuide));
    r56 = DYMsg(r9, @selector(widthAnchor));
    r57 = DYMsg(r56, @selector(constraintEqualToConstant:), r51);
    r58 = DYMsg(r57, @selector(setPriority:), r51);
    r59 = DYMsg(r9, @selector(heightAnchor));
    r60 = DYMsg(r51, @selector(heightAnchor));
    r61 = DYMsg(r59, @selector(constraintEqualToAnchor:constant:), r60, 5);
    r62 = DYMsg(r61, @selector(setPriority:), r60);
    r63 = DYMsg(r9, @selector(widthAnchor));
    r64 = DYMsg(r55, @selector(widthAnchor));
    r65 = DYMsg(r63, @selector(constraintLessThanOrEqualToAnchor:constant:), r64, 5);
    r66 = DYMsg(r9, @selector(heightAnchor));
    r67 = DYMsg(r55, @selector(heightAnchor));
    r68 = DYMsg(r66, @selector(constraintLessThanOrEqualToAnchor:constant:), r67, 5);
    r69 = DYMsg(r9, @selector(centerXAnchor));
    r70 = DYMsg(r55, @selector(centerXAnchor));
    r71 = DYMsg(r69, @selector(constraintEqualToAnchor:), r70);
    r72 = DYMsg(r9, @selector(centerYAnchor));
    r73 = DYMsg(r55, @selector(centerYAnchor));
    r74 = DYMsg(r72, @selector(constraintEqualToAnchor:), r73);
    r75 = DYMsg(r51, @selector(leadingAnchor));
    r76 = DYMsg(r9, @selector(contentLayoutGuide));
    r77 = DYMsg(r76, @selector(leadingAnchor));
    r78 = DYMsg(r75, @selector(constraintEqualToAnchor:constant:), r77, 5);
    r79 = DYMsg(r51, @selector(trailingAnchor));
    r80 = DYMsg(r9, @selector(contentLayoutGuide));
    r81 = DYMsg(r80, @selector(trailingAnchor));
    r82 = DYMsg(r79, @selector(constraintEqualToAnchor:constant:), r81, 5);
    r83 = DYMsg(r51, @selector(topAnchor));
    r84 = DYMsg(r9, @selector(contentLayoutGuide));
    r85 = DYMsg(r84, @selector(topAnchor));
    r86 = DYMsg(r83, @selector(constraintEqualToAnchor:constant:), r85, 5);
    r87 = DYMsg(r51, @selector(bottomAnchor));
    r88 = DYMsg(r9, @selector(contentLayoutGuide));
    r89 = DYMsg(r88, @selector(bottomAnchor));
    r90 = DYMsg(r87, @selector(constraintEqualToAnchor:constant:), r89, 5);
    r91 = DYMsg(r51, @selector(widthAnchor));
    r92 = DYMsg(r9, @selector(frameLayoutGuide));
    r93 = DYMsg(r92, @selector(widthAnchor));
    r94 = DYMsg(r91, @selector(constraintEqualToAnchor:constant:), r93, 5);
    r95 = DYMsg(r44, @selector(widthAnchor));
    r96 = DYMsg(r51, @selector(widthAnchor));
    r97 = DYMsg(r95, @selector(constraintEqualToAnchor:), r96);
    r98 = DYMsg(((DY778LAJumpPrompt *)(id)DYVal(r1))->_message, @selector(widthAnchor));
    r99 = DYMsg(r51, @selector(widthAnchor));
    r100 = DYMsg(r98, @selector(constraintEqualToAnchor:), r99);
    r101 = DYMsg(r26, @selector(widthAnchor));
    r102 = DYMsg(r51, @selector(widthAnchor));
    r103 = DYMsg(r101, @selector(constraintEqualToAnchor:), r102);
    r104 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x178, 14);
    r105 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r104);
    r106 = DYMsg(r1, @selector(setMessage:canJump:), @"要进入这位主播的直播间吗？", 1);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2c1f38;
    return r1;

label_0x2c1f38: ;

label_0x2c1f1c: ;
    return (id)DYVal();
}

// [0x2c1f3c..0x2c2014]
- (void)showIn:(id)showIn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = hook_or_fn_0x2c021c(self, showIn, showIn);
    r2 = DYMsg(showIn, @selector(layoutIfNeeded));
    r3 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, showIn, showIn, showIn);
    if ((r3 & 1)) goto label_0x2c1fdc;
    r4 = DYMsg(self, @selector(setAlpha:), 0.0);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r4, showIn, showIn);
    r6 = DYMsg(self, @selector(card));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x30);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);

label_0x2c1fdc: ;
    r9 = DYMsg(self, @selector(message));
    r10 = DYCallSDK(UIAccessibilityPostNotification, DYVal(UIAccessibilityScreenChangedNotification), r9);
    return;
}

// [0x2c2014..0x2c211c]
- (void)setMessage:(id)message canJump:(BOOL)canJump {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(message));
    r2 = hook_or_fn_0x2bf78c(r1, message, message, canJump);
    r3 = DYMsg(self, @selector(jump));
    r4 = DYMsg(r3, @selector(setEnabled:), canJump);
    r5 = DYMsg(self, @selector(jump));
    r6 = DYMsg(r5, @selector(setAlpha:), 0.55);
    if (!(canJump & 1)) goto label_0x2c20b4;
    r7 = DYMsg(self, @selector(spinner));
    r8 = DYMsg(r7, @selector(setHidden:), 1);
    goto label_0x2c20f8;

label_0x2c20b4: ;
    r9 = DYMsg(message, @selector(hasPrefix:), @"正在");
    r10 = DYMsg(self, @selector(spinner));
    r11 = DYMsg(r10, @selector(setHidden:), r7);
    if ((r7 & 1)) goto label_0x2c20f8;
    r12 = DYMsg(self, @selector(spinner));
    r13 = DYMsg(r12, @selector(startAnimating));
    goto label_0x2c210c;

label_0x2c20f8: ;
    r14 = DYMsg(r12, @selector(spinner));
    r15 = DYMsg(r14, @selector(stopAnimating));
    return;

label_0x2c210c: ;
    return;
}

// [0x2c211c..0x2c2168]
- (void)tapCancel {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(cancel));
    if (!r1) goto label_0x2c2160;
    r2 = DYMsg(self, @selector(cancel));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x2c2160: ;
    return;
}

// [0x2c2168..0x2c21d4]
- (void)tapJump {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(jump));
    r2 = DYMsg(r1, @selector(isEnabled));
    if (!r2) goto label_0x2c21c0;
    r3 = DYMsg(self, @selector(confirm));
    if (!r3) goto label_0x2c21cc;
    r4 = DYMsg(self, @selector(confirm));
    (r4[0x10])(r4, _cmd);
    return;

label_0x2c21c0: ;
    return;

label_0x2c21cc: ;
    return;
}

// [0x2c21d4..0x2c21ec]
- (BOOL)accessibilityPerformEscape {
    DYVal r1;
    r1 = DYMsg(self, @selector(tapCancel));
    return 1;
}

// [0x2c21ec..0x2c21f8]
- (id /* block */)confirm {
    return self->_confirm;
}

// [0x2c21f8..0x2c2204]
- (void)setConfirm:(id /* block */)confirm {
    self->_confirm = confirm;
    return;
}

// [0x2c2204..0x2c2210]
- (id /* block */)cancel {
    return self->_cancel;
}

// [0x2c2210..0x2c221c]
- (void)setCancel:(id /* block */)cancel {
    self->_cancel = cancel;
    return;
}

// [0x2c221c..0x2c2228]
- (id)message {
    return self->_message;
}

// [0x2c2228..0x2c2254]
- (void)setMessage:(id)message {
    self->_message = message;
    return;
}

// [0x2c2254..0x2c2260]
- (id)jump {
    return self->_jump;
}

// [0x2c2260..0x2c228c]
- (void)setJump:(id)jump {
    self->_jump = jump;
    return;
}

// [0x2c228c..0x2c2298]
- (id)card {
    return self->_card;
}

// [0x2c2298..0x2c22c4]
- (void)setCard:(id)card {
    self->_card = card;
    return;
}

// [0x2c22c4..0x2c22d0]
- (id)spinner {
    return self->_spinner;
}

// [0x2c22d0..0x2c22fc]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}


@end
