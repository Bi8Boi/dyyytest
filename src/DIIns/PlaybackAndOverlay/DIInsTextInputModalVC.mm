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
    return [(id)arg0 setBackgroundColor:arg2];
}

// [0x4c0480..0x4c0540] // Refs: UIView
DYVal hook_or_fn_0x4c0480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x40, local_0x8;
    DYVal v5, v6;
    r1 = [UIView animateWithDuration:0 delay:&local_0x40 options:&local_0x8 animations:v5 completion:v6];
    return arg0[0x20];
}

// [0x4c0540..0x4c0544]
DYVal hook_or_fn_0x4c0540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)arg0 setBackgroundColor:arg2];
}

// [0x4c0544..0x4c05e8] // Refs: UIView
DYVal hook_or_fn_0x4c0544(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x30;
    DYVal v4;
    r1 = [UIView animateWithDuration:&local_0x30 animations:&local_0x0 completion:v4];
    return arg0[0x20];
}

// [0x4c05e8..0x4c05ec]
DYVal hook_or_fn_0x4c05e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)arg0 setBackgroundColor:arg2];
}

// [0x4c05ec..0x4c0658] // Refs: UIView
DYVal hook_or_fn_0x4c05ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [UIView animateWithDuration:&local_0x0 animations:arg3];
    return arg0[0x20];
}

// [0x4c0658..0x4c065c]
DYVal hook_or_fn_0x4c0658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)arg0 setBackgroundColor:arg2];
}

// [0x4c065c..0x4c07fc] // Refs: DISettingsRowCell
DYVal hook_or_fn_0x4c065c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] cachedVisibleItems];
    r2 = [(id)r1 count];
    if (arg1 >= r2) goto label_0x4c06bc;
    r3 = [arg0[0x20] cachedVisibleItems];
    r4 = [(id)r3 objectAtIndexedSubscript:arg1];
    goto label_0x4c06c0;
    r5 = [arg0[0x20] tableView];
    r6 = [(id)r5 indexPathsForVisibleRows];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r7) goto label_0x4c07e0;

label_0x4c06f8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4c0708;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [(*v8)[0] section];
    if (r9 != arg1) goto label_0x4c07cc;
    r10 = [(*v8)[0] row];
    if (((r10 >> 63) & 1)) goto label_0x4c07cc;
    r11 = [(*v8)[0] row];
    r12 = NSArray0__struct.count;
    if (r11 >= r12) goto label_0x4c07cc;
    r13 = [arg0[0x20] tableView];
    r14 = [(id)r13 cellForRowAtIndexPath:(*v8)[0]];
    r15 = [DISettingsRowCell class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, (*v8)[0]);
    if (!(r16 & 1)) goto label_0x4c07c8;
    r17 = NSArray0__struct.count;
    if (r17 >= 2) goto label_0x4c0778;
    goto label_0x4c07a4;
    r18 = [(*v8)[0] row];
    if (!r18) goto label_0x4c07a0;
    r19 = [(*v8)[0] row];
    r20 = NSArray0__struct.count;
    goto label_0x4c07a4;

label_0x4c07a0: ;
    r21 = [(*v8)[0] row];
    r22 = [NSArray0__struct objectAtIndexedSubscript:r21];
    r23 = [(id)r14 configureWithItem:r22 position:1];
    if ((0 + 1) < r7) goto label_0x4c06fc;
    r24 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r24) goto label_0x4c06f8;
    if ((*stack_chk_guard) != v8) goto label_0x4c07f8;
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
    r1 = [(id)*(arg0 + 0x20) navigationController];
    if (!r1) goto label_0x4c0858;
    r2 = [(id)*(arg0 + 0x20) navigationController];
    r3 = [(id)r2 popViewControllerAnimated:1];

label_0x4c0858: ;
    return *(arg0 + 0x20);
}

// [0x4c0864..0x4c08bc]
DYVal hook_or_fn_0x4c0864(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    g_data_0x88bf4f = 0;
    if (!*(arg0 + 0x20)) goto label_0x4c08b0;
    r1 = [(id)*(arg0 + 0x20) presentedViewController];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setBool:1 forKey:@"DYInsWelcomeShown_v1"];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 synchronize];
    g_data_0x88bf4e = 0;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4c0924, 1, @"DYInsWelcomeShown_v1");
}

// [0x4c0924..0x4c0928] // GlobalBlock struct @ 0x74fdd8
DYVal __global_block_invoke_0x4c0924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3813b0(arg0, arg1, arg2, arg3);
}

// [0x4c0928..0x4c0948]
DYVal hook_or_fn_0x4c0928(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) refreshState];
    return *(arg0 + 0x20);
}

// [0x4c0948..0x4c0a88] // Refs: DIInsTextInputModalVC, NSUserDefaults
DYVal hook_or_fn_0x4c0948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30;
    if (!*0x891058) goto label_0x4c0a6c;
    r1 = [DIInsTextInputModalVC new];
    r2 = [(id)r1 setDialogTitle:arg1];
    r3 = [(id)r1 setDialogMessage:@"留空或点击「恢复默认」即同步当前抖音账号资料"];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 stringForKey:arg0];
    r6 = [(id)r1 setInitialText:r5];
    r7 = [(id)r1 setPlaceholderText:arg2];
    r8 = [(id)r1 setResetTitle:@"恢复默认"];
    r9 = [(id)r1 setModalPresentationStyle:5];
    r10 = [(id)r1 setModalTransitionStyle:2];
    r11 = [(id)r1 setOnReset:&local_0x30];
    r12 = [(id)r1 setOnSave:&local_0x0];
    r13 = [*0x891058 presentViewController:r1 animated:1 completion:0];
    return arg0;

label_0x4c0a6c: ;
    return (DYVal)DYVal();
}

// [0x4c0a88..0x4c0ae0] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c0a88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 removeObjectForKey:arg0[0x20]];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 synchronize];
    if (!arg0[0x28]) goto label_0x4c0ad8;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg0[0x20], arg3);

label_0x4c0ad8: ;
    return hook_or_fn_0x4b5278();
}

// [0x4c0ae0..0x4c0b60] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c0ae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)arg1 length];
    r2 = NSUserDefaults.standardUserDefaults;
    if (!r1) goto label_0x4c0b24;
    r3 = [(id)r2 setObject:arg1 forKey:arg0[0x20]];
    goto label_0x4c0b28;
    r4 = [(id)r3 removeObjectForKey:arg0[0x20]];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 synchronize];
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
    r1 = [(id)*(arg0 + 0x20) refreshState];
    return *(arg0 + 0x20);
}

// [0x4c17bc..0x4c17dc]
DYVal hook_or_fn_0x4c17bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) refreshState];
    return *(arg0 + 0x20);
}

// [0x4c17dc..0x4c181c]
DYVal hook_or_fn_0x4c17dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] emblemPlate];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;
}

// [0x4c181c..0x4c187c] // Refs: UIView
DYVal hook_or_fn_0x4c181c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:UIView];
    return r1;
}

// [0x4c187c..0x4c18ac]
DYVal hook_or_fn_0x4c187c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] emblemPlate];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x4c18ac..0x4c19e4] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x4c18ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v2, v8, w1;
    if (!arg0) goto label_0x4c19bc;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x4c19b0;

label_0x4c18e4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4c18f4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x4c1980;
    r5 = objc_msgSend(arg0, r3, v2);
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x4c197c;
    r8 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r9 = [(id)r5 stringByTrimmingCharactersInSet:r8];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x4c1964;

label_0x4c1964: ;
    if (!(r10 == 0)) goto label_0x4c19b4;
    goto label_0x4c1980;
    if ((0 + 1) < r1) goto label_0x4c18e8;
    goto label_0x4c19a4;
    goto label_0x4c1990;

label_0x4c1990: ;
    if (w1 != 1) goto label_0x4c19e0;
    r11 = DY_SDK_CALL(objc_begin_catch);
    r12 = DY_SDK_CALL(objc_end_catch, r11);
    goto label_0x4c1980;
    r13 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r13) goto label_0x4c18e4;
    goto label_0x4c19c0;
    if ((*stack_chk_guard) != v8) goto label_0x4c19dc;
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
    r1 = [super viewDidLoad];
    r2 = [UIColor colorWithWhite:v2 alpha:v3];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.46, d2, d3)];
    r8 = [(id)r7 setAutoresizingMask:18];
    r9 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleCancel)];
    r10 = [(id)r7 addGestureRecognizer:r9];
    r11 = [self view];
    r12 = [(id)r11 addSubview:r7];
    r13 = [self view];
    r14 = [(id)r13 bounds];
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, @selector(viewDidLoad), r7, @selector(handleCancel));
    r16 = [self dialogMessage];
    r17 = [(id)r16 length];
    r18 = [self view];
    r19 = [(id)r18 bounds];
    r20 = DY_SDK_CALL(CGRectGetWidth, r19, @selector(viewDidLoad), r7, @selector(handleCancel));
    r21 = [self view];
    r22 = [(id)r21 bounds];
    r23 = DY_SDK_CALL(CGRectGetHeight, r22, @selector(viewDidLoad), r7, @selector(handleCancel));
    r24 = [[UIView alloc] initWithFrame:CGRectMake(((((248 - (0.0 + -40)) * 0.5) - d9) * 0.42), 212, d2, d3)];
    self->_card = r24;
    r25 = hook_or_fn_0x4b177c(r18, @selector(viewDidLoad), r7, @selector(handleCancel));
    r26 = [self->_card setBackgroundColor:r25];
    r27 = [self->_card layer];
    r28 = [(id)r27 setCornerRadius:22];
    r29 = [self->_card layer];
    r30 = [(id)r29 setCornerCurve:(*kCACornerCurveContinuous)];
    r31 = [self->_card layer];
    r32 = [(id)r31 setBorderWidth:0.5];
    r33 = hook_or_fn_0x4b1798(r31, @selector(viewDidLoad), (*kCACornerCurveContinuous), @selector(handleCancel));
    r34 = [(id)r33 CGColor];
    r35 = [self->_card layer];
    r36 = [(id)r35 setBorderColor:r34];
    r37 = [self view];
    r38 = [(id)r37 addSubview:self->_card];
    r39 = [[UILabel alloc] initWithFrame:CGRectMake(20, 22, d2, 24)];
    r40 = [self dialogTitle];
    r41 = [(id)r39 setText:r40];
    r42 = [(id)r39 setTextAlignment:1];
    r43 = [UIFont systemFontOfSize:1 weight:@selector(handleCancel)];
    r44 = [(id)r39 setFont:r43];
    r45 = hook_or_fn_0x4b078c(r43, @selector(viewDidLoad), r43, @selector(handleCancel));
    r46 = [(id)r39 setTextColor:r45];
    r47 = [self->_card addSubview:r39];
    r48 = [self dialogMessage];
    r49 = [(id)r48 length];
    if (!r49) goto label_0x4c0ef8;
    r50 = [[UILabel alloc] initWithFrame:CGRectMake(20, 52, d2, 32)];
    r51 = [self dialogMessage];
    r52 = [(id)r50 setText:r51];
    r53 = [(id)r50 setTextAlignment:1];
    r54 = [(id)r50 setNumberOfLines:2];
    r55 = [UIFont systemFontOfSize:12.5];
    r56 = [(id)r50 setFont:r55];
    r57 = hook_or_fn_0x4b079c(r55, @selector(viewDidLoad), r55, @selector(handleCancel));
    r58 = [(id)r50 setTextColor:r57];
    r59 = [self->_card addSubview:r50];
    goto label_0x4c0efc;

label_0x4c0ef8: ;

label_0x4c0efc: ;
    r60 = [[UIView alloc] initWithFrame:CGRectMake(18, d1, d2, d3)];
    r61 = hook_or_fn_0x4b17cc(r60);
    r62 = [(id)r60 setBackgroundColor:r61];
    r63 = [(id)r60 layer];
    r64 = [(id)r63 setCornerRadius:12];
    r65 = [(id)r60 layer];
    r66 = [(id)r65 setCornerCurve:(*kCACornerCurveContinuous)];
    r67 = [(id)r60 layer];
    r68 = [(id)r67 setBorderWidth:0.5];
    r69 = hook_or_fn_0x4b1798(r67, (*kCACornerCurveContinuous));
    r70 = [(id)r69 CGColor];
    r71 = [(id)r60 layer];
    r72 = [(id)r71 setBorderColor:r70];
    r73 = [self->_card addSubview:r60];
    r74 = [[UITextField alloc] initWithFrame:CGRectMake(12, 0.0, (d8 + -60), d3)];
    self->_field = r74;
    r75 = [self initialText];
    r76 = [self->_field setText:((r75 == 0) ? @"" : r75)];
    r77 = [self placeholderText];
    r78 = [self->_field setPlaceholder:((r77 == 0) ? @"" : r77)];
    r79 = hook_or_fn_0x4b078c(r77, ((r77 == 0) ? @"" : r77));
    r80 = [self->_field setTextColor:r79];
    r81 = [UIFont systemFontOfSize:14.5];
    r82 = [self->_field setFont:r81];
    r83 = [self->_field setClearButtonMode:1];
    r84 = [self->_field setAutocorrectionType:1];
    r85 = [self->_field setAutocapitalizationType:0];
    r86 = [self->_field setReturnKeyType:9];
    r87 = [self->_field setDelegate:self];
    r88 = [(id)r60 addSubview:self->_field];
    r89 = [(id)r60 frame];
    r90 = DY_SDK_CALL(CGRectGetMaxY, r89, self->_field);
    r91 = [UIButton buttonWithType:0];
    r92 = [(id)r91 setFrame:CGRectMake(18, 16, (d8 + -60), d3)];
    r93 = [DAITheme monoAccentBg];
    r94 = [(id)r91 setBackgroundColor:r93];
    r95 = [(id)r91 layer];
    r96 = [(id)r95 setCornerRadius:12];
    r97 = [(id)r91 layer];
    r98 = [(id)r97 setCornerCurve:(*kCACornerCurveContinuous)];
    r99 = [(id)r91 setTitle:@"保存" forState:0];
    r100 = [DAITheme monoAccentFg];
    r101 = [(id)r91 setTitleColor:r100 forState:0];
    r102 = [UIFont systemFontOfSize:r100 weight:0];
    r103 = [(id)r91 titleLabel];
    r104 = [(id)r103 setFont:r102];
    r105 = [(id)r91 addTarget:self action:@selector(handleSave) forControlEvents:64];
    r106 = [self->_card addSubview:r91];
    r107 = [UIButton buttonWithType:0];
    r108 = [(id)r107 setFrame:CGRectMake(18, 16, (d8 + -60), 38)];
    r109 = hook_or_fn_0x4b17cc(r108, 0, @selector(handleSave));
    r110 = [(id)r107 setBackgroundColor:r109];
    r111 = [(id)r107 layer];
    r112 = [(id)r111 setCornerRadius:11];
    r113 = [self resetTitle];
    r114 = [(id)r113 length];
    if (!r114) goto label_0x4c1258;
    r115 = [self resetTitle];
    goto label_0x4c1260;

label_0x4c1258: ;
    r116 = [(id)r107 setTitle:@"恢复默认" forState:0];
    if (!r114) goto label_0x4c1270;
    r117 = [DAITheme coralDanger];
    r118 = [(id)r107 setTitleColor:r117 forState:0];
    r119 = [UIFont systemFontOfSize:r117 weight:0];
    r120 = [(id)r107 titleLabel];
    r121 = [(id)r120 setFont:r119];
    r122 = [(id)r107 addTarget:self action:@selector(handleReset) forControlEvents:64];
    r123 = [self->_card addSubview:r107];
    r124 = [UIButton buttonWithType:0];
    r125 = [(id)r124 setFrame:CGRectMake(((d9 + 18) + 8), 8, d2, 38)];
    r126 = hook_or_fn_0x4b17cc(r125, 0, @selector(handleReset));
    r127 = [(id)r124 setBackgroundColor:r126];
    r128 = [(id)r124 layer];
    r129 = [(id)r128 setCornerRadius:11];
    r130 = [(id)r124 setTitle:@"取消" forState:0];
    r131 = hook_or_fn_0x4b079c(r130, @"取消", 0);
    r132 = [(id)r124 setTitleColor:r131 forState:0];
    r133 = [UIFont systemFontOfSize:r131 weight:0];
    r134 = [(id)r124 titleLabel];
    r135 = [(id)r134 setFont:r133];
    r136 = [(id)r124 addTarget:self action:@selector(handleCancel) forControlEvents:64];
    r137 = [self->_card addSubview:r124];
    r138 = [(id)r124 frame];
    r139 = DY_SDK_CALL(CGRectGetMaxY, r138, r124, @selector(handleCancel));
    r140 = [self view];
    r141 = [(id)r140 bounds];
    r142 = DY_SDK_CALL(CGRectGetWidth, r141, r124, @selector(handleCancel));
    r143 = [self view];
    r144 = [(id)r143 bounds];
    r145 = DY_SDK_CALL(CGRectGetHeight, r144, r124, @selector(handleCancel));
    r146 = [self->_card setFrame:CGRectMake(((((13.5 - d8) * 0.5) - (13.5 + 20)) * d13), 0.5, d2, 38)];
    return;

label_0x4c1260: ;
label_0x4c1270: ;
    return;
}

// [0x4c1438..0x4c1484]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self field];
    r3 = [(id)r2 becomeFirstResponder];
    return;
}

// [0x4c1484..0x4c149c]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [self handleSave];
    return 1;
}

// [0x4c149c..0x4c1580]
- (void)handleSave {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = [self field];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [self field];
    r6 = [(id)r5 resignFirstResponder];
    r7 = [self onSave];
    r8 = [self dismissViewControllerAnimated:1 completion:&local_0x0];
    return;
}

// [0x4c1580..0x4c15ec]
- (void)handleReset {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = [self field];
    r2 = [(id)r1 resignFirstResponder];
    r3 = [self onReset];
    r4 = [self dismissViewControllerAnimated:1 completion:&local_0x8];
    return;
}

// [0x4c15ec..0x4c161c]
- (void)handleCancel {
    DYVal r1, r2;
    r1 = [self field];
    r2 = [(id)r1 resignFirstResponder];
    [self dismissViewControllerAnimated:1 completion:0];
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

// [0x4c1734..0x4c1778]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
