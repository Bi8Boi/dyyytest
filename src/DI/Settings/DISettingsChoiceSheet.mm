// ============================================================================
//  DISettingsChoiceSheet.mm
//  Subsystem : DI / Settings
//  Hierarchy : DISettingsChoiceSheet : UIViewController
//  Layout    : Binary Class @ 0x8893a0 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 21 methods, 4 helper/hook funcs
//  Class Refs: UIApplication, UIButton, UIColor, UIFont, UIImage, UIImageSymbolConfiguration, UIImageView, UILabel (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4b16a4..0x4b16bc]
DYVal hook_or_fn_0x4b16a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x4b16b8;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x28], arg0[0x20][0x10], arg3);

label_0x4b16b8: ;
    return v0;
}

// [0x4b16bc..0x4b1714]
DYVal hook_or_fn_0x4b16bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(panelHeight));
    r4 = DYMsg(arg0[0x20], @selector(panelView));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    return r4;
}

// [0x4b1714..0x4b1724]
DYVal hook_or_fn_0x4b1714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(dismissViewControllerAnimated:completion:), 0, arg3);
}

// [0x4b1724..0x4b177c]
DYVal hook_or_fn_0x4b1724(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(panelHeight));
    r4 = DYMsg(arg0[0x20], @selector(panelHeight));
    r5 = DYMsg(arg0[0x20], @selector(panelView));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    return r5;
}

#pragma mark - @implementation DISettingsChoiceSheet

@implementation DISettingsChoiceSheet

// [0x4b08f4..0x4b098c]
- (id)initWithTitle:(id)title options:(id)options selectedIndex:(NSInteger)selectedIndex onPick:(id /* block */)onPick {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsChoiceSheet")), @selector(initWithNibName:bundle:), 0, 0);
    if (!r1) goto label_0x4b0974;
    r2 = DYMsg(title, @selector(copy));
    ((DISettingsChoiceSheet *)(id)DYVal(r1))->_sheetTitle = r2;
    r3 = DYMsg(options, @selector(copy));
    ((DISettingsChoiceSheet *)(id)DYVal(r1))->_options = r3;
    ((DISettingsChoiceSheet *)(id)DYVal(r1))->_selectedIndex = selectedIndex;
    r4 = DYMsg(onPick, @selector(copy));
    ((DISettingsChoiceSheet *)(id)DYVal(r1))->_onPick = r4;
    r5 = DYMsg(r1, @selector(setModalPresentationStyle:), 5);
    r6 = DYMsg(r1, @selector(setModalTransitionStyle:), 2);
    return r1;

label_0x4b0974: ;
    return (id)DYVal();
}

// [0x4b098c..0x4b13bc]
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
    DYVal r145, r146, r147;
    DYVal local_0x90, local_0xe0;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsChoiceSheet")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_dimView = r7;
    r8 = DYMsg(self->_dimView, @selector(setAutoresizingMask:), 18);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 18, v3);
    r10 = DYMsg(self->_dimView, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(self->_dimView, @selector(setAlpha:), 0.0);
    r12 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCancel));
    r13 = DYMsg(self->_dimView, @selector(addGestureRecognizer:), r12);
    r14 = DYMsg(self, @selector(view));
    r15 = DYMsg(r14, @selector(addSubview:), self->_dimView);
    r16 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_panelView = r16;
    r17 = hook_or_fn_0x4b177c(self->_panelView, @selector(viewDidLoad), self->_dimView, @selector(handleCancel));
    r18 = DYMsg(self->_panelView, @selector(setBackgroundColor:), r17);
    r19 = DYMsg(self->_panelView, @selector(layer));
    r20 = DYMsg(r19, @selector(setCornerRadius:), 26);
    r21 = DYMsg(self->_panelView, @selector(layer));
    r22 = DYMsg(r21, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r23 = DYMsg(self->_panelView, @selector(layer));
    r24 = DYMsg(r23, @selector(setMaskedCorners:), 3);
    r25 = DYMsg(self->_panelView, @selector(layer));
    r26 = DYMsg(r25, @selector(setBorderWidth:), 0.5);
    r27 = hook_or_fn_0x4b1798(r25, @selector(viewDidLoad), 3, @selector(handleCancel));
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(self->_panelView, @selector(layer));
    r30 = DYMsg(r29, @selector(setBorderColor:), r28);
    r31 = DYMsg(self, @selector(view));
    r32 = DYMsg(r31, @selector(addSubview:), self->_panelView);
    r33 = DYMsg(DYMsg(objc_getClass("UISwipeGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCancel));
    r34 = DYMsg(r33, @selector(setDirection:), 8);
    r35 = DYMsg(self->_panelView, @selector(addGestureRecognizer:), r33);
    r36 = DYMsg(self, @selector(view));
    r37 = DYMsg(r36, @selector(bounds));
    r38 = DYCallSDK(CGRectGetWidth, r37, @selector(viewDidLoad), r33, @selector(handleCancel));
    r39 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r40 = DYMsg(r39, @selector(connectedScenes));
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xe0, 16);
    if (!r41) goto label_0x4b0cac;

label_0x4b0c14: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4b0c24;
    r42 = DYCallSDK(objc_enumerationMutation, r40);

label_0x4b0c24: ;
    r43 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r43);
    if (!(r44 & 1)) goto label_0x4b0c70;
    r45 = DYMsg(v8[0], @selector(windows));
    r46 = DYMsg(r45, @selector(firstObject));
    r47 = DYMsg(r46, @selector(safeAreaInsets));
    if (d2 > 0.0) goto label_0x4b0c94;
    if ((0 + 1) < r41) goto label_0x4b0c18;
    r48 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xe0, 16);
    if (r48) goto label_0x4b0c14;
    goto label_0x4b0ca4;
    r49 = DYMsg(r46, @selector(safeAreaInsets));

label_0x4b0ca4: ;
    goto label_0x4b0cb0;
    r50 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d13 + -36) * d9), 10, 36, 4));
    r51 = hook_or_fn_0x4b17ac(r50);
    r52 = DYMsg(r50, @selector(setBackgroundColor:), r51);
    r53 = DYMsg(r50, @selector(setAlpha:), 0.45);
    r54 = DYMsg(r50, @selector(layer));
    r55 = DYMsg(r54, @selector(setCornerRadius:), 2);
    r56 = DYMsg(self->_panelView, @selector(addSubview:), r50);
    r57 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(24, 26, (d13 + -48), 24));
    r58 = DYMsg(self, @selector(sheetTitle));
    r59 = DYMsg(r57, @selector(setText:), r58);
    r60 = DYMsg(r57, @selector(setTextAlignment:), 1);
    r61 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r62 = DYMsg(r57, @selector(setFont:), r61);
    r63 = hook_or_fn_0x4b078c(r61, r61);
    r64 = DYMsg(r57, @selector(setTextColor:), r63);
    r65 = DYMsg(self->_panelView, @selector(addSubview:), r57);
    r66 = DYMsg(self, @selector(view));
    r67 = DYMsg(r66, @selector(bounds));
    r68 = DYCallSDK(CGRectGetHeight, r67, r57);
    r69 = DYMsg(self, @selector(options));
    r70 = DYMsg(r69, @selector(count));
    if (!r70) goto label_0x4b0e30;
    r71 = DYMsg(self, @selector(options));
    r72 = DYMsg(r71, @selector(count));
    r73 = DYMsg(self, @selector(options));
    r74 = DYMsg(r73, @selector(count));
    r75 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 62, (d13 + -48), 24));
    r76 = DYMsg(r75, @selector(setContentSize:), r57);
    r77 = DYMsg(r75, @selector(setScrollEnabled:), (d12 > ((((((d8 * 0.56) + -62) + -12) + -46) - 32) + 1)));
    r78 = DYMsg(r75, @selector(setShowsVerticalScrollIndicator:), (d12 > ((((((d8 * 0.56) + -62) + -12) + -46) - 32) + 1)));
    r79 = DYMsg(r75, @selector(setAlwaysBounceVertical:), (d12 > ((((((d8 * 0.56) + -62) + -12) + -46) - 32) + 1)));
    r80 = DYMsg(r75, @selector(setClipsToBounds:), 1);
    r81 = DYMsg(self->_panelView, @selector(addSubview:), r75);

label_0x4b0f30: ;
    r82 = DYMsg(self, @selector(options));
    r83 = DYMsg(r82, @selector(count));
    if (0 >= r83) goto label_0x4b1218;
    r84 = DYMsg(self, @selector(selectedIndex));
    r85 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r86 = DYMsg(r85, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    r87 = DYMsg(r85, @selector(setTag:), 0);
    if (0 != r84) goto label_0x4b0fb0;
    r88 = hook_or_fn_0x4b07bc(0, 16777215, 0);
    goto label_0x4b0fc4;

label_0x4b0fb0: ;
    r89 = hook_or_fn_0x4b17cc();
    r90 = DYMsg(r85, @selector(setBackgroundColor:), r89);
    if (0 != r84) goto label_0x4b106c;
    r91 = DYMsg(r85, @selector(layer));
    r92 = DYMsg(r91, @selector(setCornerRadius:), 14);
    r93 = DYMsg(r85, @selector(layer));
    r94 = DYMsg(r93, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r95 = DYMsg(r85, @selector(layer));
    r96 = DYMsg(r95, @selector(setBorderWidth:), 1);
    r97 = hook_or_fn_0x4b078c(r95, DYVal(kCACornerCurveContinuous));
    r98 = DYMsg(r97, @selector(colorWithAlphaComponent:), DYVal(kCACornerCurveContinuous));
    r99 = DYMsg(r98, @selector(CGColor));
    r100 = DYMsg(r85, @selector(layer));
    r101 = DYMsg(r100, @selector(setBorderColor:), r99);
    goto label_0x4b10a4;
    r102 = DYMsg(r85, @selector(layer));
    r103 = DYMsg(r102, @selector(setCornerRadius:), 14);
    r104 = DYMsg(r85, @selector(layer));
    r105 = DYMsg(r104, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r106 = DYMsg(r85, @selector(addTarget:action:forControlEvents:), self, @selector(handleOptionTap:), 64);
    r107 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 0.0, d2, d3));
    r108 = DYMsg(self, @selector(options));
    r109 = DYMsg(r108, @selector(objectAtIndexedSubscript:), 0);
    r110 = DYMsg(r107, @selector(setText:), r109);
    r111 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r109, @selector(handleOptionTap:));
    r112 = DYMsg(r107, @selector(setFont:), r111);
    r113 = hook_or_fn_0x4b078c(r111, r111, @selector(handleOptionTap:));
    r114 = DYMsg(r107, @selector(setTextColor:), r113);
    r115 = DYMsg(r107, @selector(setUserInteractionEnabled:), 0);
    r116 = DYMsg(r85, @selector(addSubview:), r107);
    if (0 != r84) goto label_0x4b11f8;
    r117 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 7, @selector(handleOptionTap:));
    r118 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"checkmark", r117);
    r119 = DYMsg(r118, @selector(imageWithRenderingMode:), 2);
    r120 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r119);
    r121 = hook_or_fn_0x4b078c(r118, r119, r117);
    r122 = DYMsg(r120, @selector(setTintColor:), r121);
    r123 = DYMsg(r120, @selector(setFrame:), CGRectMake(14.5, 15, 18, 18));
    r124 = DYMsg(r120, @selector(setUserInteractionEnabled:), 0);
    r125 = DYMsg(r85, @selector(addSubview:), r120);

label_0x4b11f8: ;
    r126 = DYMsg(r75, @selector(addSubview:), r85);
    goto label_0x4b0f30;

label_0x4b1218: ;
    if (d1 <= d2) goto label_0x4b1260;
    r127 = DYMsg(r75, @selector(setContentOffset:animated:), 0, v3);

label_0x4b1260: ;
    r128 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r129 = DYMsg(r128, @selector(setFrame:), CGRectMake(16, 12, d2, d3));
    r130 = hook_or_fn_0x4b17cc(r129, 1);
    r131 = DYMsg(r128, @selector(setBackgroundColor:), r130);
    r132 = DYMsg(r128, @selector(layer));
    r133 = DYMsg(r132, @selector(setCornerRadius:), 14);
    r134 = DYMsg(r128, @selector(layer));
    r135 = DYMsg(r134, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r136 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), DYVal(kCACornerCurveContinuous), v3);
    r137 = DYMsg(r128, @selector(titleLabel));
    r138 = DYMsg(r137, @selector(setFont:), r136);
    r139 = DYMsg(r128, @selector(setTitle:forState:), @"取消", 0);
    r140 = hook_or_fn_0x4b079c(r139, @"取消", 0);
    r141 = DYMsg(r128, @selector(setTitleColor:forState:), r140, 0);
    r142 = DYMsg(r128, @selector(addTarget:action:forControlEvents:), self, @selector(handleCancel), 64);
    r143 = DYMsg(self->_panelView, @selector(addSubview:), r128);
    self->_panelHeight = (DYVal(UIFontWeightMedium) + (((d9 + 62) + 12) + 46));
    r144 = DYMsg(self, @selector(view));
    r145 = DYMsg(r144, @selector(bounds));
    r146 = DYCallSDK(CGRectGetHeight, r145, r128, @selector(handleCancel));
    r147 = DYMsg(self->_panelView, @selector(setFrame:), CGRectMake(0.0, DYVal(UIFontWeightMedium), d2, self->_panelHeight));
    if (stack_chk_guard != 0x87f000) goto label_0x4b13b8;
    return;

label_0x4b13b8: ;

label_0x4b0c18: ;
label_0x4b0c70: ;
label_0x4b0c94: ;
label_0x4b0cac: ;
label_0x4b0cb0: ;
label_0x4b0e30: ;
label_0x4b0fc4: ;
label_0x4b106c: ;
label_0x4b10a4: ;
    return;
}

// [0x4b13bc..0x4b1458]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsChoiceSheet")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidAppear:), viewDidAppear);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(viewDidAppear:), viewDidAppear);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x4b1458..0x4b1514]
- (void)dismissWithCompletion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    DYVal v30, v5, v6;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, v30, completion);
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, v30, completion);
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x38, &local_0x8, v5, v6);
    return;
}

// [0x4b1514..0x4b1580]
- (void)handleOptionTap:(id)handleOptionTap {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(handleOptionTap, @selector(tag));
    r2 = hook_or_fn_0x4b0764(r1, handleOptionTap);
    r3 = DYMsg(self, @selector(onPick));
    r4 = DYMsg(self, @selector(dismissWithCompletion:), &local_0x0);
    return;
}

// [0x4b1580..0x4b1588]
- (void)handleCancel {
    DYMsg(self, @selector(dismissWithCompletion:), 0);
    return;
}

// [0x4b1588..0x4b1594]
- (id)sheetTitle {
    return self->_sheetTitle;
}

// [0x4b1594..0x4b15a0]
- (void)setSheetTitle:(id)sheetTitle {
    self->_sheetTitle = sheetTitle;
    return;
}

// [0x4b15a0..0x4b15ac]
- (id)options {
    return self->_options;
}

// [0x4b15ac..0x4b15b8]
- (void)setOptions:(id)options {
    self->_options = options;
    return;
}

// [0x4b15b8..0x4b15c4]
- (NSInteger)selectedIndex {
    return self->_selectedIndex;
}

// [0x4b15c4..0x4b15d0]
- (void)setSelectedIndex:(NSInteger)selectedIndex {
    self->_selectedIndex = selectedIndex;
    return;
}

// [0x4b15d0..0x4b15dc]
- (id /* block */)onPick {
    return self->_onPick;
}

// [0x4b15dc..0x4b15e8]
- (void)setOnPick:(id /* block */)onPick {
    self->_onPick = onPick;
    return;
}

// [0x4b15e8..0x4b15f4]
- (id)dimView {
    return self->_dimView;
}

// [0x4b15f4..0x4b1620]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x4b1620..0x4b162c]
- (id)panelView {
    return self->_panelView;
}

// [0x4b162c..0x4b1658]
- (void)setPanelView:(id)panelView {
    self->_panelView = panelView;
    return;
}

// [0x4b1658..0x4b1664]
- (double)panelHeight {
    return self->_panelHeight;
}

// [0x4b1664..0x4b1670]
- (void)setPanelHeight:(double)panelHeight {
    self->_panelHeight = panelHeight;
    return;
}


@end
