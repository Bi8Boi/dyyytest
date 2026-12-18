// ============================================================================
//  DIInsTextInputModalVC.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsTextInputModalVC : UIViewController <UITextFieldDelegate>
//  Layout    : Binary Class @ 0x889648 | Instance Size: 80 bytes
//  Members   : 9 ivars, 13 properties, 25 methods, 24 helper/hook funcs
//  Pref Keys : DYInsWelcomeShown_v1
//  Class Refs: DAITheme, DISettingsRowCell, NSCharacterSet, NSString, NSUserDefaults, UIButton, UIColor, UIFont (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4c047c..0x4c0480]
DYVal hook_or_fn_0x4c047c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setBackgroundColor:), arg2);
}

// [0x4c0480..0x4c0540] // Refs: UIView
DYVal hook_or_fn_0x4c0480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x40, local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0, &local_0x40, &local_0x8, v5, v6);
    return arg0[0x20];
}

// [0x4c0540..0x4c0544]
DYVal hook_or_fn_0x4c0540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setBackgroundColor:), arg2);
}

// [0x4c0544..0x4c05e8] // Refs: UIView
DYVal hook_or_fn_0x4c0544(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x30;
    DYVal v4;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x30, &local_0x0, v4);
    return arg0[0x20];
}

// [0x4c05e8..0x4c05ec]
DYVal hook_or_fn_0x4c05e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setBackgroundColor:), arg2);
}

// [0x4c05ec..0x4c0658] // Refs: UIView
DYVal hook_or_fn_0x4c05ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x0, arg3);
    return arg0[0x20];
}

// [0x4c0658..0x4c065c]
DYVal hook_or_fn_0x4c0658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setBackgroundColor:), arg2);
}

// [0x4c065c..0x4c07fc] // Refs: DISettingsRowCell
DYVal hook_or_fn_0x4c065c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(cachedVisibleItems));
    r2 = DYMsg(r1, @selector(count));
    if (arg1 >= r2) goto label_0x4c06bc;
    r3 = DYMsg(arg0[0x20], @selector(cachedVisibleItems));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), arg1);
    goto label_0x4c06c0;
    r5 = DYMsg(arg0[0x20], @selector(tableView));
    r6 = DYMsg(r5, @selector(indexPathsForVisibleRows));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r7) goto label_0x4c07e0;

label_0x4c06f8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4c0708;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(section));
    if (r9 != arg1) goto label_0x4c07cc;
    r10 = DYMsg((*DYVal(v8))[0], @selector(row));
    if (((r10 >> 63) & 1)) goto label_0x4c07cc;
    r11 = DYMsg((*DYVal(v8))[0], @selector(row));
    r12 = NSArray0__struct.count;
    if (r11 >= r12) goto label_0x4c07cc;
    r13 = DYMsg(arg0[0x20], @selector(tableView));
    r14 = DYMsg(r13, @selector(cellForRowAtIndexPath:), (*DYVal(v8))[0]);
    r15 = DYMsg(objc_getClass("DISettingsRowCell"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, (*DYVal(v8))[0]);
    if (!(r16 & 1)) goto label_0x4c07c8;
    r17 = NSArray0__struct.count;
    if (r17 >= 2) goto label_0x4c0778;
    goto label_0x4c07a4;
    r18 = DYMsg((*DYVal(v8))[0], @selector(row));
    if (!r18) goto label_0x4c07a0;
    r19 = DYMsg((*DYVal(v8))[0], @selector(row));
    r20 = NSArray0__struct.count;
    goto label_0x4c07a4;

label_0x4c07a0: ;
    r21 = DYMsg((*DYVal(v8))[0], @selector(row));
    r22 = DYMsg(NSArray0__struct, @selector(objectAtIndexedSubscript:), r21);
    r23 = DYMsg(r14, @selector(configureWithItem:position:), r22, 1);
    if ((0 + 1) < r7) goto label_0x4c06fc;
    r24 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r24) goto label_0x4c06f8;
    if (stack_chk_guard != v8) goto label_0x4c07f8;
    return NSArray0__struct;

label_0x4c07f8: ;

label_0x4c06bc: ;
label_0x4c06c0: ;
label_0x4c06fc: ;
label_0x4c0708: ;
label_0x4c0778: ;
label_0x4c07a4: ;
label_0x4c07c8: ;
label_0x4c07cc: ;
label_0x4c07e0: ;
    return (DYVal)DYVal();
}

// [0x4c07fc..0x4c0864]
DYVal hook_or_fn_0x4c07fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    g_data_0x88bf4e = 0;
    if (!*(arg0 + 0x20)) goto label_0x4c0858;
    r1 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    if (!r1) goto label_0x4c0858;
    r2 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    r3 = DYMsg(r2, @selector(popViewControllerAnimated:), 1);

label_0x4c0858: ;
    return *(arg0 + 0x20);
}

// [0x4c0864..0x4c08bc]
DYVal hook_or_fn_0x4c0864(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    g_data_0x88bf4f = 0;
    if (!*(arg0 + 0x20)) goto label_0x4c08b0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(presentedViewController));
    if (!r1) goto label_0x4c08a0;
    goto label_0x4c08b0;

label_0x4c08a0: ;
    r2 = hook_or_fn_0x3812a4();
    if ((r2 & 1)) goto label_0x4c08b0;
    r3 = hook_or_fn_0x47c788(*(arg0 + 0x20));

label_0x4c08b0: ;
    return *(arg0 + 0x20);
}

// [0x4c08bc..0x4c0924] // GlobalBlock struct @ 0x74fdb8 | Keys: DYInsWelcomeShown_v1 | Refs: NSUserDefaults
DYVal __global_block_invoke_0x4c08bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), 1, @"DYInsWelcomeShown_v1");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    g_data_0x88bf4e = 0;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4c0924, 1, @"DYInsWelcomeShown_v1");
}

// [0x4c0924..0x4c0928] // GlobalBlock struct @ 0x74fdd8
DYVal __global_block_invoke_0x4c0924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3813b0(arg0, arg1, arg2, arg3);
}

// [0x4c0928..0x4c0948]
DYVal hook_or_fn_0x4c0928(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refreshState));
    return *(arg0 + 0x20);
}

// [0x4c0948..0x4c0a88] // Refs: DIInsTextInputModalVC, NSUserDefaults
DYVal hook_or_fn_0x4c0948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30;
    if (!(*DYVal(0x891058))) goto label_0x4c0a6c;
    r1 = DYMsg(objc_getClass("DIInsTextInputModalVC"), @selector(new));
    r2 = DYMsg(r1, @selector(setDialogTitle:), arg1);
    r3 = DYMsg(r1, @selector(setDialogMessage:), @"留空或点击「恢复默认」即同步当前抖音账号资料");
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(stringForKey:), arg0);
    r6 = DYMsg(r1, @selector(setInitialText:), r5);
    r7 = DYMsg(r1, @selector(setPlaceholderText:), arg2);
    r8 = DYMsg(r1, @selector(setResetTitle:), @"恢复默认");
    r9 = DYMsg(r1, @selector(setModalPresentationStyle:), 5);
    r10 = DYMsg(r1, @selector(setModalTransitionStyle:), 2);
    r11 = DYMsg(r1, @selector(setOnReset:), &local_0x30);
    r12 = DYMsg(r1, @selector(setOnSave:), &local_0x0);
    r13 = DYMsg((*DYVal(0x891058)), @selector(presentViewController:animated:completion:), r1, 1, 0);
    return arg0;

label_0x4c0a6c: ;
    return (DYVal)DYVal();
}

// [0x4c0a88..0x4c0ae0] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c0a88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(removeObjectForKey:), arg0[0x20]);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    if (!arg0[0x28]) goto label_0x4c0ad8;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg0[0x20], arg3);

label_0x4c0ad8: ;
    return hook_or_fn_0x4b5278();
}

// [0x4c0ae0..0x4c0b60] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c0ae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg1, @selector(length));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    if (!r1) goto label_0x4c0b24;
    r3 = DYMsg(r2, @selector(setObject:forKey:), arg1, arg0[0x20]);
    goto label_0x4c0b28;
    r4 = DYMsg(r3, @selector(removeObjectForKey:), arg0[0x20]);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(synchronize));
    if (!arg0[0x28]) goto label_0x4c0b50;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg0[0x20], arg0[0x20]);

label_0x4c0b50: ;
    r7 = hook_or_fn_0x4b5278();
    return arg1;

label_0x4c0b24: ;
label_0x4c0b28: ;
    return (DYVal)DYVal();
}

// [0x4c1778..0x4c1788]
DYVal hook_or_fn_0x4c1778(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x4c1784;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x4c1784: ;
    return v0;
}

// [0x4c1788..0x4c179c]
DYVal hook_or_fn_0x4c1788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x4c1798;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x4c1798: ;
    return v0;
}

// [0x4c179c..0x4c17bc]
DYVal hook_or_fn_0x4c179c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refreshState));
    return *(arg0 + 0x20);
}

// [0x4c17bc..0x4c17dc]
DYVal hook_or_fn_0x4c17bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refreshState));
    return *(arg0 + 0x20);
}

// [0x4c17dc..0x4c181c]
DYVal hook_or_fn_0x4c17dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(emblemPlate));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x4c181c..0x4c187c] // Refs: UIView
DYVal hook_or_fn_0x4c181c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, objc_getClass("UIView"));
    return r1;
}

// [0x4c187c..0x4c18ac]
DYVal hook_or_fn_0x4c187c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(emblemPlate));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x4c18ac..0x4c19e4] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x4c18ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v2, v8, w1;
    if (!arg0) goto label_0x4c19bc;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x4c19b0;

label_0x4c18e4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4c18f4;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x4c1980;
    r5 = DYMsg(arg0, r3, v2);
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x4c197c;
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r9 = DYMsg(r5, @selector(stringByTrimmingCharactersInSet:), r8);
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x4c1964;

label_0x4c1964: ;
    if (!(r10 == 0)) goto label_0x4c19b4;
    goto label_0x4c1980;
    if ((0 + 1) < r1) goto label_0x4c18e8;
    goto label_0x4c19a4;
    goto label_0x4c1990;

label_0x4c1990: ;
    if (w1 != 1) goto label_0x4c19e0;
    r11 = DYCallSDK(objc_begin_catch);
    r12 = DYCallSDK(objc_end_catch, r11);
    goto label_0x4c1980;
    r13 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r13) goto label_0x4c18e4;
    goto label_0x4c19c0;
    if (stack_chk_guard != v8) goto label_0x4c19dc;
    return @"";

label_0x4c19dc: ;

label_0x4c19e0: ;
    r14 = __Unwind_Resume();

label_0x4c18e8: ;
label_0x4c18f4: ;
label_0x4c197c: ;
label_0x4c1980: ;
label_0x4c19a4: ;
label_0x4c19b0: ;
label_0x4c19b4: ;
label_0x4c19bc: ;
label_0x4c19c0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsTextInputModalVC

@implementation DIInsTextInputModalVC

// [0x4c0b60..0x4c1438]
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
    DYVal r145, r146;
    DYVal v2, v3;
    double d1 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsTextInputModalVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.46, d2, d3));
    r8 = DYMsg(r7, @selector(setAutoresizingMask:), 18);
    r9 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCancel));
    r10 = DYMsg(r7, @selector(addGestureRecognizer:), r9);
    r11 = DYMsg(self, @selector(view));
    r12 = DYMsg(r11, @selector(addSubview:), r7);
    r13 = DYMsg(self, @selector(view));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYCallSDK(CGRectGetWidth, r14, @selector(viewDidLoad), r7, @selector(handleCancel));
    r16 = DYMsg(self, @selector(dialogMessage));
    r17 = DYMsg(r16, @selector(length));
    r18 = DYMsg(self, @selector(view));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYCallSDK(CGRectGetWidth, r19, @selector(viewDidLoad), r7, @selector(handleCancel));
    r21 = DYMsg(self, @selector(view));
    r22 = DYMsg(r21, @selector(bounds));
    r23 = DYCallSDK(CGRectGetHeight, r22, @selector(viewDidLoad), r7, @selector(handleCancel));
    r24 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((((248 - (0.0 + -40)) * 0.5) - d9) * 0.42), 212, d2, d3));
    self->_card = r24;
    r25 = hook_or_fn_0x4b177c(r18, @selector(viewDidLoad), r7, @selector(handleCancel));
    r26 = DYMsg(self->_card, @selector(setBackgroundColor:), r25);
    r27 = DYMsg(self->_card, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerRadius:), 22);
    r29 = DYMsg(self->_card, @selector(layer));
    r30 = DYMsg(r29, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r31 = DYMsg(self->_card, @selector(layer));
    r32 = DYMsg(r31, @selector(setBorderWidth:), 0.5);
    r33 = hook_or_fn_0x4b1798(r31, @selector(viewDidLoad), DYVal(kCACornerCurveContinuous), @selector(handleCancel));
    r34 = DYMsg(r33, @selector(CGColor));
    r35 = DYMsg(self->_card, @selector(layer));
    r36 = DYMsg(r35, @selector(setBorderColor:), r34);
    r37 = DYMsg(self, @selector(view));
    r38 = DYMsg(r37, @selector(addSubview:), self->_card);
    r39 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 22, d2, 24));
    r40 = DYMsg(self, @selector(dialogTitle));
    r41 = DYMsg(r39, @selector(setText:), r40);
    r42 = DYMsg(r39, @selector(setTextAlignment:), 1);
    r43 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleCancel));
    r44 = DYMsg(r39, @selector(setFont:), r43);
    r45 = hook_or_fn_0x4b078c(r43, @selector(viewDidLoad), r43, @selector(handleCancel));
    r46 = DYMsg(r39, @selector(setTextColor:), r45);
    r47 = DYMsg(self->_card, @selector(addSubview:), r39);
    r48 = DYMsg(self, @selector(dialogMessage));
    r49 = DYMsg(r48, @selector(length));
    if (!r49) goto label_0x4c0ef8;
    r50 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 52, d2, 32));
    r51 = DYMsg(self, @selector(dialogMessage));
    r52 = DYMsg(r50, @selector(setText:), r51);
    r53 = DYMsg(r50, @selector(setTextAlignment:), 1);
    r54 = DYMsg(r50, @selector(setNumberOfLines:), 2);
    r55 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 12.5);
    r56 = DYMsg(r50, @selector(setFont:), r55);
    r57 = hook_or_fn_0x4b079c(r55, @selector(viewDidLoad), r55, @selector(handleCancel));
    r58 = DYMsg(r50, @selector(setTextColor:), r57);
    r59 = DYMsg(self->_card, @selector(addSubview:), r50);
    goto label_0x4c0efc;

label_0x4c0ef8: ;

label_0x4c0efc: ;
    r60 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, d1, d2, d3));
    r61 = hook_or_fn_0x4b17cc(r60);
    r62 = DYMsg(r60, @selector(setBackgroundColor:), r61);
    r63 = DYMsg(r60, @selector(layer));
    r64 = DYMsg(r63, @selector(setCornerRadius:), 12);
    r65 = DYMsg(r60, @selector(layer));
    r66 = DYMsg(r65, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r67 = DYMsg(r60, @selector(layer));
    r68 = DYMsg(r67, @selector(setBorderWidth:), 0.5);
    r69 = hook_or_fn_0x4b1798(r67, DYVal(kCACornerCurveContinuous));
    r70 = DYMsg(r69, @selector(CGColor));
    r71 = DYMsg(r60, @selector(layer));
    r72 = DYMsg(r71, @selector(setBorderColor:), r70);
    r73 = DYMsg(self->_card, @selector(addSubview:), r60);
    r74 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 0.0, (d8 + -60), d3));
    self->_field = r74;
    r75 = DYMsg(self, @selector(initialText));
    r76 = DYMsg(self->_field, @selector(setText:), ((r75 == 0) ? DYVal(@"" ) : DYVal(r75)));
    r77 = DYMsg(self, @selector(placeholderText));
    r78 = DYMsg(self->_field, @selector(setPlaceholder:), ((r77 == 0) ? DYVal(@"" ) : DYVal(r77)));
    r79 = hook_or_fn_0x4b078c(r77, ((r77 == 0) ? DYVal(@"" ) : DYVal(r77)));
    r80 = DYMsg(self->_field, @selector(setTextColor:), r79);
    r81 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14.5);
    r82 = DYMsg(self->_field, @selector(setFont:), r81);
    r83 = DYMsg(self->_field, @selector(setClearButtonMode:), 1);
    r84 = DYMsg(self->_field, @selector(setAutocorrectionType:), 1);
    r85 = DYMsg(self->_field, @selector(setAutocapitalizationType:), 0);
    r86 = DYMsg(self->_field, @selector(setReturnKeyType:), 9);
    r87 = DYMsg(self->_field, @selector(setDelegate:), self);
    r88 = DYMsg(r60, @selector(addSubview:), self->_field);
    r89 = DYMsg(r60, @selector(frame));
    r90 = DYCallSDK(CGRectGetMaxY, r89, self->_field);
    r91 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r92 = DYMsg(r91, @selector(setFrame:), CGRectMake(18, 16, (d8 + -60), d3));
    r93 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r94 = DYMsg(r91, @selector(setBackgroundColor:), r93);
    r95 = DYMsg(r91, @selector(layer));
    r96 = DYMsg(r95, @selector(setCornerRadius:), 12);
    r97 = DYMsg(r91, @selector(layer));
    r98 = DYMsg(r97, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r99 = DYMsg(r91, @selector(setTitle:forState:), @"保存", 0);
    r100 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r101 = DYMsg(r91, @selector(setTitleColor:forState:), r100, 0);
    r102 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r100, 0);
    r103 = DYMsg(r91, @selector(titleLabel));
    r104 = DYMsg(r103, @selector(setFont:), r102);
    r105 = DYMsg(r91, @selector(addTarget:action:forControlEvents:), self, @selector(handleSave), 64);
    r106 = DYMsg(self->_card, @selector(addSubview:), r91);
    r107 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r108 = DYMsg(r107, @selector(setFrame:), CGRectMake(18, 16, (d8 + -60), 38));
    r109 = hook_or_fn_0x4b17cc(r108, 0, @selector(handleSave));
    r110 = DYMsg(r107, @selector(setBackgroundColor:), r109);
    r111 = DYMsg(r107, @selector(layer));
    r112 = DYMsg(r111, @selector(setCornerRadius:), 11);
    r113 = DYMsg(self, @selector(resetTitle));
    r114 = DYMsg(r113, @selector(length));
    if (!r114) goto label_0x4c1258;
    r115 = DYMsg(self, @selector(resetTitle));
    goto label_0x4c1260;

label_0x4c1258: ;
    r116 = DYMsg(r107, @selector(setTitle:forState:), @"恢复默认", 0);
    if (!r114) goto label_0x4c1270;
    r117 = DYMsg(objc_getClass("DAITheme"), @selector(coralDanger));
    r118 = DYMsg(r107, @selector(setTitleColor:forState:), r117, 0);
    r119 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r117, 0);
    r120 = DYMsg(r107, @selector(titleLabel));
    r121 = DYMsg(r120, @selector(setFont:), r119);
    r122 = DYMsg(r107, @selector(addTarget:action:forControlEvents:), self, @selector(handleReset), 64);
    r123 = DYMsg(self->_card, @selector(addSubview:), r107);
    r124 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r125 = DYMsg(r124, @selector(setFrame:), CGRectMake(((d9 + 18) + 8), 8, d2, 38));
    r126 = hook_or_fn_0x4b17cc(r125, 0, @selector(handleReset));
    r127 = DYMsg(r124, @selector(setBackgroundColor:), r126);
    r128 = DYMsg(r124, @selector(layer));
    r129 = DYMsg(r128, @selector(setCornerRadius:), 11);
    r130 = DYMsg(r124, @selector(setTitle:forState:), @"取消", 0);
    r131 = hook_or_fn_0x4b079c(r130, @"取消", 0);
    r132 = DYMsg(r124, @selector(setTitleColor:forState:), r131, 0);
    r133 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r131, 0);
    r134 = DYMsg(r124, @selector(titleLabel));
    r135 = DYMsg(r134, @selector(setFont:), r133);
    r136 = DYMsg(r124, @selector(addTarget:action:forControlEvents:), self, @selector(handleCancel), 64);
    r137 = DYMsg(self->_card, @selector(addSubview:), r124);
    r138 = DYMsg(r124, @selector(frame));
    r139 = DYCallSDK(CGRectGetMaxY, r138, r124, @selector(handleCancel));
    r140 = DYMsg(self, @selector(view));
    r141 = DYMsg(r140, @selector(bounds));
    r142 = DYCallSDK(CGRectGetWidth, r141, r124, @selector(handleCancel));
    r143 = DYMsg(self, @selector(view));
    r144 = DYMsg(r143, @selector(bounds));
    r145 = DYCallSDK(CGRectGetHeight, r144, r124, @selector(handleCancel));
    r146 = DYMsg(self->_card, @selector(setFrame:), CGRectMake(((((13.5 - d8) * 0.5) - (13.5 + 20)) * d13), 0.5, d2, 38));
    return;

label_0x4c1260: ;
label_0x4c1270: ;
    return;
}

// [0x4c1438..0x4c1484]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsTextInputModalVC")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(field));
    r3 = DYMsg(r2, @selector(becomeFirstResponder));
    return;
}

// [0x4c1484..0x4c149c]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(self, @selector(handleSave));
    return 1;
}

// [0x4c149c..0x4c1580]
- (void)handleSave {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = DYMsg(self, @selector(field));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(self, @selector(field));
    r6 = DYMsg(r5, @selector(resignFirstResponder));
    r7 = DYMsg(self, @selector(onSave));
    r8 = DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x0);
    return;
}

// [0x4c1580..0x4c15ec]
- (void)handleReset {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(field));
    r2 = DYMsg(r1, @selector(resignFirstResponder));
    r3 = DYMsg(self, @selector(onReset));
    r4 = DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x8);
    return;
}

// [0x4c15ec..0x4c161c]
- (void)handleCancel {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(field));
    r2 = DYMsg(r1, @selector(resignFirstResponder));
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x4c161c..0x4c1628]
- (id)dialogTitle {
    return self->_dialogTitle;
}

// [0x4c1628..0x4c1634]
- (void)setDialogTitle:(id)dialogTitle {
    self->_dialogTitle = dialogTitle;
    return;
}

// [0x4c1634..0x4c1640]
- (id)dialogMessage {
    return self->_dialogMessage;
}

// [0x4c1640..0x4c164c]
- (void)setDialogMessage:(id)dialogMessage {
    self->_dialogMessage = dialogMessage;
    return;
}

// [0x4c164c..0x4c1658]
- (id)initialText {
    return self->_initialText;
}

// [0x4c1658..0x4c1664]
- (void)setInitialText:(id)initialText {
    self->_initialText = initialText;
    return;
}

// [0x4c1664..0x4c1670]
- (id)placeholderText {
    return self->_placeholderText;
}

// [0x4c1670..0x4c167c]
- (void)setPlaceholderText:(id)placeholderText {
    self->_placeholderText = placeholderText;
    return;
}

// [0x4c167c..0x4c1688]
- (id)resetTitle {
    return self->_resetTitle;
}

// [0x4c1688..0x4c1694]
- (void)setResetTitle:(id)resetTitle {
    self->_resetTitle = resetTitle;
    return;
}

// [0x4c1694..0x4c16a0]
- (id /* block */)onSave {
    return self->_onSave;
}

// [0x4c16a0..0x4c16ac]
- (void)setOnSave:(id /* block */)onSave {
    self->_onSave = onSave;
    return;
}

// [0x4c16ac..0x4c16b8]
- (id /* block */)onReset {
    return self->_onReset;
}

// [0x4c16b8..0x4c16c4]
- (void)setOnReset:(id /* block */)onReset {
    self->_onReset = onReset;
    return;
}

// [0x4c16c4..0x4c16d0]
- (id)card {
    return self->_card;
}

// [0x4c16d0..0x4c16fc]
- (void)setCard:(id)card {
    self->_card = card;
    return;
}

// [0x4c16fc..0x4c1708]
- (id)field {
    return self->_field;
}

// [0x4c1708..0x4c1734]
- (void)setField:(id)field {
    self->_field = field;
    return;
}


@end
