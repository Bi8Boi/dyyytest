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
    if (!*0x891058) goto label_0x4c3b90;
    r1 = [[DISettingsSliderSheet alloc] initWithTitle:arg1 min:arg2 max:arg3 defaultVal:v4 current:v5 unit:((v6 == 0) ? @"" : v6) onLiveChange:@"" onDone:v9];
    r2 = [*0x891058 presentViewController:r1 animated:0 completion:0];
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
    if (!*0x891058) goto label_0x4c3d20;
    r1 = [NSString stringWithFormat:@"开启「%@」后，「%@」将自动关闭。\n确定要关闭「%@」吗？"];
    r2 = [DAIInsDialogAction actionWithTitle:@"确定关闭" style:0 handler:&local_0x40];
    r3 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:&local_0x18];
    r4 = [NSArray arrayWithObjects:&local_0x68 count:2];
    r5 = [DAITheme presentInsActionsDialogFromViewController:*0x891058 symbolName:@"exclamationmark.triangle" title:@"功能冲突确认" message:r1 actions:r4];
    goto label_0x4c3d24;
    return (arg2[0x10])(arg2, arg1, *0x891058, @"exclamationmark.triangle");
    if ((*stack_chk_guard) != arg2[0x10]) goto label_0x4c3d48;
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
    r2 = (&local_0x98[0x10])(&local_0x98, arg1, 26, @"slider");
    r3 = [NSString stringWithFormat:@"%ld%@"];
    r4 = [(id)r1 setDetail:r3];
    *&local_0x90 = /* weak */ r1;
    r5 = [(id)v7 copy];
    r6 = [(id)r1 setCellTappedBlock:&local_0x28];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:arg0[0x20]];
    if (!r2) goto label_0x4c3f68;
    r3 = [(id)r2 integerValue];
    goto label_0x4c3f6c;

label_0x4c3f68: ;

label_0x4c3f6c: ;
    return ((v8 < ((v9 > v0) ? v9 : v0)) ? v8 : ((v9 > v0) ? v9 : v0));
}

// [0x4c3f90..0x4c4100] // Refs: DISettingsSliderSheet
DYVal hook_or_fn_0x4c3f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v24, v27, v30, v9;
    if (!*0x891058) goto label_0x4c40dc;
    if (!*(arg0 + 0x48)) goto label_0x4c40dc;
    r1 = [(id)*(arg0 + 0x48) isEnable];
    if (!r1) goto label_0x4c40dc;
    r2 = (arg0[0x38][0x10])(arg0[0x38], v30, arg2, arg3);
    r3 = [arg0[0x40] initWithTitle:arg2 min:r1 max:v24 defaultVal:arg0[0x60] current:r2 unit:v27 onLiveChange:&hook_or_fn_0x4c4184 onDone:v9];
    r4 = [*0x891058 presentViewController:r3 animated:0 completion:0];
    return *0x891058;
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setInteger:arg1 forKey:arg0[0x20]];
    r3 = [NSString stringWithFormat:@"%ld%@"];
    r4 = [(id)*(arg0 + 0x38) setDetail:r3];
    if (!arg0[0x30]) goto label_0x4c417c;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg0[0x30][0x10], arg0[0x20]);

label_0x4c417c: ;
    return v0;
}

// [0x4c4184..0x4c420c] // Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x4c4184(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setInteger:arg1 forKey:arg0[0x20]];
    r3 = [NSString stringWithFormat:@"%ld%@"];
    r4 = [(id)*(arg0 + 0x38) setDetail:r3];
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
    r1 = [(id)arg0 stringByAppendingString:@".DISeg"];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:arg0];
    if (!r3) goto label_0x4c42b4;
    r4 = [(id)r2 boolForKey:arg1];
    goto label_0x4c42b8;

label_0x4c42b4: ;
    r5 = [(id)r2 setInteger:0 forKey:r1];
    r6 = hook_or_fn_0x4c010c(arg0, arg2, 26, @"choice");
    r7 = [@[@"关", @"标准", @"清透"] objectAtIndexedSubscript:0];
    r8 = [(id)r6 setDetail:r7];
    *(v29 - 0x70) = /* weak */ r6;
    r9 = [(id)arg3 copy];
    r10 = [DIInlineChoiceMeta new];
    r11 = [(id)r10 setKey:r1];
    r12 = [(id)r10 setOptions:@[@"关", @"标准", @"清透"]];
    r13 = [(id)r10 setSelectIndex:&local_0x58];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, r6, 0x88bf4c, r10, 1);
    r15 = [(id)r6 setCellTappedBlock:&local_0x8];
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
    if (arg1 ls 2) goto label_0x4c44bc;
    return arg0;

label_0x4c44bc: ;
    r1 = [v0[0x20] setBool:(v1 != 0) forKey:v0[0x28]];
    r2 = [v0[0x20] setBool:(v1 == 2) forKey:v0[0x30]];
    r3 = [v0[0x20] setInteger:v1 forKey:v0[0x38]];
    r4 = [v0[0x40] objectAtIndexedSubscript:v1];
    r5 = [(id)*(v0 + 0x50) setDetail:r4];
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
    if (!*0x891058) goto label_0x4c45c4;
    if (!*(arg0 + 0x48)) goto label_0x4c45c4;
    r1 = [(id)*(arg0 + 0x48) isEnable];
    if (!r1) goto label_0x4c45c4;
    r2 = [(id)*(arg0 + 0x48) boolForKey:arg2];
    if (!r2) goto label_0x4c459c;
    r3 = [arg0[0x20] boolForKey:arg0[0x30]];
    goto label_0x4c45a0;

label_0x4c459c: ;
    r4 = [[DISettingsChoiceSheet alloc] initWithTitle:v2 options:@[@"关闭", @"标准液态", @"清透液态"] selectedIndex:0 onPick:v5];
    r5 = [*0x891058 presentViewController:r4 animated:0 completion:0];

label_0x4c45c4: ;
    return *0x891058;

label_0x4c45a0: ;
    return (DYVal)DYVal();
}

// [0x4c45d0..0x4c4600]
DYVal hook_or_fn_0x4c45d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), 7, arg3);
}

// [0x4c4600..0x4c4658]
DYVal hook_or_fn_0x4c4600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [arg0[0x20] boolForKey:arg0[0x28]];
    if (!r1) goto label_0x4c4630;
    r2 = [arg0[0x20] boolForKey:arg0[0x30]];
    if (!(r2 & 1)) goto label_0x4c4638;
    goto label_0x4c4650;

label_0x4c4630: ;
    goto label_0x4c4650;

label_0x4c4638: ;
    r3 = [arg0[0x20] boolForKey:arg0[0x38]];

label_0x4c4650: ;
    return v0;
}

// [0x4c4658..0x4c46e8]
DYVal hook_or_fn_0x4c4658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v1;
    if (arg1 ls 3) goto label_0x4c4664;
    return arg0;

label_0x4c4664: ;
    r1 = [v0[0x20] setBool:(v1 != 0) forKey:v0[0x28]];
    r2 = [v0[0x20] setBool:(v1 == 2) forKey:v0[0x30]];
    r3 = [v0[0x20] setBool:(v1 == 3) forKey:v0[0x38]];
    r4 = [v0[0x20] synchronize];
    r5 = [v0[0x40] objectAtIndexedSubscript:v1];
    r6 = [(id)*(v0 + 0x50) setDetail:r5];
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
    if (!*0x891058) goto label_0x4c4760;
    if (!*(arg0 + 0x40)) goto label_0x4c4760;
    r1 = [(id)*(arg0 + 0x40) isEnable];
    if (!r1) goto label_0x4c4760;
    r2 = (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    r3 = [[DISettingsChoiceSheet alloc] initWithTitle:*(arg0 + 0x40) options:r1 selectedIndex:r2 onPick:arg0[0x38]];
    r4 = [*0x891058 presentViewController:r3 animated:0 completion:0];

label_0x4c4760: ;
    return *0x891058;
}

// [0x4c476c..0x4c4874] // Keys: DYInsDanmakuFixedColor | Refs: NSUserDefaults
DYVal hook_or_fn_0x4c476c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x38;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsDanmakuFixedColor"];
    r3 = hook_or_fn_0x4c010c(@"DYInsDanmakuFixedColor", arg0, 26, @"action");
    r4 = [(id)r2 length];
    r5 = [(id)r3 setDetail:((r4 == 0) ? @"默认" : r2)];
    *&local_0x38 = /* weak */ r3;
    r6 = [(id)r3 setCellTappedBlock:&local_0x0];
    return r3;
    r7 = __Unwind_Resume(r3, &local_0x38, &local_0x0, @"action");
    return (DYVal)DYVal();
}

// [0x4c4874..0x4c49d8] // Refs: DIColorPickerRelay, NSUserDefaults, UIColorPickerViewController
DYVal hook_or_fn_0x4c4874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0;
    DYVal v30;
    if (!*0x891058) goto label_0x4c49c0;
    if (!*(arg0 + 0x30)) goto label_0x4c49c0;
    r1 = [(id)*(arg0 + 0x30) isEnable];
    if (!r1) goto label_0x4c49c0;
    r2 = [UIColorPickerViewController new];
    r3 = [(id)r2 setTitle:arg0[0x20]];
    r4 = [(id)r2 setSupportsAlpha:0];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 stringForKey:arg0[0x28]];
    r7 = hook_or_fn_0x02a614(r6, v30, arg0[0x28], arg3);
    if (!r7) goto label_0x4c4934;
    r8 = hook_or_fn_0x02aaf4(r6, v30, arg0[0x28], arg3);
    if (!r8) goto label_0x4c4938;
    r9 = [(id)r2 setSelectedColor:r8];
    goto label_0x4c4938;

label_0x4c4934: ;

label_0x4c4938: ;
    r10 = [DIColorPickerRelay new];
    r11 = [(id)r10 setOnPick:&local_0x0];
    r12 = DY_SDK_CALL(objc_setAssociatedObject, r2, "di_color_relay", r10, 1);
    r13 = [(id)r2 setDelegate:r10];
    r14 = [*0x891058 presentViewController:r2 animated:1 completion:0];
    return *0x891058;
    goto label_0x4c49d0;
    r15 = __Unwind_Resume(*0x891058, "di_color_relay", r2, 1);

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
    r1 = [(id)arg1 getRed:(v29 - 0x28) green:&local_0x30 blue:&local_0x28 alpha:&local_0x20];
    if ((r1 & 1)) goto label_0x4c4a28;
    r2 = [(id)arg1 getWhite:&local_0x18 alpha:&local_0x20];
    if (!r2) goto label_0x4c4a28;
    r3 = [NSString stringWithFormat:@"#%02X%02X%02X"];
    goto label_0x4c4a84;

label_0x4c4a7c: ;
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 setObject:@"#FFFFFF" forKey:arg0[0x20]];
    r6 = [(id)*(arg0 + 0x28) setDetail:@"#FFFFFF"];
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
    if (!*0x891058) goto label_0x4c4d5c;
    if (!*(arg0 + 0x30)) goto label_0x4c4d5c;
    r1 = [(id)*(arg0 + 0x30) isEnable];
    if (!r1) goto label_0x4c4d5c;
    r2 = [NSMutableArray array];
    r3 = [DAIInsDialogAction actionWithTitle:@"Ins 落日粉紫（#FF3040,#833AB4）" style:1 handler:&local_0xc0];
    r4 = [(id)r2 addObject:r3];
    r5 = [DAIInsDialogAction actionWithTitle:@"极光蓝青（#455EFF,#00D2FF）" style:1 handler:&local_0x98];
    r6 = [(id)r2 addObject:r5];
    r7 = [DAIInsDialogAction actionWithTitle:@"暖阳琥珀（#FF9F0A,#FF375F）" style:1 handler:&local_0x70];
    r8 = [(id)r2 addObject:r7];
    r9 = [DAIInsDialogAction actionWithTitle:@"自定义色值输入…" style:0 handler:&local_0x30];
    r10 = [(id)r2 addObject:r9];
    r11 = [DAIInsDialogAction actionWithTitle:@"恢复默认" style:2 handler:&local_0x8];
    r12 = [(id)r2 addObject:r11];
    r13 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r14 = [(id)r2 addObject:r13];
    r15 = [DAITheme presentInsActionsDialogFromViewController:*0x891058 symbolName:@"sparkles" title:arg0[0x28] message:@"选择预设或输入多色渐变" actions:r2];
    return *0x891058;
    r16 = __Unwind_Resume(*0x891058, (arg0 + 0x30), *0x891058, @"sparkles");

label_0x4c4d5c: ;
    return (DYVal)DYVal();
}

// [0x4c4d70..0x4c4df0] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c4d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [(id)arg1 length];
    r2 = NSUserDefaults.standardUserDefaults;
    if (!r1) goto label_0x4c4dac;
    r3 = [(id)r2 setObject:arg1 forKey:arg0[0x20]];
    goto label_0x4c4db0;
    r4 = [(id)r3 removeObjectForKey:arg0[0x20]];
    r5 = [(id)arg1 length];
    r6 = [(id)*(arg0 + 0x28) setDetail:((r5 == 0) ? @"默认渐变" : arg1)];
    r7 = hook_or_fn_0x4b5278(*(arg0 + 0x28), arg1, ((r5 == 0) ? @"默认渐变" : arg1), arg0[0x20]);
    r8 = hook_or_fn_0x4c2d84(*(arg0 + 0x28), arg1, ((r5 == 0) ? @"默认渐变" : arg1), arg0[0x20]);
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
    r1 = [UIAlertController alertControllerWithTitle:arg0[0x20] message:@"逗号分隔多个色值，如 #FF3040,#455EFF" preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x38];
    *&local_0x30 = /* weak */ r1;
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x0];
    r6 = [(id)r1 addAction:r5];
    r7 = [arg0[0x30] presentViewController:r1 animated:1 completion:0];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:arg0[0x20]];
    r3 = [(id)arg1 setText:r2];
    r4 = [(id)arg1 setPlaceholder:@"#FF3040,#455EFF"];
    return arg1;
}

// [0x4c4fbc..0x4c5054] // Refs: NSCharacterSet
DYVal hook_or_fn_0x4c4fbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)*(arg0 + 0x28) textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    return (arg0[0x20][0x10])(arg0[0x20], r5, r4, arg3);
    return r5;
}

// [0x4c5054..0x4c51d4] // Refs: DISettingsViewController, DITopDropCustomizeVC
DYVal hook_or_fn_0x4c5054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)arg0 navigationController];
    if (!r1) goto label_0x4c51ac;
    r2 = [(id)arg3 count];
    if (!r2) goto label_0x4c51ac;
    r3 = [(id)arg3 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x4c516c;

label_0x4c50d8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4c50e8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg3);
    r5 = [(*v8)[0] itemArray];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r6) goto label_0x4c5150;

label_0x4c5110: ;
    if ((*v8) == (*(*v8))) goto label_0x4c5120;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x4c5120: ;
    r8 = [v8[0] setColorStyle:2];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf52, kCFBooleanTrue, 1);
    if ((0 + 1) < r6) goto label_0x4c5114;
    r10 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r10) goto label_0x4c5110;
    if ((0 + 1) < r3) goto label_0x4c50dc;
    r11 = [(id)arg3 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r11) goto label_0x4c50d8;

label_0x4c516c: ;
    r12 = [[DISettingsViewController alloc] initWithTitle:(*(*stack_chk_guard)) sections:arg3 note:(0 + 1) isRoot:0];
    r13 = [(id)arg0 navigationController];
    r14 = [(id)r13 pushViewController:r12 animated:1];
    if ((*stack_chk_guard) != DITopDropCustomizeVC) goto label_0x4c51d0;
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
    r1 = [(id)arg3 count];
    if (!r1) goto label_0x4c524c;
    r2 = hook_or_fn_0x4bf510(arg2, 0, arg3, arg3);
    r3 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r4 = hook_or_fn_0x4c5054(arg0, arg1, 0, r3);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4c526c;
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
    r2 = [(id)arg0 navigationController];
    if (!r2) goto label_0x4c5334;
    r3 = [(id)arg0 navigationController];
    r4 = [(id)r3 presentedViewController];
    if (r4) goto label_0x4c5328;
    r5 = [(id)arg0 navigationController];
    r6 = [UINavigationController class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x4c5328;
    r8 = [DISettingsViewController class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r8, arg2, arg3);
    if (!(r9 & 1)) goto label_0x4c5334;
    r10 = [(id)arg0 navigationController];
    r11 = [(id)r10 pushViewController:r1 animated:1];
    goto label_0x4c5348;

label_0x4c5334: ;
    r12 = [[UINavigationController alloc] initWithRootViewController:r1];
    r13 = [(id)r12 setModalPresentationStyle:1];
    r14 = [(id)arg0 presentViewController:r12 animated:1 completion:0];
    return arg0;

label_0x4c5328: ;
label_0x4c5348: ;
    return (DYVal)DYVal();
}

// [0x4c535c..0x4c5404] // Refs: DISettingsViewController
DYVal hook_or_fn_0x4c535c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x4c53f8;
    r1 = [(id)arg0 title];
    r2 = [(id)arg0 sections];
    r3 = hook_or_fn_0x4bfc90(r2, arg1, arg2, arg3);
    r4 = [[DISettingsViewController alloc] initWithTitle:r1 sections:r3 note:0 isRoot:0];
    r5 = [(id)r4 setHighlightKey:arg1];
    *0x891058 = /* weak */ r4;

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

// [0x4c541c..0x4c5438]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
