// ============================================================================
//  DICommentRegionDialogOverlay.mm
//  Subsystem : DI / Comment
//  Hierarchy : DICommentRegionDialogOverlay : UIView <UITextFieldDelegate>
//  Layout    : Binary Class @ 0x881fd8 | Instance Size: 56 bytes
//  Members   : 6 ivars, 10 properties, 19 methods, 2 helper/hook funcs
//  Class Refs: NSAttributedString, NSCharacterSet, NSDictionary, UIButton, UIColor, UIControl, UIFont, UILabel (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14c9ec..0x14ca2c]
DYVal hook_or_fn_0x14c9ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(cardShadow));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x14ca2c..0x14ca30]
DYVal hook_or_fn_0x14ca2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

#pragma mark - @implementation DICommentRegionDialogOverlay

@implementation DICommentRegionDialogOverlay

// [0x14c704..0x14c764]
- (void)handleChipTap:(id)handleChipTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(handleChipTap, @selector(accessibilityIdentifier));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x14c758;
    r3 = DYMsg(self, @selector(onSubmit));
    r4 = DYMsg(self, @selector(dismiss));
    if (!r3) goto label_0x14c754;
    r5 = (r3[0x10])(r3, r1, handleChipTap);

label_0x14c758: ;
    return;

label_0x14c754: ;
    return;
}

// [0x14c764..0x14c824]
- (void)handleConfirm {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(inputField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(self, @selector(onSubmit));
    r6 = DYMsg(self, @selector(onClear));
    r7 = DYMsg(self, @selector(dismiss));
    r8 = DYMsg(r4, @selector(length));
    if (!r8) goto label_0x14c808;
    if (!r5) goto label_0x14c810;
    (r5[0x10])(r5, r4, r3);
    return;
    goto label_0x14c810;

label_0x14c808: ;
    if (!r6) goto label_0x14c810;
    (r6[0x10])(r6);
    return;
    return;

label_0x14c810: ;
    return;
}

// [0x14c824..0x14c85c]
- (void)handleClear {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onClear));
    r2 = DYMsg(self, @selector(dismiss));
    if (!r1) goto label_0x14c850;
    (r1[0x10])(r1, _cmd);
    return;

label_0x14c850: ;
    return;
}

// [0x14c85c..0x14c874]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(self, @selector(handleConfirm));
    return 1;
}

// [0x14c874..0x14c8c8]
- (void)dismiss {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(endEditing:), 1);
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;
}

// [0x14c8c8..0x14c8d4]
- (id)cardShadow {
    return self->_cardShadow;
}

// [0x14c8d4..0x14c900]
- (void)setCardShadow:(id)cardShadow {
    self->_cardShadow = cardShadow;
    return;
}

// [0x14c900..0x14c90c]
- (id)cardContainer {
    return self->_cardContainer;
}

// [0x14c90c..0x14c938]
- (void)setCardContainer:(id)cardContainer {
    self->_cardContainer = cardContainer;
    return;
}

// [0x14c938..0x14c944]
- (id)inputField {
    return self->_inputField;
}

// [0x14c944..0x14c970]
- (void)setInputField:(id)inputField {
    self->_inputField = inputField;
    return;
}

// [0x14c970..0x14c97c]
- (id /* block */)onSubmit {
    return self->_onSubmit;
}

// [0x14c97c..0x14c988]
- (void)setOnSubmit:(id /* block */)onSubmit {
    self->_onSubmit = onSubmit;
    return;
}

// [0x14c988..0x14c994]
- (id /* block */)onClear {
    return self->_onClear;
}

// [0x14c994..0x14c9a0]
- (void)setOnClear:(id /* block */)onClear {
    self->_onClear = onClear;
    return;
}

// [0x14c9a0..0x14c9ac]
- (BOOL)darkStyle {
    return self->_darkStyle;
}

// [0x14c9ac..0x14c9b8]
- (void)setDarkStyle:(BOOL)darkStyle {
    self->_darkStyle = darkStyle;
    return;
}


// [0x14ca30..0x14d7d8]
+ (void)showInWindow:(id)showInWindow dark:(BOOL)dark currentRegion:(id)currentRegion hotRegions:(id)hotRegions onSubmit:(id /* block */)onSubmit onClear:(id /* block */)onClear {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169;
    DYVal local_0x120, local_0x150, local_0x180, local_0x1c8, local_0x1d0, local_0x1d8, local_0xc8, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5, v6, v7, v8;
    double d1 = 0.0, d11 = 0.0, d13 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!showInWindow) goto label_0x14d7ac;
    r1 = DYMsg(showInWindow, @selector(bounds));
    r2 = DYMsg(DYMsg(objc_getClass("DICommentRegionDialogOverlay"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(showInWindow, dark, currentRegion, hotRegions));
    r3 = DYMsg(r2, @selector(setAutoresizingMask:), 18);
    r4 = DYMsg(r2, @selector(setDarkStyle:), dark);
    r5 = DYMsg(r2, @selector(setOnSubmit:), onSubmit);
    r6 = DYMsg(r2, @selector(setOnClear:), onClear);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), onClear, dark);
    r8 = DYMsg(r2, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(r2, @selector(setAlpha:), 0.0);
    r10 = DYMsg(r2, @selector(bounds));
    r11 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, dark, currentRegion, hotRegions));
    r12 = DYMsg(r11, @selector(setAutoresizingMask:), 18);
    r13 = DYMsg(r11, @selector(addTarget:action:forControlEvents:), r2, @selector(dismiss), 64);
    r14 = DYMsg(r2, @selector(addSubview:), r11);
    r15 = hook_or_fn_0x14d7d8(r14, r11, @selector(dismiss));
    if (!(((r15 != 2) ? dark : (0 + 1)) & 1)) goto label_0x14cc00;
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r11, @selector(dismiss));
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r11, @selector(dismiss));
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r11, @selector(dismiss));
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r11, @selector(dismiss));
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r11, @selector(dismiss));
    goto label_0x14cca0;

label_0x14cc00: ;
    r21 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x14cca0: ;
    r26 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r27 = DYMsg(showInWindow, @selector(bounds));
    r28 = DYCallSDK(CGRectGetWidth, r27);
    r29 = DYMsg(objc_getClass("UIView"), @selector(new));
    r30 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 18, d2, 22));
    r31 = DYMsg(r30, @selector(setText:), @"按地区筛选评论");
    r32 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"按地区筛选评论", v3);
    r33 = DYMsg(r30, @selector(setFont:), r32);
    r34 = DYMsg(r30, @selector(setTextColor:), r21);
    r35 = DYMsg(r30, @selector(setTextAlignment:), 1);
    r36 = DYMsg(r29, @selector(addSubview:), r30);
    r37 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 46, d2, 22));
    r38 = DYMsg(r37, @selector(setBackgroundColor:), r25);
    r39 = DYMsg(r37, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), 11);
    r41 = DYMsg(r37, @selector(setTextColor:), r21);
    r42 = DYMsg(r37, @selector(setTintColor:), r23);
    r43 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r23, v3);
    r44 = DYMsg(r37, @selector(setFont:), r43);
    r45 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb0), (v29 - 0xb8), 1);
    r46 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"输入地区名，如 山东、广东、北京", r45);
    r47 = DYMsg(r37, @selector(setAttributedPlaceholder:), r46);
    r48 = DYMsg(r37, @selector(setText:), ((currentRegion == 0) ? DYVal(@"" ) : DYVal(currentRegion)));
    r49 = DYMsg(r37, @selector(setClearButtonMode:), 1);
    r50 = DYMsg(r37, @selector(setReturnKeyType:), 6);
    r51 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 12, 22));
    r52 = DYMsg(r37, @selector(setLeftView:), r51);
    r53 = DYMsg(r37, @selector(setLeftViewMode:), 3);
    r54 = DYMsg(r37, @selector(setDelegate:), r2);
    r55 = DYMsg(r29, @selector(addSubview:), r37);
    r56 = DYMsg(r2, @selector(setInputField:), r37);
    r57 = DYMsg(hotRegions, @selector(count));
    if (!r57) goto label_0x14d178;
    r58 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 94, 12, 16));
    r59 = DYMsg(r58, @selector(setText:), @"当前评论区热门地区");
    r60 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"当前评论区热门地区", r45);
    r61 = DYMsg(r58, @selector(setFont:), r60);
    r62 = DYMsg(r58, @selector(setTextColor:), r22);
    r63 = DYMsg(r29, @selector(addSubview:), r58);
    r64 = DYMsg(hotRegions, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x1d8, 16);
    if (!r64) goto label_0x14d190;

label_0x14cf94: ;

label_0x14cfa0: ;
    if ((*DYVal(v8)) == (*&local_0x150)) goto label_0x14cfb0;
    r65 = DYCallSDK(objc_enumerationMutation, hotRegions);

label_0x14cfb0: ;
    r66 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r67 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1d0, &local_0x1c8, 1);
    r68 = DYMsg(v8[0], @selector(sizeWithAttributes:), r67);
    r69 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r70 = DYMsg(r69, @selector(setFrame:), CGRectMake((d13 + d9), 18, d2, 26));
    r71 = DYMsg(r69, @selector(layer));
    r72 = DYMsg(r71, @selector(setCornerRadius:), 13);
    r73 = DYMsg(currentRegion, @selector(length));
    if (!r73) goto label_0x14d0b4;
    r74 = DYMsg(currentRegion, @selector(isEqualToString:), v8[0]);
    r75 = DYMsg(r69, @selector(setBackgroundColor:), (((12.5 + 20) != d15) ? (d11 > 18) : r26));
    r76 = DYMsg(r69, @selector(setTitle:forState:), v8[0], 0);
    r77 = DYMsg(r69, @selector(setTitleColor:forState:), (((12.5 + 20) != d15) ? @selector(iconOnlyMode) : r21), 0);
    r78 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), (((12.5 + 20) != d15) ? @selector(iconOnlyMode) : r21), 0);
    r79 = DYMsg(r69, @selector(titleLabel));
    r80 = DYMsg(r79, @selector(setFont:), r78);
    r81 = DYMsg(r69, @selector(setAccessibilityIdentifier:), v8[0]);
    r82 = DYMsg(r69, @selector(addTarget:action:forControlEvents:), r2, @selector(handleChipTap:), 64);
    r83 = DYMsg(r29, @selector(addSubview:), r69);
    r84 = DYMsg(r69, @selector(frame));
    r85 = DYCallSDK(CGRectGetWidth, r84, r69, @selector(handleChipTap:));
    if ((0 + 1) < r64) goto label_0x14cfa0;
    r86 = DYMsg(hotRegions, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x1d8, 16);
    if (r86) goto label_0x14cf94;
    goto label_0x14d19c;

label_0x14d178: ;
    goto label_0x14d1ac;

label_0x14d190: ;

label_0x14d1ac: ;
    r87 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r88 = DYMsg(r87, @selector(setFrame:), CGRectMake(18, d1, d2, 42));
    r89 = DYMsg(r87, @selector(layer));
    r90 = DYMsg(r89, @selector(setCornerRadius:), 12);
    if (!((r15 != 2) ? dark : (0 + 1))) goto label_0x14d220;
    r91 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    goto label_0x14d238;

label_0x14d220: ;
    r92 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r93 = DYMsg(r87, @selector(setBackgroundColor:), r92);
    if (!(((r15 != 2) ? dark : (0 + 1)) & 1)) goto label_0x14d288;
    r94 = DYMsg(r87, @selector(setTitle:forState:), @"筛选", 0);
    r95 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"筛选", 0, v4, v5);
    goto label_0x14d2b4;

label_0x14d288: ;
    r96 = DYMsg(r87, @selector(setTitle:forState:), @"筛选", 0);
    r97 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x14d2b4: ;
    r98 = DYMsg(r87, @selector(setTitleColor:forState:), r97, 0);
    r99 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r97, 0);
    r100 = DYMsg(r87, @selector(titleLabel));
    r101 = DYMsg(r100, @selector(setFont:), r99);
    r102 = DYMsg(r87, @selector(addTarget:action:forControlEvents:), r2, @selector(handleConfirm), 64);
    r103 = DYMsg(r29, @selector(addSubview:), r87);
    r104 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r105 = DYMsg(r104, @selector(setFrame:), CGRectMake(18, d1, d2, d3));
    r106 = DYMsg(r104, @selector(layer));
    r107 = DYMsg(r106, @selector(setCornerRadius:), 11);
    r108 = DYMsg(r104, @selector(setBackgroundColor:), r26);
    r109 = DYMsg(r104, @selector(setTitle:forState:), @"清除筛选", 0);
    r110 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"清除筛选", 0, 64, v5);
    r111 = DYMsg(r104, @selector(setTitleColor:forState:), r110, 0);
    r112 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r110, 0);
    r113 = DYMsg(r104, @selector(titleLabel));
    r114 = DYMsg(r113, @selector(setFont:), r112);
    r115 = DYMsg(r104, @selector(addTarget:action:forControlEvents:), r2, @selector(handleClear), 64);
    r116 = DYMsg(r29, @selector(addSubview:), r104);
    r117 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r118 = DYMsg(r117, @selector(setFrame:), CGRectMake(((((d15 + -10) * 0.5) + 18) + 10), 10, d2, 1));
    r119 = DYMsg(r117, @selector(layer));
    r120 = DYMsg(r119, @selector(setCornerRadius:), 11);
    r121 = DYMsg(r117, @selector(setBackgroundColor:), r26);
    r122 = DYMsg(r117, @selector(setTitle:forState:), @"取消", 0);
    r123 = DYMsg(r117, @selector(setTitleColor:forState:), r21, 0);
    r124 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r21, 0);
    r125 = DYMsg(r117, @selector(titleLabel));
    r126 = DYMsg(r125, @selector(setFont:), r124);
    r127 = DYMsg(r117, @selector(addTarget:action:forControlEvents:), r2, @selector(dismiss), 64);
    r128 = DYMsg(r29, @selector(addSubview:), r117);
    r129 = DYMsg(showInWindow, @selector(bounds));
    r130 = DYCallSDK(CGRectGetWidth, r129, r117, @selector(dismiss));
    r131 = DYMsg(showInWindow, @selector(bounds));
    r132 = DYCallSDK(CGRectGetHeight, r131, r117, @selector(dismiss));
    r133 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((((56 - 18) * 0.5) - ((d13 + 50) + 56)) * 0.36), 0.36, d2, 1));
    r134 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r135 = DYMsg(r134, @selector(CGColor));
    r136 = DYMsg(r133, @selector(layer));
    r137 = DYMsg(r136, @selector(setShadowColor:), r135);
    r138 = DYMsg(r133, @selector(layer));
    r139 = DYMsg(r138, @selector(setShadowOpacity:), r135);
    r140 = DYMsg(r133, @selector(layer));
    r141 = DYMsg(r140, @selector(setShadowRadius:), r135);
    r142 = DYMsg(r133, @selector(layer));
    r143 = DYMsg(r142, @selector(setShadowOffset:), r135);
    r144 = DYMsg(r2, @selector(addSubview:), r133);
    r145 = DYMsg(r2, @selector(setCardShadow:), r133);
    r146 = hook_or_fn_0x14d800(r15, dark, r133, @selector(dismiss));
    r147 = DYMsg(r133, @selector(bounds));
    r148 = DYMsg(r146, @selector(setFrame:), CGRectMake(0.0, 10, d2, 1));
    r149 = DYMsg(r146, @selector(setClipsToBounds:), 1);
    r150 = DYMsg(r146, @selector(layer));
    r151 = DYMsg(r150, @selector(setCornerRadius:), 20);
    r152 = DYMsg(r146, @selector(layer));
    r153 = DYMsg(r152, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r154 = DYMsg(r146, @selector(layer));
    r155 = DYMsg(r154, @selector(setBorderWidth:), 0.5);
    r156 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), @selector(dismiss));
    r157 = DYMsg(r156, @selector(CGColor));
    r158 = DYMsg(r146, @selector(layer));
    r159 = DYMsg(r158, @selector(setBorderColor:), r157);
    r160 = DYMsg(r146, @selector(bounds));
    r161 = DYMsg(r29, @selector(setFrame:), CGRectMake(0.5, 0.16, d2, 1));
    r162 = DYMsg(r146, @selector(contentView));
    r163 = DYMsg(r162, @selector(addSubview:), r29);
    r164 = DYMsg(r133, @selector(addSubview:), r146);
    r165 = DYMsg(r2, @selector(setCardContainer:), r146);
    r166 = DYMsg(showInWindow, @selector(addSubview:), r2);
    r167 = DYCallSDK(CGAffineTransformMakeScale, r166, dark, r2, @selector(dismiss));
    r168 = DYMsg(r133, @selector(setTransform:), &local_0x120);
    r169 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0xf0, &local_0xc8, v5, v6, v7, 0x5c0000);
    if (stack_chk_guard != 0x5c0000) goto label_0x14d7d4;
    return;

label_0x14d7d4: ;

label_0x14d0b4: ;
label_0x14d19c: ;
label_0x14d238: ;
label_0x14d7ac: ;
    return;
}

@end
