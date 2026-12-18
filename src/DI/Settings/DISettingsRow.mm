// ============================================================================
//  DISettingsRow.mm
//  Subsystem : DI / Settings
//  Hierarchy : DISettingsRow : NSObject
//  Layout    : Binary Class @ 0x889738 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 5 methods, 35 helper/hook funcs
//  Pref Keys : DYInsDanmakuFixedColor
//  Class Refs: DAIInsDialogAction, DAITheme, DIColorPickerRelay, DIInlineChoiceMeta, DISettingsChoiceSheet, DISettingsSliderSheet, DISettingsViewController, DITopDropCustomizeVC (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4c3af8..0x4c3bac] // Refs: DISettingsSliderSheet
DYVal hook_or_fn_0x4c3af8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4, v5, v6, v9;
    if (!arg0) goto label_0x4c3b4c;
    goto label_0x4c3b58;
    if (!(*DYVal(0x891058))) goto label_0x4c3b90;
    r1 = DYMsg(DYMsg(objc_getClass("DISettingsSliderSheet"), @selector(alloc)), @selector(initWithTitle:min:max:defaultVal:current:unit:onLiveChange:onDone:), arg1, arg2, arg3, v4, v5, ((v6 == 0) ? DYVal(@"" ) : DYVal(v6)), @"", v9);
    r2 = DYMsg((*DYVal(0x891058)), @selector(presentViewController:animated:completion:), r1, 0, 0);
    return arg0;

label_0x4c3b4c: ;
label_0x4c3b58: ;
label_0x4c3b90: ;
    return (DYVal)DYVal();
}

// [0x4c3bac..0x4c3d4c] // Refs: DAIInsDialogAction, DAITheme, NSArray, NSString
DYVal hook_or_fn_0x4c3bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x18, local_0x40, local_0x68;
    DYVal stack_chk_guard;
    if (!(*DYVal(0x891058))) goto label_0x4c3d20;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"开启「%@」后，「%@」将自动关闭。\n确定要关闭「%@」吗？");
    r2 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"确定关闭", 0, &local_0x40);
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, &local_0x18);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x68, 2);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), (*DYVal(0x891058)), @"exclamationmark.triangle", @"功能冲突确认", r1, r4);
    goto label_0x4c3d24;
    return (arg2[0x10])(arg2, arg1, (*DYVal(0x891058)), @"exclamationmark.triangle");
    if (stack_chk_guard != arg2[0x10]) goto label_0x4c3d48;
    return 0;

label_0x4c3d48: ;

label_0x4c3d20: ;
label_0x4c3d24: ;
    return (DYVal)DYVal();
}

// [0x4c3d4c..0x4c3d5c]
DYVal hook_or_fn_0x4c3d4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x4c3d58;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x4c3d58: ;
    return v0;
}

// [0x4c3d5c..0x4c3d6c]
DYVal hook_or_fn_0x4c3d5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x4c3d68;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x4c3d68: ;
    return v0;
}

// [0x4c3d6c..0x4c3f24] // Refs: NSString
DYVal hook_or_fn_0x4c3d6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x28, local_0x90, local_0x98;
    DYVal v7;
    r1 = hook_or_fn_0x4c010c(arg0, arg1, 26, @"slider");
    r2 = (DYVal(&local_0x98[0x10]))(&local_0x98, arg1, 26, @"slider");
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld%@");
    r4 = DYMsg(r1, @selector(setDetail:), r3);
    *&local_0x90 = /* weak */ r1;
    r5 = DYMsg(v7, @selector(copy));
    r6 = DYMsg(r1, @selector(setCellTappedBlock:), &local_0x28);
    return r1;
    goto label_0x4c3f1c;
    r7 = __Unwind_Resume((&local_0x28 + 0x48), &local_0x90, &local_0x28, @"slider");

label_0x4c3f1c: ;
    return (DYVal)DYVal();
}

// [0x4c3f24..0x4c3f90] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c3f24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v8, v9;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0[0x20]);
    if (!r2) goto label_0x4c3f68;
    r3 = DYMsg(r2, @selector(integerValue));
    goto label_0x4c3f6c;

label_0x4c3f68: ;

label_0x4c3f6c: ;
    return ((v8 < ((v9 > v0) ? DYVal(v9 ) : DYVal(v0))) ? v8 : ((v9 > v0) ? DYVal(v9 ) : DYVal(v0)));
}

// [0x4c3f90..0x4c4100] // Refs: DISettingsSliderSheet
DYVal hook_or_fn_0x4c3f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v24, v27, v30, v9;
    if (!(*DYVal(0x891058))) goto label_0x4c40dc;
    if (!*(arg0 + 0x48)) goto label_0x4c40dc;
    r1 = DYMsg(*(arg0 + 0x48), @selector(isEnable));
    if (!r1) goto label_0x4c40dc;
    r2 = (arg0[0x38][0x10])(arg0[0x38], v30, arg2, arg3);
    r3 = DYMsg(arg0[0x40], @selector(initWithTitle:min:max:defaultVal:current:unit:onLiveChange:onDone:), arg2, r1, v24, arg0[0x60], r2, v27, &hook_or_fn_0x4c4184, v9);
    r4 = DYMsg((*DYVal(0x891058)), @selector(presentViewController:animated:completion:), r3, 0, 0);
    return (*DYVal(0x891058));
    goto label_0x4c40ec;

label_0x4c40ec: ;
    r5 = __Unwind_Resume(v0);

label_0x4c40dc: ;
    return (DYVal)DYVal();
}

// [0x4c4100..0x4c4184] // Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x4c4100(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), arg1, arg0[0x20]);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld%@");
    r4 = DYMsg(*(arg0 + 0x38), @selector(setDetail:), r3);
    if (!arg0[0x30]) goto label_0x4c417c;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg0[0x30][0x10], arg0[0x20]);

label_0x4c417c: ;
    return v0;
}

// [0x4c4184..0x4c420c] // Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x4c4184(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), arg1, arg0[0x20]);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld%@");
    r4 = DYMsg(*(arg0 + 0x38), @selector(setDetail:), r3);
    r5 = hook_or_fn_0x4b5278(r3, arg1, r3, arg0[0x20]);
    if (!arg0[0x30]) goto label_0x4c4204;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg0[0x30][0x10], arg0[0x20]);

label_0x4c4204: ;
    return v0;
}

// [0x4c420c..0x4c4228]
DYVal hook_or_fn_0x4c420c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(arg0, arg1, arg2, 0);
}

// [0x4c4228..0x4c4244]
DYVal hook_or_fn_0x4c4228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(arg0, arg1, arg2, 0);
}

// [0x4c4244..0x4c44b0] // Refs: DIInlineChoiceMeta, NSUserDefaults
DYVal hook_or_fn_0x4c4244(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x58, local_0x8;
    DYVal v29;
    r1 = DYMsg(arg0, @selector(stringByAppendingString:), @".DISeg");
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), arg0);
    if (!r3) goto label_0x4c42b4;
    r4 = DYMsg(r2, @selector(boolForKey:), arg1);
    goto label_0x4c42b8;

label_0x4c42b4: ;
    r5 = DYMsg(r2, @selector(setInteger:forKey:), 0, r1);
    r6 = hook_or_fn_0x4c010c(arg0, arg2, 26, @"choice");
    r7 = DYMsg(@[@"关", @"标准", @"清透"], @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(r6, @selector(setDetail:), r7);
    *(v29 - 0x70) = /* weak */ r6;
    r9 = DYMsg(arg3, @selector(copy));
    r10 = DYMsg(objc_getClass("DIInlineChoiceMeta"), @selector(new));
    r11 = DYMsg(r10, @selector(setKey:), r1);
    r12 = DYMsg(r10, @selector(setOptions:), @[@"关", @"标准", @"清透"]);
    r13 = DYMsg(r10, @selector(setSelectIndex:), &local_0x58);
    r14 = DYCallSDK(objc_setAssociatedObject, r6, 0x88bf4c, r10, 1);
    r15 = DYMsg(r6, @selector(setCellTappedBlock:), &local_0x8);
    return r6;
    goto label_0x4c44a0;
    goto label_0x4c44a8;

label_0x4c44a0: ;
    r16 = __Unwind_Resume((&local_0x8 + 0x48));

label_0x4c42b8: ;
label_0x4c44a8: ;
    return (DYVal)DYVal();
}

// [0x4c44b0..0x4c4534]
DYVal hook_or_fn_0x4c44b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v1;
    if (arg1 <= 2) goto label_0x4c44bc;
    return arg0;

label_0x4c44bc: ;
    r1 = DYMsg(v0[0x20], @selector(setBool:forKey:), (v1 != 0), v0[0x28]);
    r2 = DYMsg(v0[0x20], @selector(setBool:forKey:), (v1 == 2), v0[0x30]);
    r3 = DYMsg(v0[0x20], @selector(setInteger:forKey:), v1, v0[0x38]);
    r4 = DYMsg(v0[0x40], @selector(objectAtIndexedSubscript:), v1);
    r5 = DYMsg(*(v0 + 0x50), @selector(setDetail:), r4);
    r6 = hook_or_fn_0x4b5278(r4, r4, v0[0x38]);
    if (!v0[0x48]) goto label_0x4c4520;
    return (v0[0x48][0x10])(v0[0x48], r4, v0[0x38]);
    r7 = hook_or_fn_0x4c2d84(*(v0 + 0x50), r4, v0[0x38]);
    return *(v0 + 0x50);

label_0x4c4520: ;
    return (DYVal)DYVal();
}

// [0x4c4534..0x4c45d0] // Refs: DISettingsChoiceSheet
DYVal hook_or_fn_0x4c4534(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2, v5;
    if (!(*DYVal(0x891058))) goto label_0x4c45c4;
    if (!*(arg0 + 0x48)) goto label_0x4c45c4;
    r1 = DYMsg(*(arg0 + 0x48), @selector(isEnable));
    if (!r1) goto label_0x4c45c4;
    r2 = DYMsg(*(arg0 + 0x48), @selector(boolForKey:), arg2);
    if (!r2) goto label_0x4c459c;
    r3 = DYMsg(arg0[0x20], @selector(boolForKey:), arg0[0x30]);
    goto label_0x4c45a0;

label_0x4c459c: ;
    r4 = DYMsg(DYMsg(objc_getClass("DISettingsChoiceSheet"), @selector(alloc)), @selector(initWithTitle:options:selectedIndex:onPick:), v2, @[@"关闭", @"标准液态", @"清透液态"], 0, v5);
    r5 = DYMsg((*DYVal(0x891058)), @selector(presentViewController:animated:completion:), r4, 0, 0);

label_0x4c45c4: ;
    return (*DYVal(0x891058));

label_0x4c45a0: ;
    return (DYVal)DYVal();
}

// [0x4c45d0..0x4c4600]
DYVal hook_or_fn_0x4c45d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), 7, arg3);
}

// [0x4c4600..0x4c4658]
DYVal hook_or_fn_0x4c4600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(boolForKey:), arg0[0x28]);
    if (!r1) goto label_0x4c4630;
    r2 = DYMsg(arg0[0x20], @selector(boolForKey:), arg0[0x30]);
    if (!(r2 & 1)) goto label_0x4c4638;
    goto label_0x4c4650;

label_0x4c4630: ;
    goto label_0x4c4650;

label_0x4c4638: ;
    r3 = DYMsg(arg0[0x20], @selector(boolForKey:), arg0[0x38]);

label_0x4c4650: ;
    return v0;
}

// [0x4c4658..0x4c46e8]
DYVal hook_or_fn_0x4c4658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v1;
    if (arg1 <= 3) goto label_0x4c4664;
    return arg0;

label_0x4c4664: ;
    r1 = DYMsg(v0[0x20], @selector(setBool:forKey:), (v1 != 0), v0[0x28]);
    r2 = DYMsg(v0[0x20], @selector(setBool:forKey:), (v1 == 2), v0[0x30]);
    r3 = DYMsg(v0[0x20], @selector(setBool:forKey:), (v1 == 3), v0[0x38]);
    r4 = DYMsg(v0[0x20], @selector(synchronize));
    r5 = DYMsg(v0[0x40], @selector(objectAtIndexedSubscript:), v1);
    r6 = DYMsg(*(v0 + 0x50), @selector(setDetail:), r5);
    r7 = hook_or_fn_0x4b5278(r5, r5, v0[0x38]);
    if (!v0[0x48]) goto label_0x4c46d4;
    return (v0[0x48][0x10])(v0[0x48], r5, v0[0x38]);
    r8 = hook_or_fn_0x4c2d84(*(v0 + 0x50), r5, v0[0x38]);
    return *(v0 + 0x50);

label_0x4c46d4: ;
    return (DYVal)DYVal();
}

// [0x4c46e8..0x4c476c] // Refs: DISettingsChoiceSheet
DYVal hook_or_fn_0x4c46e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!(*DYVal(0x891058))) goto label_0x4c4760;
    if (!*(arg0 + 0x40)) goto label_0x4c4760;
    r1 = DYMsg(*(arg0 + 0x40), @selector(isEnable));
    if (!r1) goto label_0x4c4760;
    r2 = (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    r3 = DYMsg(DYMsg(objc_getClass("DISettingsChoiceSheet"), @selector(alloc)), @selector(initWithTitle:options:selectedIndex:onPick:), *(arg0 + 0x40), r1, r2, arg0[0x38]);
    r4 = DYMsg((*DYVal(0x891058)), @selector(presentViewController:animated:completion:), r3, 0, 0);

label_0x4c4760: ;
    return (*DYVal(0x891058));
}

// [0x4c476c..0x4c4874] // Keys: DYInsDanmakuFixedColor | Refs: NSUserDefaults
DYVal hook_or_fn_0x4c476c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x38;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsDanmakuFixedColor");
    r3 = hook_or_fn_0x4c010c(@"DYInsDanmakuFixedColor", arg0, 26, @"action");
    r4 = DYMsg(r2, @selector(length));
    r5 = DYMsg(r3, @selector(setDetail:), ((r4 == 0) ? DYVal(@"默认" ) : DYVal(r2)));
    *&local_0x38 = /* weak */ r3;
    r6 = DYMsg(r3, @selector(setCellTappedBlock:), &local_0x0);
    return r3;
    r7 = __Unwind_Resume(r3, &local_0x38, &local_0x0, @"action");
    return (DYVal)DYVal();
}

// [0x4c4874..0x4c49d8] // Refs: DIColorPickerRelay, NSUserDefaults, UIColorPickerViewController
DYVal hook_or_fn_0x4c4874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0;
    DYVal v30;
    if (!(*DYVal(0x891058))) goto label_0x4c49c0;
    if (!*(arg0 + 0x30)) goto label_0x4c49c0;
    r1 = DYMsg(*(arg0 + 0x30), @selector(isEnable));
    if (!r1) goto label_0x4c49c0;
    r2 = DYMsg(objc_getClass("UIColorPickerViewController"), @selector(new));
    r3 = DYMsg(r2, @selector(setTitle:), arg0[0x20]);
    r4 = DYMsg(r2, @selector(setSupportsAlpha:), 0);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(stringForKey:), arg0[0x28]);
    r7 = hook_or_fn_0x02a614(r6, v30, arg0[0x28], arg3);
    if (!r7) goto label_0x4c4934;
    r8 = hook_or_fn_0x02aaf4(r6, v30, arg0[0x28], arg3);
    if (!r8) goto label_0x4c4938;
    r9 = DYMsg(r2, @selector(setSelectedColor:), r8);
    goto label_0x4c4938;

label_0x4c4934: ;

label_0x4c4938: ;
    r10 = DYMsg(objc_getClass("DIColorPickerRelay"), @selector(new));
    r11 = DYMsg(r10, @selector(setOnPick:), &local_0x0);
    r12 = DYCallSDK(objc_setAssociatedObject, r2, "di_color_relay", r10, 1);
    r13 = DYMsg(r2, @selector(setDelegate:), r10);
    r14 = DYMsg((*DYVal(0x891058)), @selector(presentViewController:animated:completion:), r2, 1, 0);
    return (*DYVal(0x891058));
    goto label_0x4c49d0;
    r15 = __Unwind_Resume((*DYVal(0x891058)), "di_color_relay", r2, 1);

label_0x4c49c0: ;
label_0x4c49d0: ;
    return (DYVal)DYVal();
}

// [0x4c49d8..0x4c4ad0] // Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x4c49d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x18, local_0x20, local_0x28, local_0x30;
    DYVal v29;
    if (!arg1) goto label_0x4c4a7c;
    r1 = DYMsg(arg1, @selector(getRed:green:blue:alpha:), (v29 - 0x28), &local_0x30, &local_0x28, &local_0x20);
    if ((r1 & 1)) goto label_0x4c4a28;
    r2 = DYMsg(arg1, @selector(getWhite:alpha:), &local_0x18, &local_0x20);
    if (!r2) goto label_0x4c4a28;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    goto label_0x4c4a84;

label_0x4c4a7c: ;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(setObject:forKey:), @"#FFFFFF", arg0[0x20]);
    r6 = DYMsg(*(arg0 + 0x28), @selector(setDetail:), @"#FFFFFF");
    r7 = hook_or_fn_0x4b5278(*(arg0 + 0x28), @"#FFFFFF", arg0[0x20]);
    r8 = hook_or_fn_0x4c2d84(*(arg0 + 0x28), @"#FFFFFF", arg0[0x20]);
    return arg1;

label_0x4c4a28: ;
label_0x4c4a84: ;
    return (DYVal)DYVal();
}

// [0x4c4ad0..0x4c4d70] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray
DYVal hook_or_fn_0x4c4ad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x30, local_0x70, local_0x8, local_0x98, local_0xc0;
    if (!(*DYVal(0x891058))) goto label_0x4c4d5c;
    if (!*(arg0 + 0x30)) goto label_0x4c4d5c;
    r1 = DYMsg(*(arg0 + 0x30), @selector(isEnable));
    if (!r1) goto label_0x4c4d5c;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"Ins 落日粉紫（#FF3040,#833AB4）", 1, &local_0xc0);
    r4 = DYMsg(r2, @selector(addObject:), r3);
    r5 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"极光蓝青（#455EFF,#00D2FF）", 1, &local_0x98);
    r6 = DYMsg(r2, @selector(addObject:), r5);
    r7 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"暖阳琥珀（#FF9F0A,#FF375F）", 1, &local_0x70);
    r8 = DYMsg(r2, @selector(addObject:), r7);
    r9 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"自定义色值输入…", 0, &local_0x30);
    r10 = DYMsg(r2, @selector(addObject:), r9);
    r11 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"恢复默认", 2, &local_0x8);
    r12 = DYMsg(r2, @selector(addObject:), r11);
    r13 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r14 = DYMsg(r2, @selector(addObject:), r13);
    r15 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), (*DYVal(0x891058)), @"sparkles", arg0[0x28], @"选择预设或输入多色渐变", r2);
    return (*DYVal(0x891058));
    r16 = __Unwind_Resume((*DYVal(0x891058)), (arg0 + 0x30), (*DYVal(0x891058)), @"sparkles");

label_0x4c4d5c: ;
    return (DYVal)DYVal();
}

// [0x4c4d70..0x4c4df0] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c4d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg1, @selector(length));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    if (!r1) goto label_0x4c4dac;
    r3 = DYMsg(r2, @selector(setObject:forKey:), arg1, arg0[0x20]);
    goto label_0x4c4db0;
    r4 = DYMsg(r3, @selector(removeObjectForKey:), arg0[0x20]);
    r5 = DYMsg(arg1, @selector(length));
    r6 = DYMsg(*(arg0 + 0x28), @selector(setDetail:), ((r5 == 0) ? DYVal(@"默认渐变" ) : DYVal(arg1)));
    r7 = hook_or_fn_0x4b5278(*(arg0 + 0x28), arg1, ((r5 == 0) ? DYVal(@"默认渐变" ) : DYVal(arg1)), arg0[0x20]);
    r8 = hook_or_fn_0x4c2d84(*(arg0 + 0x28), arg1, ((r5 == 0) ? DYVal(@"默认渐变" ) : DYVal(arg1)), arg0[0x20]);
    return arg1;

label_0x4c4dac: ;
label_0x4c4db0: ;
    return (DYVal)DYVal();
}

// [0x4c4df0..0x4c4e04]
DYVal hook_or_fn_0x4c4df0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], @"#FF3040,#833AB4", arg0[0x20][0x10], arg3);
}

// [0x4c4e04..0x4c4e18]
DYVal hook_or_fn_0x4c4e04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], @"#455EFF,#00D2FF", arg0[0x20][0x10], arg3);
}

// [0x4c4e18..0x4c4e2c]
DYVal hook_or_fn_0x4c4e18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], @"#FF9F0A,#FF375F", arg0[0x20][0x10], arg3);
}

// [0x4c4e2c..0x4c4f4c] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x4c4e2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x30, local_0x38;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), arg0[0x20], @"逗号分隔多个色值，如 #FF3040,#455EFF", 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), &local_0x38);
    *&local_0x30 = /* weak */ r1;
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x0);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(arg0[0x30], @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
    goto label_0x4c4f38;
    goto label_0x4c4f44;
    r8 = __Unwind_Resume((&local_0x0 + 0x28), &local_0x30, r1, 1);

label_0x4c4f38: ;
label_0x4c4f44: ;
    return (DYVal)DYVal();
}

// [0x4c4f4c..0x4c4f54]
DYVal hook_or_fn_0x4c4f4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], 0, arg0[0x20][0x10], arg3);
}

// [0x4c4f54..0x4c4fbc] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c4f54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), arg0[0x20]);
    r3 = DYMsg(arg1, @selector(setText:), r2);
    r4 = DYMsg(arg1, @selector(setPlaceholder:), @"#FF3040,#455EFF");
    return arg1;
}

// [0x4c4fbc..0x4c5054] // Refs: NSCharacterSet
DYVal hook_or_fn_0x4c4fbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(*(arg0 + 0x28), @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    return (arg0[0x20][0x10])(arg0[0x20], r5, r4, arg3);
    return r5;
}

// [0x4c5054..0x4c51d4] // Refs: DISettingsViewController, DITopDropCustomizeVC
DYVal hook_or_fn_0x4c5054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(arg0, @selector(navigationController));
    if (!r1) goto label_0x4c51ac;
    r2 = DYMsg(arg3, @selector(count));
    if (!r2) goto label_0x4c51ac;
    r3 = DYMsg(arg3, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r3) goto label_0x4c516c;

label_0x4c50d8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4c50e8;
    r4 = DYCallSDK(objc_enumerationMutation, arg3);
    r5 = DYMsg((*DYVal(v8))[0], @selector(itemArray));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r6) goto label_0x4c5150;

label_0x4c5110: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x4c5120;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x4c5120: ;
    r8 = DYMsg(v8[0], @selector(setColorStyle:), 2);
    r9 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bf52, kCFBooleanTrue, 1);
    if ((0 + 1) < r6) goto label_0x4c5114;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r10) goto label_0x4c5110;
    if ((0 + 1) < r3) goto label_0x4c50dc;
    r11 = DYMsg(arg3, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r11) goto label_0x4c50d8;

label_0x4c516c: ;
    r12 = DYMsg(DYMsg(objc_getClass("DISettingsViewController"), @selector(alloc)), @selector(initWithTitle:sections:note:isRoot:), (*stack_chk_guard), arg3, (0 + 1), 0);
    r13 = DYMsg(arg0, @selector(navigationController));
    r14 = DYMsg(r13, @selector(pushViewController:animated:), r12, 1);
    if (stack_chk_guard != objc_getClass("DITopDropCustomizeVC")) goto label_0x4c51d0;
    return arg0;

label_0x4c51d0: ;

label_0x4c50dc: ;
label_0x4c50e8: ;
label_0x4c5114: ;
label_0x4c5150: ;
label_0x4c51ac: ;
    return (DYVal)DYVal();
}

// [0x4c51d4..0x4c5270] // Refs: NSArray
DYVal hook_or_fn_0x4c51d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg3, @selector(count));
    if (!r1) goto label_0x4c524c;
    r2 = hook_or_fn_0x4bf510(arg2, 0, arg3, arg3);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r4 = hook_or_fn_0x4c5054(arg0, arg1, 0, r3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4c526c;
    return arg0;

label_0x4c526c: ;

label_0x4c524c: ;
    return (DYVal)DYVal();
}

// [0x4c5270..0x4c535c] // Refs: DISettingsViewController, UINavigationController
DYVal hook_or_fn_0x4c5270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = hook_or_fn_0x4c2434(arg0, v30, arg2, arg3);
    r2 = DYMsg(arg0, @selector(navigationController));
    if (!r2) goto label_0x4c5334;
    r3 = DYMsg(arg0, @selector(navigationController));
    r4 = DYMsg(r3, @selector(presentedViewController));
    if (r4) goto label_0x4c5328;
    r5 = DYMsg(arg0, @selector(navigationController));
    r6 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x4c5328;
    r8 = DYMsg(objc_getClass("DISettingsViewController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0, r8, arg2, arg3);
    if (!(r9 & 1)) goto label_0x4c5334;
    r10 = DYMsg(arg0, @selector(navigationController));
    r11 = DYMsg(r10, @selector(pushViewController:animated:), r1, 1);
    goto label_0x4c5348;

label_0x4c5334: ;
    r12 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r1);
    r13 = DYMsg(r12, @selector(setModalPresentationStyle:), 1);
    r14 = DYMsg(arg0, @selector(presentViewController:animated:completion:), r12, 1, 0);
    return arg0;

label_0x4c5328: ;
label_0x4c5348: ;
    return (DYVal)DYVal();
}

// [0x4c535c..0x4c5404] // Refs: DISettingsViewController
DYVal hook_or_fn_0x4c535c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x4c53f8;
    r1 = DYMsg(arg0, @selector(title));
    r2 = DYMsg(arg0, @selector(sections));
    r3 = hook_or_fn_0x4bfc90(r2, arg1, arg2, arg3);
    r4 = DYMsg(DYMsg(objc_getClass("DISettingsViewController"), @selector(alloc)), @selector(initWithTitle:sections:note:isRoot:), r1, r3, 0, 0);
    r5 = DYMsg(r4, @selector(setHighlightKey:), arg1);
    (*DYVal(0x891058)) = /* weak */ r4;

label_0x4c53f8: ;
    return r4;
}

// [0x4c5404..0x4c540c]
DYVal hook_or_fn_0x4c5404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c535c(arg0, 0, arg2, arg3);
}

#pragma mark - @implementation DISettingsRow

@implementation DISettingsRow

// [0x4c540c..0x4c5410]
- (id)key {
    return self->_key;
}

// [0x4c5410..0x4c5414]
- (void)setKey:(id)key {
    self->_key = key;
    return;
}

// [0x4c5414..0x4c5418]
- (id)icon {
    return self->_icon;
}

// [0x4c5418..0x4c541c]
- (void)setIcon:(id)icon {
    self->_icon = icon;
    return;
}


@end
