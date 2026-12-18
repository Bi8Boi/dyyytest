// ============================================================================
//  DIXHalfSwitchSheet.mm
//  Subsystem : DIX / XStyle
//  Hierarchy : DIXHalfSwitchSheet : UIViewController
//  Layout    : Binary Class @ 0x8891c0 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 18 methods, 6 helper/hook funcs
//  Class Refs: NSUserDefaults, UIApplication, UIButton, UIColor, UIFont, UILabel, UISwipeGestureRecognizer, UISwitch (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4a7e28..0x4a7e60]
DYVal hook_or_fn_0x4a7e28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(panelGlass));
    r2 = hook_or_fn_0x492394(r1, 0, 1, arg3);
    return r1;
}

// [0x4a8980..0x4a89d8]
DYVal hook_or_fn_0x4a8980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(panelHeight));
    r4 = DYMsg(arg0[0x20], @selector(panelView));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    return r4;
}

// [0x4a89d8..0x4a89dc]
DYVal hook_or_fn_0x4a89d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(dismissViewControllerAnimated:completion:), 0, 0);
}

// [0x4a89dc..0x4a8a34]
DYVal hook_or_fn_0x4a89dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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

// [0x4a8a34..0x4a8a78] // Refs: UIColor
DYVal hook_or_fn_0x4a8a34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), &local_0x8);
    return r1;
}

// [0x4a8a78..0x4a8b6c] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x4a8a78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d2 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4a8b44;

label_0x4a8ac8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4a8ad8;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x4a8b20;
    r7 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r8 = DYMsg(r7, @selector(firstObject));
    r9 = DYMsg(r8, @selector(safeAreaInsets));
    if (d2 > 0.0) goto label_0x4a8b38;
    if ((0 + 1) < r3) goto label_0x4a8acc;
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x4a8ac8;
    goto label_0x4a8b44;
    r11 = DYMsg(r8, @selector(safeAreaInsets));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4a8b68;
    return v30;

label_0x4a8b68: ;

label_0x4a8acc: ;
label_0x4a8ad8: ;
label_0x4a8b20: ;
label_0x4a8b38: ;
label_0x4a8b44: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIXHalfSwitchSheet

@implementation DIXHalfSwitchSheet

// [0x4a7e60..0x4a7ef0]
- (id)initWithTitle:(id)title items:(id)items onChanged:(id /* block */)onChanged {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXHalfSwitchSheet")), @selector(initWithNibName:bundle:), 0, 0);
    if (!r1) goto label_0x4a7ed8;
    r2 = DYMsg(title, @selector(copy));
    ((DIXHalfSwitchSheet *)(id)DYVal(r1))->_sheetTitle = r2;
    r3 = DYMsg(items, @selector(copy));
    ((DIXHalfSwitchSheet *)(id)DYVal(r1))->_items = r3;
    r4 = DYMsg(onChanged, @selector(copy));
    ((DIXHalfSwitchSheet *)(id)DYVal(r1))->_onChanged = r4;
    r5 = DYMsg(r1, @selector(setModalPresentationStyle:), 5);
    r6 = DYMsg(r1, @selector(setModalTransitionStyle:), 2);
    return r1;

label_0x4a7ed8: ;
    return (id)DYVal();
}

// [0x4a7ef0..0x4a862c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d13 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXHalfSwitchSheet")), @selector(viewDidLoad));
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
    r12 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(dismissSheet));
    r13 = DYMsg(self->_dimView, @selector(addGestureRecognizer:), r12);
    r14 = DYMsg(self, @selector(view));
    r15 = DYMsg(r14, @selector(addSubview:), self->_dimView);
    r16 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_panelView = r16;
    r17 = hook_or_fn_0x4a8a34(16777215, 0x161618, self->_dimView, @selector(dismissSheet));
    r18 = DYMsg(self->_panelView, @selector(setBackgroundColor:), r17);
    r19 = DYMsg(self->_panelView, @selector(layer));
    r20 = DYMsg(r19, @selector(setCornerRadius:), 26);
    r21 = DYMsg(self->_panelView, @selector(layer));
    r22 = DYMsg(r21, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r23 = DYMsg(self->_panelView, @selector(layer));
    r24 = DYMsg(r23, @selector(setMaskedCorners:), 3);
    r25 = DYMsg(self->_panelView, @selector(layer));
    r26 = DYMsg(r25, @selector(setBorderWidth:), 0.5);
    r27 = hook_or_fn_0x4a8a34(0, 16777215, 3, @selector(dismissSheet));
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(self->_panelView, @selector(layer));
    r30 = DYMsg(r29, @selector(setBorderColor:), r28);
    r31 = DYMsg(self, @selector(view));
    r32 = DYMsg(r31, @selector(addSubview:), self->_panelView);
    r33 = DYMsg(DYMsg(objc_getClass("UISwipeGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(dismissSheet));
    r34 = DYMsg(r33, @selector(setDirection:), 8);
    r35 = DYMsg(self->_panelView, @selector(addGestureRecognizer:), r33);
    r36 = DYMsg(self, @selector(view));
    r37 = DYMsg(r36, @selector(bounds));
    r38 = DYCallSDK(CGRectGetWidth, r37, 16777215, r33, @selector(dismissSheet));
    r39 = hook_or_fn_0x4a8a78(r36, 16777215, r33, @selector(dismissSheet));
    r40 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d8 + -36) * 0.5), 10, 36, 4));
    r41 = hook_or_fn_0x4a8a34(0x8e8e93, 0x8e8e93, r33, @selector(dismissSheet));
    r42 = DYMsg(r40, @selector(setBackgroundColor:), r41);
    r43 = DYMsg(r40, @selector(layer));
    r44 = DYMsg(r43, @selector(setCornerRadius:), 2);
    r45 = DYMsg(self->_panelView, @selector(addSubview:), r40);
    r46 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(24, 26, (d8 + -48), 24));
    r47 = DYMsg(self, @selector(sheetTitle));
    r48 = DYMsg(r46, @selector(setText:), r47);
    r49 = DYMsg(r46, @selector(setTextAlignment:), 1);
    r50 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(dismissSheet));
    r51 = DYMsg(r46, @selector(setFont:), r50);
    r52 = hook_or_fn_0x4a8a34(0x111111, 0xf5f5f7, r50, @selector(dismissSheet));
    r53 = DYMsg(r46, @selector(setTextColor:), r52);
    r54 = DYMsg(self->_panelView, @selector(addSubview:), r46);
    r55 = hook_or_fn_0x4a8a34(0xf3f4f6, 0x222226, r46, @selector(dismissSheet));
    r56 = hook_or_fn_0x4a8a34(0x111111, 0xf5f5f7, r46, @selector(dismissSheet));

label_0x4a829c: ;
    r57 = DYMsg(self, @selector(items));
    r58 = DYMsg(r57, @selector(count));
    if (0 >= r58) goto label_0x4a84bc;
    r59 = DYMsg(self, @selector(items));
    r60 = DYMsg(r59, @selector(objectAtIndexedSubscript:), 0);
    r61 = DYMsg(r60, @selector(objectForKeyedSubscript:), @"key");
    r62 = DYMsg(r60, @selector(objectForKeyedSubscript:), @"title");
    r63 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, d1, d2, d3));
    r64 = DYMsg(r63, @selector(setBackgroundColor:), r55);
    r65 = DYMsg(r63, @selector(layer));
    r66 = DYMsg(r65, @selector(setCornerRadius:), 14);
    r67 = DYMsg(r63, @selector(layer));
    r68 = DYMsg(r67, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r69 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 0.0, d2, d3));
    r70 = DYMsg(r69, @selector(setText:), r62);
    r71 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r62, v3);
    r72 = DYMsg(r69, @selector(setFont:), r71);
    r73 = DYMsg(r69, @selector(setTextColor:), r56);
    r74 = DYMsg(r63, @selector(addSubview:), r69);
    r75 = DYMsg(objc_getClass("UISwitch"), @selector(new));
    r76 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r77 = DYMsg(r76, @selector(boolForKey:), r61);
    r78 = DYMsg(r75, @selector(setOn:), r77);
    r79 = hook_or_fn_0x4a8a34(0x111111, 16777215, r77);
    r80 = DYMsg(r75, @selector(setOnTintColor:), r79);
    r81 = hook_or_fn_0x4a8a34(16777215, 0x111111, r79);
    r82 = DYMsg(r75, @selector(setThumbTintColor:), r81);
    r83 = DYMsg(r75, @selector(setTag:), 0);
    r84 = DYMsg(r75, @selector(addTarget:action:forControlEvents:), self, @selector(handleSwitch:), 0x1000);
    r85 = DYMsg(r75, @selector(sizeToFit));
    r86 = DYMsg(r75, @selector(bounds));
    r87 = DYCallSDK(CGRectGetWidth, r86, 0x111111, self, @selector(handleSwitch:));
    r88 = DYMsg(r75, @selector(bounds));
    r89 = DYCallSDK(CGRectGetHeight, r88, 0x111111, self, @selector(handleSwitch:));
    r90 = DYMsg(r75, @selector(bounds));
    r91 = DYCallSDK(CGRectGetWidth, r90, 0x111111, self, @selector(handleSwitch:));
    r92 = DYMsg(r75, @selector(bounds));
    r93 = DYCallSDK(CGRectGetHeight, r92, 0x111111, self, @selector(handleSwitch:));
    r94 = DYMsg(r75, @selector(setFrame:), CGRectMake((d13 - (d11 - 1)), 0.5, d2, d3));
    r95 = DYMsg(r63, @selector(addSubview:), r75);
    r96 = DYMsg(self->_panelView, @selector(addSubview:), r63);
    goto label_0x4a829c;

label_0x4a84bc: ;
    r97 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r98 = DYMsg(r97, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    r99 = hook_or_fn_0x4a8a34(0x111111, 0xf5f5f7, 1);
    r100 = DYMsg(r97, @selector(setBackgroundColor:), r99);
    r101 = DYMsg(r97, @selector(layer));
    r102 = DYMsg(r101, @selector(setCornerRadius:), 14);
    r103 = DYMsg(r97, @selector(layer));
    r104 = DYMsg(r103, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r105 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), DYVal(kCACornerCurveContinuous), v3);
    r106 = DYMsg(r97, @selector(titleLabel));
    r107 = DYMsg(r106, @selector(setFont:), r105);
    r108 = DYMsg(r97, @selector(setTitle:forState:), @"完成", 0);
    r109 = hook_or_fn_0x4a8a34(16777215, 0x111111, @"完成", 0);
    r110 = DYMsg(r97, @selector(setTitleColor:forState:), r109, 0);
    r111 = DYMsg(r97, @selector(addTarget:action:forControlEvents:), self, @selector(dismissSheet), 64);
    r112 = DYMsg(self->_panelView, @selector(addSubview:), r97);
    self->_panelHeight = ((18 + ((d15 + 6) + 46)) + 6);
    r113 = DYMsg(self, @selector(view));
    r114 = DYMsg(r113, @selector(bounds));
    r115 = DYCallSDK(CGRectGetHeight, r114, 0x111111, r97, @selector(dismissSheet));
    r116 = DYMsg(self->_panelView, @selector(setFrame:), CGRectMake(0.0, 18, d2, self->_panelHeight));
    return;
}

// [0x4a862c..0x4a86c8]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXHalfSwitchSheet")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidAppear:), viewDidAppear);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(viewDidAppear:), viewDidAppear);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x4a86c8..0x4a87e4]
- (void)handleSwitch:(id)handleSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = DYMsg(handleSwitch, @selector(tag));
    if (((r1 >> 63) & 1)) goto label_0x4a87d8;
    r2 = DYMsg(handleSwitch, @selector(tag));
    r3 = DYMsg(self, @selector(items));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x4a87d8;
    r5 = DYMsg(self, @selector(items));
    r6 = DYMsg(handleSwitch, @selector(tag));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"key");
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x4a87d4;
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(handleSwitch, @selector(isOn));
    r12 = DYMsg(r10, @selector(setBool:forKey:), r11, r8);
    r13 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r14 = DYMsg(r13, @selector(synchronize));
    r15 = hook_or_fn_0x487404(r13, r11, r8);
    r16 = hook_or_fn_0x45686c(r15, r11, r8);
    r17 = DYMsg(self, @selector(onChanged));
    if (!r17) goto label_0x4a87d4;
    r18 = DYMsg(self, @selector(onChanged));
    (r18[0x10])(r18, _cmd, r11, r8);
    return;

label_0x4a87d8: ;
    return;

label_0x4a87d4: ;
    return;
}

// [0x4a87e4..0x4a887c]
- (void)dismissSheet {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2);
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5);
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;
}

// [0x4a887c..0x4a8888]
- (id)sheetTitle {
    return self->_sheetTitle;
}

// [0x4a8888..0x4a8894]
- (void)setSheetTitle:(id)sheetTitle {
    self->_sheetTitle = sheetTitle;
    return;
}

// [0x4a8894..0x4a88a0]
- (id)items {
    return self->_items;
}

// [0x4a88a0..0x4a88ac]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x4a88ac..0x4a88b8]
- (id /* block */)onChanged {
    return self->_onChanged;
}

// [0x4a88b8..0x4a88c4]
- (void)setOnChanged:(id /* block */)onChanged {
    self->_onChanged = onChanged;
    return;
}

// [0x4a88c4..0x4a88d0]
- (id)dimView {
    return self->_dimView;
}

// [0x4a88d0..0x4a88fc]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x4a88fc..0x4a8908]
- (id)panelView {
    return self->_panelView;
}

// [0x4a8908..0x4a8934]
- (void)setPanelView:(id)panelView {
    self->_panelView = panelView;
    return;
}

// [0x4a8934..0x4a8940]
- (double)panelHeight {
    return self->_panelHeight;
}

// [0x4a8940..0x4a894c]
- (void)setPanelHeight:(double)panelHeight {
    self->_panelHeight = panelHeight;
    return;
}


@end
