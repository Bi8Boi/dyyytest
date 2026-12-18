// ============================================================================
//  DAIInsDialogAction.mm
//  Subsystem : DAI / Core
//  Hierarchy : DAIInsDialogAction : NSObject
//  Layout    : Binary Class @ 0x889698 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 8 methods, 29 helper/hook funcs
//  Class Refs: DAITheme, NSString, UIAction, UIButton, UIColor, UIFont, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1d22f0..0x1d2394] // Refs: UIView
DYVal hook_or_fn_0x1d22f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6;
    r1 = DYMsg(*(arg0 + 0x38), @selector(resignFirstResponder));
    r2 = DYMsg(arg0[0x20], @selector(view));
    r3 = DYMsg(r2, @selector(setUserInteractionEnabled:), 0);
    r4 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0, &local_0x30, &local_0x0, v5, v6);
    return arg1;
    r5 = __Unwind_Resume(arg1, (arg0 + 0x40), 0, &local_0x30);
    return (DYVal)DYVal();
}

// [0x1d2394..0x1d241c]
DYVal hook_or_fn_0x1d2394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(*(arg0 + 0x30), @selector(text));
    r2 = (*(arg0 + 0x30)[0x10])(*(arg0 + 0x30), &local_0x0, arg2, arg3);
    return ((r1 == 0) ? DYVal(@"" ) : DYVal(r1));
}

// [0x1d241c..0x1d2424]
DYVal hook_or_fn_0x1d241c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x1d2424..0x1d242c]
DYVal hook_or_fn_0x1d2424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x1d242c..0x1d24dc] // Refs: UIView
DYVal hook_or_fn_0x1d242c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), arg2, &local_0x30, &local_0x8, v5, v6, v7, 0x5c0000);
    return arg0[0x20];
    r2 = __Unwind_Resume(arg0[0x20], (arg0 + 0x30), arg2, &local_0x30);
    return (DYVal)DYVal();
}

// [0x1d24dc..0x1d2508]
DYVal hook_or_fn_0x1d24dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x28], @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x1d2508..0x1d2528]
DYVal hook_or_fn_0x1d2508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(becomeFirstResponder));
    return *(arg0 + 0x20);
}

// [0x1d2528..0x1d254c]
DYVal hook_or_fn_0x1d2528(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    return __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
}

// [0x1d254c..0x1d256c]
DYVal hook_or_fn_0x1d254c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), 7, arg3);
}

// [0x1d256c..0x1d2580]
DYVal hook_or_fn_0x1d256c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x1d257c;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x1d257c: ;
    return v0;
}

// [0x1d2580..0x1d25a8]
DYVal hook_or_fn_0x1d2580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), arg2, arg3);
}

// [0x1d25a8..0x1d25dc]
DYVal hook_or_fn_0x1d25a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYMsg(arg0[0x28], @selector(setAlpha:), 0.0);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0x0);
    return r4;
}

// [0x1d25dc..0x1d2604]
DYVal hook_or_fn_0x1d25dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(dismissViewControllerAnimated:completion:), 0, arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x1d2604..0x1d2648] // Refs: UIColor
DYVal hook_or_fn_0x1d2604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), &local_0x8);
    return r1;
}

// [0x1d2648..0x1d2940] // Refs: UIAction, UIButton, UIFont
DYVal hook_or_fn_0x1d2648(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x8;
    DYVal v0;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r2 = DYMsg(arg1, @selector(title));
    r3 = DYMsg(r1, @selector(setTitle:forState:), ((r2 == 0) ? DYVal(@"确定" ) : DYVal(r2)), 0);
    r4 = DYMsg(r1, @selector(titleLabel));
    r5 = DYMsg(r4, @selector(setLineBreakMode:), 4);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerRadius:), 13);
    r8 = DYMsg(r1, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r10 = DYMsg(arg1, @selector(style));
    if (!r10) goto label_0x1d275c;
    r11 = DYMsg(arg1, @selector(style));
    if (r11 != 2) goto label_0x1d2790;
    r12 = DYMsg(arg0[0x40], @selector(coralDanger));
    r13 = DYMsg(r12, @selector(colorWithAlphaComponent:), DYVal(kCACornerCurveContinuous));
    r14 = DYMsg(r1, @selector(setBackgroundColor:), r13);
    r15 = DYMsg(arg0[0x40], @selector(coralDanger));
    goto label_0x1d27f4;

label_0x1d275c: ;
    r16 = DYMsg(arg0[0x40], @selector(monoAccentBg));
    r17 = DYMsg(r1, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(arg0[0x40], @selector(monoAccentFg));
    goto label_0x1d27d4;
    r19 = DYMsg(arg1, @selector(style));
    r20 = DYMsg(arg0[0x40], @selector(monoSoftBg));
    r21 = DYMsg(r1, @selector(setBackgroundColor:), r20);
    if (r19 != 1) goto label_0x1d27dc;
    r22 = DYMsg(arg0[0x40], @selector(primaryText));

label_0x1d27d4: ;
    goto label_0x1d27f4;

label_0x1d27dc: ;
    r23 = DYMsg(v0, @selector(secondaryText));

label_0x1d27f4: ;
    r24 = DYMsg(r1, @selector(setTitleColor:forState:), r23, 0);
    r25 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r23, 0);
    r26 = DYMsg(r1, @selector(titleLabel));
    r27 = DYMsg(r26, @selector(setFont:), r25);
    r28 = DYMsg(r1, @selector(heightAnchor));
    r29 = DYMsg(r28, @selector(constraintEqualToConstant:), r25);
    r30 = DYMsg(r29, @selector(setActive:), 1);
    r31 = DYMsg(arg1, @selector(handler));
    r32 = DYMsg(r31, @selector(copy));
    r33 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x8);
    r34 = DYMsg(r1, @selector(addAction:forControlEvents:), r33, 64);
    return r1;
    r35 = __Unwind_Resume(r1, (arg0 + 0x38), r33, 64);

label_0x1d2790: ;
    return (DYVal)DYVal();
}

// [0x1d2940..0x1d29d8] // Refs: UIView
DYVal hook_or_fn_0x1d2940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6;
    r1 = DYMsg(arg0[0x20], @selector(view));
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0, &local_0x30, &local_0x0, v5, v6);
    return arg1;
    r4 = __Unwind_Resume(arg1, (arg0 + 0x40), 0, &local_0x30);
    return (DYVal)DYVal();
}

// [0x1d29d8..0x1d2a5c] // Refs: UIView
DYVal hook_or_fn_0x1d29d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), arg2, &local_0x0, 0, v5, v6, v7, 0x5c0000);
    return arg0[0x20];
}

// [0x1d2a5c..0x1d2a88]
DYVal hook_or_fn_0x1d2a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x28], @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x1d2a88..0x1d2abc]
DYVal hook_or_fn_0x1d2a88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYMsg(arg0[0x28], @selector(setAlpha:), 0.0);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0x0);
    return r4;
}

// [0x1d2abc..0x1d2b0c]
DYVal hook_or_fn_0x1d2abc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(*(arg0 + 0x28), @selector(dismissViewControllerAnimated:completion:), 0, &local_0x8);
    return arg0[0x20];
}

// [0x1d2b0c..0x1d2b1c]
DYVal hook_or_fn_0x1d2b0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x1d2b18;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x1d2b18: ;
    return v0;
}

// [0x1d2b1c..0x1d2bb4] // Refs: UIView
DYVal hook_or_fn_0x1d2b1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6;
    r1 = DYMsg(arg0[0x20], @selector(view));
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0, &local_0x30, &local_0x0, v5, v6);
    return arg1;
    r4 = __Unwind_Resume(arg1, (arg0 + 0x40), 0, &local_0x30);
    return (DYVal)DYVal();
}

// [0x1d2bb4..0x1d2be8]
DYVal hook_or_fn_0x1d2bb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYMsg(arg0[0x28], @selector(setAlpha:), 0.0);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0x0);
    return r4;
}

// [0x1d2be8..0x1d2c38]
DYVal hook_or_fn_0x1d2be8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(*(arg0 + 0x28), @selector(dismissViewControllerAnimated:completion:), 0, &local_0x8);
    return arg0[0x20];
}

// [0x1d2c38..0x1d2c48]
DYVal hook_or_fn_0x1d2c38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x1d2c44;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x1d2c44: ;
    return v0;
}

// [0x1d2c48..0x1d2cbc] // Refs: UIColor
DYVal hook_or_fn_0x1d2c48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    return r2;
}

// [0x1d2d48..0x1d2d4c]
DYVal hook_or_fn_0x1d2d48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x1d2d4c..0x1d2d50]
DYVal hook_or_fn_0x1d2d4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x1d2d50..0x1d30d4] // Refs: DAITheme, NSString
DYVal hook_or_fn_0x1d2d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v0, v2;
    if (arg0[0x28][0x8][0x18] != 1) goto label_0x1d2e14;
    if (arg0[0x50] != 1) goto label_0x1d2ed0;
    r1 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(amberSymbol:tint:), @"checkmark.circle.fill", r1);
    r3 = DYMsg(*(arg0 + 0x38), @selector(setImage:), r2);
    r4 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r5 = DYMsg(*(arg0 + 0x40), @selector(setBackgroundColor:), r4);
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    goto label_0x1d2fac;

label_0x1d2e14: ;
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(amberSymbol:tint:), @"circle", r7);
    r9 = DYMsg(*(arg0 + 0x38), @selector(setImage:), r8);
    if (arg0[0x50] != 1) goto label_0x1d2f58;
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r11 = DYMsg(*(arg0 + 0x40), @selector(setBackgroundColor:), r10);
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(*(arg0 + 0x40), @selector(layer));
    r15 = DYMsg(r14, @selector(setBorderColor:), r13);
    goto label_0x1d2fe0;

label_0x1d2ed0: ;
    r16 = DYMsg(v0, @selector(amberAccent));
    r17 = DYMsg(r12, @selector(amberSymbol:tint:), @"checkmark.circle.fill", r16);
    r18 = DYMsg(*(arg0 + 0x38), @selector(setImage:), r17);
    r19 = DYMsg(r13[0xd08], @selector(amberSoftBg));
    r20 = DYMsg(*(arg0 + 0x40), @selector(setBackgroundColor:), r19);
    r21 = DYMsg(r13[0xd08], @selector(amberAccent));
    goto label_0x1d2fac;

label_0x1d2f58: ;
    r22 = DYMsg(v0, @selector(coralDanger));
    r23 = DYMsg(r22, @selector(colorWithAlphaComponent:), v2);
    r24 = DYMsg(*(arg0 + 0x40), @selector(setBackgroundColor:), r23);
    r25 = DYMsg(r13[0xd08], @selector(coralDanger));

label_0x1d2fac: ;
    r26 = DYMsg(v0, @selector(colorWithAlphaComponent:), v2);
    r27 = DYMsg(r26, @selector(CGColor));
    r28 = DYMsg(*(arg0 + 0x40), @selector(layer));
    r29 = DYMsg(r28, @selector(setBorderColor:), r27);
    if (arg0[0x30][0x8][0x18] <= 0) goto label_0x1d3004;
    goto label_0x1d300c;
    r30 = DYMsg(*(arg0 + 0x48), @selector(setEnabled:), r27);
    r31 = DYMsg(*(arg0 + 0x48), @selector(setAlpha:), 0.38);
    if (arg0[0x30][0x8][0x18] < 1) goto label_0x1d308c;
    r32 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"请先仔细阅读 (%lds)");
    r33 = DYMsg(*(arg0 + 0x48), @selector(setTitle:forState:), r32, 0);
    goto label_0x1d30c8;
    if (!(r32[0x28][0x8][0x18] & 1)) goto label_0x1d30a8;
    goto label_0x1d30c4;

label_0x1d30a8: ;
    r34 = DYMsg(*(r32 + 0x48), @selector(setTitle:forState:), ((r32[0x50] != 0) ? DYVal(@"请先勾选上方确认" ) : DYVal(@"请先勾选上方免责承诺")), 0);

label_0x1d30c8: ;
    return *(r32 + 0x48);

label_0x1d2fe0: ;
label_0x1d3004: ;
label_0x1d300c: ;
label_0x1d308c: ;
label_0x1d30c4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAIInsDialogAction

@implementation DAIInsDialogAction

// [0x1d2cbc..0x1d2cc0]
- (id)title {
    return self->_title;
}

// [0x1d2cc0..0x1d2cc4]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x1d2cc4..0x1d2cc8]
- (NSInteger)style {
    return self->_style;
}

// [0x1d2cc8..0x1d2ccc]
- (void)setStyle:(NSInteger)style {
    self->_style = style;
    return;
}

// [0x1d2ccc..0x1d2cd0]
- (id /* block */)handler {
    return self->_handler;
}

// [0x1d2cd0..0x1d2cd4]
- (void)setHandler:(id /* block */)handler {
    self->_handler = handler;
    return;
}


// [0x1d2cf0..0x1d2d48]
+ (id)actionWithTitle:(id)title style:(NSInteger)style handler:(id /* block */)handler {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(new));
    r2 = DYMsg(r1, @selector(setTitle:), ((title == 0) ? DYVal(@"" ) : DYVal(title)));
    r3 = DYMsg(r1, @selector(setStyle:), style);
    r4 = DYMsg(r1, @selector(setHandler:), handler);
    return r1;
}

@end
