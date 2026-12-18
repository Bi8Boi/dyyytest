// ============================================================================
//  TKKSInsCardMaterialSheetVC.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSInsCardMaterialSheetVC : UIViewController
//  Layout    : Binary Class @ 0x881c40 | Instance Size: 152 bytes
//  Members   : 18 ivars, 1 properties, 13 methods, 5 helper/hook funcs
//  Class Refs: NSMutableArray, NSString, TKKSInsRulerSlider, UIButton, UIColor, UIFont, UIImage, UIImageSymbolConfiguration (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x137258..0x137278]
DYVal hook_or_fn_0x137258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20]->_knob, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x137278..0x1372ac]
DYVal hook_or_fn_0x137278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20]->_knob, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x138420..0x138468]
DYVal hook_or_fn_0x138420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20]->_dimView, @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20]->_sheet, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x138468..0x13846c]
DYVal hook_or_fn_0x138468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(dismissViewControllerAnimated:completion:), 0, 0);
}

// [0x13846c..0x138724]
DYVal hook_or_fn_0x13846c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v2;
    double d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0[0x20]->_sheet, @selector(setBounds:), arg2);
    r2 = DYMsg(arg0[0x20]->_sheet, @selector(setCenter:), arg2);
    r3 = DYMsg(arg0[0x20]->_grabber, @selector(setFrame:), CGRectMake(((arg0[0x28] + -36) * 0.5), arg0[0x40], 36, 4));
    r4 = DYMsg(arg0[0x20]->_titleLbl, @selector(setFrame:), CGRectMake(((arg0[0x28] + -36) * 0.5), arg0[0x40], arg0[0x58], 22));

label_0x138514: ;
    r5 = DYMsg(arg0[0x20]->_modeButtons, @selector(count));
    if (0 >= r5) goto label_0x1385a4;
    r6 = DYMsg(arg0[0x20]->_modeButtons, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(arg0[0x48], d1, d2, d3));
    r8 = DYMsg(r6, @selector(viewWithTag:), 99);
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake((arg0[0x58] + d9), ((arg0[0x68] + d10) * d8), 16, 16));
    goto label_0x138514;

label_0x1385a4: ;
    r10 = DYMsg(arg0[0x20]->_frostBox, @selector(setAlpha:), 0.0);
    r11 = DYMsg(arg0[0x20]->_frostBox, @selector(setHidden:), v2);
    r12 = DYMsg(arg0[0x20]->_frostBox, @selector(setFrame:), CGRectMake(arg0[0x48], 1, arg0[0x58], d3));
    if (!(arg0[0x90] & 1)) goto label_0x1386ec;
    r13 = DYMsg(arg0[0x20]->_toneTitleLbl, @selector(setFrame:), CGRectMake(14, 14, 80, 24));
    r14 = DYMsg(arg0[0x20]->_toneSeg, @selector(setFrame:), CGRectMake(((arg0[0x58] + -14) + -156), 12, 156, 28));
    r15 = DYMsg(arg0[0x20]->_blurTitleLbl, @selector(setFrame:), CGRectMake(14, 12, 96, 22));
    r16 = DYMsg(arg0[0x20]->_blurResetBtn, @selector(setFrame:), CGRectMake(((arg0[0x58] + -14) + -44), -44, 44, 22));
    r17 = DYMsg(arg0[0x20]->_blurResetBtn, @selector(frame));
    r18 = DYCallSDK(CGRectGetMinX, r17);
    r19 = DYMsg(arg0[0x20]->_blurValLbl, @selector(setFrame:), CGRectMake((((arg0[0x58] + -14) + -44) + -56), -56, 44, 22));
    r20 = DYMsg(arg0[0x20]->_ruler, @selector(setFrame:), CGRectMake(8, 78, (arg0[0x58] + -16), 22));

label_0x1386ec: ;
    return DYMsg(arg0[0x20]->_doneBtn, @selector(setFrame:), CGRectMake(arg0[0x48], arg0[0x88], arg0[0x58], 46));
}

#pragma mark - @implementation TKKSInsCardMaterialSheetVC

@implementation TKKSInsCardMaterialSheetVC

// [0x1372ac..0x137aa0]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122;
    DYVal local_0x38, local_0x60;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSInsCardMaterialSheetVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(targetCard));
    r6 = DYMsg(r5, @selector(savedCardMaterialMode));
    self->_mode = r6;
    r7 = DYMsg(self, @selector(targetCard));
    r8 = DYMsg(r7, @selector(savedCardFrostTone));
    self->_tone = r8;
    r9 = DYMsg(self, @selector(targetCard));
    r10 = DYMsg(r9, @selector(savedCardFrostBlurPct));
    self->_blurPct = r10;
    r11 = DYMsg(self, @selector(view));
    r12 = DYMsg(r11, @selector(bounds));
    r13 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_dimView = r13;
    r14 = DYMsg(self->_dimView, @selector(setAutoresizingMask:), 18);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 18, v3);
    r16 = DYMsg(self->_dimView, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(self->_dimView, @selector(setAlpha:), 0.0);
    r18 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(dismissSheet));
    r19 = DYMsg(self->_dimView, @selector(addGestureRecognizer:), r18);
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(r20, @selector(addSubview:), self->_dimView);
    r22 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.32, d2, d3));
    self->_sheet = r22;
    r23 = DYMsg(self->_sheet, @selector(layer));
    r24 = DYMsg(r23, @selector(setCornerRadius:), 24);
    r25 = DYMsg(self->_sheet, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r27 = DYMsg(self->_sheet, @selector(layer));
    r28 = DYMsg(r27, @selector(setMaskedCorners:), 3);
    r29 = DYMsg(self->_sheet, @selector(setClipsToBounds:), 1);
    r30 = DYMsg(self, @selector(view));
    r31 = DYMsg(r30, @selector(addSubview:), self->_sheet);
    r32 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_grabber = r32;
    r33 = DYMsg(self->_grabber, @selector(layer));
    r34 = DYMsg(r33, @selector(setCornerRadius:), 2);
    r35 = DYMsg(self->_sheet, @selector(addSubview:), self->_grabber);
    r36 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_titleLbl = r36;
    r37 = DYMsg(self->_titleLbl, @selector(setText:), @"卡片容器材质");
    r38 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"卡片容器材质", @selector(dismissSheet));
    r39 = DYMsg(self->_titleLbl, @selector(setFont:), r38);
    r40 = DYMsg(self->_titleLbl, @selector(setTextAlignment:), 1);
    r41 = DYMsg(self->_sheet, @selector(addSubview:), self->_titleLbl);
    r42 = DYMsg(@[@"跟随全局", @"磨砂", @"标准液态", @"清透液态", @"无容器"], @selector(count));
    r43 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r42);
    self->_modeButtons = r43;
    r44 = DYMsg(@[@"跟随全局", @"磨砂", @"标准液态", @"清透液态", @"无容器"], @selector(count));
    if (0 >= r44) goto label_0x1376fc;
    r45 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r46 = DYMsg(r45, @selector(setTag:), 0);
    r47 = DYMsg(r45, @selector(layer));
    r48 = DYMsg(r47, @selector(setCornerRadius:), 13);
    r49 = DYMsg(r45, @selector(layer));
    r50 = DYMsg(r49, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r51 = DYMsg(r45, @selector(setContentHorizontalAlignment:), 1);
    r52 = DYMsg(r45, @selector(setContentEdgeInsets:), 1);
    r53 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(dismissSheet));
    r54 = DYMsg(r45, @selector(titleLabel));
    r55 = DYMsg(r54, @selector(setFont:), r53);
    r56 = DYMsg(@[@"跟随全局", @"磨砂", @"标准液态", @"清透液态", @"无容器"], @selector(objectAtIndexedSubscript:), 0);
    r57 = DYMsg(r45, @selector(setTitle:forState:), r56, 0);
    r58 = DYMsg(r45, @selector(addTarget:action:forControlEvents:), self, @selector(handleModeBtnTap:), 64);
    r59 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), @selector(iconOnlyMode), @selector(handleModeBtnTap:));
    r60 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"checkmark", r59);
    r61 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r60);
    r62 = DYMsg(r61, @selector(setTag:), 99);
    r63 = DYMsg(r61, @selector(setContentMode:), 1);
    r64 = DYMsg(r45, @selector(addSubview:), r61);
    r65 = DYMsg(self->_sheet, @selector(addSubview:), r45);
    r66 = DYMsg(self->_modeButtons, @selector(addObject:), r45);
    goto label_0x13758c;
    r67 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_frostBox = r67;
    r68 = DYMsg(self->_frostBox, @selector(layer));
    r69 = DYMsg(r68, @selector(setCornerRadius:), 14);
    r70 = DYMsg(self->_frostBox, @selector(layer));
    r71 = DYMsg(r70, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r72 = DYMsg(self->_frostBox, @selector(setClipsToBounds:), 1);
    r73 = DYMsg(self->_sheet, @selector(addSubview:), self->_frostBox);
    r74 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_toneTitleLbl = r74;
    r75 = DYMsg(self->_toneTitleLbl, @selector(setText:), @"磨砂风格");
    r76 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"磨砂风格", r59);
    r77 = DYMsg(self->_toneTitleLbl, @selector(setFont:), r76);
    r78 = DYMsg(self->_frostBox, @selector(addSubview:), self->_toneTitleLbl);
    r79 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"跟随", @"浅色", @"深色"]);
    self->_toneSeg = r79;
    r80 = DYMsg(self->_toneSeg, @selector(setSelectedSegmentIndex:), ((self->_tone < 3) ? DYVal(self->_tone ) : DYVal(0)));
    r81 = DYMsg(self->_toneSeg, @selector(addTarget:action:forControlEvents:), self, @selector(handleToneChanged:), 0x1000);
    r82 = DYMsg(self->_frostBox, @selector(addSubview:), self->_toneSeg);
    r83 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_blurTitleLbl = r83;
    r84 = DYMsg(self->_blurTitleLbl, @selector(setText:), @"磨砂模糊度");
    r85 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"磨砂模糊度", @selector(handleToneChanged:));
    r86 = DYMsg(self->_blurTitleLbl, @selector(setFont:), r85);
    r87 = DYMsg(self->_frostBox, @selector(addSubview:), self->_blurTitleLbl);
    r88 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_blurValLbl = r88;
    r89 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), self->_blurTitleLbl, @selector(handleToneChanged:));
    r90 = DYMsg(self->_blurValLbl, @selector(setFont:), r89);
    r91 = DYMsg(self->_blurValLbl, @selector(setTextAlignment:), 2);
    r92 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld%%");
    r93 = DYMsg(self->_blurValLbl, @selector(setText:), r92);
    r94 = DYMsg(self->_frostBox, @selector(addSubview:), self->_blurValLbl);
    r95 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_blurResetBtn = r95;
    r96 = DYMsg(self->_blurResetBtn, @selector(setTitle:forState:), @"重置", 0);
    r97 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"重置", 0);
    r98 = DYMsg(self->_blurResetBtn, @selector(titleLabel));
    r99 = DYMsg(r98, @selector(setFont:), r97);
    r100 = DYMsg(self->_blurResetBtn, @selector(layer));
    r101 = DYMsg(r100, @selector(setCornerRadius:), 9);
    r102 = DYMsg(self->_blurResetBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleBlurReset), 64);
    r103 = DYMsg(self->_frostBox, @selector(addSubview:), self->_blurResetBtn);
    r104 = DYMsg(DYMsg(objc_getClass("TKKSInsRulerSlider"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(9, 14, 0.0, 14));
    self->_ruler = r104;
    r105 = DYMsg(self->_ruler, @selector(setMinVal:), 10);
    r106 = DYMsg(self->_ruler, @selector(setMaxVal:), 100);
    r107 = DYMsg(self->_ruler, @selector(setValue:), self->_blurPct);
    *&local_0x60 = /* weak */ self;
    r108 = DYMsg(self->_ruler, @selector(setOnValueChanged:), &local_0x38);
    r109 = DYMsg(self->_frostBox, @selector(addSubview:), self->_ruler);
    r110 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_doneBtn = r110;
    r111 = DYMsg(self->_doneBtn, @selector(setTitle:forState:), @"完成", 0);
    r112 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"完成", 0);
    r113 = DYMsg(self->_doneBtn, @selector(titleLabel));
    r114 = DYMsg(r113, @selector(setFont:), r112);
    r115 = DYMsg(self->_doneBtn, @selector(layer));
    r116 = DYMsg(r115, @selector(setCornerRadius:), 13);
    r117 = DYMsg(self->_doneBtn, @selector(layer));
    r118 = DYMsg(r117, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r119 = DYMsg(self->_doneBtn, @selector(addTarget:action:forControlEvents:), self, @selector(dismissSheet), 64);
    r120 = DYMsg(self->_sheet, @selector(addSubview:), self->_doneBtn);
    r121 = DYMsg(self, @selector(applyThemeAndSelection));
    return;
    goto label_0x137a94;
    r122 = __Unwind_Resume(&local_0x60, &local_0x60, self->_doneBtn, @selector(dismissSheet));

label_0x13758c: ;
label_0x1376fc: ;
label_0x137a94: ;
    return;
}

// [0x137aa0..0x137b54]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSInsCardMaterialSheetVC")), @selector(viewDidAppear:), viewDidAppear);
    if ((self->_isDismissing & 1)) goto label_0x137b48;
    r2 = DYMsg(self, @selector(layoutSheetAnimated:), 0);
    r3 = DYMsg(self->_sheet, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, @selector(viewDidAppear:), 0);
    r5 = DYCallSDK(CGAffineTransformMakeTranslation, r4, @selector(viewDidAppear:), 0);
    r6 = DYMsg(self->_sheet, @selector(setTransform:), &local_0x30);
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6, v7, 0x5c0000);

label_0x137b48: ;
    return;
}

// [0x137b54..0x137b9c]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSInsCardMaterialSheetVC")), @selector(viewDidLayoutSubviews));
    if ((self->_isDismissing & 1)) goto label_0x137b94;
    r2 = DYMsg(self, @selector(applyThemeAndSelection));
    r3 = DYMsg(self, @selector(layoutSheetAnimated:), 0);

label_0x137b94: ;
    return;
}

// [0x137b9c..0x137bcc]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSInsCardMaterialSheetVC")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r2 = DYMsg(self, @selector(applyThemeAndSelection));
    return;
}

// [0x137bcc..0x137fc0]
- (void)applyThemeAndSelection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8, v9;
    r1 = DYMsg(self, @selector(traitCollection));
    r2 = DYMsg(r1, @selector(userInterfaceStyle));
    if (r2 != 2) goto label_0x137ce0;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r9 = DYMsg(self->_sheet, @selector(setBackgroundColor:), r3);
    goto label_0x137d9c;

label_0x137ce0: ;
    r10 = DYMsg(v0, @selector(whiteColor));
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r16 = DYMsg(self->_sheet, @selector(setBackgroundColor:), r10);

label_0x137d9c: ;
    r17 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r18 = DYMsg(self->_grabber, @selector(setBackgroundColor:), r17);
    r19 = DYMsg(self->_titleLbl, @selector(setTextColor:), r13);
    r20 = DYMsg(self->_modeButtons, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r20) goto label_0x137ecc;

label_0x137e04: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x137e14;
    r21 = DYCallSDK(objc_enumerationMutation, self->_modeButtons);

label_0x137e14: ;
    r22 = DYMsg(v8[0], @selector(tag));
    r23 = DYMsg(v8[0], @selector(setBackgroundColor:), ((r22 != self->_mode) ? DYVal(self->_mode ) : DYVal(v9)));
    r24 = DYMsg(v8[0], @selector(setTitleColor:forState:), ((r22 != self->_mode) ? DYVal(r13 ) : DYVal(r14)), 0);
    r25 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r22 != self->_mode) ? DYVal(r13 ) : DYVal(r14)), 0);
    r26 = DYMsg(v8[0], @selector(titleLabel));
    r27 = DYMsg(r26, @selector(setFont:), r25);
    r28 = DYMsg(v8[0], @selector(viewWithTag:), 99);
    r29 = DYMsg(r28, @selector(setHidden:), (r22 != self->_mode));
    r30 = DYMsg(r28, @selector(setTintColor:), r14);
    if ((0 + 1) < r20) goto label_0x137e08;
    r31 = DYMsg(self->_modeButtons, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r31) goto label_0x137e04;
    r32 = DYMsg(self->_frostBox, @selector(setBackgroundColor:), r11);
    r33 = DYMsg(self->_toneTitleLbl, @selector(setTextColor:), r13);
    r34 = DYMsg(self->_blurTitleLbl, @selector(setTextColor:), r13);
    r35 = DYMsg(self->_blurValLbl, @selector(setTextColor:), r13);
    if (r2 != 2) goto label_0x137f2c;
    goto label_0x137f38;

label_0x137f2c: ;

label_0x137f38: ;
    r36 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r37 = DYMsg(self->_blurResetBtn, @selector(setBackgroundColor:), r36);
    r38 = DYMsg(self->_blurResetBtn, @selector(setTitleColor:forState:), r15, 0);
    r39 = DYMsg(self->_doneBtn, @selector(setBackgroundColor:), r12);
    r40 = DYMsg(self->_doneBtn, @selector(setTitleColor:forState:), r14, 0);
    r41 = DYMsg(self->_ruler, @selector(setNeedsLayout));
    if (stack_chk_guard != 0) goto label_0x137fbc;
    return;

label_0x137fbc: ;

label_0x137e08: ;
label_0x137ecc: ;
    return;
}

// [0x137fc0..0x1381c8]
- (void)layoutSheetAnimated:(BOOL)layoutSheetAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, layoutSheetAnimated);
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, layoutSheetAnimated);
    if (d8 > 100) goto label_0x1381b4;
    r7 = DYMsg(self, @selector(view));
    r8 = DYMsg(r7, @selector(safeAreaInsets));
    r9 = DYMsg(self->_modeButtons, @selector(count));
    r10 = DYMsg(self->_modeButtons, @selector(count));
    if (!layoutSheetAnimated) goto label_0x1381ac;
    if (self->_mode != 1) goto label_0x13817c;
    r11 = DYMsg(self->_frostBox, @selector(setHidden:), 0);
    r12 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    goto label_0x1381b0;
    (DYVal(&local_0x8[0x10]))(&local_0x8, _cmd, 2, &local_0x8);
    return;

label_0x1381b4: ;
    return;

label_0x13817c: ;
label_0x1381ac: ;
label_0x1381b0: ;
    return;
}

// [0x1381c8..0x13822c]
- (void)handleModeBtnTap:(id)handleModeBtnTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(handleModeBtnTap, @selector(tag));
    self->_mode = r1;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(targetCard));
    r5 = DYMsg(r4, @selector(saveCardMaterialMode:), self->_mode);
    r6 = DYMsg(self, @selector(applyThemeAndSelection));
    DYMsg(self, @selector(layoutSheetAnimated:), 1);
    return;
}

// [0x13822c..0x138278]
- (void)handleToneChanged:(id)handleToneChanged {
    DYVal r1, r2, r3;
    DYVal v8;
    r1 = DYMsg(handleToneChanged, @selector(selectedSegmentIndex));
    self->_tone = ((v8 < 2) ? DYVal(v8 ) : DYVal(2));
    r2 = DYMsg(self, @selector(targetCard));
    r3 = DYMsg(r2, @selector(saveCardFrostTone:), self->_tone);
    return;
}

// [0x138278..0x138304]
- (void)handleBlurReset {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    self->_blurPct = 78;
    r1 = DYMsg(self->_ruler, @selector(setValue:), 78);
    r2 = DYMsg(self->_ruler, @selector(setNeedsLayout));
    r3 = DYMsg(self->_blurValLbl, @selector(setText:), @"78%");
    r4 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r5 = DYMsg(r4, @selector(impactOccurred));
    r6 = DYMsg(self, @selector(targetCard));
    r7 = DYMsg(r6, @selector(saveCardFrostBlurPct:), 78);
    return;
}

// [0x138304..0x13839c]
- (void)dismissSheet {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6;
    if ((self->_isDismissing & 1)) goto label_0x138398;
    self->_isDismissing = 1;
    r1 = DYMsg(self->_dimView, @selector(setUserInteractionEnabled:), 0);
    r2 = DYMsg(self->_sheet, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(self->_sheet, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, 0);
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10004, &local_0x30, &local_0x8, v5, v6);

label_0x138398: ;
    return;
}

// [0x13839c..0x1383b8]
- (id)targetCard {
    return self->_targetCard;
}

// [0x1383b8..0x1383c8]
- (void)setTargetCard:(id)targetCard {
    self->_targetCard = targetCard;
    return;
}


@end
