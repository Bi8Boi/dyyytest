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
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x4c1a74;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x4c1a70;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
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
    r1 = DYMsg(*(arg0 + 0x30), @selector(emblemIcon));
    r2 = DYMsg(r1, @selector(setImage:), arg0[0x20]);
    r3 = DYMsg(*(arg0 + 0x30), @selector(emblemIcon));
    r4 = DYMsg(r3, @selector(setContentMode:), 2);

label_0x4c1af4: ;
    return *(arg0 + 0x30);
}

// [0x4c1d0c..0x4c1e54] // Refs: UIColor
DYVal hook_or_fn_0x4c1d0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2, v3, v4, v5;
    r1 = (g_data_0x891080)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(iconImageView));
    if (!r2) goto label_0x4c1da0;
    r3 = DYMsg(arg0, @selector(itemModel));
    r4 = DYMsg(r3, @selector(identifier));
    r5 = DYMsg(r4, @selector(isEqualToString:), @"DYins");
    if (!r5) goto label_0x4c1da0;
    r6 = hook_or_fn_0x457224(arg0, arg1, @"DYins", arg3);
    if (!(r6 & 1)) goto label_0x4c1da8;
    goto label_0x4c1dc0;

label_0x4c1da0: ;
    return v0;

label_0x4c1da8: ;

label_0x4c1dc0: ;
    r7 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r8 = hook_or_fn_0x4c24ac(r7);
    r9 = DYMsg(r8, @selector(imageWithTintColor:renderingMode:), r7, 1);
    r10 = DYMsg(arg0, @selector(iconImageView));
    r11 = DYMsg(r10, @selector(setImage:), r9);
    r12 = DYMsg(arg0, @selector(iconImageView));
    r13 = DYMsg(r12, @selector(setTintColor:), r7);
    r14 = DYMsg(arg0, @selector(iconImageView));
    r15 = DYMsg(r14, @selector(setContentMode:), 1);
    return r7;
}

// [0x4c1e54..0x4c1ed4]
DYVal hook_or_fn_0x4c1e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0xc;
    DYVal v0;

label_0x4c1e6c: ;
    if (!v0) goto label_0x4c1ecc;
    r1 = DYCallSDK(class_copyMethodList, v0, &local_0xc);
    if (0 >= 0) goto label_0x4c1e94;
    r2 = DYCallSDK(method_getName, r1[0], &local_0xc);
    if (r2 != arg1) goto label_0x4c1e7c;
    goto label_0x4c1ea0;
    r3 = DYCallSDK(free, r1, &local_0xc);
    r4 = DYCallSDK(class_getSuperclass, v0, &local_0xc);
    goto label_0x4c1e6c;
    if (arg0 == v0) goto label_0x4c1ec0;
    r5 = DYCallSDK(method_getImplementation, r1[0], &local_0xc);
    *arg3 = r5;
    r6 = DYCallSDK(method_getTypeEncoding, r1[0], &local_0xc);
    DYCallSDK(class_addMethod, arg0, arg1, arg2, r6);
    goto label_0x4c1ec8;
    DYCallSDK(method_setImplementation, arg0, arg2, arg2, r6);
    *arg3 = arg0;
    r7 = DYCallSDK(free, r1, arg2, arg2, r6);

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
    r2 = DYMsg(arg0, @selector(iconImageView));
    if (!r2) goto label_0x4c1f68;
    r3 = DYMsg(arg0, @selector(itemModel));
    r4 = DYMsg(r3, @selector(identifier));
    r5 = DYMsg(r4, @selector(isEqualToString:), @"DYins");
    if (!r5) goto label_0x4c1f68;
    r6 = hook_or_fn_0x457224(arg0, arg1, @"DYins", arg3);
    if (!(r6 & 1)) goto label_0x4c1f70;
    goto label_0x4c1f88;

label_0x4c1f68: ;
    return v0;

label_0x4c1f70: ;

label_0x4c1f88: ;
    r7 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r8 = hook_or_fn_0x4c24ac(r7);
    r9 = DYMsg(r8, @selector(imageWithTintColor:renderingMode:), r7, 1);
    r10 = DYMsg(arg0, @selector(iconImageView));
    r11 = DYMsg(r10, @selector(setImage:), r9);
    r12 = DYMsg(arg0, @selector(iconImageView));
    r13 = DYMsg(r12, @selector(setTintColor:), r7);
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
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x4c2370;
    r4 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (!r4) goto label_0x4c2368;

label_0x4c2084: ;

label_0x4c2094: ;
    if ((*DYVal(v8)) == (*DYVal(r4))) goto label_0x4c20a4;
    r5 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4c20a4: ;
    r6 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(sectionHeaderTitle));
    if (!(r6 & 1)) goto label_0x4c2198;
    r7 = DYMsg(v8[0], @selector(sectionHeaderTitle));
    r8 = DYMsg(r7, @selector(isEqualToString:), @"账号");
    r9 = DYMsg(v8[0], @selector(itemArray));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x100, 16);
    if (!r10) goto label_0x4c2188;

label_0x4c210c: ;

label_0x4c2110: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4c2120;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x4c2120: ;
    r12 = DYMsg(v8[0], @selector(identifier));
    r13 = DYMsg(r12, @selector(isEqualToString:), @"DYins");
    if (!r13) goto label_0x4c216c;
    r14 = hook_or_fn_0x4bf2ac(r12, @"DYins");
    r15 = DYMsg(v8[0], @selector(setTitle:), r14);
    r16 = DYMsg(v8[0], @selector(setSectionHeaderTitle:), r14);
    if ((0 + 1) < r10) goto label_0x4c2110;
    r17 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x100, 16);
    if (r17) goto label_0x4c210c;

label_0x4c2198: ;
    if ((v9 + 1) < v8) goto label_0x4c2094;
    r18 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (r18) goto label_0x4c2084;
    if ((w8 & 1)) goto label_0x4c236c;
    r19 = hook_or_fn_0x4bf2ac(r1, &local_0xb0, (v29 - 0xe0));
    if (g_data_0x8910c0) goto label_0x4c21f8;
    g_data_0x8910c0 = DYCallSDK(objc_getClass, "AWESettingItemModel");
    r20 = DYMsg(DYMsg(DYCallSDK(objc_getClass, "AWESettingItemModel"), @selector(alloc)), @selector(init));
    r21 = DYMsg(r20, @selector(setIdentifier:), @"DYins");
    r22 = DYMsg(r20, @selector(setTitle:), r19);
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"v%@");
    r24 = DYMsg(r20, @selector(setDetail:), r23);
    r25 = DYMsg(r20, @selector(setType:), 0);
    r26 = DYMsg(r20, @selector(setSvgIconImageName:), @"ic_camera_outlined_20");
    r27 = DYMsg(r20, @selector(setCellType:), 26);
    r28 = DYMsg(r20, @selector(setColorStyle:), 0);
    r29 = DYMsg(r20, @selector(setIsEnable:), 1);
    *&local_0x68 = /* weak */ arg0;
    r30 = DYMsg(r20, @selector(setCellTappedBlock:), &local_0x40);
    if (g_data_0x8910c8) goto label_0x4c22d8;
    g_data_0x8910c8 = DYCallSDK(objc_getClass, "AWESettingSectionModel");
    r31 = DYMsg(DYMsg(DYCallSDK(objc_getClass, "AWESettingSectionModel"), @selector(alloc)), @selector(init));
    r32 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xf8, 1);
    r33 = DYMsg(r31, @selector(setItemArray:), r32);
    r34 = DYMsg(r31, @selector(setType:), 0);
    r35 = DYMsg(r31, @selector(setSectionHeaderHeight:), 0);
    r36 = DYMsg(r31, @selector(setSectionHeaderTitle:), r19);
    r37 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r1);
    r38 = DYMsg(r37, @selector(insertObject:atIndex:), r31, 0);
    goto label_0x4c2378;

label_0x4c236c: ;
    if (stack_chk_guard != v8) goto label_0x4c2394;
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(controllerDelegate));
    r2 = DYMsg(r1, @selector(navigationController));
    if (!r2) goto label_0x4c2424;
    r3 = DYMsg(r1, @selector(navigationController));
    r4 = hook_or_fn_0x4c2434(r3, arg1, arg2, arg3);
    r5 = DYMsg(r3, @selector(pushViewController:animated:), r4, 1);
    return *(arg0 + 0x20);

label_0x4c2424: ;
    return (DYVal)DYVal();
}

// [0x4c2434..0x4c24ac] // Refs: DISettingsViewController
DYVal hook_or_fn_0x4c2434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x4bf2ac(DYMsg(objc_getClass("DISettingsViewController"), @selector(alloc)), arg1, arg2, arg3);
    r2 = hook_or_fn_0x4c54c4(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4bfc90(r2, arg1, arg2, arg3);
    r4 = DYMsg(DYMsg(objc_getClass("DISettingsViewController"), @selector(alloc)), @selector(initWithTitle:sections:note:isRoot:), r1, r3, 0, 1);
    (*DYVal(0x891058)) = /* weak */ r4;
    return r4;
}

// [0x4c24ac..0x4c2550] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x4c24ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r2 = DYMsg(r1, @selector(setOpaque:), 0);
    r3 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, arg3);
    r4 = DYMsg(r3, @selector(imageWithActions:), &local_0x8);
    r5 = DYMsg(r4, @selector(imageWithRenderingMode:), 2);
    return r5;
}

// [0x4c2550..0x4c26b0] // Refs: UIBezierPath, UIColor
DYVal hook_or_fn_0x4c2550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r3 = DYMsg(r2, @selector(setStroke));
    r4 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r5 = DYMsg(r4, @selector(setFill));
    r6 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r7 = DYMsg(r6, @selector(setLineWidth:), arg2);
    r8 = DYMsg(r6, @selector(stroke));
    r9 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r10 = DYMsg(r9, @selector(setLineWidth:), arg2);
    r11 = DYMsg(r9, @selector(stroke));
    r12 = DYCallSDK(CGContextFillEllipseInRect, r1, arg1, arg2, arg3);
    return r6;
}

// [0x4c26b0..0x4c271c]
DYVal DKSettingsRegisterItemBlock(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(length));
    if (!arg1) goto label_0x4c270c;
    if (!r1) goto label_0x4c270c;
    r2 = hook_or_fn_0x4bf23c(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), arg0);
    if (r3) goto label_0x4c2708;
    r4 = DYMsg(arg1, @selector(copy));
    r5 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), r4, arg0);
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
    r2 = DYMsg(r1, @selector(setDetail:), ((arg2 == 0) ? DYVal(@"" ) : DYVal(arg2)));
    *&local_0x38 = /* weak */ r1;
    r3 = DYMsg(arg3, @selector(copy));
    r4 = DYMsg(r1, @selector(setCellTappedBlock:), &local_0x8);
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
    if (!(*DYVal(0x891058))) goto label_0x4c2874;
    if (!*(arg0 + 0x28)) goto label_0x4c2874;
    r1 = DYMsg(*(arg0 + 0x28), @selector(isEnable));
    if (!r1) goto label_0x4c2874;
    return (arg0[0x20][0x10])(arg0[0x20], *(arg0 + 0x28), (*DYVal(0x891058)), arg3);

label_0x4c2874: ;
    return (*DYVal(0x891058));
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
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(stringForKey:), arg0);
    r4 = DYMsg(r3, @selector(length));
    r5 = DYMsg(r1, @selector(setDetail:), ((r4 == 0) ? ((v4 == 0) ? DYVal(@"默认" ) : DYVal(v4)) : r3));
    *(v29 - 0x58) = /* weak */ r1;
    r6 = DYMsg(r1, @selector(setCellTappedBlock:), &local_0x10);
    return r1;
    r7 = __Unwind_Resume(r1, v30, &local_0x10, @"input");
    return (DYVal)DYVal();
}

// [0x4c2ab4..0x4c2aec]
DYVal DKSettingsAttachOnChangeBlock(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x4c2ae0;
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf47, arg1, 3);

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
    if (!(*DYVal(0x891058))) goto label_0x4c2c58;
    if (!*(arg0 + 0x50)) goto label_0x4c2c58;
    r1 = DYMsg(*(arg0 + 0x50), @selector(isEnable));
    if (!r1) goto label_0x4c2c58;
    r2 = DYMsg(objc_getClass("DIInsTextInputModalVC"), @selector(new));
    r3 = DYMsg(r2, @selector(setDialogTitle:), arg0[0x20]);
    r4 = DYMsg(r2, @selector(setDialogMessage:), arg0[0x28]);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(stringForKey:), arg0[0x30]);
    r7 = DYMsg(r2, @selector(setInitialText:), r6);
    r8 = DYMsg(r2, @selector(setPlaceholderText:), arg0[0x38]);
    r9 = DYMsg(r2, @selector(setResetTitle:), arg0[0x40]);
    r10 = DYMsg(r2, @selector(setModalPresentationStyle:), 5);
    r11 = DYMsg(r2, @selector(setModalTransitionStyle:), 2);
    r12 = DYMsg(r2, @selector(setOnReset:), &local_0x38);
    r13 = DYMsg(r2, @selector(setOnSave:), &local_0x0);
    r14 = DYMsg((*DYVal(0x891058)), @selector(presentViewController:animated:completion:), r2, 1, 0);
    return (*DYVal(0x891058));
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(removeObjectForKey:), arg0[0x20]);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    r5 = DYMsg(*(arg0 + 0x30), @selector(setDetail:), arg0[0x28]);
    r6 = hook_or_fn_0x4b5278(*(arg0 + 0x30), arg1, arg0[0x28], arg3);
    r7 = hook_or_fn_0x4c2d84(*(arg0 + 0x30), arg1, arg0[0x28], arg3);
    return *(arg0 + 0x30);
}

// [0x4c2ce8..0x4c2d84] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c2ce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg1, @selector(length));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    if (!r1) goto label_0x4c2d2c;
    r3 = DYMsg(r2, @selector(setObject:forKey:), arg1, arg0[0x20]);
    goto label_0x4c2d30;
    r4 = DYMsg(r3, @selector(removeObjectForKey:), arg0[0x20]);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(synchronize));
    r7 = DYMsg(arg1, @selector(length));
    if (r7) goto label_0x4c2d5c;
    r8 = DYMsg(*(arg0 + 0x30), @selector(setDetail:), arg0[0x28]);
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf47, arg2, arg3);
    if (!r1) goto label_0x4c2dc8;
    return (r1[0x10])(r1, 0x88bf47, arg2, arg3);

label_0x4c2dc8: ;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf4b);
    r3 = DYMsg(r2, @selector(boolValue));
    if (!r3) goto label_0x4c2e30;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf54);
    r5 = DYMsg(r4, @selector(isEqualToString:), @"switch");
    r6 = DYMsg(arg0, @selector(title));
    if (!r5) goto label_0x4c2e8c;
    r7 = DYMsg(arg0, @selector(isSwitchOn));
    goto label_0x4c2e90;

label_0x4c2e28: ;
    goto label_0x4c2eb4;

label_0x4c2e30: ;
    r8 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf4a);
    r9 = DYMsg(r8, @selector(boolValue));
    if (!r9) goto label_0x4c2eb4;
    r10 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf54);
    r11 = DYMsg(r10, @selector(isEqualToString:), @"switch");
    if (!r11) goto label_0x4c2e9c;
    r12 = DYMsg(arg0, @selector(isSwitchOn));
    goto label_0x4c2ea4;

label_0x4c2e8c: ;

label_0x4c2e90: ;
    r13 = hook_or_fn_0x37222c(((r12 != 0) ? DYVal(@"功能已开启，请重启生效" ) : DYVal(@"功能已关闭，请重启生效")));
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
    r1 = DYMsg(objc_getClass("DISettingsViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(0x891058)), r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4c3040;
    r3 = DYMsg((*DYVal(0x891058)), @selector(reloadSettingsUI));
    return (*DYVal(0x891058));

label_0x4c3040: ;
    return v0;
}

// [0x4c3048..0x4c30b8]
DYVal hook_or_fn_0x4c3048(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x4c30a4;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x4c30a4;
    r2 = DYMsg(arg1, @selector(copy));
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf45, r2, 3);
    r4 = DYMsg(arg2, @selector(copy));
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf46, r4, 3);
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
    r1 = DYMsg(arg1, @selector(copy));
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf48, r1, 3);

label_0x4c311c: ;
    return arg0;
}

// [0x4c3128..0x4c3194]
DYVal hook_or_fn_0x4c3128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x4c3188;
    if (!arg1) goto label_0x4c3188;
    r1 = DYMsg(arg1, @selector(copy));
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf49, r1, 3);
    r3 = (arg1[0x10])(arg1, 0x88bf49, r1, 3);
    r4 = DYMsg(arg0, @selector(setDetail:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));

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
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf4a, kCFBooleanTrue, 1);

label_0x4c31d0: ;
    return arg0;
}

// [0x4c31dc..0x4c3218]
DYVal hook_or_fn_0x4c31dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x4c320c;
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf4a, kCFBooleanTrue, 1);
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf4b, kCFBooleanTrue, 1);

label_0x4c320c: ;
    return arg0;
}

// [0x4c3218..0x4c3264] // Refs: UIColor
DYVal hook_or_fn_0x4c3218(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x4c3258;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setTitleColor:), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4c3258;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r3 = DYMsg(arg0, @selector(setTitleColor:), r2);

label_0x4c3258: ;
    return arg0;
}

// [0x4c3264..0x4c3320] // Refs: NSUserDefaults
DYVal DKMakeSwitchSettingItem(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4c010c(arg0, arg1, 6, @"switch");
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), arg0);
    r4 = DYMsg(r1, @selector(setIsSwitchOn:), r3);
    *&local_0x28 = /* weak */ r1;
    r5 = DYMsg(r1, @selector(setSwitchChangedBlock:), &local_0x0);
    return r1;
    r6 = __Unwind_Resume(r1, &local_0x28, &local_0x0, @"switch");
    return (DYVal)DYVal();
}

// [0x4c3320..0x4c33a4] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c3320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x20)) goto label_0x4c3398;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isEnable));
    if (!r1) goto label_0x4c3398;
    r2 = DYMsg(*(arg0 + 0x20), @selector(isSwitchOn));
    r3 = DYMsg(*(arg0 + 0x20), @selector(setIsSwitchOn:), arg2);
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(*(arg0 + 0x20), @selector(identifier));
    r6 = DYMsg(r4, @selector(setBool:forKey:), arg2, r5);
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
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), arg0);
    r4 = DYMsg(r1, @selector(setIsSwitchOn:), r3);
    *&local_0x38 = /* weak */ r1;
    r5 = DYMsg(arg2, @selector(copy));
    r6 = DYMsg(r1, @selector(setSwitchChangedBlock:), &local_0x8);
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
    r1 = DYMsg(*(arg0 + 0x28), @selector(isEnable));
    if (!r1) goto label_0x4c3578;
    r2 = DYMsg(*(arg0 + 0x28), @selector(isSwitchOn));
    if ((r2 & 1)) goto label_0x4c352c;
    if (!arg0[0x20]) goto label_0x4c352c;
    if (!(*DYVal(0x891058))) goto label_0x4c352c;
    r3 = DYMsg(*(arg0 + 0x28), @selector(setIsSwitchOn:), 0);
    (*DYVal(0x891070)) = /* weak */ 0;
    r4 = hook_or_fn_0x4b5278(0, 0, 0, arg3);
    r5 = (arg0[0x20][0x10])(arg0[0x20], (*DYVal(0x891058)), &local_0x8, arg3);
    goto label_0x4c3578;

label_0x4c352c: ;
    r6 = DYMsg(*(arg0 + 0x28), @selector(setIsSwitchOn:), v2);
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(*(arg0 + 0x28), @selector(identifier));
    r9 = DYMsg(r7, @selector(setBool:forKey:), v2, r8);
    r10 = hook_or_fn_0x4b5278(r7, r8);
    r11 = hook_or_fn_0x4c2d84(*(arg0 + 0x28), r8);
    return *(arg0 + 0x28);

label_0x4c3578: ;
    return (DYVal)DYVal();
}

// [0x4c3584..0x4c35ec] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c3584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(setIsSwitchOn:), 1);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(arg0[0x20], @selector(identifier));
    r4 = DYMsg(r2, @selector(setBool:forKey:), 1, r3);
    r5 = hook_or_fn_0x4b5278(r2, arg1, 1, r3);
    return hook_or_fn_0x4c2d84(arg0[0x20], arg1, 1, r3);
}

// [0x4c35ec..0x4c36c4]
DYVal hook_or_fn_0x4c35ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0;
    if (((arg1 >> 63) & 1)) goto label_0x4c36b4;
    r1 = DYMsg(arg0[0x20], @selector(count));
    if (arg1 >= r1) goto label_0x4c36b4;
    r2 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), arg1);
    if (!arg0[0x30]) goto label_0x4c3694;
    if (!(*DYVal(0x891058))) goto label_0x4c3694;
    r3 = (arg0[0x30][0x10])(arg0[0x30], arg1, (*DYVal(0x891058)), &local_0x0);
    goto label_0x4c369c;

label_0x4c3694: ;
    return (DYVal(&local_0x0[0x10]))(&local_0x0);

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
    if (!(*DYVal(0x891058))) goto label_0x4c3760;
    if (!*(arg0 + 0x40)) goto label_0x4c3760;
    r1 = DYMsg(*(arg0 + 0x40), @selector(isEnable));
    if (!r1) goto label_0x4c3760;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(integerForKey:), arg0[0x20]);
    if (((r3 >> 63) & 1)) goto label_0x4c373c;
    r4 = DYMsg(arg0[0x28], @selector(count));
    if (r3 < r4) goto label_0x4c3740;

label_0x4c373c: ;
    r5 = DYMsg(DYMsg(objc_getClass("DISettingsChoiceSheet"), @selector(alloc)), @selector(initWithTitle:options:selectedIndex:onPick:), v2, v3, 0, arg0[0x38]);
    r6 = DYMsg((*DYVal(0x891058)), @selector(presentViewController:animated:completion:), r5, 0, 0);

label_0x4c3760: ;
    return (*DYVal(0x891058));

label_0x4c3740: ;
    return (DYVal)DYVal();
}

// [0x4c376c..0x4c37e0] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4c376c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), arg0[0x38], arg0[0x20]);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    r5 = DYMsg(*(arg0 + 0x30), @selector(setDetail:), arg0[0x28]);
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), arg0);
    if (((r2 >> 63) & 1)) goto label_0x4c3834;
    r3 = DYMsg(arg2, @selector(count));
    if (r2 < r3) goto label_0x4c3838;

label_0x4c3834: ;

label_0x4c3838: ;
    r4 = hook_or_fn_0x4c010c(arg0, arg1, 26, @"choice");
    r5 = DYMsg(arg2, @selector(count));
    if (!r5) goto label_0x4c3878;
    r6 = DYMsg(arg2, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x4c3880;

label_0x4c3878: ;
    r7 = DYMsg(r4, @selector(setDetail:), @"");
    if (!r5) goto label_0x4c3890;

label_0x4c3890: ;
    *&local_0x58 = /* weak */ r4;
    r8 = DYMsg(arg2, @selector(copy));
    r9 = DYMsg(0, @selector(copy));
    r10 = DYMsg(r8, @selector(count));
    if (r10 < 2) goto label_0x4c391c;
    r11 = DYMsg(r8, @selector(count));
    if (r11 <= 4) goto label_0x4c39ec;
    r12 = DYMsg(r4, @selector(setCellTappedBlock:), &local_0xa0);
    if (stack_chk_guard != &local_0x18) goto label_0x4c3ab4;
    return r4;
    r13 = DYMsg(r8, @selector(count));
    r14 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r14) goto label_0x4c3a68;

label_0x4c3a24: ;
    if ((*DYVal(v8)) == (*4)) goto label_0x4c3a34;
    r15 = DYCallSDK(objc_enumerationMutation, r8);

label_0x4c3a34: ;
    r16 = DYMsg(v8[0], @selector(length));
    if (!r16) goto label_0x4c3aa8;
    r17 = DYMsg(v8[0], @selector(length));
    if (r17 hi ((r13 == 4) ? DYVal(2 ) : DYVal(4))) goto label_0x4c3aa8;
    if ((0 + 1) < r14) goto label_0x4c3a28;
    r18 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r18) goto label_0x4c3a24;
    r19 = DYMsg(objc_getClass("DIInlineChoiceMeta"), @selector(new));
    r20 = DYMsg(r19, @selector(setKey:), arg0);
    r21 = DYMsg(r19, @selector(setOptions:), r8);
    r22 = DYMsg(r19, @selector(setSelectIndex:), &local_0x18);
    r23 = DYCallSDK(objc_setAssociatedObject, r4, 0x88bf4c, r19, 1);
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
    r1 = DYMsg(self, @selector(onPick));
    if (!r1) goto label_0x4c1b60;
    r2 = DYMsg(self, @selector(onPick));
    r3 = DYMsg(colorPickerViewControllerDidSelectColor, @selector(selectedColor));
    r4 = (r2[0x10])(r2, r3, colorPickerViewControllerDidSelectColor);

label_0x4c1b60: ;
    return;
}

// [0x4c1b6c..0x4c1bd8]
- (void)colorPickerViewControllerDidFinish:(id)colorPickerViewControllerDidFinish {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(onPick));
    if (!r1) goto label_0x4c1bcc;
    r2 = DYMsg(self, @selector(onPick));
    r3 = DYMsg(colorPickerViewControllerDidFinish, @selector(selectedColor));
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


@end
