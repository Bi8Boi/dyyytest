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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 dictionaryRepresentation];
    r3 = [NSMutableDictionary dictionary];
    r4 = [(id)r2 countByEnumeratingWithState:(v29 - 0xd0) objects:&local_0xa0 count:16];
    if (!r4) goto label_0x3714a0;

label_0x3713a8: ;

label_0x3713ac: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3713bc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x3713bc: ;
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x371488;
    r8 = hook_or_fn_0x365e34(v8[0], r6);
    if ((r8 & 1)) goto label_0x371488;
    r9 = hook_or_fn_0x365f64(v8[0], r6);
    if (!r9) goto label_0x371488;
    r10 = [v8[0] isEqualToString:@"DYInsHomeSeenHistoryIDs"];
    if ((r10 & 1)) goto label_0x371488;
    r11 = [(id)r2 objectForKeyedSubscript:v8[0]];
    r12 = [NSString class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, v8[0]);
    if ((r13 & 1)) goto label_0x371440;
    r14 = [NSNumber class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r14, v8[0]);
    if ((r15 & 1)) goto label_0x371440;
    r16 = [NSArray class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r16, v8[0]);
    if ((r17 & 1)) goto label_0x371440;
    r18 = [NSDictionary class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r18, v8[0]);
    if (!(r19 & 1)) goto label_0x371484;

label_0x371440: ;
    r20 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:(v29 - 0x70) count:1];
    r21 = [NSJSONSerialization isValidJSONObject:r20];
    if (!r21) goto label_0x371484;
    r22 = [(id)r3 setObject:r11 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r4) goto label_0x3713ac;
    r23 = [(id)r2 countByEnumeratingWithState:(v29 - 0xd0) objects:&local_0xa0 count:16];
    if (r23) goto label_0x3713a8;
    r24 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1, &local_0xa0);
    r25 = [(id)r24 firstObject];
    r26 = [(id)r25 length];
    if (!r26) goto label_0x3715d8;
    r27 = [NSFileManager defaultManager];
    r28 = [NSMutableDictionary dictionary];
    r29 = [(id)r25 stringByAppendingPathComponent:@"DYinsEnhancedMoreIcon.dat"];
    r30 = [(id)r27 fileExistsAtPath:r29];
    if (!r30) goto label_0x371584;
    r31 = [NSData dataWithContentsOfFile:r29];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x371580;
    r33 = [(id)r31 length];
    if (r33 hi 0x400000) goto label_0x371580;
    r34 = [(id)r31 base64EncodedStringWithOptions:0];
    r35 = [(id)r34 length];
    if (!r35) goto label_0x37157c;
    r36 = [(id)r28 setObject:r34 forKeyedSubscript:@"DYinsEnhancedMoreIcon.dat"];
    r37 = [(id)r31 length];

label_0x371584: ;
    r38 = hook_or_fn_0x371f5c(r27, r25, @"DYins_XIcons", 0);
    r39 = hook_or_fn_0x371f5c(r27, r25, @"DYinsRailIcons", 0);
    r40 = hook_or_fn_0x371f5c(r27, r25, @"TukiKingskinAssets/NaiwaCards", 1);
    goto label_0x3715dc;
    r41 = NSDictionary0__struct.count;
    if (!r41) goto label_0x371638;
    r42 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x70 count:3];
    goto label_0x371640;

label_0x371638: ;
    r43 = [NSJSONSerialization dataWithJSONObject:r3 options:0 error:0];
    r44 = [(id)r43 length];
    if (!r44) goto label_0x3717e4;
    r45 = hook_or_fn_0x365d90(&local_0xa0, (v29 - 0xd0), r3, 0);
    r46 = DY_SDK_CALL(SecRandomCopyBytes, (*kSecRandomDefault), 16, (v29 - 0x70), 0);
    if (!r46) goto label_0x371690;
    r47 = DY_SDK_CALL(arc4random_buf, (v29 - 0x70), 16, (v29 - 0x70), 0);
    r48 = [(id)r43 length];
    r49 = [NSMutableData dataWithLength:(r48 + 16)];
    r50 = [(id)r43 bytes];
    r51 = [(id)r43 length];
    r52 = [(id)r49 mutableBytes];
    r53 = DY_SDK_CALL(CCCrypt, 0, 0, 1, &local_0xa0);
    if (r53) goto label_0x3717ec;
    if (!0) goto label_0x3717ec;
    r54 = [(id)r49 setLength:0];
    r55 = [NSMutableData dataWithCapacity:(0 + 0x31)];
    r56 = [(id)r55 appendBytes:&local_0x5f length:1];
    r57 = [(id)r55 appendBytes:(v29 - 0x70) length:16];
    r58 = [(id)r55 appendData:r49];
    r59 = [(id)r55 bytes];
    r60 = [(id)r55 length];
    r61 = DY_SDK_CALL(CCHmac, 2, (v29 - 0xd0), 32, r59);
    r62 = [(id)r55 appendBytes:(v29 - 0x90) length:32];
    r63 = [(id)r55 base64EncodedStringWithOptions:0];
    r64 = [(id)r63 length];
    if (!r64) goto label_0x3717f8;
    r65 = [@"DYINS_CFG_V2:" stringByAppendingString:r63];
    goto label_0x3717fc;

label_0x3717e4: ;
    goto label_0x371808;

label_0x3717ec: ;
    goto label_0x371804;

label_0x3717f8: ;
    r66 = [0 length];
    if (!r66) goto label_0x37190c;
    r67 = [NSString stringWithFormat:@"DYins-config-v%@.naiwa"];
    r68 = DY_SDK_CALL(NSTemporaryDirectory, r67, @"DYins-config-v%@.naiwa");
    r69 = [(id)r68 stringByAppendingPathComponent:r67];
    r70 = [NSURL fileURLWithPath:r69];
    r71 = [0 writeToURL:r70 atomically:1 encoding:4 error:0];
    r72 = [NSArray arrayWithObjects:&local_0x68 count:1];
    r73 = [[UIActivityViewController alloc] initWithActivityItems:r72 applicationActivities:0];
    r74 = hook_or_fn_0x371b70(*(arg0 + 0x20), r73, &local_0x30, 0);
    goto label_0x371918;

label_0x37190c: ;
    r75 = hook_or_fn_0x364ce0(@"导出失败");
    if ((*stack_chk_guard) != v8) goto label_0x371940;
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
    r1 = [NSArray arrayWithObjects:&local_0x8 count:4];
    r2 = [[UIDocumentPickerViewController alloc] initForOpeningContentTypes:r1 asCopy:1];
    if (!r2) goto label_0x371a08;
    r3 = [(id)r2 setAllowsMultipleSelection:0];
    r4 = [DIBackupDocumentPickerDelegate new];
    g_data_0x88ee80 = r4;
    r5 = [(id)r2 setDelegate:g_data_0x88ee80];
    r6 = [(id)r2 setModalPresentationStyle:2];
    r7 = hook_or_fn_0x371b70(*(arg0 + 0x20), r2, 0, 1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x371a24;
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
    r1 = [DAIInsDialogAction actionWithTitle:@"确认恢复" style:2 handler:__global_block_0x371afc];
    r2 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r3 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r4 = [DAITheme presentInsActionsDialogFromViewController:*(arg0 + 0x20) symbolName:@"arrow.counterclockwise.circle" title:@"恢复全部设置" message:@"将清空并重置本插件全部功能开关、外观与个性化配置（不影响双关注记录），确认继续？" actions:r3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x371af8;
    return *(arg0 + 0x20);

label_0x371af8: ;
    return (DYVal)DYVal();
}

// [0x371afc..0x371b70] // GlobalBlock struct @ 0x7481a0 | Keys: DYInsMediaSaveGlass, DYInsMediaSaveGlassClear, DYInsPromptInsSolid | Refs: NSUserDefaults
DYVal __global_block_invoke_0x371afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsMediaSaveGlass"];
    r3 = [(id)r1 boolForKey:((r2 != 0) ? @"DYInsMediaSaveGlassClear" : @"DYInsPromptInsSolid")];
    r4 = hook_or_fn_0x3660e8(1, arg1, ((r2 != 0) ? @"DYInsMediaSaveGlassClear" : @"DYInsPromptInsSolid"), arg3);
    r5 = hook_or_fn_0x45686c(r4, arg1, ((r2 != 0) ? @"DYInsMediaSaveGlassClear" : @"DYInsPromptInsSolid"), arg3);
    r6 = hook_or_fn_0x487404(r5, arg1, ((r2 != 0) ? @"DYInsMediaSaveGlassClear" : @"DYInsPromptInsSolid"), arg3);
    r7 = hook_or_fn_0x4684d8(r6, arg1, ((r2 != 0) ? @"DYInsMediaSaveGlassClear" : @"DYInsPromptInsSolid"), arg3);
    r8 = hook_or_fn_0x4b5278(r7, arg1, ((r2 != 0) ? @"DYInsMediaSaveGlassClear" : @"DYInsPromptInsSolid"), arg3);
    r9 = hook_or_fn_0x367990(@"已重置全部设置，即将自动重启", arg1, ((r2 != 0) ? @"DYInsMediaSaveGlassClear" : @"DYInsPromptInsSolid"), arg3);
    return r1;
}

// [0x371b70..0x371c10] // Refs: NSThread
DYVal hook_or_fn_0x371b70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!arg1) goto label_0x371bfc;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x371be0;
    return (&local_0x8[0x10])(&local_0x8, arg1, arg2, arg3);
    goto label_0x371bec;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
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
    r1 = [arg0[0x20] viewIfLoaded];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x371c68;
    goto label_0x371c7c;

label_0x371c68: ;
    r3 = hook_or_fn_0x37028c();
    if (!arg0[0x20]) goto label_0x371c80;

label_0x371c80: ;
    if (!r3) goto label_0x371d70;
    r4 = [(id)r3 presentedViewController];
    if (!r4) goto label_0x371d54;
    r5 = [(id)r3 presentedViewController];
    r6 = [(id)r5 isBeingDismissed];
    if (!(r6 & 1)) goto label_0x371d04;
    r7 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500);
    r8 = DY_SDK_CALL(dispatch_after, r7, dispatch_main_q, &local_0x8);
    goto label_0x371d6c;

label_0x371d04: ;
    r9 = [(id)r3 presentedViewController];
    if (!r9) goto label_0x371d54;
    r10 = [(id)r3 presentedViewController];
    r11 = [(id)r10 isBeingDismissed];
    if ((r11 & 1)) goto label_0x371d54;
    r12 = [(id)r3 presentedViewController];
    goto label_0x371d04;

label_0x371d54: ;
    r13 = hook_or_fn_0x371ea8(arg0[0x30][0x28], r12);
    r14 = [(id)r12 presentViewController:v2 animated:1 completion:v4];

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
    r1 = [arg0[0x20] viewIfLoaded];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x371de4;
    r3 = [arg0[0x20] presentedViewController];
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
    r5 = [arg0[0x20] presentedViewController];
    if (!r5) goto label_0x371e6c;
    r6 = [arg0[0x20] presentedViewController];
    r7 = [(id)r6 isBeingDismissed];
    if ((r7 & 1)) goto label_0x371e6c;
    r8 = [arg0[0x20] presentedViewController];
    goto label_0x371e1c;

label_0x371e6c: ;
    r9 = [(id)r8 presentedViewController];
    if (r9) goto label_0x371e9c;
    r10 = hook_or_fn_0x371ea8(arg0[0x28], r8);
    r11 = [(id)r8 presentViewController:v2 animated:1 completion:v4];

label_0x371e9c: ;
    return r8;

label_0x371e0c: ;
label_0x371e10: ;
    return (DYVal)DYVal();
}

// [0x371ea8..0x371f5c]
DYVal hook_or_fn_0x371ea8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)arg0 popoverPresentationController];
    if (!r1) goto label_0x371f4c;
    r2 = [(id)arg1 view];
    if (!r2) goto label_0x371f4c;
    r3 = [(id)arg1 view];
    r4 = [(id)r1 setSourceView:r3];
    r5 = [(id)arg1 view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetMidX, r5, arg1, r3, arg3);
    r8 = DY_SDK_CALL(CGRectGetMidY, r7, arg1, r3, arg3);
    r9 = [(id)r1 setSourceRect:r3];
    r10 = [(id)r1 setPermittedArrowDirections:0];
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
    r1 = [(id)arg1 stringByAppendingPathComponent:arg2];
    r2 = [(id)arg0 fileExistsAtPath:r1 isDirectory:&local_0x8f];
    if (!r2) goto label_0x3721a0;
    if (!(0 & 1)) goto label_0x3721a0;
    if (!(arg3 & 1)) goto label_0x371fe8;
    r3 = [(id)r2 subpathsOfDirectoryAtPath:r1 error:0];
    goto label_0x371ffc;

label_0x371fe8: ;
    r4 = [(id)v0 contentsOfDirectoryAtPath:v2 error:0];

label_0x371ffc: ;
    r5 = [(id)v0 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (!r5) goto label_0x372194;

label_0x372038: ;
    if ((*v8) == (*v8)) goto label_0x372048;
    r6 = DY_SDK_CALL(objc_enumerationMutation, v0);

label_0x372048: ;
    r7 = [v8[0] length];
    if (!r7) goto label_0x37217c;
    r8 = [v8[0] hasPrefix:@"."];
    if ((r8 & 1)) goto label_0x37217c;
    r9 = [v8[0] containsString:@"/.DS_Store"];
    if ((r9 & 1)) goto label_0x37217c;
    r10 = [v8[0] hasPrefix:@"__MACOSX"];
    if ((r10 & 1)) goto label_0x37217c;
    r11 = [(id)r10 stringByAppendingPathComponent:v8[0]];
    r12 = [(id)r11 fileExistsAtPath:r11 isDirectory:&local_0x3f];
    if (!r12) goto label_0x372178;
    if ((0 & 1)) goto label_0x372178;
    r13 = [(id)r12 attributesOfItemAtPath:r11 error:0];
    r14 = [(id)r13 fileSize];
    if ((r14 + -4194305) < -0x400000) goto label_0x372174;
    if (((*v5) + r14) hi 0x2000000) goto label_0x372174;
    r15 = [NSData dataWithContentsOfFile:r11];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x372170;
    r17 = [(id)arg2 stringByAppendingPathComponent:v8[0]];
    r18 = hook_or_fn_0x3678dc(r17, v8[0], 0);
    if (!r18) goto label_0x37216c;
    r19 = [(id)r15 base64EncodedStringWithOptions:0];
    r20 = [(id)r19 length];
    if (!r20) goto label_0x372168;
    r21 = [(id)r20 setObject:0 forKeyedSubscript:r17];
    r22 = [(id)r15 length];
    *v5 = ((*v5) + r22);
    if ((0 + 1) < r5) goto label_0x37203c;
    r23 = [(id)v0 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (r23) goto label_0x372038;
    if ((*stack_chk_guard) != ((*v5) + r22)) goto label_0x3721c0;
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
    r1 = [arg0[0x20] count];
    if (!r1) goto label_0x372210;
    r2 = [arg0[0x20] count];
    r3 = [NSString stringWithFormat:@"已导出配置（含 %lu 个图标/卡片资源）"];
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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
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
    r2 = [arg0[0x28] length];
    if (!r2) goto label_0x3722e0;
    goto label_0x3722e8;

label_0x3722e0: ;

label_0x3722e8: ;
    r3 = [NSString stringWithFormat:@"「%@」%@，需要重启抖音以完整生效。"];
    r4 = [DAITheme presentInsDialogFromViewController:r1 symbolName:@"arrow.clockwise.circle" title:@"需要重启抖音" message:r3 primaryButtonTitle:@"立即重启" secondaryButtonTitle:@"稍后" onPrimary:__global_block_0x3723a0 onSecondary:@"已关闭"];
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
    r1 = [(id)arg1 objectForKeyedSubscript:@"update"];
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"update", arg3);
    if (!(r3 & 1)) goto label_0x372414;
    r4 = [(id)arg1 objectForKeyedSubscript:@"update"];
    goto label_0x372418;

label_0x372414: ;
    r5 = [0 objectForKeyedSubscript:@"latest_version"];
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"latest_version");
    if (!(r7 & 1)) goto label_0x37245c;
    r8 = [0 objectForKeyedSubscript:@"latest_version"];
    goto label_0x372460;
    r9 = [@"" length];
    if (!r9) goto label_0x3724b0;
    r10 = hook_or_fn_0x370940(@"", r6, @"latest_version");
    if (r10 != 1) goto label_0x3724b0;
    r11 = [0 objectForKeyedSubscript:@"url"];
    r12 = hook_or_fn_0x37081c(r11, @"", @"url");
    goto label_0x3724b8;

label_0x3724b0: ;
    r13 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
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
    r1 = [(id)arg1 objectForKeyedSubscript:@"update"];
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"update", v30);
    if (!(r3 & 1)) goto label_0x372638;
    r4 = [(id)arg1 objectForKeyedSubscript:@"update"];
    r5 = [(id)r4 objectForKeyedSubscript:@"latest_version"];
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"latest_version", v30);
    if (!(r7 & 1)) goto label_0x372630;
    r8 = [(id)arg1 objectForKeyedSubscript:@"update"];
    r9 = [(id)r8 objectForKeyedSubscript:@"latest_version"];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x37263c;
    r11 = [(id)arg1 objectForKeyedSubscript:@"update"];
    r12 = [NSDictionary class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, @"update", v30);
    if (!(r13 & 1)) goto label_0x372660;
    r14 = [(id)arg1 objectForKeyedSubscript:@"update"];
    goto label_0x372664;

label_0x37263c: ;
    r15 = hook_or_fn_0x364ce0(@"检查更新失败，请稍后重试");
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x372844;
    return arg1;

label_0x372664: ;
    r16 = [NSDictionary0__struct objectForKeyedSubscript:@"latest_version"];
    r17 = [NSString class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17, @"latest_version");
    if (!(r18 & 1)) goto label_0x3726d4;
    r19 = [NSDictionary0__struct objectForKeyedSubscript:@"latest_version"];
    r20 = [(id)r19 length];
    if (!r20) goto label_0x3726c8;
    r21 = [NSDictionary0__struct objectForKeyedSubscript:@"latest_version"];
    goto label_0x3726d0;

label_0x3726c8: ;
    r22 = [NSDictionary0__struct objectForKeyedSubscript:@"enabled"];
    r23 = [(id)r22 boolValue];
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
    r27 = [NSString stringWithFormat:@"当前已安装 DYins v%@，无需更新。"];
    r28 = [DAIInsDialogAction actionWithTitle:@"查看更新日志" style:0 handler:&local_0x10];
    r29 = [DAIInsDialogAction actionWithTitle:@"好的" style:3 handler:0];
    r30 = [NSArray arrayWithObjects:&local_0x38 count:2];
    r31 = [DAITheme presentInsActionsDialogFromViewController:r25 symbolName:@"checkmark.circle" title:@"当前已是最新版本" message:r27 actions:r30];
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
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x372fe0;

label_0x372f20: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x372f30;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x372fc8;
    r7 = [(*v8)[0] windows];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r8) goto label_0x372fc0;

label_0x372f68: ;
    if ((*v8) == (*(*v8))) goto label_0x372f78;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] isHidden];
    if ((r10 & 1)) goto label_0x372fa8;
    r11 = [(*v8)[0] windowLevel];
    if (d0 != d8) goto label_0x372fa8;
    r12 = [(*v8)[0] rootViewController];
    if (r12) goto label_0x372fe8;
    if ((0 + 1) < r8) goto label_0x372f6c;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r13) goto label_0x372f68;
    if ((0 + 1) < r3) goto label_0x372f24;
    r14 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (r14) goto label_0x372f20;

label_0x372fe0: ;
    goto label_0x372ff0;
    if ((*stack_chk_guard) != v8) goto label_0x373008;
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
    r3 = [(id)r2 rootViewController];

label_0x373054: ;
    r4 = [(id)v0 presentedViewController];
    if (!r4) goto label_0x37308c;
    r5 = [(id)v0 presentedViewController];
    goto label_0x373054;

label_0x37308c: ;
    if (!v0) goto label_0x373284;

label_0x373090: ;
    r6 = hook_or_fn_0x37329c();
    r7 = [NSJSONSerialization dataWithJSONObject:r6 options:1 error:0];
    if (!r7) goto label_0x373278;
    r8 = [NSDate date];
    r9 = [(id)r8 timeIntervalSince1970];
    r10 = [NSString stringWithFormat:@"DYins-Diag-v%@-%lld.json"];
    r11 = DY_SDK_CALL(NSTemporaryDirectory, r8, @"DYins-Diag-v%@-%lld.json", 1);
    r12 = [(id)r11 stringByAppendingPathComponent:r10];
    r13 = [(id)r7 writeToFile:r12 atomically:1];
    r14 = [NSURL fileURLWithPath:r12];
    r15 = [NSArray arrayWithObjects:&local_0x20 count:1];
    r16 = [[UIActivityViewController alloc] initWithActivityItems:r15 applicationActivities:0];
    r17 = [(id)r16 popoverPresentationController];
    if (!r17) goto label_0x373260;
    r18 = [(id)v0 view];
    r19 = [(id)r16 popoverPresentationController];
    r20 = [(id)r19 setSourceView:r18];
    r21 = [(id)v0 view];
    r22 = [(id)r21 bounds];
    r23 = DY_SDK_CALL(CGRectGetMidX, r22, r18, 0);
    r24 = [(id)v0 view];
    r25 = [(id)r24 bounds];
    r26 = DY_SDK_CALL(CGRectGetMidY, r25, r18, 0);
    r27 = [(id)r16 popoverPresentationController];
    r28 = [(id)r27 setSourceRect:r18];
    r29 = [(id)v0 presentViewController:r16 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x373298;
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
    r1 = [NSMutableDictionary dictionary];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 dictionaryRepresentation];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x570 objects:&local_0x600 count:16];
    if (!r4) goto label_0x373544;

label_0x373344: ;

label_0x373348: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x373358;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x373358: ;
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x37344c;
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x373444;
    r10 = [v8[0] length];
    if (!r10) goto label_0x373444;
    r11 = [v8[0] hasPrefix:@"DYInsInternal_"];
    if ((r11 & 1)) goto label_0x373444;
    r12 = [v8[0] isEqualToString:@"DYInsCustomParseURL"];
    if ((r12 & 1)) goto label_0x373444;
    r13 = [v8[0] lowercaseString];
    r14 = [(id)r13 containsString:@"parseurl"];
    if ((r14 & 1)) goto label_0x373440;
    r15 = [(id)r13 containsString:@"customurl"];
    if ((r15 & 1)) goto label_0x373440;
    r16 = [(id)r13 containsString:@"token"];
    if ((r16 & 1)) goto label_0x373440;
    r17 = [(id)r13 containsString:@"cookie"];
    if ((r17 & 1)) goto label_0x373440;
    r18 = [(id)r13 containsString:@"secret"];
    if ((r18 & 1)) goto label_0x373440;
    r19 = [(id)r13 containsString:@"password"];
    if ((r19 & 1)) goto label_0x373440;
    r20 = [(id)r13 containsString:@"authcode"];
    if (!(r20 & 1)) goto label_0x373458;

label_0x373444: ;
    if ((0 + 1) < r4) goto label_0x373348;
    goto label_0x373530;

label_0x373458: ;
    r21 = [v8[0] containsString:@"apikey"];
    if ((r21 & 1)) goto label_0x37344c;
    r22 = [v8[0] hasPrefix:@"DYIns"];
    if ((r22 & 1)) goto label_0x3734b8;
    r23 = [v8[0] hasPrefix:@"DYK"];
    if ((r23 & 1)) goto label_0x3734b8;
    r24 = [v8[0] hasPrefix:@"DK"];
    if (!r24) goto label_0x37344c;
    r25 = [(id)r3 objectForKeyedSubscript:v8[0]];
    r26 = [NSString class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26, v8[0]);
    if ((r27 & 1)) goto label_0x373520;
    r28 = [NSNumber class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r28, v8[0]);
    if ((r29 & 1)) goto label_0x373520;
    r30 = [NSArray class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r30, v8[0]);
    if ((r31 & 1)) goto label_0x373520;
    r32 = [NSDictionary class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r32, v8[0]);
    if (!(r33 & 1)) goto label_0x373448;

label_0x373520: ;
    r34 = [(id)r1 setObject:r25 forKeyedSubscript:v8[0]];
    goto label_0x373448;

label_0x373530: ;
    r35 = [(id)r3 countByEnumeratingWithState:&local_0x570 objects:&local_0x600 count:16];
    if (r35) goto label_0x373344;
    r36 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfcc, &local_0x570, &local_0x600);
    r37 = hook_or_fn_0x3746c8(r36, &local_0x570, &local_0x600);
    r38 = [(id)g_data_0x88ef10 copy];
    r39 = [(id)g_data_0x88ef00 copy];
    r40 = [(id)g_data_0x88ef08 copy];
    r41 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfcc, &local_0x570, &local_0x600);
    r42 = [NSMutableDictionary dictionary];
    r43 = [(id)r38 countByEnumeratingWithState:&local_0x210 objects:&local_0x380 count:16];
    if (!r43) goto label_0x373660;

label_0x3735c4: ;

label_0x3735c8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3735d8;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x3735d8: ;
    r45 = [(id)r38 objectForKeyedSubscript:v8[0]];
    if (!r45) goto label_0x373620;
    r46 = (r45[0x10])(r45, v8[0]);
    if (!r46) goto label_0x373624;
    r47 = [(id)r42 setObject:r46 forKeyedSubscript:v8[0]];
    goto label_0x373624;

label_0x373620: ;
    if ((0 + 1) < r43) goto label_0x3735c8;
    goto label_0x37364c;
    if (w1 != 1) goto label_0x3746c4;
    r48 = DY_SDK_CALL(objc_begin_catch, r45);
    r49 = DY_SDK_CALL(objc_end_catch, r48);
    goto label_0x373628;

label_0x37364c: ;
    r50 = [(id)r38 countByEnumeratingWithState:&local_0x210 objects:&local_0x380 count:16];
    if (r50) goto label_0x3735c4;
    r51 = [NSBundle mainBundle];
    r52 = [NSDate date];
    r53 = [(id)r52 description];
    r54 = [(id)r51 bundleIdentifier];
    r55 = [(id)r51 infoDictionary];
    r56 = [(id)r55 objectForKeyedSubscript:@"CFBundleShortVersionString"];
    r57 = [(id)r51 infoDictionary];
    r58 = [(id)r57 objectForKeyedSubscript:@"CFBundleVersion"];
    r59 = [NSDictionary dictionaryWithObjects:&local_0x2c8 forKeys:&local_0x2b0 count:3];
    r60 = hook_or_fn_0x374748(r59, &local_0x2c8, &local_0x2b0);
    r61 = UIDevice.currentDevice;
    r62 = [(id)r61 systemVersion];
    r63 = UIScreen.mainScreen;
    r64 = [(id)r63 bounds];
    r65 = DY_SDK_CALL(NSStringFromCGSize, r64, &local_0x2c8, &local_0x2b0);
    r66 = hook_or_fn_0x3747c0(r65, &local_0x2c8, &local_0x2b0);
    r67 = [NSNumber numberWithLongLong:&local_0x2c8];
    r68 = [NSDictionary dictionaryWithObjects:&local_0x290 forKeys:&local_0x270 count:4];
    r69 = [NSProcessInfo processInfo];
    if (!r69) goto label_0x373930;
    r70 = [(id)r69 operatingSystemVersion];
    goto label_0x37393c;

label_0x373930: ;
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x3739e8;
    r71 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:");
    r72 = [DY_SDK_CALL(NSClassFromString, @"UIGlassEffect") instancesRespondToSelector:r71];
    r73 = DY_SDK_CALL(NSSelectorFromString, @"setTintColor:", r71);
    r74 = [DY_SDK_CALL(NSClassFromString, @"UIGlassEffect") instancesRespondToSelector:r73];
    goto label_0x3739f0;

label_0x3739e8: ;

label_0x3739f0: ;
    r75 = DY_SDK_CALL(NSSelectorFromString, @"setCornerConfiguration:");
    r76 = [UIView instancesRespondToSelector:r75];
    r77 = [UIView instancesRespondToSelector:@selector(safeAreaInsets)];
    r78 = UIScreen.mainScreen;
    r79 = hook_or_fn_0x372ebc(r78, @selector(safeAreaInsets));
    if (!r79) goto label_0x373a6c;
    r80 = [(id)r79 safeAreaInsets];
    goto label_0x373a74;

label_0x373a74: ;
    r81 = UIDevice.currentDevice;
    r82 = [(id)r81 systemVersion];
    r83 = [NSNumber numberWithInteger:0];
    r84 = [NSNumber numberWithInteger:0];
    r85 = [NSNumber numberWithInteger:0];
    r86 = [NSNumber numberWithBool:(0 < 16)];
    r87 = [NSNumber numberWithBool:(0 < 17)];
    r88 = [NSNumber numberWithBool:(0 > 25)];
    r89 = hook_or_fn_0x374748(r88, (0 > 25));
    r90 = UIDevice.currentDevice;
    r91 = [(id)r90 model];
    r92 = [(id)r78 bounds];
    r93 = DY_SDK_CALL(NSStringFromCGSize, r92, (0 > 25));
    r94 = [(id)r78 scale];
    r95 = [NSNumber numberWithDouble:d0];
    r96 = DY_SDK_CALL(NSStringFromUIEdgeInsets, r95, (0 > 25));
    r97 = hook_or_fn_0x3747c0(r96, (0 > 25));
    r98 = [NSNumber numberWithLongLong:(0 > 25)];
    r99 = [NSProcessInfo processInfo];
    r100 = [(id)r99 activeProcessorCount];
    r101 = [NSNumber numberWithUnsignedInteger:r100];
    r102 = [NSProcessInfo processInfo];
    r103 = [(id)r102 physicalMemory];
    r104 = [NSNumber numberWithLongLong:r100];
    r105 = [NSProcessInfo processInfo];
    r106 = [(id)r105 isLowPowerModeEnabled];
    r107 = [NSNumber numberWithBool:r106];
    r108 = [NSNumber numberWithBool:(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect") != 0)];
    r109 = [NSNumber numberWithBool:0];
    r110 = [NSNumber numberWithBool:0];
    r111 = [NSNumber numberWithBool:(DY_SDK_CALL(NSClassFromString, @"UIGlassContainerEffect") != 0)];
    r112 = [NSNumber numberWithBool:(DY_SDK_CALL(NSClassFromString, @"UICornerConfiguration") != 0)];
    r113 = [NSNumber numberWithBool:r76];
    r114 = [NSNumber numberWithBool:(DY_SDK_CALL(NSClassFromString, @"UISheetPresentationController") != 0)];
    r115 = [NSNumber numberWithBool:(DY_SDK_CALL(NSClassFromString, @"PHPickerViewController") != 0)];
    r116 = [NSNumber numberWithBool:(DY_SDK_CALL(NSClassFromString, @"UTType") != 0)];
    r117 = [NSNumber numberWithBool:(DY_SDK_CALL(NSClassFromString, @"CAMetalLayer") != 0)];
    r118 = [NSNumber numberWithBool:r77];
    r119 = [NSNumber numberWithBool:1];
    r120 = [NSNumber numberWithBool:(DY_SDK_CALL(NSClassFromString, @"UIWindowScene") != 0)];
    r121 = hook_or_fn_0x45a5f0(r120, (DY_SDK_CALL(NSClassFromString, @"UIWindowScene") != 0));
    r122 = [NSNumber numberWithBool:r121];
    r123 = [NSDictionary dictionaryWithObjects:&local_0x500 forKeys:&local_0x490 count:14];
    r124 = hook_or_fn_0x3812a4(r123, &local_0x500, &local_0x490);
    r125 = [NSNumber numberWithBool:r124];
    r126 = hook_or_fn_0x45b3a4(r125, r124, &local_0x490);
    r127 = [NSNumber numberWithBool:r126];
    r128 = hook_or_fn_0x45c7b8(r127, r126, &local_0x490);
    r129 = [NSNumber numberWithBool:r128];
    r130 = hook_or_fn_0x4509b4(r129, r128, &local_0x490);
    r131 = [NSNumber numberWithBool:r130];
    r132 = hook_or_fn_0x45cbb0(r131, r130, &local_0x490);
    r133 = [NSNumber numberWithBool:r132];
    r134 = hook_or_fn_0x4590c8(r133, r132, &local_0x490);
    r135 = [NSNumber numberWithBool:r134];
    r136 = hook_or_fn_0x45ee4c(r135, r134, &local_0x490);
    r137 = [NSNumber numberWithBool:r136];
    r138 = NSUserDefaults.standardUserDefaults;
    r139 = [(id)r138 boolForKey:@"DYInsCustomParseEnabled"];
    r140 = [NSNumber numberWithBool:r139];
    r141 = NSUserDefaults.standardUserDefaults;
    r142 = [(id)r141 stringForKey:@"DYInsCustomParseURL"];
    r143 = [(id)r142 length];
    r144 = [NSNumber numberWithBool:(r143 != 0)];
    r145 = [NSDictionary dictionaryWithObjects:&local_0x448 forKeys:&local_0x400 count:9];
    r146 = [NSDictionary dictionaryWithObjects:&local_0x600 forKeys:&local_0x570 count:18];
    r147 = hook_or_fn_0x372ebc(r78, &local_0x600, &local_0x570);
    r148 = [(id)r147 rootViewController];
    r149 = [NSMutableArray array];
    if (!r148) goto label_0x3745ac;

label_0x374470: ;
    if (!12) goto label_0x3745ac;
    r150 = [(id)r148 class];
    r151 = DY_SDK_CALL(NSStringFromClass, r150);
    r152 = [(id)r149 addObject:r151];
    r153 = [(id)r148 presentedViewController];
    if (((r153 == 0) & 1)) goto label_0x3744c8;
    r154 = [(id)r148 presentedViewController];
    goto label_0x37459c;

label_0x3744c8: ;
    r155 = [UITabBarController class];
    r156 = DY_SDK_CALL(objc_opt_isKindOfClass, r148, r155);
    if (!(r156 & 1)) goto label_0x374528;
    r157 = [(id)r148 selectedIndex];
    r158 = [NSString stringWithFormat:@"selectedIndex=%lu"];
    r159 = [(id)r149 addObject:r158];
    r160 = [(id)r148 selectedViewController];
    goto label_0x37459c;

label_0x374528: ;
    r161 = [UINavigationController class];
    r162 = DY_SDK_CALL(objc_opt_isKindOfClass, r148, r161);
    if (!(r162 & 1)) goto label_0x3745ac;
    r163 = [(id)r148 viewControllers];
    r164 = [(id)r163 count];
    r165 = [NSString stringWithFormat:@"navCount=%lu"];
    r166 = [(id)r149 addObject:r165];
    r167 = [(id)r148 topViewController];
    if (r167) goto label_0x374470;

label_0x3745ac: ;
    r168 = [(id)r149 componentsJoinedByString:@" > "];
    r169 = [NSDictionary dictionaryWithObjects:&local_0x330 forKeys:&local_0x2e0 count:10];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3746c0;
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x372a7c;
    r2 = [UIColor colorWithRed:frame green:v3 blue:v4 alpha:v5];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:15];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setBorderWidth:0.8];
    r8 = [UIColor colorWithWhite:r2 alpha:v3];
    r9 = [(id)r8 CGColor];
    r10 = [(id)r1 layer];
    r11 = [(id)r10 setBorderColor:r9];
    r12 = [(id)r1 layer];
    r13 = [(id)r12 setZPosition:r9];
    r14 = [(id)r1 bounds];
    r15 = [[UILabel alloc] initWithFrame:CGRectMake(9999, 0.22, 0.09, 0.86)];
    r1->_lbl = r15;
    r16 = [r1->_lbl setAutoresizingMask:18];
    r17 = [UIFont monospacedDigitSystemFontOfSize:18 weight:v3];
    r18 = [r1->_lbl setFont:r17];
    r19 = [UIColor whiteColor];
    r20 = [r1->_lbl setTextColor:r19];
    r21 = [r1->_lbl setTextAlignment:1];
    r22 = [r1->_lbl setText:@"★ 60 FPS · 诊断"];
    r23 = [(id)r1 addSubview:r1->_lbl];
    r24 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleTap)];
    r25 = [(id)r1 addGestureRecognizer:r24];
    r26 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(handlePan:)];
    r27 = [(id)r1 addGestureRecognizer:r26];
    r28 = [CADisplayLink displayLinkWithTarget:r1 selector:@selector(onTick:)];
    r1->_link = r28;
    r29 = [NSRunLoop mainRunLoop];
    r30 = [r1->_link addToRunLoop:r29 forMode:(*NSRunLoopCommonModes)];

label_0x372a7c: ;
    return r1;
}

// [0x372a88..0x372ac8]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self->_link invalidate];
    r2 = [super dealloc];
    return;
}

// [0x372ac8..0x372c90]
- (void)onTick:(id)onTick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v0, v2, v23, v3, v30, v4, v5, v8;
    double d8 = 0.0;
    r1 = [self lastTick];
    if (onTick ls 0.0) goto label_0x372b7c;
    r2 = [self frames];
    r3 = [self setFrames:(r2 + 1)];
    r4 = [onTick timestamp];
    r5 = [self lastTick];
    if ((d8 - onTick) < 0.5) goto label_0x372b88;
    r6 = [self frames];
    r7 = [self setFrames:0];
    r8 = [onTick timestamp];
    r9 = [self setLastTick:0];
    r10 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfcc, v30, 0);
    r11 = [(id)g_data_0x88ef08 count];
    r12 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfcc, v30, 0);
    if (!r11) goto label_0x372b94;
    goto label_0x372ba0;
    r13 = [onTick timestamp];
    r14 = [self setLastTick:@"%ldFPS·卡%lu·导出"];

label_0x372b88: ;
    return;

label_0x372b94: ;

label_0x372ba0: ;
    r15 = [(id)v0 stringWithFormat:v2];
    r16 = [self lbl];
    r17 = [(id)r16 setText:r15];
    if (v23 > 39) goto label_0x372c04;
    r18 = [UIColor colorWithRed:r15 green:v3 blue:v4 alpha:v5];
    goto label_0x372c54;

label_0x372c04: ;
    if (v23 hi 54) goto label_0x372c3c;
    r19 = [v8[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x372c54;

label_0x372c3c: ;
    r20 = [(id)v0 whiteColor];

label_0x372c54: ;
    r21 = [self lbl];
    r22 = [(id)r21 setTextColor:r20];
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
    r2 = [(id)r1 rootViewController];
    r3 = [(id)r2 presentedViewController];
    if (!r3) goto label_0x372ce8;
    r4 = [(id)r2 presentedViewController];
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
    r1 = [self superview];
    if (!r1) goto label_0x372de8;
    r2 = [self superview];
    r3 = [handlePan translationInView:r2];
    r4 = [self center];
    r5 = [self superview];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, v30, r2);
    r8 = [self superview];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, v30, r2);
    r11 = [self setCenter:r2];
    r12 = [self superview];
    r13 = [handlePan setTranslation:r12 inView:v3];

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

// [0x372e94..0x372ebc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
