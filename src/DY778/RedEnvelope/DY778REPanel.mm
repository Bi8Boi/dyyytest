// ============================================================================
//  DY778REPanel.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778REPanel : UIViewController
//  Layout    : Binary Class @ 0x886808 | Instance Size: 112 bytes
//  Members   : 13 ivars, 13 properties, 36 methods, 0 helper/hook funcs
//  Class Refs: DAITheme, NSArray, NSLayoutConstraint, UIButton, UIColor, UIFont, UIFontMetrics, UIImage (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778REPanel

@implementation DY778REPanel

// [0x319720..0x319794]
- (id)label:(id)label color:(id)color {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r2 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), label);
    r3 = DYMsg(r1, @selector(setFont:), r2);
    r4 = DYMsg(r1, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r5 = DYMsg(r1, @selector(setTextColor:), color);
    r6 = DYMsg(r1, @selector(setNumberOfLines:), 0);
    r7 = DYMsg(r1, @selector(setTextAlignment:), 1);
    return r1;
}

// [0x319794..0x31a93c]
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200;
    DYVal local_0x240, local_0x280, local_0x2c0, local_0x318, local_0x3b8, local_0x3c8, local_0x448, local_0x458, local_0x4d8, local_0x4f0;
    DYVal stack_chk_guard, v2, v29, v3, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778REPanel")), @selector(viewDidLoad));
    r2 = hook_or_fn_0x192208(r1, @selector(viewDidLoad));
    r3 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r2, v3);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(self, @selector(view));
    r8 = DYMsg(r7, @selector(setAccessibilityViewIsModal:), 1);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r10 = DYMsg(self, @selector(view));
    r11 = DYMsg(r10, @selector(setTintColor:), r9);
    r12 = DYMsg(objc_getClass("UIView"), @selector(new));
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r14 = DYMsg(r12, @selector(setBackgroundColor:), r13);
    r15 = DYMsg(r12, @selector(layer));
    r16 = DYMsg(r15, @selector(setCornerRadius:), 24);
    r17 = DYMsg(r12, @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r19 = DYMsg(r12, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(r20, @selector(addSubview:), r12);
    r22 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    r23 = DYMsg(r22, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r24 = DYMsg(r12, @selector(addSubview:), r22);
    r25 = DYMsg(objc_getClass("UIStackView"), @selector(new));
    r26 = DYMsg(r25, @selector(setAxis:), 1);
    r27 = DYMsg(r25, @selector(setSpacing:), 1);
    r28 = DYMsg(r25, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r29 = DYMsg(r22, @selector(addSubview:), r25);
    r30 = hook_or_fn_0x19226c(@"dy778.redEnvelope", @selector(viewDidLoad), r25);
    r31 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r30);
    r32 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r33 = DYMsg(r31, @selector(setTintColor:), r32);
    r34 = DYMsg(r31, @selector(setContentMode:), 1);
    r35 = DYMsg(r31, @selector(heightAnchor));
    r36 = DYMsg(r35, @selector(constraintEqualToConstant:), 1);
    r37 = DYMsg(r36, @selector(setActive:), 1);
    r38 = DYMsg(r25, @selector(addArrangedSubview:), r31);
    r39 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r40 = DYMsg(self, @selector(label:color:), DYVal(UIFontTextStyleHeadline), r39);
    self->_titleLabel = r40;
    r41 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r42 = DYMsg(self, @selector(label:color:), DYVal(UIFontTextStyleSubheadline), r41);
    self->_amountLabel = r42;
    r43 = DYMsg(objc_getClass("UIColor"), @selector(systemGreenColor));
    r44 = DYMsg(self, @selector(label:color:), DYVal(UIFontTextStyleSubheadline), r43);
    self->_rewardLabel = r44;
    r45 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r46 = DYMsg(self, @selector(label:color:), DYVal(UIFontTextStyleTitle2), r45);
    self->_clockLabel = r46;
    r47 = DYMsg(objc_getClass("UIFontMetrics"), @selector(metricsForTextStyle:), DYVal(UIFontTextStyleTitle2));
    r48 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), DYVal(UIFontTextStyleTitle2), r45);
    r49 = DYMsg(r47, @selector(scaledFontForFont:), r48);
    r50 = DYMsg(self->_clockLabel, @selector(setFont:), r49);
    r51 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r52 = DYMsg(self, @selector(label:color:), DYVal(UIFontTextStyleFootnote), r51);
    self->_stateLabel = r52;
    r53 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r54 = DYMsg(self, @selector(label:color:), DYVal(UIFontTextStyleSubheadline), r53);
    self->_progressLabel = r54;
    r55 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleHeadline));
    r56 = DYMsg(self->_progressLabel, @selector(setFont:), r55);
    r57 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4f0, 6);
    r58 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, (v29 - 0xf0), 16);
    if (!r58) goto label_0x319c6c;

label_0x319c30: ;

label_0x319c34: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x319c44;
    r59 = DYCallSDK(objc_enumerationMutation, r57);

label_0x319c44: ;
    r60 = DYMsg(r25, @selector(addArrangedSubview:), v8[0]);
    if ((0 + 1) < r58) goto label_0x319c34;
    r61 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, (v29 - 0xf0), 16);
    if (r61) goto label_0x319c30;

label_0x319c6c: ;
    r62 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_previous = r62;
    r63 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_next = r63;
    r64 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"chevron.left");
    r65 = DYMsg(self->_previous, @selector(setImage:forState:), r64, 0);
    r66 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"chevron.right");
    r67 = DYMsg(self->_next, @selector(setImage:forState:), r66, 0);
    r68 = DYMsg(self->_previous, @selector(setAccessibilityLabel:), @"上一个红包");
    r69 = DYMsg(self->_next, @selector(setAccessibilityLabel:), @"下一个红包");
    r70 = DYMsg(self->_previous, @selector(addTarget:action:forControlEvents:), self, @selector(previousPage), 64);
    r71 = DYMsg(self->_next, @selector(addTarget:action:forControlEvents:), self, @selector(nextPage), 64);
    r72 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r73 = DYMsg(self, @selector(label:color:), DYVal(UIFontTextStyleFootnote), r72);
    self->_pageLabel = r73;
    r74 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4d8, 3);
    r75 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), r74);
    r76 = DYMsg(r75, @selector(setAxis:), 0);
    r77 = DYMsg(r75, @selector(setDistribution:), 0);
    r78 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x448, 2);
    r79 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x458, 16);
    if (!r79) goto label_0x319ed8;

label_0x319e40: ;

label_0x319e44: ;
    if ((*DYVal(v8)) == (*self->_previous)) goto label_0x319e54;
    r80 = DYCallSDK(objc_enumerationMutation, r78);

label_0x319e54: ;
    r81 = DYMsg(v8[0], @selector(widthAnchor));
    r82 = DYMsg(r81, @selector(constraintEqualToConstant:), v2);
    r83 = DYMsg(r82, @selector(setActive:), 1);
    r84 = DYMsg(v8[0], @selector(heightAnchor));
    r85 = DYMsg(r84, @selector(constraintEqualToConstant:), 1);
    r86 = DYMsg(r85, @selector(setActive:), 1);
    if ((0 + 1) < r79) goto label_0x319e44;
    r87 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x458, 16);
    if (r87) goto label_0x319e40;
    r88 = DYMsg(r25, @selector(addArrangedSubview:), r75);
    r89 = DYMsg(@[@(0x801f00), @(9007199261271545)], @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x3c8, 16);
    if (!r89) goto label_0x319f88;

label_0x319f1c: ;

label_0x319f28: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x319f38;
    r90 = DYCallSDK(objc_enumerationMutation, @[@(0x801f00), @(9007199261271545)]);

label_0x319f38: ;
    r91 = DYMsg(DYMsg(objc_getClass("UISwipeGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(swipe:));
    r92 = DYMsg(v8[0], @selector(unsignedIntegerValue));
    r93 = DYMsg(r91, @selector(setDirection:), r92);
    r94 = DYMsg(r75, @selector(addGestureRecognizer:), r91);
    if ((0 + 1) < r89) goto label_0x319f28;
    r95 = DYMsg(@[@(0x801f00), @(9007199261271545)], @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x3c8, 16);
    if (r95) goto label_0x319f1c;

label_0x319f88: ;
    r96 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r97 = DYMsg(self, @selector(label:color:), DYVal(UIFontTextStyleSubheadline), r96);
    r98 = DYMsg(r97, @selector(setText:), @"本房自动抢红包");
    r99 = DYMsg(r97, @selector(setTextAlignment:), 0);
    r100 = DYMsg(objc_getClass("UISwitch"), @selector(new));
    self->_automatic = r100;
    r101 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r102 = DYMsg(self->_automatic, @selector(setOnTintColor:), r101);
    r103 = DYMsg(self->_automatic, @selector(addTarget:action:forControlEvents:), self, @selector(autoChanged), 0x1000);
    r104 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3b8, 2);
    r105 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), r104);
    r106 = DYMsg(r105, @selector(setAxis:), 0);
    r107 = DYMsg(r105, @selector(setAlignment:), 3);
    r108 = DYMsg(r105, @selector(setSpacing:), 3);
    r109 = DYMsg(r25, @selector(addArrangedSubview:), r105);
    r110 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r111 = DYMsg(self, @selector(label:color:), DYVal(UIFontTextStyleCaption1), r110);
    r112 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", DYVal(UIFontTextStyleCaption1), r110);
    r113 = DYMsg(r111, @selector(setText:), ((r112 != 0) ? DYVal(@"已允许需 1 钻的红包，每次参与扣 1 钻，中奖以开奖结果为准。" ) : DYVal(@"仅自动抢免费且无额外条件的红包，中奖以开奖结果为准。")));
    r114 = DYMsg(r25, @selector(addArrangedSubview:), r111);
    r115 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r116 = DYMsg(r115, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r117 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"xmark");
    r118 = DYMsg(r115, @selector(setImage:forState:), r117, 0);
    r119 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r120 = DYMsg(r115, @selector(setTintColor:), r119);
    r121 = DYMsg(r115, @selector(setAccessibilityLabel:), @"关闭红包助手");
    r122 = DYMsg(r115, @selector(addTarget:action:forControlEvents:), self, @selector(close), 64);
    r123 = DYMsg(r12, @selector(addSubview:), r115);
    r124 = DYMsg(r12, @selector(widthAnchor));
    r125 = DYMsg(r124, @selector(constraintEqualToConstant:), r115);
    r126 = DYMsg(r125, @selector(setPriority:), r115);
    r127 = DYMsg(r22, @selector(heightAnchor));
    r128 = DYMsg(r22, @selector(contentLayoutGuide));
    r129 = DYMsg(r128, @selector(heightAnchor));
    r130 = DYMsg(r127, @selector(constraintEqualToAnchor:), r129);
    r131 = DYMsg(r130, @selector(setPriority:), r129);
    r132 = DYMsg(r12, @selector(widthAnchor));
    r133 = DYMsg(self, @selector(view));
    r134 = DYMsg(r133, @selector(safeAreaLayoutGuide));
    r135 = DYMsg(r134, @selector(widthAnchor));
    r136 = DYMsg(r132, @selector(constraintLessThanOrEqualToAnchor:constant:), r135, @selector(close));
    r137 = DYMsg(r12, @selector(centerXAnchor));
    r138 = DYMsg(self, @selector(view));
    r139 = DYMsg(r138, @selector(safeAreaLayoutGuide));
    r140 = DYMsg(r139, @selector(centerXAnchor));
    r141 = DYMsg(r137, @selector(constraintEqualToAnchor:), r140);
    r142 = DYMsg(r12, @selector(centerYAnchor));
    r143 = DYMsg(self, @selector(view));
    r144 = DYMsg(r143, @selector(safeAreaLayoutGuide));
    r145 = DYMsg(r144, @selector(centerYAnchor));
    r146 = DYMsg(r142, @selector(constraintEqualToAnchor:), r145);
    r147 = DYMsg(r12, @selector(topAnchor));
    r148 = DYMsg(self, @selector(view));
    r149 = DYMsg(r148, @selector(safeAreaLayoutGuide));
    r150 = DYMsg(r149, @selector(topAnchor));
    r151 = DYMsg(r147, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r150, @selector(close));
    r152 = DYMsg(r12, @selector(bottomAnchor));
    r153 = DYMsg(self, @selector(view));
    r154 = DYMsg(r153, @selector(safeAreaLayoutGuide));
    r155 = DYMsg(r154, @selector(bottomAnchor));
    r156 = DYMsg(r152, @selector(constraintLessThanOrEqualToAnchor:constant:), r155, @selector(close));
    r157 = DYMsg(r22, @selector(leadingAnchor));
    r158 = DYMsg(r12, @selector(leadingAnchor));
    r159 = DYMsg(r157, @selector(constraintEqualToAnchor:constant:), r158, @selector(close));
    r160 = DYMsg(r22, @selector(trailingAnchor));
    r161 = DYMsg(r12, @selector(trailingAnchor));
    r162 = DYMsg(r160, @selector(constraintEqualToAnchor:constant:), r161, @selector(close));
    r163 = DYMsg(r22, @selector(topAnchor));
    r164 = DYMsg(r12, @selector(topAnchor));
    r165 = DYMsg(r163, @selector(constraintEqualToAnchor:constant:), r164, @selector(close));
    r166 = DYMsg(r22, @selector(bottomAnchor));
    r167 = DYMsg(r12, @selector(bottomAnchor));
    r168 = DYMsg(r166, @selector(constraintEqualToAnchor:constant:), r167, @selector(close));
    r169 = DYMsg(r25, @selector(leadingAnchor));
    r170 = DYMsg(r22, @selector(contentLayoutGuide));
    r171 = DYMsg(r170, @selector(leadingAnchor));
    r172 = DYMsg(r169, @selector(constraintEqualToAnchor:), r171);
    r173 = DYMsg(r25, @selector(trailingAnchor));
    r174 = DYMsg(r22, @selector(contentLayoutGuide));
    r175 = DYMsg(r174, @selector(trailingAnchor));
    r176 = DYMsg(r173, @selector(constraintEqualToAnchor:), r175);
    r177 = DYMsg(r25, @selector(topAnchor));
    r178 = DYMsg(r22, @selector(contentLayoutGuide));
    r179 = DYMsg(r178, @selector(topAnchor));
    r180 = DYMsg(r177, @selector(constraintEqualToAnchor:), r179);
    r181 = DYMsg(r25, @selector(bottomAnchor));
    r182 = DYMsg(r22, @selector(contentLayoutGuide));
    r183 = DYMsg(r182, @selector(bottomAnchor));
    r184 = DYMsg(r181, @selector(constraintEqualToAnchor:), r183);
    r185 = DYMsg(r25, @selector(widthAnchor));
    r186 = DYMsg(r22, @selector(frameLayoutGuide));
    r187 = DYMsg(r186, @selector(widthAnchor));
    r188 = DYMsg(r185, @selector(constraintEqualToAnchor:), r187);
    r189 = DYMsg(r115, @selector(leadingAnchor));
    r190 = DYMsg(r12, @selector(leadingAnchor));
    r191 = DYMsg(r189, @selector(constraintEqualToAnchor:constant:), r190, @selector(close));
    r192 = DYMsg(r115, @selector(topAnchor));
    r193 = DYMsg(r12, @selector(topAnchor));
    r194 = DYMsg(r192, @selector(constraintEqualToAnchor:constant:), r193, @selector(close));
    r195 = DYMsg(r115, @selector(widthAnchor));
    r196 = DYMsg(r195, @selector(constraintEqualToConstant:), r193);
    r197 = DYMsg(r115, @selector(heightAnchor));
    r198 = DYMsg(r197, @selector(constraintEqualToConstant:), r193);
    r199 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x318, 20);
    r200 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r199);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x31a938;
    return;

label_0x31a938: ;

label_0x319ed8: ;
    return;
}

// [0x31a93c..0x31a954]
- (BOOL)accessibilityPerformEscape {
    DYVal r1;
    r1 = DYMsg(self, @selector(close));
    return 1;
}

// [0x31a954..0x31a9a8]
- (void)previousPage {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(step));
    if (!r1) goto label_0x31a9a0;
    r2 = DYMsg(self, @selector(step));
    r3 = (r2[0x10])(r2, -1);
    return;

label_0x31a9a0: ;
    return;
}

// [0x31a9a8..0x31a9f8]
- (void)nextPage {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(step));
    if (!r1) goto label_0x31a9f0;
    r2 = DYMsg(self, @selector(step));
    (r2[0x10])(r2, 1);
    return;
    return;

label_0x31a9f0: ;
    return;
}

// [0x31a9f8..0x31aa60]
- (void)swipe:(id)swipe {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(step));
    if (!r1) goto label_0x31aa54;
    r2 = DYMsg(self, @selector(step));
    r3 = DYMsg(swipe, @selector(direction));
    r4 = (r2[0x10])(r2, ((r3 == 2) ? 1 : (1 + 1)), swipe);

label_0x31aa54: ;
    return;
}

// [0x31aa60..0x31aaac]
- (void)autoChanged {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(changed));
    if (!r1) goto label_0x31aaa4;
    r2 = DYMsg(self, @selector(changed));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x31aaa4: ;
    return;
}

// [0x31aaac..0x31aab0]
- (void)close {
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x31aab0..0x31ab14]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778REPanel")), @selector(viewDidDisappear:), viewDidDisappear);
    r2 = DYMsg(self, @selector(closed));
    if (!r2) goto label_0x31ab0c;
    r3 = DYMsg(self, @selector(closed));
    (r3[0x10])(r3, @selector(viewDidDisappear:), viewDidDisappear);
    return;

label_0x31ab0c: ;
    return;
}

// [0x31ab14..0x31ab20]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x31ab20..0x31ab4c]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x31ab4c..0x31ab58]
- (id)amountLabel {
    return self->_amountLabel;
}

// [0x31ab58..0x31ab84]
- (void)setAmountLabel:(id)amountLabel {
    self->_amountLabel = amountLabel;
    return;
}

// [0x31ab84..0x31ab90]
- (id)rewardLabel {
    return self->_rewardLabel;
}

// [0x31ab90..0x31abbc]
- (void)setRewardLabel:(id)rewardLabel {
    self->_rewardLabel = rewardLabel;
    return;
}

// [0x31abbc..0x31abc8]
- (id)clockLabel {
    return self->_clockLabel;
}

// [0x31abc8..0x31abf4]
- (void)setClockLabel:(id)clockLabel {
    self->_clockLabel = clockLabel;
    return;
}

// [0x31abf4..0x31ac00]
- (id)stateLabel {
    return self->_stateLabel;
}

// [0x31ac00..0x31ac2c]
- (void)setStateLabel:(id)stateLabel {
    self->_stateLabel = stateLabel;
    return;
}

// [0x31ac2c..0x31ac38]
- (id)pageLabel {
    return self->_pageLabel;
}

// [0x31ac38..0x31ac64]
- (void)setPageLabel:(id)pageLabel {
    self->_pageLabel = pageLabel;
    return;
}

// [0x31ac64..0x31ac70]
- (id)progressLabel {
    return self->_progressLabel;
}

// [0x31ac70..0x31ac9c]
- (void)setProgressLabel:(id)progressLabel {
    self->_progressLabel = progressLabel;
    return;
}

// [0x31ac9c..0x31aca8]
- (id)previous {
    return self->_previous;
}

// [0x31aca8..0x31acd4]
- (void)setPrevious:(id)previous {
    self->_previous = previous;
    return;
}

// [0x31acd4..0x31ace0]
- (id)next {
    return self->_next;
}

// [0x31ace0..0x31ad0c]
- (void)setNext:(id)next {
    self->_next = next;
    return;
}

// [0x31ad0c..0x31ad18]
- (id)automatic {
    return self->_automatic;
}

// [0x31ad18..0x31ad44]
- (void)setAutomatic:(id)automatic {
    self->_automatic = automatic;
    return;
}

// [0x31ad44..0x31ad50]
- (id /* block */)step {
    return self->_step;
}

// [0x31ad50..0x31ad5c]
- (void)setStep:(id /* block */)step {
    self->_step = step;
    return;
}

// [0x31ad5c..0x31ad68]
- (id /* block */)changed {
    return self->_changed;
}

// [0x31ad68..0x31ad74]
- (void)setChanged:(id /* block */)changed {
    self->_changed = changed;
    return;
}

// [0x31ad74..0x31ad80]
- (id /* block */)closed {
    return self->_closed;
}

// [0x31ad80..0x31ad8c]
- (void)setClosed:(id /* block */)closed {
    self->_closed = closed;
    return;
}


@end
