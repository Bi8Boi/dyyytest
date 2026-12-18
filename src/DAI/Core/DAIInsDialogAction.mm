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
    r1 = [(id)*(arg0 + 0x38) resignFirstResponder];
    r2 = [arg0[0x20] view];
    r3 = [(id)r2 setUserInteractionEnabled:0];
    r4 = [UIView animateWithDuration:0 delay:&local_0x30 options:&local_0x0 animations:v5 completion:v6];
    return arg1;
    r5 = __Unwind_Resume(arg1, (arg0 + 0x40), 0, &local_0x30);
    return (DYVal)DYVal();
}

// [0x1d2394..0x1d241c]
DYVal hook_or_fn_0x1d2394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [(id)*(arg0 + 0x30) text];
    r2 = (*(arg0 + 0x30)[0x10])(*(arg0 + 0x30), &local_0x0, arg2, arg3);
    return ((r1 == 0) ? @"" : r1);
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
    r1 = [UIView animateWithDuration:arg2 delay:&local_0x30 usingSpringWithDamping:&local_0x8 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return arg0[0x20];
    r2 = __Unwind_Resume(arg0[0x20], (arg0 + 0x30), arg2, &local_0x30);
    return (DYVal)DYVal();
}

// [0x1d24dc..0x1d2508]
DYVal hook_or_fn_0x1d24dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x28] setAlpha:1];
    r3 = [arg0[0x28] setTransform:&local_0x0];
    return r3;
}

// [0x1d2508..0x1d2528]
DYVal hook_or_fn_0x1d2508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) becomeFirstResponder];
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), 7, arg3);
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), arg2, arg3);
}

// [0x1d25a8..0x1d25dc]
DYVal hook_or_fn_0x1d25a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = [arg0[0x28] setAlpha:0.0];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = [arg0[0x28] setTransform:&local_0x0];
    return r4;
}

// [0x1d25dc..0x1d2604]
DYVal hook_or_fn_0x1d25dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) dismissViewControllerAnimated:0 completion:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x1d2604..0x1d2648] // Refs: UIColor
DYVal hook_or_fn_0x1d2604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = [UIColor colorWithDynamicProvider:&local_0x8];
    return r1;
}

// [0x1d2648..0x1d2940] // Refs: UIAction, UIButton, UIFont
DYVal hook_or_fn_0x1d2648(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x8;
    DYVal v0;
    r1 = [UIButton buttonWithType:1];
    r2 = [(id)arg1 title];
    r3 = [(id)r1 setTitle:((r2 == 0) ? @"确定" : r2) forState:0];
    r4 = [(id)r1 titleLabel];
    r5 = [(id)r4 setLineBreakMode:4];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setCornerRadius:13];
    r8 = [(id)r1 layer];
    r9 = [(id)r8 setCornerCurve:(*kCACornerCurveContinuous)];
    r10 = [(id)arg1 style];
    if (!r10) goto label_0x1d275c;
    r11 = [(id)arg1 style];
    if (r11 != 2) goto label_0x1d2790;
    r12 = [arg0[0x40] coralDanger];
    r13 = [(id)r12 colorWithAlphaComponent:(*kCACornerCurveContinuous)];
    r14 = [(id)r1 setBackgroundColor:r13];
    r15 = [arg0[0x40] coralDanger];
    goto label_0x1d27f4;

label_0x1d275c: ;
    r16 = [arg0[0x40] monoAccentBg];
    r17 = [(id)r1 setBackgroundColor:r16];
    r18 = [arg0[0x40] monoAccentFg];
    goto label_0x1d27d4;
    r19 = [(id)arg1 style];
    r20 = [arg0[0x40] monoSoftBg];
    r21 = [(id)r1 setBackgroundColor:r20];
    if (r19 != 1) goto label_0x1d27dc;
    r22 = [arg0[0x40] primaryText];

label_0x1d27d4: ;
    goto label_0x1d27f4;

label_0x1d27dc: ;
    r23 = [(id)v0 secondaryText];

label_0x1d27f4: ;
    r24 = [(id)r1 setTitleColor:r23 forState:0];
    r25 = [UIFont systemFontOfSize:r23 weight:0];
    r26 = [(id)r1 titleLabel];
    r27 = [(id)r26 setFont:r25];
    r28 = [(id)r1 heightAnchor];
    r29 = [(id)r28 constraintEqualToConstant:r25];
    r30 = [(id)r29 setActive:1];
    r31 = [(id)arg1 handler];
    r32 = [(id)r31 copy];
    r33 = [UIAction actionWithHandler:&local_0x8];
    r34 = [(id)r1 addAction:r33 forControlEvents:64];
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
    r1 = [arg0[0x20] view];
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [UIView animateWithDuration:0 delay:&local_0x30 options:&local_0x0 animations:v5 completion:v6];
    return arg1;
    r4 = __Unwind_Resume(arg1, (arg0 + 0x40), 0, &local_0x30);
    return (DYVal)DYVal();
}

// [0x1d29d8..0x1d2a5c] // Refs: UIView
DYVal hook_or_fn_0x1d29d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v5, v6, v7;
    r1 = [UIView animateWithDuration:arg2 delay:&local_0x0 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return arg0[0x20];
}

// [0x1d2a5c..0x1d2a88]
DYVal hook_or_fn_0x1d2a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x28] setAlpha:1];
    r3 = [arg0[0x28] setTransform:&local_0x0];
    return r3;
}

// [0x1d2a88..0x1d2abc]
DYVal hook_or_fn_0x1d2a88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = [arg0[0x28] setAlpha:0.0];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = [arg0[0x28] setTransform:&local_0x0];
    return r4;
}

// [0x1d2abc..0x1d2b0c]
DYVal hook_or_fn_0x1d2abc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = [(id)*(arg0 + 0x28) dismissViewControllerAnimated:0 completion:&local_0x8];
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
    r1 = [arg0[0x20] view];
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [UIView animateWithDuration:0 delay:&local_0x30 options:&local_0x0 animations:v5 completion:v6];
    return arg1;
    r4 = __Unwind_Resume(arg1, (arg0 + 0x40), 0, &local_0x30);
    return (DYVal)DYVal();
}

// [0x1d2bb4..0x1d2be8]
DYVal hook_or_fn_0x1d2bb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = [arg0[0x28] setAlpha:0.0];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = [arg0[0x28] setTransform:&local_0x0];
    return r4;
}

// [0x1d2be8..0x1d2c38]
DYVal hook_or_fn_0x1d2be8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = [(id)*(arg0 + 0x28) dismissViewControllerAnimated:0 completion:&local_0x8];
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
    r1 = [(id)arg1 userInterfaceStyle];
    r2 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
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
    r1 = [DAITheme primaryText];
    r2 = [DAITheme amberSymbol:@"checkmark.circle.fill" tint:r1];
    r3 = [(id)*(arg0 + 0x38) setImage:r2];
    r4 = [DAITheme monoSoftBg];
    r5 = [(id)*(arg0 + 0x40) setBackgroundColor:r4];
    r6 = [DAITheme primaryText];
    goto label_0x1d2fac;

label_0x1d2e14: ;
    r7 = [DAITheme secondaryText];
    r8 = [DAITheme amberSymbol:@"circle" tint:r7];
    r9 = [(id)*(arg0 + 0x38) setImage:r8];
    if (arg0[0x50] != 1) goto label_0x1d2f58;
    r10 = [DAITheme monoSoftBg];
    r11 = [(id)*(arg0 + 0x40) setBackgroundColor:r10];
    r12 = [DAITheme cardBorder];
    r13 = [(id)r12 CGColor];
    r14 = [(id)*(arg0 + 0x40) layer];
    r15 = [(id)r14 setBorderColor:r13];
    goto label_0x1d2fe0;

label_0x1d2ed0: ;
    r16 = [(id)v0 amberAccent];
    r17 = [(id)r12 amberSymbol:@"checkmark.circle.fill" tint:r16];
    r18 = [(id)*(arg0 + 0x38) setImage:r17];
    r19 = [r13[0xd08] amberSoftBg];
    r20 = [(id)*(arg0 + 0x40) setBackgroundColor:r19];
    r21 = [r13[0xd08] amberAccent];
    goto label_0x1d2fac;

label_0x1d2f58: ;
    r22 = [(id)v0 coralDanger];
    r23 = [(id)r22 colorWithAlphaComponent:v2];
    r24 = [(id)*(arg0 + 0x40) setBackgroundColor:r23];
    r25 = [r13[0xd08] coralDanger];

label_0x1d2fac: ;
    r26 = [(id)v0 colorWithAlphaComponent:v2];
    r27 = [(id)r26 CGColor];
    r28 = [(id)*(arg0 + 0x40) layer];
    r29 = [(id)r28 setBorderColor:r27];
    if (arg0[0x30][0x8][0x18] <= 0) goto label_0x1d3004;
    goto label_0x1d300c;
    r30 = [(id)*(arg0 + 0x48) setEnabled:r27];
    r31 = [(id)*(arg0 + 0x48) setAlpha:0.38];
    if (arg0[0x30][0x8][0x18] < 1) goto label_0x1d308c;
    r32 = [NSString stringWithFormat:@"请先仔细阅读 (%lds)"];
    r33 = [(id)*(arg0 + 0x48) setTitle:r32 forState:0];
    goto label_0x1d30c8;
    if (!(r32[0x28][0x8][0x18] & 1)) goto label_0x1d30a8;
    goto label_0x1d30c4;

label_0x1d30a8: ;
    r34 = [(id)*(r32 + 0x48) setTitle:((r32[0x50] != 0) ? @"请先勾选上方确认" : @"请先勾选上方免责承诺") forState:0];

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

// [0x1d2cd4..0x1d2cf0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x1d2cf0..0x1d2d48]
+ (id)actionWithTitle:(id)title style:(NSInteger)style handler:(id /* block */)handler {
    DYVal r1, r2, r3, r4;
    r1 = [self new];
    r2 = [(id)r1 setTitle:((title == 0) ? @"" : title)];
    r3 = [(id)r1 setStyle:style];
    r4 = [(id)r1 setHandler:handler];
    return r1;
}

@end
