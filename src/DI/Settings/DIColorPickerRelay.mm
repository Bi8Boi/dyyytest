// ============================================================================
//  DIColorPickerRelay.mm
//  Subsystem : DI / Settings
//  Hierarchy : DIColorPickerRelay : NSObject <UIColorPickerViewControllerDelegate>
//  Layout    : Binary Class @ 0x8896e8 | Instance Size: 16 bytes
//  Members   : 1 ivars, 5 properties, 5 methods, 48 helper/hook funcs
//  Pref Keys : DYInsAuthorDebugMenu, DYInsSettingsCustomName, DYInsSettingsHeroBio, DYInsSettingsHeroDouyinID, DYInsSettingsHeroNickname
//  Class Refs: AWESettingItemModel, AWESettingSectionModel, DIInlineChoiceMeta, DIInsTextInputModalVC, DISettingsChoiceSheet, DISettingsViewController, NSArray, NSMutableArray (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4c19e4..0x4c1a80] // Refs: UIImage
DYVal hook_or_fn_0x4c19e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (arg3) goto label_0x4c1a74;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x4c1a74;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x4c1a70;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    return arg1;

label_0x4c1a70: ;
label_0x4c1a74: ;
    return (DYVal)DYVal();
}

// [0x4c1a80..0x4c1b00]
DYVal hook_or_fn_0x4c1a80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    g_data_0x891060 = arg0[0x20];
    g_data_0x891068 = arg0[0x28];
    if (!*(arg0 + 0x30)) goto label_0x4c1af4;
    r1 = [(id)*(arg0 + 0x30) emblemIcon];
    r2 = [(id)r1 setImage:arg0[0x20]];
    r3 = [(id)*(arg0 + 0x30) emblemIcon];
    r4 = [(id)r3 setContentMode:2];

label_0x4c1af4: ;
    return *(arg0 + 0x30);
}

// [0x4c1d0c..0x4c1e54] // Refs: UIColor
DYVal hook_or_fn_0x4c1d0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2, v3, v4, v5;
    r1 = (g_data_0x891080)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 iconImageView];
    if (!r2) goto label_0x4c1da0;
    r3 = [(id)arg0 itemModel];
    r4 = [(id)r3 identifier];
    r5 = [(id)r4 isEqualToString:@"DYins"];
    if (!r5) goto label_0x4c1da0;
    r6 = hook_or_fn_0x457224(arg0, arg1, @"DYins", arg3);
    if (!(r6 & 1)) goto label_0x4c1da8;
    goto label_0x4c1dc0;

label_0x4c1da0: ;
    return v0;

label_0x4c1da8: ;

label_0x4c1dc0: ;
    r7 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r8 = hook_or_fn_0x4c24ac(r7);
    r9 = [(id)r8 imageWithTintColor:r7 renderingMode:1];
    r10 = [(id)arg0 iconImageView];
    r11 = [(id)r10 setImage:r9];
    r12 = [(id)arg0 iconImageView];
    r13 = [(id)r12 setTintColor:r7];
    r14 = [(id)arg0 iconImageView];
    r15 = [(id)r14 setContentMode:1];
    return r7;
}

// [0x4c1e54..0x4c1ed4]
DYVal hook_or_fn_0x4c1e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0xc;
    DYVal v0;

label_0x4c1e6c: ;
    if (!v0) goto label_0x4c1ecc;
    r1 = DY_SDK_CALL(class_copyMethodList, v0, &local_0xc);
    if (0 >= 0) goto label_0x4c1e94;
    r2 = DY_SDK_CALL(method_getName, r1[0], &local_0xc);
    if (r2 != arg1) goto label_0x4c1e7c;
    goto label_0x4c1ea0;
    r3 = DY_SDK_CALL(free, r1, &local_0xc);
    r4 = DY_SDK_CALL(class_getSuperclass, v0, &local_0xc);
    goto label_0x4c1e6c;
    if (arg0 == v0) goto label_0x4c1ec0;
    r5 = DY_SDK_CALL(method_getImplementation, r1[0], &local_0xc);
    *arg3 = r5;
    r6 = DY_SDK_CALL(method_getTypeEncoding, r1[0], &local_0xc);
    DY_SDK_CALL(class_addMethod, arg0, arg1, arg2, r6);
    goto label_0x4c1ec8;
    DY_SDK_CALL(method_setImplementation, arg0, arg2, arg2, r6);
    *arg3 = arg0;
    r7 = DY_SDK_CALL(free, r1, arg2, arg2, r6);

label_0x4c1ecc: ;
    return v0;

label_0x4c1e7c: ;
label_0x4c1e94: ;
label_0x4c1ea0: ;
label_0x4c1ec0: ;
label_0x4c1ec8: ;
    return (DYVal)DYVal();
}

// [0x4c1ed4..0x4c2004] // Refs: UIColor
DYVal hook_or_fn_0x4c1ed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v2, v3, v4, v5;
    r1 = (g_data_0x891088)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 iconImageView];
    if (!r2) goto label_0x4c1f68;
    r3 = [(id)arg0 itemModel];
    r4 = [(id)r3 identifier];
    r5 = [(id)r4 isEqualToString:@"DYins"];
    if (!r5) goto label_0x4c1f68;
    r6 = hook_or_fn_0x457224(arg0, arg1, @"DYins", arg3);
    if (!(r6 & 1)) goto label_0x4c1f70;
    goto label_0x4c1f88;

label_0x4c1f68: ;
    return v0;

label_0x4c1f70: ;

label_0x4c1f88: ;
    r7 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r8 = hook_or_fn_0x4c24ac(r7);
    r9 = [(id)r8 imageWithTintColor:r7 renderingMode:1];
    r10 = [(id)arg0 iconImageView];
    r11 = [(id)r10 setImage:r9];
    r12 = [(id)arg0 iconImageView];
    r13 = [(id)r12 setTintColor:r7];
    return r7;
}

// [0x4c2004..0x4c23b8] // Refs: AWESettingItemModel, AWESettingSectionModel, NSArray, NSMutableArray
DYVal hook_or_fn_0x4c2004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x100, local_0x40, local_0x68, local_0x70, local_0xb0, local_0xf8;
    DYVal stack_chk_guard, v29, v30, v8, v9, w8;
    r1 = (g_data_0x891098)(arg0, arg1, v30, arg3);
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x4c2370;
    r4 = [(id)r1 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x4c2368;

label_0x4c2084: ;

label_0x4c2094: ;
    if ((*v8) == (*r4)) goto label_0x4c20a4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x4c20a4: ;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], @selector(sectionHeaderTitle));
    if (!(r6 & 1)) goto label_0x4c2198;
    r7 = [v8[0] sectionHeaderTitle];
    r8 = [(id)r7 isEqualToString:@"账号"];
    r9 = [v8[0] itemArray];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x70 objects:&local_0x100 count:16];
    if (!r10) goto label_0x4c2188;

label_0x4c210c: ;

label_0x4c2110: ;
    if ((*v8) == (*v8)) goto label_0x4c2120;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x4c2120: ;
    r12 = [v8[0] identifier];
    r13 = [(id)r12 isEqualToString:@"DYins"];
    if (!r13) goto label_0x4c216c;
    r14 = hook_or_fn_0x4bf2ac(r12, @"DYins");
    r15 = [v8[0] setTitle:r14];
    r16 = [v8[0] setSectionHeaderTitle:r14];
    if ((0 + 1) < r10) goto label_0x4c2110;
    r17 = [(id)r9 countByEnumeratingWithState:&local_0x70 objects:&local_0x100 count:16];
    if (r17) goto label_0x4c210c;

label_0x4c2198: ;
    if ((v9 + 1) < v8) goto label_0x4c2094;
    r18 = [(id)r1 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (r18) goto label_0x4c2084;
    if ((w8 & 1)) goto label_0x4c236c;
    r19 = hook_or_fn_0x4bf2ac(r1, &local_0xb0, (v29 - 0xe0));
    if (g_data_0x8910c0) goto label_0x4c21f8;
    g_data_0x8910c0 = DY_SDK_CALL(objc_getClass, "AWESettingItemModel");
    r20 = [[DY_SDK_CALL(objc_getClass, "AWESettingItemModel") alloc] init];
    r21 = [(id)r20 setIdentifier:@"DYins"];
    r22 = [(id)r20 setTitle:r19];
    r23 = [NSString stringWithFormat:@"v%@"];
    r24 = [(id)r20 setDetail:r23];
    r25 = [(id)r20 setType:0];
    r26 = [(id)r20 setSvgIconImageName:@"ic_camera_outlined_20"];
    r27 = [(id)r20 setCellType:26];
    r28 = [(id)r20 setColorStyle:0];
    r29 = [(id)r20 setIsEnable:1];
    *&local_0x68 = /* weak */ arg0;
    r30 = [(id)r20 setCellTappedBlock:&local_0x40];
    if (g_data_0x8910c8) goto label_0x4c22d8;
    g_data_0x8910c8 = DY_SDK_CALL(objc_getClass, "AWESettingSectionModel");
    r31 = [[DY_SDK_CALL(objc_getClass, "AWESettingSectionModel") alloc] init];
    r32 = [NSArray arrayWithObjects:&local_0xf8 count:1];
    r33 = [(id)r31 setItemArray:r32];
    r34 = [(id)r31 setType:0];
    r35 = [(id)r31 setSectionHeaderHeight:0];
    r36 = [(id)r31 setSectionHeaderTitle:r19];
    r37 = [NSMutableArray arrayWithArray:r1];
    r38 = [(id)r37 insertObject:r31 atIndex:0];
    goto label_0x4c2378;

label_0x4c236c: ;
    if ((*stack_chk_guard) != v8) goto label_0x4c2394;
    return r1;

label_0x4c2394: ;
    goto label_0x4c23a0;
    goto label_0x4c23a0;

label_0x4c23a0: ;
    goto label_0x4c23b4;
    r39 = __Unwind_Resume(&local_0x68);

label_0x4c216c: ;
label_0x4c2188: ;
label_0x4c21f8: ;
label_0x4c22d8: ;
label_0x4c2368: ;
label_0x4c2370: ;
label_0x4c2378: ;
label_0x4c23b4: ;
    return (DYVal)DYVal();
}

// [0x4c23b8..0x4c2434]
DYVal hook_or_fn_0x4c23b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)*(arg0 + 0x20) controllerDelegate];
    r2 = [(id)r1 navigationController];
    if (!r2) goto label_0x4c2424;
    r3 = [(id)r1 navigationController];
    r4 = hook_or_fn_0x4c2434(r3, arg1, arg2, arg3);
    r5 = [(id)r3 pushViewController:r4 animated:1];
    return *(arg0 + 0x20);

label_0x4c2424: ;
    return (DYVal)DYVal();
}

// [0x4c2434..0x4c24ac] // Refs: DISettingsViewController
DYVal hook_or_fn_0x4c2434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x4bf2ac([DISettingsViewController alloc], arg1, arg2, arg3);
    r2 = hook_or_fn_0x4c54c4(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4bfc90(r2, arg1, arg2, arg3);
    r4 = [[DISettingsViewController alloc] initWithTitle:r1 sections:r3 note:0 isRoot:1];
    *0x891058 = /* weak */ r4;
    return r4;
}

// [0x4c24ac..0x4c2550] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x4c24ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = [UIGraphicsImageRendererFormat preferredFormat];
    r2 = [(id)r1 setOpaque:0];
    r3 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:arg3];
    r4 = [(id)r3 imageWithActions:&local_0x8];
    r5 = [(id)r4 imageWithRenderingMode:2];
    return r5;
}

// [0x4c2550..0x4c26b0] // Refs: UIBezierPath, UIColor
DYVal hook_or_fn_0x4c2550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [(id)arg1 CGContext];
    r2 = [UIColor blackColor];
    r3 = [(id)r2 setStroke];
    r4 = [UIColor blackColor];
    r5 = [(id)r4 setFill];
    r6 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r7 = [(id)r6 setLineWidth:arg2];
    r8 = [(id)r6 stroke];
    r9 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r10 = [(id)r9 setLineWidth:arg2];
    r11 = [(id)r9 stroke];
    r12 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, arg1, arg2, arg3);
    return r6;
}

// [0x4c26b0..0x4c271c]
DYVal DKSettingsRegisterItemBlock(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 length];
    if (!arg1) goto label_0x4c270c;
    if (!r1) goto label_0x4c270c;
    r2 = hook_or_fn_0x4bf23c(r1, arg1, arg2, arg3);
    r3 = [(id)r2 objectForKeyedSubscript:arg0];
    if (r3) goto label_0x4c2708;
    r4 = [(id)arg1 copy];
    r5 = [(id)r2 setObject:r4 forKeyedSubscript:arg0];
    return arg0;

label_0x4c2708: ;
label_0x4c270c: ;
    return (DYVal)DYVal();
}

// [0x4c271c..0x4c2740] // GlobalBlock struct @ 0x750288 | Keys: DYInsAuthorDebugMenu
DYVal __global_block_invoke_0x4c271c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsAuthorDebugMenu", @"作者调试工具", @"", __global_block_0x4c2880);
}

// [0x4c2740..0x4c2814]
DYVal hook_or_fn_0x4c2740(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x38, local_0x8;
    r1 = hook_or_fn_0x4c010c(arg0, arg1, 26, @"action");
    r2 = [(id)r1 setDetail:((arg2 == 0) ? @"" : arg2)];
    *&local_0x38 = /* weak */ r1;
    r3 = [(id)arg3 copy];
    r4 = [(id)r1 setCellTappedBlock:&local_0x8];
    return r1;
    goto label_0x4c280c;
    r5 = __Unwind_Resume((&local_0x8 + 0x28), &local_0x38, &local_0x8, @"action");

label_0x4c280c: ;
    return (DYVal)DYVal();
}

// [0x4c2814..0x4c2880]
DYVal hook_or_fn_0x4c2814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20]) goto label_0x4c2874;
    if (!*0x891058) goto label_0x4c2874;
    if (!*(arg0 + 0x28)) goto label_0x4c2874;
    r1 = [(id)*(arg0 + 0x28) isEnable];
    if (!r1) goto label_0x4c2874;
    return (arg0[0x20][0x10])(arg0[0x20], *(arg0 + 0x28), *0x891058, arg3);

label_0x4c2874: ;
    return *0x891058;
}

// [0x4c2880..0x4c28ac] // GlobalBlock struct @ 0x7502a8
DYVal __global_block_invoke_0x4c2880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x380e08(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x4c28a0;
    r2 = hook_or_fn_0x375214(arg2, arg1, arg2, arg3);

label_0x4c28a0: ;
    return arg2;
}

// [0x4c28ac..0x4c2910] // GlobalBlock struct @ 0x750248 | Keys: DYInsSettingsHeroBio
DYVal __global_block_invoke_0x4c28ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2910(@"DYInsSettingsHeroBio", @"顶部简介自定义", @"留空同步账号简介", @"修改设置页顶部居中显示的个人简介");
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4c2aec, @"留空同步账号简介", @"修改设置页顶部居中显示的个人简介");
    return r1;
}

// [0x4c2910..0x4c2ab4] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c2910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x10;
    DYVal v29, v30, v4;
    r1 = hook_or_fn_0x4c010c(arg0, arg1, 26, @"input");
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 stringForKey:arg0];
    r4 = [(id)r3 length];
    r5 = [(id)r1 setDetail:((r4 == 0) ? ((v4 == 0) ? @"默认" : v4) : r3)];
    *(v29 - 0x58) = /* weak */ r1;
    r6 = [(id)r1 setCellTappedBlock:&local_0x10];
    return r1;
    r7 = __Unwind_Resume(r1, v30, &local_0x10, @"input");
    return (DYVal)DYVal();
}

// [0x4c2ab4..0x4c2aec]
DYVal DKSettingsAttachOnChangeBlock(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x4c2ae0;
    r1 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf47, arg1, 3);

label_0x4c2ae0: ;
    return arg0;
}

// [0x4c2aec..0x4c2af0] // GlobalBlock struct @ 0x750268
DYVal __global_block_invoke_0x4c2aec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x4c2af0..0x4c2c7c] // Refs: DIInsTextInputModalVC, NSUserDefaults
DYVal hook_or_fn_0x4c2af0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x38;
    if (!*0x891058) goto label_0x4c2c58;
    if (!*(arg0 + 0x50)) goto label_0x4c2c58;
    r1 = [(id)*(arg0 + 0x50) isEnable];
    if (!r1) goto label_0x4c2c58;
    r2 = [DIInsTextInputModalVC new];
    r3 = [(id)r2 setDialogTitle:arg0[0x20]];
    r4 = [(id)r2 setDialogMessage:arg0[0x28]];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 stringForKey:arg0[0x30]];
    r7 = [(id)r2 setInitialText:r6];
    r8 = [(id)r2 setPlaceholderText:arg0[0x38]];
    r9 = [(id)r2 setResetTitle:arg0[0x40]];
    r10 = [(id)r2 setModalPresentationStyle:5];
    r11 = [(id)r2 setModalTransitionStyle:2];
    r12 = [(id)r2 setOnReset:&local_0x38];
    r13 = [(id)r2 setOnSave:&local_0x0];
    r14 = [*0x891058 presentViewController:r2 animated:1 completion:0];
    return *0x891058;
    goto label_0x4c2c68;
    goto label_0x4c2c74;
    r15 = __Unwind_Resume((&local_0x0 + 0x30), (arg0 + 0x50), r2, 1);

label_0x4c2c58: ;
label_0x4c2c68: ;
label_0x4c2c74: ;
    return (DYVal)DYVal();
}

// [0x4c2c7c..0x4c2ce8] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c2c7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 removeObjectForKey:arg0[0x20]];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 synchronize];
    r5 = [(id)*(arg0 + 0x30) setDetail:arg0[0x28]];
    r6 = hook_or_fn_0x4b5278(*(arg0 + 0x30), arg1, arg0[0x28], arg3);
    r7 = hook_or_fn_0x4c2d84(*(arg0 + 0x30), arg1, arg0[0x28], arg3);
    return *(arg0 + 0x30);
}

// [0x4c2ce8..0x4c2d84] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c2ce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)arg1 length];
    r2 = NSUserDefaults.standardUserDefaults;
    if (!r1) goto label_0x4c2d2c;
    r3 = [(id)r2 setObject:arg1 forKey:arg0[0x20]];
    goto label_0x4c2d30;
    r4 = [(id)r3 removeObjectForKey:arg0[0x20]];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 synchronize];
    r7 = [(id)arg1 length];
    if (r7) goto label_0x4c2d5c;
    r8 = [(id)*(arg0 + 0x30) setDetail:arg0[0x28]];
    r9 = hook_or_fn_0x4b5278(*(arg0 + 0x30), arg1, arg0[0x28], arg0[0x20]);
    r10 = hook_or_fn_0x4c2d84(*(arg0 + 0x30), arg1, arg0[0x28], arg0[0x20]);
    return arg1;

label_0x4c2d2c: ;
label_0x4c2d30: ;
label_0x4c2d5c: ;
    return (DYVal)DYVal();
}

// [0x4c2d84..0x4c2ec4]
DYVal hook_or_fn_0x4c2d84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (!arg0) goto label_0x4c2e28;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf47, arg2, arg3);
    if (!r1) goto label_0x4c2dc8;
    return (r1[0x10])(r1, 0x88bf47, arg2, arg3);

label_0x4c2dc8: ;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf4b);
    r3 = [(id)r2 boolValue];
    if (!r3) goto label_0x4c2e30;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf54);
    r5 = [(id)r4 isEqualToString:@"switch"];
    r6 = [(id)arg0 title];
    if (!r5) goto label_0x4c2e8c;
    r7 = [(id)arg0 isSwitchOn];
    goto label_0x4c2e90;

label_0x4c2e28: ;
    goto label_0x4c2eb4;

label_0x4c2e30: ;
    r8 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf4a);
    r9 = [(id)r8 boolValue];
    if (!r9) goto label_0x4c2eb4;
    r10 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf54);
    r11 = [(id)r10 isEqualToString:@"switch"];
    if (!r11) goto label_0x4c2e9c;
    r12 = [(id)arg0 isSwitchOn];
    goto label_0x4c2ea4;

label_0x4c2e8c: ;

label_0x4c2e90: ;
    r13 = hook_or_fn_0x37222c(((r12 != 0) ? @"功能已开启，请重启生效" : @"功能已关闭，请重启生效"));
    goto label_0x4c2eac;

label_0x4c2e9c: ;

label_0x4c2ea4: ;
    r14 = hook_or_fn_0x367a24(@"设置已修改，请重启生效");
    return arg0;

label_0x4c2eac: ;
label_0x4c2eb4: ;
    return (DYVal)DYVal();
}

// [0x4c2ec4..0x4c2f28] // GlobalBlock struct @ 0x750208 | Keys: DYInsSettingsHeroDouyinID
DYVal __global_block_invoke_0x4c2ec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2910(@"DYInsSettingsHeroDouyinID", @"顶部抖音号自定义", @"留空同步账号抖音号", @"修改设置页顶部居中显示的抖音号");
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4c2f28, @"留空同步账号抖音号", @"修改设置页顶部居中显示的抖音号");
    return r1;
}

// [0x4c2f28..0x4c2f2c] // GlobalBlock struct @ 0x750228
DYVal __global_block_invoke_0x4c2f28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x4c2f2c..0x4c2f90] // GlobalBlock struct @ 0x7501c8 | Keys: DYInsSettingsHeroNickname
DYVal __global_block_invoke_0x4c2f2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2910(@"DYInsSettingsHeroNickname", @"顶部昵称自定义", @"留空同步账号昵称", @"修改设置页顶部居中显示的昵称");
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4c2f90, @"留空同步账号昵称", @"修改设置页顶部居中显示的昵称");
    return r1;
}

// [0x4c2f90..0x4c2f94] // GlobalBlock struct @ 0x7501e8
DYVal __global_block_invoke_0x4c2f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x4c2f94..0x4c2fec] // GlobalBlock struct @ 0x750188 | Keys: DYInsSettingsCustomName
DYVal __global_block_invoke_0x4c2f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2fec(@"DYInsSettingsCustomName", @"自定义插件名称", @"DYins", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4c3004, @"DYins", arg3);
    return r1;
}

// [0x4c2fec..0x4c3004]
DYVal hook_or_fn_0x4c2fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2910(arg0, arg1, arg2, 0);
}

// [0x4c3004..0x4c3048] // GlobalBlock struct @ 0x7501a8 | Refs: DISettingsViewController
DYVal __global_block_invoke_0x4c3004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [DISettingsViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, *0x891058, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4c3040;
    r3 = [*0x891058 reloadSettingsUI];
    return *0x891058;

label_0x4c3040: ;
    return v0;
}

// [0x4c3048..0x4c30b8]
DYVal hook_or_fn_0x4c3048(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x4c30a4;
    r1 = [(id)arg2 length];
    if (!r1) goto label_0x4c30a4;
    r2 = [(id)arg1 copy];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf45, r2, 3);
    r4 = [(id)arg2 copy];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf46, r4, 3);
    return arg0;

label_0x4c30a4: ;
    return (DYVal)DYVal();
}

// [0x4c30b8..0x4c30d4]
DYVal hook_or_fn_0x4c30b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x4c30d4..0x4c30f0]
DYVal hook_or_fn_0x4c30d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x4c30f0..0x4c3128]
DYVal hook_or_fn_0x4c30f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x4c311c;
    r1 = [(id)arg1 copy];
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf48, r1, 3);

label_0x4c311c: ;
    return arg0;
}

// [0x4c3128..0x4c3194]
DYVal hook_or_fn_0x4c3128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x4c3188;
    if (!arg1) goto label_0x4c3188;
    r1 = [(id)arg1 copy];
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf49, r1, 3);
    r3 = (arg1[0x10])(arg1, 0x88bf49, r1, 3);
    r4 = [(id)arg0 setDetail:((r3 == 0) ? @"" : r3)];

label_0x4c3188: ;
    return arg0;
}

// [0x4c3194..0x4c31b0]
DYVal hook_or_fn_0x4c3194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x4c31b0..0x4c31dc]
DYVal hook_or_fn_0x4c31b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x4c31d0;
    r1 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf4a, kCFBooleanTrue, 1);

label_0x4c31d0: ;
    return arg0;
}

// [0x4c31dc..0x4c3218]
DYVal hook_or_fn_0x4c31dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x4c320c;
    r1 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf4a, kCFBooleanTrue, 1);
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf4b, kCFBooleanTrue, 1);

label_0x4c320c: ;
    return arg0;
}

// [0x4c3218..0x4c3264] // Refs: UIColor
DYVal hook_or_fn_0x4c3218(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x4c3258;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(setTitleColor:), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4c3258;
    r2 = [UIColor systemRedColor];
    r3 = [(id)arg0 setTitleColor:r2];

label_0x4c3258: ;
    return arg0;
}

// [0x4c3264..0x4c3320] // Refs: NSUserDefaults
DYVal DKMakeSwitchSettingItem(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4c010c(arg0, arg1, 6, @"switch");
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:arg0];
    r4 = [(id)r1 setIsSwitchOn:r3];
    *&local_0x28 = /* weak */ r1;
    r5 = [(id)r1 setSwitchChangedBlock:&local_0x0];
    return r1;
    r6 = __Unwind_Resume(r1, &local_0x28, &local_0x0, @"switch");
    return (DYVal)DYVal();
}

// [0x4c3320..0x4c33a4] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c3320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x20)) goto label_0x4c3398;
    r1 = [(id)*(arg0 + 0x20) isEnable];
    if (!r1) goto label_0x4c3398;
    r2 = [(id)*(arg0 + 0x20) isSwitchOn];
    r3 = [(id)*(arg0 + 0x20) setIsSwitchOn:arg2];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)*(arg0 + 0x20) identifier];
    r6 = [(id)r4 setBool:arg2 forKey:r5];
    r7 = hook_or_fn_0x4b5278(r4, arg1, arg2, r5);
    r8 = hook_or_fn_0x4c2d84(*(arg0 + 0x20), arg1, arg2, r5);

label_0x4c3398: ;
    return *(arg0 + 0x20);
}

// [0x4c33a4..0x4c3484] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c33a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    r1 = hook_or_fn_0x4c010c(arg0, arg1, 6, @"switch");
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:arg0];
    r4 = [(id)r1 setIsSwitchOn:r3];
    *&local_0x38 = /* weak */ r1;
    r5 = [(id)arg2 copy];
    r6 = [(id)r1 setSwitchChangedBlock:&local_0x8];
    return r1;
    goto label_0x4c347c;
    r7 = __Unwind_Resume((&local_0x8 + 0x28), &local_0x38, &local_0x8, @"switch");

label_0x4c347c: ;
    return (DYVal)DYVal();
}

// [0x4c3484..0x4c3584] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c3484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal v2;
    if (!*(arg0 + 0x28)) goto label_0x4c3578;
    r1 = [(id)*(arg0 + 0x28) isEnable];
    if (!r1) goto label_0x4c3578;
    r2 = [(id)*(arg0 + 0x28) isSwitchOn];
    if ((r2 & 1)) goto label_0x4c352c;
    if (!arg0[0x20]) goto label_0x4c352c;
    if (!*0x891058) goto label_0x4c352c;
    r3 = [(id)*(arg0 + 0x28) setIsSwitchOn:0];
    *0x891070 = /* weak */ 0;
    r4 = hook_or_fn_0x4b5278(0, 0, 0, arg3);
    r5 = (arg0[0x20][0x10])(arg0[0x20], *0x891058, &local_0x8, arg3);
    goto label_0x4c3578;

label_0x4c352c: ;
    r6 = [(id)*(arg0 + 0x28) setIsSwitchOn:v2];
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)*(arg0 + 0x28) identifier];
    r9 = [(id)r7 setBool:v2 forKey:r8];
    r10 = hook_or_fn_0x4b5278(r7, r8);
    r11 = hook_or_fn_0x4c2d84(*(arg0 + 0x28), r8);
    return *(arg0 + 0x28);

label_0x4c3578: ;
    return (DYVal)DYVal();
}

// [0x4c3584..0x4c35ec] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c3584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] setIsSwitchOn:1];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [arg0[0x20] identifier];
    r4 = [(id)r2 setBool:1 forKey:r3];
    r5 = hook_or_fn_0x4b5278(r2, arg1, 1, r3);
    return hook_or_fn_0x4c2d84(arg0[0x20], arg1, 1, r3);
}

// [0x4c35ec..0x4c36c4]
DYVal hook_or_fn_0x4c35ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0;
    if (((arg1 >> 63) & 1)) goto label_0x4c36b4;
    r1 = [arg0[0x20] count];
    if (arg1 >= r1) goto label_0x4c36b4;
    r2 = [arg0[0x20] objectAtIndexedSubscript:arg1];
    if (!arg0[0x30]) goto label_0x4c3694;
    if (!*0x891058) goto label_0x4c3694;
    r3 = (arg0[0x30][0x10])(arg0[0x30], arg1, *0x891058, &local_0x0);
    goto label_0x4c369c;

label_0x4c3694: ;
    return (&local_0x0[0x10])(&local_0x0);

label_0x4c36b4: ;
    return v0;
    r4 = __Unwind_Resume(v0);

label_0x4c369c: ;
    return (DYVal)DYVal();
}

// [0x4c36c4..0x4c376c] // Refs: DISettingsChoiceSheet, NSUserDefaults
DYVal hook_or_fn_0x4c36c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2, v3;
    if (!*0x891058) goto label_0x4c3760;
    if (!*(arg0 + 0x40)) goto label_0x4c3760;
    r1 = [(id)*(arg0 + 0x40) isEnable];
    if (!r1) goto label_0x4c3760;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 integerForKey:arg0[0x20]];
    if (((r3 >> 63) & 1)) goto label_0x4c373c;
    r4 = [arg0[0x28] count];
    if (r3 < r4) goto label_0x4c3740;

label_0x4c373c: ;
    r5 = [[DISettingsChoiceSheet alloc] initWithTitle:v2 options:v3 selectedIndex:0 onPick:arg0[0x38]];
    r6 = [*0x891058 presentViewController:r5 animated:0 completion:0];

label_0x4c3760: ;
    return *0x891058;

label_0x4c3740: ;
    return (DYVal)DYVal();
}

// [0x4c376c..0x4c37e0] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c376c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setInteger:arg0[0x38] forKey:arg0[0x20]];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 synchronize];
    r5 = [(id)*(arg0 + 0x30) setDetail:arg0[0x28]];
    r6 = hook_or_fn_0x4b5278(*(arg0 + 0x30), arg1, arg0[0x28], arg0[0x20]);
    r7 = hook_or_fn_0x4c2d84(*(arg0 + 0x30), arg1, arg0[0x28], arg0[0x20]);
    return *(arg0 + 0x30);
}

// [0x4c37e0..0x4c3af8] // Refs: DIInlineChoiceMeta, NSUserDefaults
DYVal hook_or_fn_0x4c37e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x18, local_0x58, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:arg0];
    if (((r2 >> 63) & 1)) goto label_0x4c3834;
    r3 = [(id)arg2 count];
    if (r2 < r3) goto label_0x4c3838;

label_0x4c3834: ;

label_0x4c3838: ;
    r4 = hook_or_fn_0x4c010c(arg0, arg1, 26, @"choice");
    r5 = [(id)arg2 count];
    if (!r5) goto label_0x4c3878;
    r6 = [(id)arg2 objectAtIndexedSubscript:0];
    goto label_0x4c3880;

label_0x4c3878: ;
    r7 = [(id)r4 setDetail:@""];
    if (!r5) goto label_0x4c3890;

label_0x4c3890: ;
    *&local_0x58 = /* weak */ r4;
    r8 = [(id)arg2 copy];
    r9 = [0 copy];
    r10 = [(id)r8 count];
    if (r10 < 2) goto label_0x4c391c;
    r11 = [(id)r8 count];
    if (r11 ls 4) goto label_0x4c39ec;
    r12 = [(id)r4 setCellTappedBlock:&local_0xa0];
    if ((*stack_chk_guard) != &local_0x18) goto label_0x4c3ab4;
    return r4;
    r13 = [(id)r8 count];
    r14 = [(id)r8 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r14) goto label_0x4c3a68;

label_0x4c3a24: ;
    if ((*v8) == (*4)) goto label_0x4c3a34;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x4c3a34: ;
    r16 = [v8[0] length];
    if (!r16) goto label_0x4c3aa8;
    r17 = [v8[0] length];
    if (r17 hi ((r13 == 4) ? 2 : 4)) goto label_0x4c3aa8;
    if ((0 + 1) < r14) goto label_0x4c3a28;
    r18 = [(id)r8 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r18) goto label_0x4c3a24;
    r19 = [DIInlineChoiceMeta new];
    r20 = [(id)r19 setKey:arg0];
    r21 = [(id)r19 setOptions:r8];
    r22 = [(id)r19 setSelectIndex:&local_0x18];
    r23 = DY_SDK_CALL(objc_setAssociatedObject, r4, 0x88bf4c, r19, 1);
    goto label_0x4c3920;
    goto label_0x4c3920;

label_0x4c3ab4: ;
    goto label_0x4c3adc;
    goto label_0x4c3adc;
    goto label_0x4c3ae0;
    goto label_0x4c3ad0;

label_0x4c3ad0: ;
    goto label_0x4c3ae8;
    goto label_0x4c3adc;

label_0x4c3adc: ;

label_0x4c3ae0: ;
    goto label_0x4c3af4;
    r24 = __Unwind_Resume(&local_0x58);

label_0x4c3880: ;
label_0x4c391c: ;
label_0x4c3920: ;
label_0x4c39ec: ;
label_0x4c3a28: ;
label_0x4c3a68: ;
label_0x4c3aa8: ;
label_0x4c3ae8: ;
label_0x4c3af4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIColorPickerRelay

@implementation DIColorPickerRelay

// [0x4c1b00..0x4c1b6c]
- (void)colorPickerViewControllerDidSelectColor:(id)colorPickerViewControllerDidSelectColor {
    DYVal r1, r2, r3, r4;
    r1 = [self onPick];
    if (!r1) goto label_0x4c1b60;
    r2 = [self onPick];
    r3 = [colorPickerViewControllerDidSelectColor selectedColor];
    r4 = (r2[0x10])(r2, r3, colorPickerViewControllerDidSelectColor);

label_0x4c1b60: ;
    return;
}

// [0x4c1b6c..0x4c1bd8]
- (void)colorPickerViewControllerDidFinish:(id)colorPickerViewControllerDidFinish {
    DYVal r1, r2, r3, r4;
    r1 = [self onPick];
    if (!r1) goto label_0x4c1bcc;
    r2 = [self onPick];
    r3 = [colorPickerViewControllerDidFinish selectedColor];
    r4 = (r2[0x10])(r2, r3, colorPickerViewControllerDidFinish);

label_0x4c1bcc: ;
    return;
}

// [0x4c1bd8..0x4c1bdc]
- (id /* block */)onPick {
    return self->_onPick;
}

// [0x4c1bdc..0x4c1be0]
- (void)setOnPick:(id /* block */)onPick {
    self->_onPick = onPick;
    return;
}

// [0x4c1be0..0x4c1be4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
