// ============================================================================
//  DIDiagFloatingPill.mm
//  Subsystem : DI / Features
//  Hierarchy : DIDiagFloatingPill : UIView
//  Layout    : Binary Class @ 0x887000 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 14 methods, 21 helper/hook funcs
//  Pref Keys : DYIns, DYInsCustomParseEnabled, DYInsCustomParseURL, DYInsHomeSeenHistoryIDs, DYInsInternal_, DYInsMediaSaveGlass, DYInsMediaSaveGlassClear, DYInsPromptInsSolid
//  Class Refs: CADisplayLink, CAMetalLayer, DAIInsDialogAction, DAITheme, DIBackupDocumentPickerDelegate, NSArray, NSBundle, NSData (+34 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x37131c..0x371944] // Keys: DYInsHomeSeenHistoryIDs | Refs: NSArray, NSData, NSDictionary, NSFileManager
DYVal hook_or_fn_0x37131c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal local_0x30, local_0x5f, local_0x68, local_0x70, local_0x88, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(dictionaryRepresentation));
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r4 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xd0), &local_0xa0, 16);
    if (!r4) goto label_0x3714a0;

label_0x3713a8: ;

label_0x3713ac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3713bc;
    r5 = DYCallSDK(objc_enumerationMutation, r2);

label_0x3713bc: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x371488;
    r8 = hook_or_fn_0x365e34(v8[0], r6);
    if ((r8 & 1)) goto label_0x371488;
    r9 = hook_or_fn_0x365f64(v8[0], r6);
    if (!r9) goto label_0x371488;
    r10 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsHomeSeenHistoryIDs");
    if ((r10 & 1)) goto label_0x371488;
    r11 = DYMsg(r2, @selector(objectForKeyedSubscript:), v8[0]);
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, v8[0]);
    if ((r13 & 1)) goto label_0x371440;
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r11, r14, v8[0]);
    if ((r15 & 1)) goto label_0x371440;
    r16 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r11, r16, v8[0]);
    if ((r17 & 1)) goto label_0x371440;
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r11, r18, v8[0]);
    if (!(r19 & 1)) goto label_0x371484;

label_0x371440: ;
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0x70), 1);
    r21 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(isValidJSONObject:), r20);
    if (!r21) goto label_0x371484;
    r22 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r11, v8[0]);
    if ((0 + 1) < r4) goto label_0x3713ac;
    r23 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xd0), &local_0xa0, 16);
    if (r23) goto label_0x3713a8;
    r24 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1, &local_0xa0);
    r25 = DYMsg(r24, @selector(firstObject));
    r26 = DYMsg(r25, @selector(length));
    if (!r26) goto label_0x3715d8;
    r27 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r28 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r29 = DYMsg(r25, @selector(stringByAppendingPathComponent:), @"DYinsEnhancedMoreIcon.dat");
    r30 = DYMsg(r27, @selector(fileExistsAtPath:), r29);
    if (!r30) goto label_0x371584;
    r31 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r29);
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x371580;
    r33 = DYMsg(r31, @selector(length));
    if (r33 > 0x400000) goto label_0x371580;
    r34 = DYMsg(r31, @selector(base64EncodedStringWithOptions:), 0);
    r35 = DYMsg(r34, @selector(length));
    if (!r35) goto label_0x37157c;
    r36 = DYMsg(r28, @selector(setObject:forKeyedSubscript:), r34, @"DYinsEnhancedMoreIcon.dat");
    r37 = DYMsg(r31, @selector(length));

label_0x371584: ;
    r38 = hook_or_fn_0x371f5c(r27, r25, @"DYins_XIcons", 0);
    r39 = hook_or_fn_0x371f5c(r27, r25, @"DYinsRailIcons", 0);
    r40 = hook_or_fn_0x371f5c(r27, r25, @"TukiKingskinAssets/NaiwaCards", 1);
    goto label_0x3715dc;
    r41 = NSDictionary0__struct.count;
    if (!r41) goto label_0x371638;
    r42 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x70, 3);
    goto label_0x371640;

label_0x371638: ;
    r43 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r3, 0, 0);
    r44 = DYMsg(r43, @selector(length));
    if (!r44) goto label_0x3717e4;
    r45 = hook_or_fn_0x365d90(&local_0xa0, (v29 - 0xd0), r3, 0);
    r46 = DYCallSDK(SecRandomCopyBytes, DYVal(kSecRandomDefault), 16, (v29 - 0x70), 0);
    if (!r46) goto label_0x371690;
    r47 = DYCallSDK(arc4random_buf, (v29 - 0x70), 16, (v29 - 0x70), 0);
    r48 = DYMsg(r43, @selector(length));
    r49 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithLength:), (r48 + 16));
    r50 = DYMsg(r43, @selector(bytes));
    r51 = DYMsg(r43, @selector(length));
    r52 = DYMsg(r49, @selector(mutableBytes));
    r53 = DYCallSDK(CCCrypt, 0, 0, 1, &local_0xa0);
    if (r53) goto label_0x3717ec;
    if (!0) goto label_0x3717ec;
    r54 = DYMsg(r49, @selector(setLength:), 0);
    r55 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithCapacity:), (0 + 0x31));
    r56 = DYMsg(r55, @selector(appendBytes:length:), &local_0x5f, 1);
    r57 = DYMsg(r55, @selector(appendBytes:length:), (v29 - 0x70), 16);
    r58 = DYMsg(r55, @selector(appendData:), r49);
    r59 = DYMsg(r55, @selector(bytes));
    r60 = DYMsg(r55, @selector(length));
    r61 = DYCallSDK(CCHmac, 2, (v29 - 0xd0), 32, r59);
    r62 = DYMsg(r55, @selector(appendBytes:length:), (v29 - 0x90), 32);
    r63 = DYMsg(r55, @selector(base64EncodedStringWithOptions:), 0);
    r64 = DYMsg(r63, @selector(length));
    if (!r64) goto label_0x3717f8;
    r65 = DYMsg(@"DYINS_CFG_V2:", @selector(stringByAppendingString:), r63);
    goto label_0x3717fc;

label_0x3717e4: ;
    goto label_0x371808;

label_0x3717ec: ;
    goto label_0x371804;

label_0x3717f8: ;
    r66 = DYMsg(0, @selector(length));
    if (!r66) goto label_0x37190c;
    r67 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYins-config-v%@.naiwa");
    r68 = DYCallSDK(NSTemporaryDirectory, r67, @"DYins-config-v%@.naiwa");
    r69 = DYMsg(r68, @selector(stringByAppendingPathComponent:), r67);
    r70 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r69);
    r71 = DYMsg(0, @selector(writeToURL:atomically:encoding:error:), r70, 1, 4, 0);
    r72 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x68, 1);
    r73 = DYMsg(DYMsg(objc_getClass("UIActivityViewController"), @selector(alloc)), @selector(initWithActivityItems:applicationActivities:), r72, 0);
    r74 = hook_or_fn_0x371b70(*(arg0 + 0x20), r73, &local_0x30, 0);
    goto label_0x371918;

label_0x37190c: ;
    r75 = hook_or_fn_0x364ce0(@"导出失败");
    if (stack_chk_guard != v8) goto label_0x371940;
    return r3;

label_0x371940: ;

label_0x371484: ;
label_0x371488: ;
label_0x3714a0: ;
label_0x37157c: ;
label_0x371580: ;
label_0x3715d8: ;
label_0x3715dc: ;
label_0x371640: ;
label_0x371690: ;
label_0x3717fc: ;
label_0x371804: ;
label_0x371808: ;
label_0x371918: ;
    return (DYVal)DYVal();
}

// [0x371944..0x371a28] // Refs: DIBackupDocumentPickerDelegate, NSArray, UIDocumentPickerViewController
DYVal hook_or_fn_0x371944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);
    r2 = DYMsg(DYMsg(objc_getClass("UIDocumentPickerViewController"), @selector(alloc)), @selector(initForOpeningContentTypes:asCopy:), r1, 1);
    if (!r2) goto label_0x371a08;
    r3 = DYMsg(r2, @selector(setAllowsMultipleSelection:), 0);
    r4 = DYMsg(objc_getClass("DIBackupDocumentPickerDelegate"), @selector(new));
    g_data_0x88ee80 = r4;
    r5 = DYMsg(r2, @selector(setDelegate:), g_data_0x88ee80);
    r6 = DYMsg(r2, @selector(setModalPresentationStyle:), 2);
    r7 = hook_or_fn_0x371b70(*(arg0 + 0x20), r2, 0, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x371a24;
    return *(arg0 + 0x20);

label_0x371a24: ;

label_0x371a08: ;
    return (DYVal)DYVal();
}

// [0x371a28..0x371afc] // Refs: DAIInsDialogAction, DAITheme, NSArray
DYVal hook_or_fn_0x371a28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"确认恢复", 2, __global_block_0x371afc);
    r2 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r4 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), *(arg0 + 0x20), @"arrow.counterclockwise.circle", @"恢复全部设置", @"将清空并重置本插件全部功能开关、外观与个性化配置（不影响双关注记录），确认继续？", r3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x371af8;
    return *(arg0 + 0x20);

label_0x371af8: ;
    return (DYVal)DYVal();
}

// [0x371afc..0x371b70] // GlobalBlock struct @ 0x7481a0 | Keys: DYInsMediaSaveGlass, DYInsMediaSaveGlassClear, DYInsPromptInsSolid | Refs: NSUserDefaults
DYVal __global_block_invoke_0x371afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsMediaSaveGlass");
    r3 = DYMsg(r1, @selector(boolForKey:), ((r2 != 0) ? DYVal(@"DYInsMediaSaveGlassClear" ) : DYVal(@"DYInsPromptInsSolid")));
    r4 = hook_or_fn_0x3660e8(1, arg1, ((r2 != 0) ? DYVal(@"DYInsMediaSaveGlassClear" ) : DYVal(@"DYInsPromptInsSolid")), arg3);
    r5 = hook_or_fn_0x45686c(r4, arg1, ((r2 != 0) ? DYVal(@"DYInsMediaSaveGlassClear" ) : DYVal(@"DYInsPromptInsSolid")), arg3);
    r6 = hook_or_fn_0x487404(r5, arg1, ((r2 != 0) ? DYVal(@"DYInsMediaSaveGlassClear" ) : DYVal(@"DYInsPromptInsSolid")), arg3);
    r7 = hook_or_fn_0x4684d8(r6, arg1, ((r2 != 0) ? DYVal(@"DYInsMediaSaveGlassClear" ) : DYVal(@"DYInsPromptInsSolid")), arg3);
    r8 = hook_or_fn_0x4b5278(r7, arg1, ((r2 != 0) ? DYVal(@"DYInsMediaSaveGlassClear" ) : DYVal(@"DYInsPromptInsSolid")), arg3);
    r9 = hook_or_fn_0x367990(@"已重置全部设置，即将自动重启", arg1, ((r2 != 0) ? DYVal(@"DYInsMediaSaveGlassClear" ) : DYVal(@"DYInsPromptInsSolid")), arg3);
    return r1;
}

// [0x371b70..0x371c10] // Refs: NSThread
DYVal hook_or_fn_0x371b70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!arg1) goto label_0x371bfc;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x371be0;
    return (DYVal(&local_0x8[0x10]))(&local_0x8, arg1, arg2, arg3);
    goto label_0x371bec;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;

label_0x371be0: ;
label_0x371bec: ;
label_0x371bfc: ;
    return (DYVal)DYVal();
}

// [0x371c10..0x371d78]
DYVal hook_or_fn_0x371c10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x8;
    DYVal v0, v2, v4;
    if (!arg0[0x20]) goto label_0x371c68;
    r1 = DYMsg(arg0[0x20], @selector(viewIfLoaded));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x371c68;
    goto label_0x371c7c;

label_0x371c68: ;
    r3 = hook_or_fn_0x37028c();
    if (!arg0[0x20]) goto label_0x371c80;

label_0x371c80: ;
    if (!r3) goto label_0x371d70;
    r4 = DYMsg(r3, @selector(presentedViewController));
    if (!r4) goto label_0x371d54;
    r5 = DYMsg(r3, @selector(presentedViewController));
    r6 = DYMsg(r5, @selector(isBeingDismissed));
    if (!(r6 & 1)) goto label_0x371d04;
    r7 = DYCallSDK(dispatch_time, 0, 0xaba9500);
    r8 = DYCallSDK(dispatch_after, r7, dispatch_main_q, &local_0x8);
    goto label_0x371d6c;

label_0x371d04: ;
    r9 = DYMsg(r3, @selector(presentedViewController));
    if (!r9) goto label_0x371d54;
    r10 = DYMsg(r3, @selector(presentedViewController));
    r11 = DYMsg(r10, @selector(isBeingDismissed));
    if ((r11 & 1)) goto label_0x371d54;
    r12 = DYMsg(r3, @selector(presentedViewController));
    goto label_0x371d04;

label_0x371d54: ;
    r13 = hook_or_fn_0x371ea8(arg0[0x30][0x28], r12);
    r14 = DYMsg(r12, @selector(presentViewController:animated:completion:), v2, 1, v4);

label_0x371d70: ;
    return v0;

label_0x371c7c: ;
label_0x371d6c: ;
    return (DYVal)DYVal();
}

// [0x371d78..0x371ea8]
DYVal hook_or_fn_0x371d78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v2, v4;
    if (!arg0[0x20]) goto label_0x371ddc;
    r1 = DYMsg(arg0[0x20], @selector(viewIfLoaded));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x371de4;
    r3 = DYMsg(arg0[0x20], @selector(presentedViewController));
    if (!r3) goto label_0x371e0c;
    goto label_0x371de8;

label_0x371ddc: ;
    goto label_0x371de8;

label_0x371de4: ;

label_0x371de8: ;
    r4 = hook_or_fn_0x37028c();
    if (!0) goto label_0x371e00;

label_0x371e00: ;
    if (arg0[0x20]) goto label_0x371e10;
    if (r4) goto label_0x371e1c;
    goto label_0x371e9c;
    if (!arg0[0x20]) goto label_0x371e9c;

label_0x371e1c: ;
    r5 = DYMsg(arg0[0x20], @selector(presentedViewController));
    if (!r5) goto label_0x371e6c;
    r6 = DYMsg(arg0[0x20], @selector(presentedViewController));
    r7 = DYMsg(r6, @selector(isBeingDismissed));
    if ((r7 & 1)) goto label_0x371e6c;
    r8 = DYMsg(arg0[0x20], @selector(presentedViewController));
    goto label_0x371e1c;

label_0x371e6c: ;
    r9 = DYMsg(r8, @selector(presentedViewController));
    if (r9) goto label_0x371e9c;
    r10 = hook_or_fn_0x371ea8(arg0[0x28], r8);
    r11 = DYMsg(r8, @selector(presentViewController:animated:completion:), v2, 1, v4);

label_0x371e9c: ;
    return r8;

label_0x371e0c: ;
label_0x371e10: ;
    return (DYVal)DYVal();
}

// [0x371ea8..0x371f5c]
DYVal hook_or_fn_0x371ea8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg0, @selector(popoverPresentationController));
    if (!r1) goto label_0x371f4c;
    r2 = DYMsg(arg1, @selector(view));
    if (!r2) goto label_0x371f4c;
    r3 = DYMsg(arg1, @selector(view));
    r4 = DYMsg(r1, @selector(setSourceView:), r3);
    r5 = DYMsg(arg1, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetMidX, r5, arg1, r3, arg3);
    r8 = DYCallSDK(CGRectGetMidY, r7, arg1, r3, arg3);
    r9 = DYMsg(r1, @selector(setSourceRect:), r3);
    r10 = DYMsg(r1, @selector(setPermittedArrowDirections:), 0);
    return arg1;

label_0x371f4c: ;
    return (DYVal)DYVal();
}

// [0x371f5c..0x3721c4] // Refs: NSData
DYVal hook_or_fn_0x371f5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x3f, local_0x40, local_0x8f, local_0x90;
    DYVal stack_chk_guard, v0, v2, v5, v8;
    r1 = DYMsg(arg1, @selector(stringByAppendingPathComponent:), arg2);
    r2 = DYMsg(arg0, @selector(fileExistsAtPath:isDirectory:), r1, &local_0x8f);
    if (!r2) goto label_0x3721a0;
    if (!(0 & 1)) goto label_0x3721a0;
    if (!(arg3 & 1)) goto label_0x371fe8;
    r3 = DYMsg(r2, @selector(subpathsOfDirectoryAtPath:error:), r1, 0);
    goto label_0x371ffc;

label_0x371fe8: ;
    r4 = DYMsg(v0, @selector(contentsOfDirectoryAtPath:error:), v2, 0);

label_0x371ffc: ;
    r5 = DYMsg(v0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (!r5) goto label_0x372194;

label_0x372038: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x372048;
    r6 = DYCallSDK(objc_enumerationMutation, v0);

label_0x372048: ;
    r7 = DYMsg(v8[0], @selector(length));
    if (!r7) goto label_0x37217c;
    r8 = DYMsg(v8[0], @selector(hasPrefix:), @".");
    if ((r8 & 1)) goto label_0x37217c;
    r9 = DYMsg(v8[0], @selector(containsString:), @"/.DS_Store");
    if ((r9 & 1)) goto label_0x37217c;
    r10 = DYMsg(v8[0], @selector(hasPrefix:), @"__MACOSX");
    if ((r10 & 1)) goto label_0x37217c;
    r11 = DYMsg(r10, @selector(stringByAppendingPathComponent:), v8[0]);
    r12 = DYMsg(r11, @selector(fileExistsAtPath:isDirectory:), r11, &local_0x3f);
    if (!r12) goto label_0x372178;
    if ((0 & 1)) goto label_0x372178;
    r13 = DYMsg(r12, @selector(attributesOfItemAtPath:error:), r11, 0);
    r14 = DYMsg(r13, @selector(fileSize));
    if ((r14 + -4194305) < -0x400000) goto label_0x372174;
    if (((*DYVal(v5)) + r14) > 0x2000000) goto label_0x372174;
    r15 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r11);
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x372170;
    r17 = DYMsg(arg2, @selector(stringByAppendingPathComponent:), v8[0]);
    r18 = hook_or_fn_0x3678dc(r17, v8[0], 0);
    if (!r18) goto label_0x37216c;
    r19 = DYMsg(r15, @selector(base64EncodedStringWithOptions:), 0);
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x372168;
    r21 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), 0, r17);
    r22 = DYMsg(r15, @selector(length));
    *v5 = ((*DYVal(v5)) + r22);
    if ((0 + 1) < r5) goto label_0x37203c;
    r23 = DYMsg(v0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (r23) goto label_0x372038;
    if (stack_chk_guard != ((*DYVal(v5)) + r22)) goto label_0x3721c0;
    return arg2;

label_0x3721c0: ;

label_0x37203c: ;
label_0x372168: ;
label_0x37216c: ;
label_0x372170: ;
label_0x372174: ;
label_0x372178: ;
label_0x37217c: ;
label_0x372194: ;
label_0x3721a0: ;
    return (DYVal)DYVal();
}

// [0x3721c4..0x37222c] // Refs: NSString
DYVal hook_or_fn_0x3721c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(count));
    if (!r1) goto label_0x372210;
    r2 = DYMsg(arg0[0x20], @selector(count));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已导出配置（含 %lu 个图标/卡片资源）");
    goto label_0x372218;

label_0x372210: ;

label_0x372218: ;
    r4 = hook_or_fn_0x364ce0(@"已导出配置文件，可保存到本地文件");
    return @"已导出配置文件，可保存到本地文件";
}

// [0x37222c..0x372294]
DYVal hook_or_fn_0x37222c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return 0;
}

// [0x372294..0x3723a0] // Refs: DAITheme, NSString
DYVal hook_or_fn_0x372294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20]) goto label_0x3722bc;
    goto label_0x3722d0;

label_0x3722bc: ;
    r1 = hook_or_fn_0x37028c();
    if (!r1) goto label_0x372384;
    r2 = DYMsg(arg0[0x28], @selector(length));
    if (!r2) goto label_0x3722e0;
    goto label_0x3722e8;

label_0x3722e0: ;

label_0x3722e8: ;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"「%@」%@，需要重启抖音以完整生效。");
    r4 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), r1, @"arrow.clockwise.circle", @"需要重启抖音", r3, @"立即重启", @"稍后", __global_block_0x3723a0, @"已关闭");
    return r1;

label_0x372384: ;
    return hook_or_fn_0x367a24(@"设置已修改，请重启生效");

label_0x3722d0: ;
    return (DYVal)DYVal();
}

// [0x3723a0..0x3723ac] // GlobalBlock struct @ 0x748150
DYVal __global_block_invoke_0x3723a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x367990(@"正在重启抖音…", arg1, arg2, arg3);
}

// [0x3723ac..0x3723c4]
DYVal hook_or_fn_0x3723ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, 1, arg0[0x20], arg3);
}

// [0x3723c4..0x37251c] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x3723c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"update");
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"update", arg3);
    if (!(r3 & 1)) goto label_0x372414;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"update");
    goto label_0x372418;

label_0x372414: ;
    r5 = DYMsg(0, @selector(objectForKeyedSubscript:), @"latest_version");
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"latest_version");
    if (!(r7 & 1)) goto label_0x37245c;
    r8 = DYMsg(0, @selector(objectForKeyedSubscript:), @"latest_version");
    goto label_0x372460;
    r9 = DYMsg(@"", @selector(length));
    if (!r9) goto label_0x3724b0;
    r10 = hook_or_fn_0x370940(@"", r6, @"latest_version");
    if (r10 != 1) goto label_0x3724b0;
    r11 = DYMsg(0, @selector(objectForKeyedSubscript:), @"url");
    r12 = hook_or_fn_0x37081c(r11, @"", @"url");
    goto label_0x3724b8;

label_0x3724b0: ;
    r13 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    return arg1;

label_0x372418: ;
label_0x37245c: ;
label_0x372460: ;
label_0x3724b8: ;
    return (DYVal)DYVal();
}

// [0x37251c..0x372534]
DYVal hook_or_fn_0x37251c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg0[0x38], arg0[0x20], arg3);
}

// [0x372534..0x372848] // Refs: DAIInsDialogAction, DAITheme, NSArray, NSDictionary
DYVal hook_or_fn_0x372534(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x38;
    DYVal stack_chk_guard, v30;
    if (!arg0[0x28]) goto label_0x372560;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, v30);
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"update");
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"update", v30);
    if (!(r3 & 1)) goto label_0x372638;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"update");
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"latest_version");
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"latest_version", v30);
    if (!(r7 & 1)) goto label_0x372630;
    r8 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"update");
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"latest_version");
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x37263c;
    r11 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"update");
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"update", v30);
    if (!(r13 & 1)) goto label_0x372660;
    r14 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"update");
    goto label_0x372664;

label_0x37263c: ;
    r15 = hook_or_fn_0x364ce0(@"检查更新失败，请稍后重试");
    if (stack_chk_guard != stack_chk_guard) goto label_0x372844;
    return arg1;

label_0x372664: ;
    r16 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"latest_version");
    r17 = DYMsg(objc_getClass("NSString"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, @"latest_version");
    if (!(r18 & 1)) goto label_0x3726d4;
    r19 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"latest_version");
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x3726c8;
    r21 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"latest_version");
    goto label_0x3726d0;

label_0x3726c8: ;
    r22 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"enabled");
    r23 = DYMsg(r22, @selector(boolValue));
    if (!r23) goto label_0x372708;
    r24 = hook_or_fn_0x370940(@"1.1.8", @"enabled");
    goto label_0x37270c;

label_0x372708: ;
    if (!arg0[0x20]) goto label_0x372720;
    goto label_0x372734;

label_0x372720: ;
    r25 = hook_or_fn_0x37028c();
    if (!r25) goto label_0x372838;

label_0x372734: ;
    if (!0) goto label_0x372748;
    r26 = hook_or_fn_0x3703d8(r25, NSDictionary0__struct, 1);
    goto label_0x372834;

label_0x372748: ;
    r27 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前已安装 DYins v%@，无需更新。");
    r28 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"查看更新日志", 0, &local_0x10);
    r29 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"好的", 3, 0);
    r30 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x38, 2);
    r31 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r25, @"checkmark.circle", @"当前已是最新版本", r27, r30);
    goto label_0x372648;

label_0x372844: ;

label_0x372560: ;
label_0x372630: ;
label_0x372638: ;
label_0x372648: ;
label_0x372660: ;
label_0x3726d0: ;
label_0x3726d4: ;
label_0x37270c: ;
label_0x372834: ;
label_0x372838: ;
    return (DYVal)DYVal();
}

// [0x372848..0x372850]
DYVal hook_or_fn_0x372848(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x370cb8(arg0[0x20], arg1, arg2, arg3);
}

// [0x372ebc..0x37300c] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x372ebc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (!r3) goto label_0x372fe0;

label_0x372f20: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x372f30;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x372fc8;
    r7 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r8) goto label_0x372fc0;

label_0x372f68: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x372f78;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r10 & 1)) goto label_0x372fa8;
    r11 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x372fa8;
    r12 = DYMsg((*DYVal(v8))[0], @selector(rootViewController));
    if (r12) goto label_0x372fe8;
    if ((0 + 1) < r8) goto label_0x372f6c;
    r13 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r13) goto label_0x372f68;
    if ((0 + 1) < r3) goto label_0x372f24;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (r14) goto label_0x372f20;

label_0x372fe0: ;
    goto label_0x372ff0;
    if (stack_chk_guard != v8) goto label_0x373008;
    return 0;

label_0x373008: ;

label_0x372f24: ;
label_0x372f30: ;
label_0x372f6c: ;
label_0x372f78: ;
label_0x372fa8: ;
label_0x372fc0: ;
label_0x372fc8: ;
label_0x372fe8: ;
label_0x372ff0: ;
    return (DYVal)DYVal();
}

// [0x37300c..0x37329c] // Refs: NSArray, NSDate, NSJSONSerialization, NSString
DYVal hook_or_fn_0x37300c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20;
    DYVal stack_chk_guard, v0, v30;
    r1 = hook_or_fn_0x380e08(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x373284;
    if (arg0) goto label_0x373090;
    r2 = hook_or_fn_0x372ebc(arg0, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(rootViewController));

label_0x373054: ;
    r4 = DYMsg(v0, @selector(presentedViewController));
    if (!r4) goto label_0x37308c;
    r5 = DYMsg(v0, @selector(presentedViewController));
    goto label_0x373054;

label_0x37308c: ;
    if (!v0) goto label_0x373284;

label_0x373090: ;
    r6 = hook_or_fn_0x37329c();
    r7 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r6, 1, 0);
    if (!r7) goto label_0x373278;
    r8 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r9 = DYMsg(r8, @selector(timeIntervalSince1970));
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYins-Diag-v%@-%lld.json");
    r11 = DYCallSDK(NSTemporaryDirectory, r8, @"DYins-Diag-v%@-%lld.json", 1);
    r12 = DYMsg(r11, @selector(stringByAppendingPathComponent:), r10);
    r13 = DYMsg(r7, @selector(writeToFile:atomically:), r12, 1);
    r14 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r12);
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 1);
    r16 = DYMsg(DYMsg(objc_getClass("UIActivityViewController"), @selector(alloc)), @selector(initWithActivityItems:applicationActivities:), r15, 0);
    r17 = DYMsg(r16, @selector(popoverPresentationController));
    if (!r17) goto label_0x373260;
    r18 = DYMsg(v0, @selector(view));
    r19 = DYMsg(r16, @selector(popoverPresentationController));
    r20 = DYMsg(r19, @selector(setSourceView:), r18);
    r21 = DYMsg(v0, @selector(view));
    r22 = DYMsg(r21, @selector(bounds));
    r23 = DYCallSDK(CGRectGetMidX, r22, r18, 0);
    r24 = DYMsg(v0, @selector(view));
    r25 = DYMsg(r24, @selector(bounds));
    r26 = DYCallSDK(CGRectGetMidY, r25, r18, 0);
    r27 = DYMsg(r16, @selector(popoverPresentationController));
    r28 = DYMsg(r27, @selector(setSourceRect:), r18);
    r29 = DYMsg(v0, @selector(presentViewController:animated:completion:), r16, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x373298;
    return arg0;

label_0x373298: ;

label_0x373260: ;
label_0x373278: ;
label_0x373284: ;
    return (DYVal)DYVal();
}

// [0x37329c..0x3746c8] // Keys: DYIns, DYInsCustomParseEnabled, DYInsCustomParseURL, DYInsInternal_ | Refs: CAMetalLayer, NSArray, NSBundle, NSDate
DYVal hook_or_fn_0x37329c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170;
    DYVal local_0x210, local_0x270, local_0x290, local_0x2b0, local_0x2c8, local_0x2e0, local_0x330, local_0x380, local_0x400, local_0x448, local_0x490, local_0x500;
    DYVal local_0x570, local_0x600;
    DYVal stack_chk_guard, v8, w1;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(dictionaryRepresentation));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x570, &local_0x600, 16);
    if (!r4) goto label_0x373544;

label_0x373344: ;

label_0x373348: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x373358;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x373358: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x37344c;
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x373444;
    r10 = DYMsg(v8[0], @selector(length));
    if (!r10) goto label_0x373444;
    r11 = DYMsg(v8[0], @selector(hasPrefix:), @"DYInsInternal_");
    if ((r11 & 1)) goto label_0x373444;
    r12 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsCustomParseURL");
    if ((r12 & 1)) goto label_0x373444;
    r13 = DYMsg(v8[0], @selector(lowercaseString));
    r14 = DYMsg(r13, @selector(containsString:), @"parseurl");
    if ((r14 & 1)) goto label_0x373440;
    r15 = DYMsg(r13, @selector(containsString:), @"customurl");
    if ((r15 & 1)) goto label_0x373440;
    r16 = DYMsg(r13, @selector(containsString:), @"token");
    if ((r16 & 1)) goto label_0x373440;
    r17 = DYMsg(r13, @selector(containsString:), @"cookie");
    if ((r17 & 1)) goto label_0x373440;
    r18 = DYMsg(r13, @selector(containsString:), @"secret");
    if ((r18 & 1)) goto label_0x373440;
    r19 = DYMsg(r13, @selector(containsString:), @"password");
    if ((r19 & 1)) goto label_0x373440;
    r20 = DYMsg(r13, @selector(containsString:), @"authcode");
    if (!(r20 & 1)) goto label_0x373458;

label_0x373444: ;
    if ((0 + 1) < r4) goto label_0x373348;
    goto label_0x373530;

label_0x373458: ;
    r21 = DYMsg(v8[0], @selector(containsString:), @"apikey");
    if ((r21 & 1)) goto label_0x37344c;
    r22 = DYMsg(v8[0], @selector(hasPrefix:), @"DYIns");
    if ((r22 & 1)) goto label_0x3734b8;
    r23 = DYMsg(v8[0], @selector(hasPrefix:), @"DYK");
    if ((r23 & 1)) goto label_0x3734b8;
    r24 = DYMsg(v8[0], @selector(hasPrefix:), @"DK");
    if (!r24) goto label_0x37344c;
    r25 = DYMsg(r3, @selector(objectForKeyedSubscript:), v8[0]);
    r26 = DYMsg(objc_getClass("NSString"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26, v8[0]);
    if ((r27 & 1)) goto label_0x373520;
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r25, r28, v8[0]);
    if ((r29 & 1)) goto label_0x373520;
    r30 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r25, r30, v8[0]);
    if ((r31 & 1)) goto label_0x373520;
    r32 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r25, r32, v8[0]);
    if (!(r33 & 1)) goto label_0x373448;

label_0x373520: ;
    r34 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r25, v8[0]);
    goto label_0x373448;

label_0x373530: ;
    r35 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x570, &local_0x600, 16);
    if (r35) goto label_0x373344;
    r36 = DYCallSDK(os_unfair_lock_lock, 0x88bfcc, &local_0x570, &local_0x600);
    r37 = hook_or_fn_0x3746c8(r36, &local_0x570, &local_0x600);
    r38 = DYMsg(g_data_0x88ef10, @selector(copy));
    r39 = DYMsg(g_data_0x88ef00, @selector(copy));
    r40 = DYMsg(g_data_0x88ef08, @selector(copy));
    r41 = DYCallSDK(os_unfair_lock_unlock, 0x88bfcc, &local_0x570, &local_0x600);
    r42 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r43 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x380, 16);
    if (!r43) goto label_0x373660;

label_0x3735c4: ;

label_0x3735c8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3735d8;
    r44 = DYCallSDK(objc_enumerationMutation, r38);

label_0x3735d8: ;
    r45 = DYMsg(r38, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r45) goto label_0x373620;
    r46 = (r45[0x10])(r45, v8[0]);
    if (!r46) goto label_0x373624;
    r47 = DYMsg(r42, @selector(setObject:forKeyedSubscript:), r46, v8[0]);
    goto label_0x373624;

label_0x373620: ;
    if ((0 + 1) < r43) goto label_0x3735c8;
    goto label_0x37364c;
    if (w1 != 1) goto label_0x3746c4;
    r48 = DYCallSDK(objc_begin_catch, r45);
    r49 = DYCallSDK(objc_end_catch, r48);
    goto label_0x373628;

label_0x37364c: ;
    r50 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x380, 16);
    if (r50) goto label_0x3735c4;
    r51 = DYMsg(objc_getClass("NSBundle"), @selector(mainBundle));
    r52 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r53 = DYMsg(r52, @selector(description));
    r54 = DYMsg(r51, @selector(bundleIdentifier));
    r55 = DYMsg(r51, @selector(infoDictionary));
    r56 = DYMsg(r55, @selector(objectForKeyedSubscript:), @"CFBundleShortVersionString");
    r57 = DYMsg(r51, @selector(infoDictionary));
    r58 = DYMsg(r57, @selector(objectForKeyedSubscript:), @"CFBundleVersion");
    r59 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2c8, &local_0x2b0, 3);
    r60 = hook_or_fn_0x374748(r59, &local_0x2c8, &local_0x2b0);
    r61 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r62 = DYMsg(r61, @selector(systemVersion));
    r63 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r64 = DYMsg(r63, @selector(bounds));
    r65 = DYCallSDK(NSStringFromCGSize, r64, &local_0x2c8, &local_0x2b0);
    r66 = hook_or_fn_0x3747c0(r65, &local_0x2c8, &local_0x2b0);
    r67 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), &local_0x2c8);
    r68 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x290, &local_0x270, 4);
    r69 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    if (!r69) goto label_0x373930;
    r70 = DYMsg(r69, @selector(operatingSystemVersion));
    goto label_0x37393c;

label_0x373930: ;
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x3739e8;
    r71 = DYCallSDK(NSSelectorFromString, @"setInteractive:");
    r72 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), @selector(instancesRespondToSelector:), r71);
    r73 = DYCallSDK(NSSelectorFromString, @"setTintColor:", r71);
    r74 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), @selector(instancesRespondToSelector:), r73);
    goto label_0x3739f0;

label_0x3739e8: ;

label_0x3739f0: ;
    r75 = DYCallSDK(NSSelectorFromString, @"setCornerConfiguration:");
    r76 = DYMsg(objc_getClass("UIView"), @selector(instancesRespondToSelector:), r75);
    r77 = DYMsg(objc_getClass("UIView"), @selector(instancesRespondToSelector:), @selector(safeAreaInsets));
    r78 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r79 = hook_or_fn_0x372ebc(r78, @selector(safeAreaInsets));
    if (!r79) goto label_0x373a6c;
    r80 = DYMsg(r79, @selector(safeAreaInsets));
    goto label_0x373a74;

label_0x373a74: ;
    r81 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r82 = DYMsg(r81, @selector(systemVersion));
    r83 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r84 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r85 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r86 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (0 < 16));
    r87 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (0 < 17));
    r88 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (0 > 25));
    r89 = hook_or_fn_0x374748(r88, (0 > 25));
    r90 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r91 = DYMsg(r90, @selector(model));
    r92 = DYMsg(r78, @selector(bounds));
    r93 = DYCallSDK(NSStringFromCGSize, r92, (0 > 25));
    r94 = DYMsg(r78, @selector(scale));
    r95 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r96 = DYCallSDK(NSStringFromUIEdgeInsets, r95, (0 > 25));
    r97 = hook_or_fn_0x3747c0(r96, (0 > 25));
    r98 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), (0 > 25));
    r99 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r100 = DYMsg(r99, @selector(activeProcessorCount));
    r101 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r100);
    r102 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r103 = DYMsg(r102, @selector(physicalMemory));
    r104 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r100);
    r105 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r106 = DYMsg(r105, @selector(isLowPowerModeEnabled));
    r107 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r106);
    r108 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (DYCallSDK(NSClassFromString, @"UIGlassEffect") != 0));
    r109 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    r110 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    r111 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (DYCallSDK(NSClassFromString, @"UIGlassContainerEffect") != 0));
    r112 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (DYCallSDK(NSClassFromString, @"UICornerConfiguration") != 0));
    r113 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r76);
    r114 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (DYCallSDK(NSClassFromString, @"UISheetPresentationController") != 0));
    r115 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (DYCallSDK(NSClassFromString, @"PHPickerViewController") != 0));
    r116 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (DYCallSDK(NSClassFromString, @"UTType") != 0));
    r117 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (DYCallSDK(NSClassFromString, @"CAMetalLayer") != 0));
    r118 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r77);
    r119 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    r120 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (DYCallSDK(NSClassFromString, @"UIWindowScene") != 0));
    r121 = hook_or_fn_0x45a5f0(r120, (DYCallSDK(NSClassFromString, @"UIWindowScene") != 0));
    r122 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r121);
    r123 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x500, &local_0x490, 14);
    r124 = hook_or_fn_0x3812a4(r123, &local_0x500, &local_0x490);
    r125 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r124);
    r126 = hook_or_fn_0x45b3a4(r125, r124, &local_0x490);
    r127 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r126);
    r128 = hook_or_fn_0x45c7b8(r127, r126, &local_0x490);
    r129 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r128);
    r130 = hook_or_fn_0x4509b4(r129, r128, &local_0x490);
    r131 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r130);
    r132 = hook_or_fn_0x45cbb0(r131, r130, &local_0x490);
    r133 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r132);
    r134 = hook_or_fn_0x4590c8(r133, r132, &local_0x490);
    r135 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r134);
    r136 = hook_or_fn_0x45ee4c(r135, r134, &local_0x490);
    r137 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r136);
    r138 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r139 = DYMsg(r138, @selector(boolForKey:), @"DYInsCustomParseEnabled");
    r140 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r139);
    r141 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r142 = DYMsg(r141, @selector(stringForKey:), @"DYInsCustomParseURL");
    r143 = DYMsg(r142, @selector(length));
    r144 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (r143 != 0));
    r145 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x448, &local_0x400, 9);
    r146 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x600, &local_0x570, 18);
    r147 = hook_or_fn_0x372ebc(r78, &local_0x600, &local_0x570);
    r148 = DYMsg(r147, @selector(rootViewController));
    r149 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!r148) goto label_0x3745ac;

label_0x374470: ;
    if (!12) goto label_0x3745ac;
    r150 = DYMsg(r148, @selector(class));
    r151 = DYCallSDK(NSStringFromClass, r150);
    r152 = DYMsg(r149, @selector(addObject:), r151);
    r153 = DYMsg(r148, @selector(presentedViewController));
    if (((r153 == 0) & 1)) goto label_0x3744c8;
    r154 = DYMsg(r148, @selector(presentedViewController));
    goto label_0x37459c;

label_0x3744c8: ;
    r155 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r156 = DYCallSDK(objc_opt_isKindOfClass, r148, r155);
    if (!(r156 & 1)) goto label_0x374528;
    r157 = DYMsg(r148, @selector(selectedIndex));
    r158 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"selectedIndex=%lu");
    r159 = DYMsg(r149, @selector(addObject:), r158);
    r160 = DYMsg(r148, @selector(selectedViewController));
    goto label_0x37459c;

label_0x374528: ;
    r161 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r162 = DYCallSDK(objc_opt_isKindOfClass, r148, r161);
    if (!(r162 & 1)) goto label_0x3745ac;
    r163 = DYMsg(r148, @selector(viewControllers));
    r164 = DYMsg(r163, @selector(count));
    r165 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"navCount=%lu");
    r166 = DYMsg(r149, @selector(addObject:), r165);
    r167 = DYMsg(r148, @selector(topViewController));
    if (r167) goto label_0x374470;

label_0x3745ac: ;
    r168 = DYMsg(r149, @selector(componentsJoinedByString:), @" > ");
    r169 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x330, &local_0x2e0, 10);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3746c0;
    return r169;

label_0x3746c0: ;

label_0x3746c4: ;
    r170 = __Unwind_Resume();

label_0x373440: ;
label_0x373448: ;
label_0x37344c: ;
label_0x3734b8: ;
label_0x373544: ;
label_0x373624: ;
label_0x373628: ;
label_0x373660: ;
label_0x37393c: ;
label_0x373a6c: ;
label_0x37459c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIDiagFloatingPill

@implementation DIDiagFloatingPill

// [0x372850..0x372a88]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDiagFloatingPill")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x372a7c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), frame, v3, v4, v5);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 15);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setBorderWidth:), 0.8);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r2, v3);
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(r1, @selector(layer));
    r11 = DYMsg(r10, @selector(setBorderColor:), r9);
    r12 = DYMsg(r1, @selector(layer));
    r13 = DYMsg(r12, @selector(setZPosition:), r9);
    r14 = DYMsg(r1, @selector(bounds));
    r15 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(9999, 0.22, 0.09, 0.86));
    ((DIDiagFloatingPill *)(id)DYVal(r1))->_lbl = r15;
    r16 = DYMsg(((DIDiagFloatingPill *)(id)DYVal(r1))->_lbl, @selector(setAutoresizingMask:), 18);
    r17 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 18, v3);
    r18 = DYMsg(((DIDiagFloatingPill *)(id)DYVal(r1))->_lbl, @selector(setFont:), r17);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r20 = DYMsg(((DIDiagFloatingPill *)(id)DYVal(r1))->_lbl, @selector(setTextColor:), r19);
    r21 = DYMsg(((DIDiagFloatingPill *)(id)DYVal(r1))->_lbl, @selector(setTextAlignment:), 1);
    r22 = DYMsg(((DIDiagFloatingPill *)(id)DYVal(r1))->_lbl, @selector(setText:), @"★ 60 FPS · 诊断");
    r23 = DYMsg(r1, @selector(addSubview:), ((DIDiagFloatingPill *)(id)DYVal(r1))->_lbl);
    r24 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleTap));
    r25 = DYMsg(r1, @selector(addGestureRecognizer:), r24);
    r26 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handlePan:));
    r27 = DYMsg(r1, @selector(addGestureRecognizer:), r26);
    r28 = DYMsg(objc_getClass("CADisplayLink"), @selector(displayLinkWithTarget:selector:), r1, @selector(onTick:));
    ((DIDiagFloatingPill *)(id)DYVal(r1))->_link = r28;
    r29 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r30 = DYMsg(((DIDiagFloatingPill *)(id)DYVal(r1))->_link, @selector(addToRunLoop:forMode:), r29, DYVal(NSRunLoopCommonModes));

label_0x372a7c: ;
    return r1;
}

// [0x372a88..0x372ac8]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self->_link, @selector(invalidate));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDiagFloatingPill")), @selector(dealloc));
    return;
}

// [0x372ac8..0x372c90]
- (void)onTick:(id)onTick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v0, v2, v23, v3, v30, v4, v5, v8;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(lastTick));
    if (onTick <= 0.0) goto label_0x372b7c;
    r2 = DYMsg(self, @selector(frames));
    r3 = DYMsg(self, @selector(setFrames:), (r2 + 1));
    r4 = DYMsg(onTick, @selector(timestamp));
    r5 = DYMsg(self, @selector(lastTick));
    if ((d8 - onTick) < 0.5) goto label_0x372b88;
    r6 = DYMsg(self, @selector(frames));
    r7 = DYMsg(self, @selector(setFrames:), 0);
    r8 = DYMsg(onTick, @selector(timestamp));
    r9 = DYMsg(self, @selector(setLastTick:), 0);
    r10 = DYCallSDK(os_unfair_lock_lock, 0x88bfcc, v30, 0);
    r11 = DYMsg(g_data_0x88ef08, @selector(count));
    r12 = DYCallSDK(os_unfair_lock_unlock, 0x88bfcc, v30, 0);
    if (!r11) goto label_0x372b94;
    goto label_0x372ba0;
    r13 = DYMsg(onTick, @selector(timestamp));
    r14 = DYMsg(self, @selector(setLastTick:), @"%ldFPS·卡%lu·导出");

label_0x372b88: ;
    return;

label_0x372b94: ;

label_0x372ba0: ;
    r15 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r16 = DYMsg(self, @selector(lbl));
    r17 = DYMsg(r16, @selector(setText:), r15);
    if (v23 > 39) goto label_0x372c04;
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r15, v3, v4, v5);
    goto label_0x372c54;

label_0x372c04: ;
    if (v23 > 54) goto label_0x372c3c;
    r19 = DYMsg(v8[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x372c54;

label_0x372c3c: ;
    r20 = DYMsg(v0, @selector(whiteColor));

label_0x372c54: ;
    r21 = DYMsg(self, @selector(lbl));
    r22 = DYMsg(r21, @selector(setTextColor:), r20);
    if (!1) goto label_0x372c78;

label_0x372c78: ;
    if (!0) goto label_0x372c80;

label_0x372c80: ;
    if (v23 > 39) goto label_0x372b88;
    goto label_0x372b88;

label_0x372b7c: ;
    return;
}

// [0x372c90..0x372cf8]
- (void)handleTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x372ebc(self);
    r2 = DYMsg(r1, @selector(rootViewController));
    r3 = DYMsg(r2, @selector(presentedViewController));
    if (!r3) goto label_0x372ce8;
    r4 = DYMsg(r2, @selector(presentedViewController));
    goto label_0x372cb8;

label_0x372ce8: ;
    r5 = hook_or_fn_0x37300c();
    return;

label_0x372cb8: ;
    return;
}

// [0x372cf8..0x372df4]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v3, v30;
    r1 = DYMsg(self, @selector(superview));
    if (!r1) goto label_0x372de8;
    r2 = DYMsg(self, @selector(superview));
    r3 = DYMsg(handlePan, @selector(translationInView:), r2);
    r4 = DYMsg(self, @selector(center));
    r5 = DYMsg(self, @selector(superview));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, v30, r2);
    r8 = DYMsg(self, @selector(superview));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetHeight, r9, v30, r2);
    r11 = DYMsg(self, @selector(setCenter:), r2);
    r12 = DYMsg(self, @selector(superview));
    r13 = DYMsg(handlePan, @selector(setTranslation:inView:), r12, v3);

label_0x372de8: ;
    return;
}

// [0x372df4..0x372e00]
- (id)lbl {
    return self->_lbl;
}

// [0x372e00..0x372e2c]
- (void)setLbl:(id)lbl {
    self->_lbl = lbl;
    return;
}

// [0x372e2c..0x372e38]
- (id)link {
    return self->_link;
}

// [0x372e38..0x372e64]
- (void)setLink:(id)link {
    self->_link = link;
    return;
}

// [0x372e64..0x372e70]
- (double)lastTick {
    return self->_lastTick;
}

// [0x372e70..0x372e7c]
- (void)setLastTick:(double)lastTick {
    self->_lastTick = lastTick;
    return;
}

// [0x372e7c..0x372e88]
- (NSInteger)frames {
    return self->_frames;
}

// [0x372e88..0x372e94]
- (void)setFrames:(NSInteger)frames {
    self->_frames = frames;
    return;
}


@end
