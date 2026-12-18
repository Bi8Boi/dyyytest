// ============================================================================
//  DY778SLPanel.mm
//  Subsystem : DY778 / SmartLive
//  Hierarchy : DY778SLPanel : UIViewController
//  Layout    : Binary Class @ 0x886dd0 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 24 methods, 3 helper/hook funcs
//  Class Refs: DAITheme, NSArray, NSLayoutConstraint, NSNumber, UIButton, UIColor, UIFont, UIFontMetrics (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x360ae8..0x360b24] // Refs: NSNumber
DYVal hook_or_fn_0x360ae8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x360b10;
    r3 = DYMsg(arg0, @selector(boolValue));
    goto label_0x360b14;

label_0x360b10: ;
    return 0;

label_0x360b14: ;
    return (DYVal)DYVal();
}

// [0x361f20..0x361f94] // Refs: UIFont, UILabel
DYVal hook_or_fn_0x361f20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r2 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), arg0);
    r3 = DYMsg(r1, @selector(setFont:), r2);
    r4 = DYMsg(r1, @selector(setNumberOfLines:), 0);
    r5 = DYMsg(r1, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r6 = DYMsg(r1, @selector(setTextColor:), arg1);
    return r1;
}

// [0x361f94..0x362324] // Refs: NSArray, NSLayoutConstraint, UIImage, UIImageView
DYVal hook_or_fn_0x361f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x98;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(objc_getClass("UIView"), @selector(new));
    r2 = DYMsg(arg2, @selector(colorWithAlphaComponent:), arg2);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 14);
    r6 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), arg1);
    r7 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r6);
    r8 = DYMsg(r7, @selector(setTintColor:), arg2);
    r9 = DYMsg(r7, @selector(setContentMode:), 1);
    r10 = DYMsg(r7, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r11 = DYMsg(arg0, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r12 = DYMsg(r1, @selector(addSubview:), r7);
    r13 = DYMsg(r1, @selector(addSubview:), arg0);
    r14 = DYMsg(r7, @selector(leadingAnchor));
    r15 = DYMsg(r1, @selector(leadingAnchor));
    r16 = DYMsg(r14, @selector(constraintEqualToAnchor:constant:), r15, v30);
    r17 = DYMsg(r7, @selector(topAnchor));
    r18 = DYMsg(r1, @selector(topAnchor));
    r19 = DYMsg(r17, @selector(constraintEqualToAnchor:constant:), r18, v30);
    r20 = DYMsg(r7, @selector(widthAnchor));
    r21 = DYMsg(r20, @selector(constraintEqualToConstant:), r18);
    r22 = DYMsg(r7, @selector(heightAnchor));
    r23 = DYMsg(r22, @selector(constraintEqualToConstant:), r18);
    r24 = DYMsg(arg0, @selector(leadingAnchor));
    r25 = DYMsg(r7, @selector(trailingAnchor));
    r26 = DYMsg(r24, @selector(constraintEqualToAnchor:constant:), r25, v30);
    r27 = DYMsg(arg0, @selector(trailingAnchor));
    r28 = DYMsg(r1, @selector(trailingAnchor));
    r29 = DYMsg(r27, @selector(constraintEqualToAnchor:constant:), r28, v30);
    r30 = DYMsg(arg0, @selector(topAnchor));
    r31 = DYMsg(r1, @selector(topAnchor));
    r32 = DYMsg(r30, @selector(constraintEqualToAnchor:constant:), r31, v30);
    r33 = DYMsg(arg0, @selector(bottomAnchor));
    r34 = DYMsg(r1, @selector(bottomAnchor));
    r35 = DYMsg(r33, @selector(constraintEqualToAnchor:constant:), r34, v30);
    r36 = DYMsg(r1, @selector(heightAnchor));
    r37 = DYMsg(r36, @selector(constraintGreaterThanOrEqualToConstant:), r34);
    r38 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x98, 9);
    r39 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r38);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x362320;
    return r1;

label_0x362320: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778SLPanel

@implementation DY778SLPanel

// [0x360b24..0x3618e8]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161;
    DYVal local_0x240, local_0x298, local_0x340;
    DYVal stack_chk_guard, v29, v3, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLPanel")), @selector(viewDidLoad));
    r2 = hook_or_fn_0x192208(r1, @selector(viewDidLoad));
    r3 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r2, v3);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(self, @selector(view));
    r8 = DYMsg(r7, @selector(setAccessibilityViewIsModal:), 1);
    r9 = DYMsg(objc_getClass("UIView"), @selector(new));
    r10 = DYMsg(r9, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r12 = DYMsg(r9, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(r9, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerRadius:), 24);
    r15 = DYMsg(r9, @selector(layer));
    r16 = DYMsg(r15, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r17 = DYMsg(r9, @selector(setClipsToBounds:), 1);
    r18 = DYMsg(self, @selector(view));
    r19 = DYMsg(r18, @selector(addSubview:), r9);
    r20 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    r21 = DYMsg(r20, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r22 = DYMsg(r20, @selector(setAlwaysBounceVertical:), 0);
    r23 = DYMsg(r9, @selector(addSubview:), r20);
    r24 = DYMsg(objc_getClass("UIStackView"), @selector(new));
    r25 = DYMsg(r24, @selector(setAxis:), 1);
    r26 = DYMsg(r24, @selector(setSpacing:), 1);
    r27 = DYMsg(r24, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r28 = DYMsg(r20, @selector(addSubview:), r24);
    r29 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r30 = hook_or_fn_0x361f20(DYVal(UIFontTextStyleSubheadline), r29, r24);
    self->_roomLabel = r30;
    r31 = DYMsg(self->_roomLabel, @selector(setTextAlignment:), 1);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r33 = hook_or_fn_0x361f20(DYVal(UIFontTextStyleHeadline), r32, 1);
    self->_prizeLabel = r33;
    r34 = DYMsg(self->_prizeLabel, @selector(setTextAlignment:), 1);
    r35 = DYMsg(self->_prizeLabel, @selector(accessibilityTraits));
    r36 = DYMsg(self->_prizeLabel, @selector(setAccessibilityTraits:), 1);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(systemOrangeColor));
    r38 = hook_or_fn_0x361f20(DYVal(UIFontTextStyleSubheadline), r37, 1);
    self->_infoLabel = r38;
    r39 = DYMsg(self->_infoLabel, @selector(setTextAlignment:), 1);
    r40 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r41 = hook_or_fn_0x361f20(DYVal(UIFontTextStyleTitle3), r40, 1);
    self->_clockLabel = r41;
    r42 = DYMsg(self->_clockLabel, @selector(setTextAlignment:), 1);
    r43 = DYMsg(objc_getClass("UIFontMetrics"), @selector(metricsForTextStyle:), DYVal(UIFontTextStyleTitle3));
    r44 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), DYVal(UIFontTextStyleTitle3), v3);
    r45 = DYMsg(r43, @selector(scaledFontForFont:maximumPointSize:), r44, v3);
    r46 = DYMsg(self->_clockLabel, @selector(setFont:), r45);
    r47 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x340, 4);
    r48 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, (v29 - 0xf0), 16);
    if (!r48) goto label_0x360ea8;

label_0x360e6c: ;

label_0x360e70: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x360e80;
    r49 = DYCallSDK(objc_enumerationMutation, r47);

label_0x360e80: ;
    r50 = DYMsg(r24, @selector(addArrangedSubview:), v8[0]);
    if ((0 + 1) < r48) goto label_0x360e70;
    r51 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, (v29 - 0xf0), 16);
    if (r51) goto label_0x360e6c;
    r52 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r53 = hook_or_fn_0x361f20(DYVal(UIFontTextStyleCaption1), r52, &local_0x240, (v29 - 0xf0));
    r54 = DYMsg(r53, @selector(setText:), @"参与条件");
    r55 = DYMsg(r53, @selector(accessibilityTraits));
    r56 = DYMsg(r53, @selector(setAccessibilityTraits:), @"参与条件");
    r57 = DYMsg(r24, @selector(addArrangedSubview:), r53);
    r58 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r59 = hook_or_fn_0x361f20(DYVal(UIFontTextStyleSubheadline), r58, r53, (v29 - 0xf0));
    self->_conditionsLabel = r59;
    r60 = DYMsg(objc_getClass("UIColor"), @selector(systemBlueColor));
    r61 = hook_or_fn_0x361f94(self->_conditionsLabel, @"text.bubble", r60, (v29 - 0xf0));
    r62 = DYMsg(r24, @selector(addArrangedSubview:), r61);
    r63 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r64 = hook_or_fn_0x361f20(DYVal(UIFontTextStyleSubheadline), r63, r61, (v29 - 0xf0));
    self->_stateLabel = r64;
    r65 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r66 = hook_or_fn_0x361f94(self->_stateLabel, @"clock", r65, (v29 - 0xf0));
    r67 = DYMsg(r66, @selector(subviews));
    r68 = DYMsg(r67, @selector(firstObject));
    self->_stateIcon = r68;
    r69 = DYMsg(r24, @selector(addArrangedSubview:), r66);
    r70 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r71 = hook_or_fn_0x361f20(DYVal(UIFontTextStyleFootnote), r70, r66, (v29 - 0xf0));
    r72 = DYMsg(r71, @selector(setText:), @"关闭弹窗不影响自动参与。报名确认不代表中奖，开奖与领取请点按直播间原有福袋入口查看。");
    r73 = DYMsg(r24, @selector(addArrangedSubview:), r71);
    r74 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r75 = DYMsg(r74, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r76 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"xmark.circle.fill");
    r77 = DYMsg(r74, @selector(setImage:forState:), r76, 0);
    r78 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r79 = DYMsg(r74, @selector(setTintColor:), r78);
    r80 = DYMsg(r74, @selector(setAccessibilityLabel:), @"关闭超级福袋助手");
    r81 = DYMsg(r74, @selector(addTarget:action:forControlEvents:), self, @selector(close), 64);
    r82 = DYMsg(r9, @selector(addSubview:), r74);
    r83 = DYMsg(r9, @selector(widthAnchor));
    r84 = DYMsg(r83, @selector(constraintEqualToConstant:), r74);
    r85 = DYMsg(r84, @selector(setPriority:), r74);
    r86 = DYMsg(r20, @selector(heightAnchor));
    r87 = DYMsg(r24, @selector(heightAnchor));
    r88 = DYMsg(r86, @selector(constraintEqualToAnchor:), r87);
    r89 = DYMsg(r88, @selector(setPriority:), r87);
    r90 = DYMsg(r9, @selector(widthAnchor));
    r91 = DYMsg(self, @selector(view));
    r92 = DYMsg(r91, @selector(safeAreaLayoutGuide));
    r93 = DYMsg(r92, @selector(widthAnchor));
    r94 = DYMsg(r90, @selector(constraintLessThanOrEqualToAnchor:constant:), r93, @selector(close));
    r95 = DYMsg(r9, @selector(centerXAnchor));
    r96 = DYMsg(self, @selector(view));
    r97 = DYMsg(r96, @selector(safeAreaLayoutGuide));
    r98 = DYMsg(r97, @selector(centerXAnchor));
    r99 = DYMsg(r95, @selector(constraintEqualToAnchor:), r98);
    r100 = DYMsg(r9, @selector(centerYAnchor));
    r101 = DYMsg(self, @selector(view));
    r102 = DYMsg(r101, @selector(safeAreaLayoutGuide));
    r103 = DYMsg(r102, @selector(centerYAnchor));
    r104 = DYMsg(r100, @selector(constraintEqualToAnchor:), r103);
    r105 = DYMsg(r9, @selector(topAnchor));
    r106 = DYMsg(self, @selector(view));
    r107 = DYMsg(r106, @selector(safeAreaLayoutGuide));
    r108 = DYMsg(r107, @selector(topAnchor));
    r109 = DYMsg(r105, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r108, @selector(close));
    r110 = DYMsg(r9, @selector(bottomAnchor));
    r111 = DYMsg(self, @selector(view));
    r112 = DYMsg(r111, @selector(safeAreaLayoutGuide));
    r113 = DYMsg(r112, @selector(bottomAnchor));
    r114 = DYMsg(r110, @selector(constraintLessThanOrEqualToAnchor:constant:), r113, @selector(close));
    r115 = DYMsg(r20, @selector(topAnchor));
    r116 = DYMsg(r9, @selector(topAnchor));
    r117 = DYMsg(r115, @selector(constraintEqualToAnchor:constant:), r116, @selector(close));
    r118 = DYMsg(r20, @selector(leadingAnchor));
    r119 = DYMsg(r9, @selector(leadingAnchor));
    r120 = DYMsg(r118, @selector(constraintEqualToAnchor:constant:), r119, @selector(close));
    r121 = DYMsg(r20, @selector(trailingAnchor));
    r122 = DYMsg(r9, @selector(trailingAnchor));
    r123 = DYMsg(r121, @selector(constraintEqualToAnchor:constant:), r122, @selector(close));
    r124 = DYMsg(r20, @selector(heightAnchor));
    r125 = DYMsg(r124, @selector(constraintGreaterThanOrEqualToConstant:), r122);
    r126 = DYMsg(r24, @selector(topAnchor));
    r127 = DYMsg(r20, @selector(contentLayoutGuide));
    r128 = DYMsg(r127, @selector(topAnchor));
    r129 = DYMsg(r126, @selector(constraintEqualToAnchor:), r128);
    r130 = DYMsg(r24, @selector(bottomAnchor));
    r131 = DYMsg(r20, @selector(contentLayoutGuide));
    r132 = DYMsg(r131, @selector(bottomAnchor));
    r133 = DYMsg(r130, @selector(constraintEqualToAnchor:), r132);
    r134 = DYMsg(r24, @selector(leadingAnchor));
    r135 = DYMsg(r20, @selector(contentLayoutGuide));
    r136 = DYMsg(r135, @selector(leadingAnchor));
    r137 = DYMsg(r134, @selector(constraintEqualToAnchor:), r136);
    r138 = DYMsg(r24, @selector(trailingAnchor));
    r139 = DYMsg(r20, @selector(contentLayoutGuide));
    r140 = DYMsg(r139, @selector(trailingAnchor));
    r141 = DYMsg(r138, @selector(constraintEqualToAnchor:), r140);
    r142 = DYMsg(r24, @selector(widthAnchor));
    r143 = DYMsg(r20, @selector(frameLayoutGuide));
    r144 = DYMsg(r143, @selector(widthAnchor));
    r145 = DYMsg(r142, @selector(constraintEqualToAnchor:), r144);
    r146 = DYMsg(r20, @selector(bottomAnchor));
    r147 = DYMsg(r9, @selector(bottomAnchor));
    r148 = DYMsg(r146, @selector(constraintEqualToAnchor:constant:), r147, @selector(close));
    r149 = DYMsg(r74, @selector(topAnchor));
    r150 = DYMsg(r9, @selector(topAnchor));
    r151 = DYMsg(r149, @selector(constraintEqualToAnchor:constant:), r150, @selector(close));
    r152 = DYMsg(r74, @selector(leadingAnchor));
    r153 = DYMsg(r9, @selector(leadingAnchor));
    r154 = DYMsg(r152, @selector(constraintEqualToAnchor:constant:), r153, @selector(close));
    r155 = DYMsg(r74, @selector(widthAnchor));
    r156 = DYMsg(r155, @selector(constraintEqualToConstant:), r153);
    r157 = DYMsg(r74, @selector(heightAnchor));
    r158 = DYMsg(r157, @selector(constraintEqualToConstant:), r153);
    r159 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x298, 21);
    r160 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r159);
    r161 = DYMsg(self, @selector(refresh));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3618e4;
    return;

label_0x3618e4: ;

label_0x360ea8: ;
    return;
}

// [0x3618e8..0x36192c]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLPanel")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYCallSDK(UIAccessibilityPostNotification, DYVal(UIAccessibilityScreenChangedNotification), self->_prizeLabel, viewDidAppear);
    return;
}

// [0x36192c..0x36199c]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLPanel")), @selector(viewDidDisappear:), viewDidDisappear);
    r2 = DYMsg(self, @selector(presentingViewController));
    if (r2) goto label_0x361990;
    r3 = DYMsg(self, @selector(dismissed));
    if (!r3) goto label_0x361994;
    r4 = DYMsg(self, @selector(dismissed));
    (r4[0x10])(r4, @selector(viewDidDisappear:), viewDidDisappear);
    return;

label_0x361994: ;
    return;

label_0x361990: ;
    return;
}

// [0x36199c..0x3619a0]
- (void)close {
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x3619a0..0x361d20]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v30;
    r1 = DYMsg(self, @selector(isViewLoaded));
    if (!r1) goto label_0x361a00;
    r2 = DYMsg(self, @selector(snapshotProvider));
    if (!r2) goto label_0x361a08;
    r3 = DYMsg(self, @selector(snapshotProvider));
    r4 = (r3[0x10])(r3, v30);
    goto label_0x361a0c;

label_0x361a00: ;
    return;

label_0x361a08: ;
    r5 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"snapshot");
    r6 = hook_or_fn_0x360394(((r5 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r5)), @"snapshot");
    r7 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"roomTitle");
    r8 = DYMsg(self->_roomLabel, @selector(setText:), ((r7 == 0) ? DYVal(@"当前直播间" ) : DYVal(r7)));
    r9 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"title");
    r10 = DYMsg(self->_prizeLabel, @selector(setText:), r9);
    r11 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"information");
    r12 = DYMsg(r11, @selector(componentsJoinedByString:), @" · ");
    r13 = DYMsg(self->_infoLabel, @selector(setText:), r12);
    r14 = DYMsg(self->_infoLabel, @selector(text));
    r15 = DYMsg(r14, @selector(length));
    r16 = DYMsg(self->_infoLabel, @selector(setHidden:), (r15 == 0));
    r17 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"countdown");
    r18 = DYMsg(self->_clockLabel, @selector(setText:), r17);
    r19 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"conditions");
    r20 = DYMsg(r19, @selector(count));
    if (!r20) goto label_0x361b98;
    r21 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"conditions");
    r22 = DYMsg(r21, @selector(componentsJoinedByString:), @"\n\n");
    goto label_0x361ba0;

label_0x361b98: ;

label_0x361ba0: ;
    r23 = DYMsg(self->_conditionsLabel, @selector(setText:), @"等待本轮详情；未确认的条件不会自动处理。");
    if (!r20) goto label_0x361bbc;
    r24 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"confirmed");
    r25 = DYMsg(r24, @selector(boolValue));
    if (!(r25 & 1)) goto label_0x361bf4;
    goto label_0x361c40;

label_0x361bf4: ;
    r26 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"message");
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x361c34;
    r28 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"message");
    goto label_0x361c40;

label_0x361c34: ;

label_0x361c40: ;
    r29 = DYMsg(self->_stateLabel, @selector(setText:), @"开启助手后，将自动读取当前直播间活动。");
    if (!0) goto label_0x361c58;

label_0x361c58: ;
    if (!(r25 & 1)) goto label_0x361c80;
    r30 = DYMsg(objc_getClass("UIColor"), @selector(systemGreenColor));
    goto label_0x361ca0;
    r31 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));

label_0x361ca0: ;
    r32 = DYMsg(self->_stateLabel, @selector(setTextColor:), r31);
    r33 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"clock");
    r34 = DYMsg(self->_stateIcon, @selector(setImage:), r33);
    if (!r25) goto label_0x361cf4;
    r35 = DYMsg(objc_getClass("UIColor"), @selector(systemGreenColor));
    goto label_0x361d04;
    r36 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r37 = DYMsg(self->_stateIcon, @selector(setTintColor:), r36);
    return;

label_0x361a0c: ;
label_0x361bbc: ;
label_0x361c80: ;
label_0x361cf4: ;
label_0x361d04: ;
    return;
}

// [0x361d20..0x361d2c]
- (id /* block */)snapshotProvider {
    return self->_snapshotProvider;
}

// [0x361d2c..0x361d38]
- (void)setSnapshotProvider:(id /* block */)snapshotProvider {
    self->_snapshotProvider = snapshotProvider;
    return;
}

// [0x361d38..0x361d44]
- (id /* block */)dismissed {
    return self->_dismissed;
}

// [0x361d44..0x361d50]
- (void)setDismissed:(id /* block */)dismissed {
    self->_dismissed = dismissed;
    return;
}

// [0x361d50..0x361d5c]
- (id)roomLabel {
    return self->_roomLabel;
}

// [0x361d5c..0x361d88]
- (void)setRoomLabel:(id)roomLabel {
    self->_roomLabel = roomLabel;
    return;
}

// [0x361d88..0x361d94]
- (id)prizeLabel {
    return self->_prizeLabel;
}

// [0x361d94..0x361dc0]
- (void)setPrizeLabel:(id)prizeLabel {
    self->_prizeLabel = prizeLabel;
    return;
}

// [0x361dc0..0x361dcc]
- (id)infoLabel {
    return self->_infoLabel;
}

// [0x361dcc..0x361df8]
- (void)setInfoLabel:(id)infoLabel {
    self->_infoLabel = infoLabel;
    return;
}

// [0x361df8..0x361e04]
- (id)clockLabel {
    return self->_clockLabel;
}

// [0x361e04..0x361e30]
- (void)setClockLabel:(id)clockLabel {
    self->_clockLabel = clockLabel;
    return;
}

// [0x361e30..0x361e3c]
- (id)conditionsLabel {
    return self->_conditionsLabel;
}

// [0x361e3c..0x361e68]
- (void)setConditionsLabel:(id)conditionsLabel {
    self->_conditionsLabel = conditionsLabel;
    return;
}

// [0x361e68..0x361e74]
- (id)stateLabel {
    return self->_stateLabel;
}

// [0x361e74..0x361ea0]
- (void)setStateLabel:(id)stateLabel {
    self->_stateLabel = stateLabel;
    return;
}

// [0x361ea0..0x361eac]
- (id)stateIcon {
    return self->_stateIcon;
}

// [0x361eac..0x361ed8]
- (void)setStateIcon:(id)stateIcon {
    self->_stateIcon = stateIcon;
    return;
}


@end
