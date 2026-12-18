// ============================================================================
//  DAIRecallGuard.mm
//  Subsystem : DAI / Core
//  Hierarchy : DAIRecallGuard : NSObject
//  Layout    : Binary Class @ 0x883608 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 4 methods, 37 helper/hook funcs
//  Pref Keys : dai_im_msg_vault_v103.plist, dai_v45_recall_archive_list
//  Class Refs: AWEIMMessageViewModel, CALayer, DAIConfig, DAIRecallArchiveViewController, DAITheme, NSArray, NSAttributedString, NSCharacterSet (+22 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1c66a8..0x1c672c] // Keys: dai_im_msg_vault_v103.plist
DYVal hook_or_fn_0x1c66a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 13, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    if (!r2) goto label_0x1c66ec;
    goto label_0x1c66fc;

label_0x1c66ec: ;
    r3 = DYCallSDK(NSTemporaryDirectory);
    r4 = DYMsg(r3, @selector(stringByAppendingPathComponent:), @"dai_im_msg_vault_v103.plist");
    return r4;

label_0x1c66fc: ;
    return (DYVal)DYVal();
}

// [0x1c672c..0x1c6884] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x1c672c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1c682c;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1c6828;
    r6 = DYMsg(r4, @selector(isEqualToString:), @"0");
    if ((r6 & 1)) goto label_0x1c6828;
    r7 = DYMsg(arg1, @selector(addObject:), r4);
    r8 = DYMsg(r4, @selector(hasPrefix:), @"s:");
    if ((r8 & 1)) goto label_0x1c67dc;
    r9 = DYMsg(r4, @selector(hasPrefix:), @"i:");
    if ((r9 & 1)) goto label_0x1c67dc;
    r10 = DYMsg(r4, @selector(hasPrefix:), @"m:");
    if ((r10 & 1)) goto label_0x1c67dc;
    r11 = DYMsg(r4, @selector(hasPrefix:), @"c:");
    if (!r11) goto label_0x1c683c;
    r12 = DYMsg(r4, @selector(substringFromIndex:), 2);
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x1c6824;
    r14 = DYMsg(r12, @selector(isEqualToString:), @"0");
    if ((r14 & 1)) goto label_0x1c6824;
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"id:%@");
    r16 = DYMsg(arg1, @selector(addObject:), r15);
    return arg0;

label_0x1c683c: ;
    r17 = DYMsg(r4, @selector(hasPrefix:), @"id:");
    if ((r17 & 1)) goto label_0x1c6828;
    r18 = DYMsg(r4, @selector(hasPrefix:), @"ptr:");
    if ((r18 & 1)) goto label_0x1c6828;
    r19 = DYMsg(r15[0xb88], @selector(stringWithFormat:), @"id:%@");
    r20 = DYMsg(arg1, @selector(addObject:), r19);
    goto label_0x1c6824;

label_0x1c67dc: ;
label_0x1c6824: ;
label_0x1c6828: ;
label_0x1c682c: ;
    return (DYVal)DYVal();
}

// [0x1c6884..0x1c6898] // GlobalBlock struct @ 0x740708
DYVal __global_block_invoke_0x1c6884(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_sync, g_data_0x88d6f0, __global_block_0x1c6898, arg2, arg3);
}

// [0x1c6898..0x1c68a0] // GlobalBlock struct @ 0x740728
DYVal __global_block_invoke_0x1c6898(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1c68a0(0, arg1, arg2, arg3);
}

// [0x1c68a0..0x1c69f8] // Refs: NSDictionary, NSMutableDictionary
DYVal hook_or_fn_0x1c68a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(g_data_0x88d6f8, @selector(count));
    if (!r1) goto label_0x1c69f0;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r3 = DYMsg(g_data_0x88d6f8, @selector(allKeys));
    r4 = DYMsg(r3, @selector(count));
    if (r4 < 0x105) goto label_0x1c6904;
    r5 = DYMsg(r3, @selector(count));
    goto label_0x1c6908;

label_0x1c6904: ;

label_0x1c6908: ;
    r6 = DYMsg(r3, @selector(count));
    if (0 >= r6) goto label_0x1c697c;
    r7 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(g_data_0x88d6f8, @selector(objectForKeyedSubscript:), r7);
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, r7);
    if (!(r10 & 1)) goto label_0x1c696c;
    r11 = hook_or_fn_0x1c69f8(r8, r9, r7);
    r12 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), r11, r7);
    goto label_0x1c690c;

label_0x1c697c: ;
    r13 = hook_or_fn_0x1c66a8();
    if (!(arg0 & 1)) goto label_0x1c69dc;
    r14 = DYCallSDK(dispatch_get_global_queue, 17, 0);
    r15 = DYCallSDK(dispatch_async, r14, &local_0x0);
    goto label_0x1c69e4;

label_0x1c69dc: ;
    r16 = DYMsg(r2, @selector(writeToFile:atomically:), r13, 1);

label_0x1c69f0: ;
    return v0;

label_0x1c690c: ;
label_0x1c696c: ;
label_0x1c69e4: ;
    return (DYVal)DYVal();
}

// [0x1c69f8..0x1c6b30] // Refs: NSDictionary, NSMutableDictionary, NSNumber, NSString
DYVal hook_or_fn_0x1c69f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1c6b10;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r4 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x1c6b08;

label_0x1c6a50: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1c6a60;
    r5 = DYCallSDK(objc_enumerationMutation, arg0);
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r6);
    if (!(r7 & 1)) goto label_0x1c6ab4;
    r8 = DYMsg(arg0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, (*DYVal(v8))[0]);
    if ((r10 & 1)) goto label_0x1c6aa8;
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r8, r11, (*DYVal(v8))[0]);
    if (!(r12 & 1)) goto label_0x1c6ac0;
    r13 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r8, (*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x1c6a54;
    goto label_0x1c6afc;
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r8, r14, r8, (*DYVal(v8))[0]);
    if (!(r15 & 1)) goto label_0x1c6ab0;
    r16 = hook_or_fn_0x1c69f8(r8, r14, r8, (*DYVal(v8))[0]);
    r17 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r16, (*DYVal(v8))[0]);
    goto label_0x1c6ab0;
    r18 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r18) goto label_0x1c6a50;
    goto label_0x1c6b14;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1c6b2c;
    return NSDictionary0__struct;

label_0x1c6b2c: ;

label_0x1c6a54: ;
label_0x1c6a60: ;
label_0x1c6aa8: ;
label_0x1c6ab0: ;
label_0x1c6ab4: ;
label_0x1c6ac0: ;
label_0x1c6afc: ;
label_0x1c6b08: ;
label_0x1c6b10: ;
label_0x1c6b14: ;
    return (DYVal)DYVal();
}

// [0x1c6b30..0x1c6b34]
DYVal hook_or_fn_0x1c6b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(writeToFile:atomically:), arg2, 1);
}

// [0x1c6b34..0x1c6b48] // GlobalBlock struct @ 0x7406c8
DYVal __global_block_invoke_0x1c6b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_sync, g_data_0x88d6f0, __global_block_0x1c6b48, arg2, arg3);
}

// [0x1c6b48..0x1c6b50] // GlobalBlock struct @ 0x7406e8
DYVal __global_block_invoke_0x1c6b48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1c68a0(0, arg1, arg2, arg3);
}

// [0x1c72c0..0x1c738c] // Refs: DAIConfig
DYVal hook_or_fn_0x1c72c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(recallGuardEnabled));
    if (!(r2 & 1)) goto label_0x1c7310;
    r3 = hook_or_fn_0x1c9e34(arg2, arg1, arg2, arg3);
    if (!r3) goto label_0x1c7320;
    r4 = hook_or_fn_0x1c9e8c(arg0, arg2, arg2, arg3);

label_0x1c7310: ;
    if (!g_data_0x88d720) goto label_0x1c737c;
    r5 = (g_data_0x88d720)(arg0, arg1, arg2);
    goto label_0x1c737c;

label_0x1c7320: ;
    r6 = hook_or_fn_0x1ca55c(arg0);
    r7 = hook_or_fn_0x1c9e34(r6);
    if (!r7) goto label_0x1c7368;
    r8 = hook_or_fn_0x1ca32c(arg2);
    if (!(r8 & 1)) goto label_0x1c7358;
    r9 = hook_or_fn_0x1ca6c0(arg0, r6);
    if (g_data_0x88d720) goto label_0x1c7370;
    goto label_0x1c7378;

label_0x1c7358: ;
    if (arg2) goto label_0x1c7368;
    r10 = hook_or_fn_0x1ca4c4(arg0);
    if (r10) goto label_0x1c7344;

label_0x1c7368: ;
    if (!g_data_0x88d720) goto label_0x1c7378;
    r11 = (g_data_0x88d720)(arg0, arg1, arg2);
    return arg0;

label_0x1c7344: ;
label_0x1c7370: ;
label_0x1c7378: ;
label_0x1c737c: ;
    return (DYVal)DYVal();
}

// [0x1c738c..0x1c7434]
DYVal hook_or_fn_0x1c738c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v4, v5, v6;
    if (!arg1) goto label_0x1c7430;
    if (!v4) goto label_0x1c7420;
    if (!v5) goto label_0x1c7420;
    r1 = hook_or_fn_0x1c7fe4(arg0, arg1, arg2, arg3);
    *v6 = r1;
    r2 = DYCallSDK(class_getInstanceMethod, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1c7420;
    r3 = DYCallSDK(method_getImplementation, r2, arg1, arg2, arg3);
    if (!r3) goto label_0x1c7420;
    if (r3 == v4) goto label_0x1c7420;
    *v5 = r3;
    r4 = hook_or_fn_0x1cb920(r1, arg1, 0, arg2);
    *v5 = r4;

label_0x1c7420: ;

label_0x1c7430: ;
    return v0;
}

// [0x1c7434..0x1c7490] // Refs: NSString
DYVal hook_or_fn_0x1c7434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!arg1) goto label_0x1c7468;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1c7474;
    r2 = DYCallSDK(method_getTypeEncoding, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1c7480;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), r2);
    goto label_0x1c7488;

label_0x1c7468: ;
    return @"(类不存在)";

label_0x1c7474: ;
    goto label_0x1c7488;

label_0x1c7480: ;

label_0x1c7488: ;
    return v0;
}

// [0x1c7490..0x1c7548] // Refs: NSMutableArray, NSString
DYVal hook_or_fn_0x1c7490(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88d6e8) goto label_0x1c74dc;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88d6e8 = r1;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@.%@ %@");
    r3 = DYMsg(g_data_0x88d6e8, @selector(addObject:), r2);
    return arg0;

label_0x1c74dc: ;
    return (DYVal)DYVal();
}

// [0x1c7548..0x1c7604] // Refs: DAIConfig
DYVal hook_or_fn_0x1c7548(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!g_data_0x88d728) goto label_0x1c7580;
    r1 = (g_data_0x88d728)(arg0, arg1, arg2, arg3);
    goto label_0x1c7584;

label_0x1c7580: ;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(recallGuardEnabled));
    if (!r3) goto label_0x1c75e8;
    r4 = hook_or_fn_0x1c9e34(0);
    if (!r4) goto label_0x1c75b4;
    r5 = hook_or_fn_0x1c9e8c(arg0, 0);
    goto label_0x1c75e8;

label_0x1c75b4: ;
    r6 = hook_or_fn_0x1c9f6c(arg0);
    if ((r6 & 1)) goto label_0x1c75cc;
    r7 = hook_or_fn_0x1ca32c(0);
    if (!r7) goto label_0x1c75e8;

label_0x1c75cc: ;
    r8 = hook_or_fn_0x1ca55c(arg0);
    r9 = hook_or_fn_0x1c9e34(r8);
    if ((r9 & 1)) goto label_0x1c75f0;
    return 0;

label_0x1c7584: ;
label_0x1c75e8: ;
label_0x1c75f0: ;
    return (DYVal)DYVal();
}

// [0x1c7604..0x1c76dc] // Refs: DAIConfig
DYVal hook_or_fn_0x1c7604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(recallGuardEnabled));
    if (!arg2) goto label_0x1c7674;
    if (!r2) goto label_0x1c7674;
    r3 = hook_or_fn_0x1caf10(arg0, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x1c7678;
    r4 = hook_or_fn_0x1c9dc0(arg0, arg1, arg2, arg3);
    r5 = hook_or_fn_0x1c9e34(r4, arg1, arg2, arg3);
    if (!r5) goto label_0x1c768c;
    goto label_0x1c76a0;

label_0x1c7678: ;
    if (!g_data_0x88d730) goto label_0x1c76d0;
    r6 = (g_data_0x88d730)(arg0, arg1, r4);
    goto label_0x1c76d0;

label_0x1c768c: ;
    r7 = hook_or_fn_0x1ca55c(arg0);

label_0x1c76a0: ;
    r8 = hook_or_fn_0x1c9e34(r7);
    if (!r8) goto label_0x1c76b8;
    r9 = hook_or_fn_0x1ca6c0(arg0, r7);

label_0x1c76b8: ;
    if (!g_data_0x88d730) goto label_0x1c76c8;
    r10 = (g_data_0x88d730)(arg0, arg1);

label_0x1c76d0: ;
    return arg0;

label_0x1c7674: ;
label_0x1c76c8: ;
    return (DYVal)DYVal();
}

// [0x1c76dc..0x1c777c] // Refs: DAIConfig
DYVal hook_or_fn_0x1c76dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!g_data_0x88d738) goto label_0x1c770c;
    r1 = (g_data_0x88d738)(arg0, arg1, arg2, arg3);
    goto label_0x1c7710;

label_0x1c770c: ;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(recallGuardEnabled));
    if (!r3) goto label_0x1c7768;
    if (!0) goto label_0x1c7768;
    r4 = hook_or_fn_0x1caf10(arg0);
    if (!(r4 & 1)) goto label_0x1c7740;
    goto label_0x1c776c;

label_0x1c7740: ;
    r5 = hook_or_fn_0x1ca55c(arg0);
    r6 = hook_or_fn_0x1c9e34(r5);
    if (!r6) goto label_0x1c7764;
    r7 = hook_or_fn_0x1ca6c0(arg0, r5);

label_0x1c7764: ;
    return r6;

label_0x1c7710: ;
label_0x1c7768: ;
label_0x1c776c: ;
    return (DYVal)DYVal();
}

// [0x1c777c..0x1c7788]
DYVal hook_or_fn_0x1c777c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1ca3d0(arg0, arg1, arg2, g_data_0x88d740);
}

// [0x1c7788..0x1c7794]
DYVal hook_or_fn_0x1c7788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1ca3d0(arg0, arg1, arg2, g_data_0x88d748);
}

// [0x1c7794..0x1c78e8] // Refs: DAIConfig, NSMutableSet
DYVal hook_or_fn_0x1c7794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x8;
    DYVal v30;
    if (!g_data_0x88d750) goto label_0x1c77c4;
    r1 = (g_data_0x88d750)(arg0, arg1, arg2, v30);
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(recallGuardEnabled));
    if (!arg2) goto label_0x1c78d8;
    if (!r3) goto label_0x1c78d8;
    r4 = hook_or_fn_0x1c8fc8(arg2, @"iesMessage", arg2, v30);
    r5 = hook_or_fn_0x1c9dc0(((r4 == 0) ? DYVal(arg2 ) : DYVal(r4)), @"iesMessage", arg2, v30);
    r6 = hook_or_fn_0x1c9e34(r5, @"iesMessage", arg2, v30);
    if (!r6) goto label_0x1c782c;
    r7 = hook_or_fn_0x1c9e8c(((r4 == 0) ? DYVal(arg2 ) : DYVal(r4)), r5, arg2, v30);

label_0x1c782c: ;
    r8 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r9 = hook_or_fn_0x1c8db8(((r4 == 0) ? DYVal(arg2 ) : DYVal(r4)), r8);
    r10 = hook_or_fn_0x1c9f6c(((r4 == 0) ? DYVal(arg2 ) : DYVal(r4)), r8);
    if ((r10 & 1)) goto label_0x1c7860;
    r11 = hook_or_fn_0x1c8f30(r8, r8);
    if (!r11) goto label_0x1c78cc;
    r12 = DYCallSDK(objc_setAssociatedObject, arg2, 0x5c2819, kCFBooleanTrue, 1);
    r13 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r14 = hook_or_fn_0x1c8db8(arg2, r13, kCFBooleanTrue, 1);
    r15 = DYMsg(r13, @selector(count));
    if (!r15) goto label_0x1c78c8;
    r16 = hook_or_fn_0x1c615c(r15, r13, kCFBooleanTrue, 1);
    r17 = DYCallSDK(dispatch_sync, g_data_0x88d6f0, &local_0x8, kCFBooleanTrue, 1);
    return arg0;

label_0x1c77c4: ;
label_0x1c7860: ;
label_0x1c78c8: ;
label_0x1c78cc: ;
label_0x1c78d8: ;
    return (DYVal)DYVal();
}

// [0x1c78e8..0x1c7a1c] // Refs: NSString
DYVal hook_or_fn_0x1c78e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x40;
    DYVal v0, v30;
    if (!arg1) goto label_0x1c7a08;
    r1 = hook_or_fn_0x1c7fe4(arg1, @selector(tableView:willDisplayCell:forRowAtIndexPath:), v30, arg3);
    r2 = DYCallSDK(NSStringFromClass, r1, @selector(tableView:willDisplayCell:forRowAtIndexPath:), v30, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|tvDisp");
    r4 = DYMsg(arg0[0x20], @selector(containsObject:), r3);
    if ((r4 & 1)) goto label_0x1c7a04;
    r5 = DYCallSDK(class_getInstanceMethod, r1, @selector(tableView:willDisplayCell:forRowAtIndexPath:), r3, arg3);
    if (!r5) goto label_0x1c7a04;
    r6 = DYCallSDK(method_getImplementation, r5, @selector(tableView:willDisplayCell:forRowAtIndexPath:), r3, arg3);
    r7 = DYCallSDK(imp_implementationWithBlock, &local_0x10, @selector(tableView:willDisplayCell:forRowAtIndexPath:), r3, arg3);
    r8 = hook_or_fn_0x1cb920(r1, @selector(tableView:willDisplayCell:forRowAtIndexPath:), 0, 118);
    if (!r8) goto label_0x1c79fc;
    g_data_0x1c9d90 = r8;
    r9 = DYMsg(arg0[0x20], @selector(addObject:), r3);
    r10 = DYCallSDK(NSStringFromClass, r1, @selector(tableView:willDisplayCell:forRowAtIndexPath:), r3, 118);
    r11 = hook_or_fn_0x1c7434(r1, @selector(tableView:willDisplayCell:forRowAtIndexPath:), r3, 118);
    r12 = hook_or_fn_0x1c7490(r10, @"tableView:willDisplayCell:forRowAtIndexPath:", 1, r11);
    goto label_0x1c7a00;
    r13 = DYCallSDK(imp_removeBlock, r7, @"tableView:willDisplayCell:forRowAtIndexPath:", 1, r11);
    r14 = __Block_object_dispose(&local_0x40, 8, 1, r11);

label_0x1c7a08: ;
    return v0;
    goto label_0x1c7a14;
    r15 = __Block_object_dispose(&local_0x40, 8);
    r16 = __Unwind_Resume(v0, 8);

label_0x1c79fc: ;
label_0x1c7a00: ;
label_0x1c7a04: ;
label_0x1c7a14: ;
    return (DYVal)DYVal();
}

// [0x1c7a1c..0x1c7b50] // Refs: NSString
DYVal hook_or_fn_0x1c7a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x40;
    DYVal v0, v30;
    if (!arg1) goto label_0x1c7b3c;
    r1 = hook_or_fn_0x1c7fe4(arg1, @selector(collectionView:willDisplayCell:forItemAtIndexPath:), v30, arg3);
    r2 = DYCallSDK(NSStringFromClass, r1, @selector(collectionView:willDisplayCell:forItemAtIndexPath:), v30, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|cvDisp");
    r4 = DYMsg(arg0[0x20], @selector(containsObject:), r3);
    if ((r4 & 1)) goto label_0x1c7b38;
    r5 = DYCallSDK(class_getInstanceMethod, r1, @selector(collectionView:willDisplayCell:forItemAtIndexPath:), r3, arg3);
    if (!r5) goto label_0x1c7b38;
    r6 = DYCallSDK(method_getImplementation, r5, @selector(collectionView:willDisplayCell:forItemAtIndexPath:), r3, arg3);
    r7 = DYCallSDK(imp_implementationWithBlock, &local_0x10, @selector(collectionView:willDisplayCell:forItemAtIndexPath:), r3, arg3);
    r8 = hook_or_fn_0x1cb920(r1, @selector(collectionView:willDisplayCell:forItemAtIndexPath:), 0, 118);
    if (!r8) goto label_0x1c7b30;
    g_data_0x1c9d48 = r8;
    r9 = DYMsg(arg0[0x20], @selector(addObject:), r3);
    r10 = DYCallSDK(NSStringFromClass, r1, @selector(collectionView:willDisplayCell:forItemAtIndexPath:), r3, 118);
    r11 = hook_or_fn_0x1c7434(r1, @selector(collectionView:willDisplayCell:forItemAtIndexPath:), r3, 118);
    r12 = hook_or_fn_0x1c7490(r10, @"collectionView:willDisplayCell:forItemAtIndexPath:", 1, r11);
    goto label_0x1c7b34;
    r13 = DYCallSDK(imp_removeBlock, r7, @"collectionView:willDisplayCell:forItemAtIndexPath:", 1, r11);
    r14 = __Block_object_dispose(&local_0x40, 8, 1, r11);

label_0x1c7b3c: ;
    return v0;
    goto label_0x1c7b48;
    r15 = __Block_object_dispose(&local_0x40, 8);
    r16 = __Unwind_Resume(v0, 8);

label_0x1c7b30: ;
label_0x1c7b34: ;
label_0x1c7b38: ;
label_0x1c7b48: ;
    return (DYVal)DYVal();
}

// [0x1c7b50..0x1c7c88] // Refs: NSString
DYVal hook_or_fn_0x1c7b50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x40;
    DYVal v0, v30;
    if (!arg1) goto label_0x1c7c74;
    r1 = hook_or_fn_0x1c7fe4(arg1, @selector(viewDidAppear:), v30, arg3);
    r2 = DYCallSDK(NSStringFromClass, r1, @selector(viewDidAppear:), v30, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|vda");
    r4 = DYMsg(arg0[0x20], @selector(containsObject:), r3);
    if ((r4 & 1)) goto label_0x1c7c70;
    r5 = DYCallSDK(class_getInstanceMethod, r1, @selector(viewDidAppear:), r3, arg3);
    if (!r5) goto label_0x1c7c70;
    r6 = DYCallSDK(method_getImplementation, r5, @selector(viewDidAppear:), r3, arg3);
    r7 = DYCallSDK(imp_implementationWithBlock, &local_0x10, @selector(viewDidAppear:), r3, arg3);
    r8 = hook_or_fn_0x1cb920(r1, @selector(viewDidAppear:), 0, 118);
    if (!r8) goto label_0x1c7c68;
    g_data_0x1c9a48 = r8;
    r9 = DYMsg(arg0[0x20], @selector(addObject:), r3);
    r10 = DYCallSDK(NSStringFromClass, r1, @selector(viewDidAppear:), r3, 118);
    r11 = hook_or_fn_0x1c7434(r1, @selector(viewDidAppear:), r3, 118);
    r12 = hook_or_fn_0x1c7490(r10, @"viewDidAppear:", 1, r11);
    goto label_0x1c7c6c;
    r13 = DYCallSDK(imp_removeBlock, r7, @"viewDidAppear:", 1, r11);
    r14 = __Block_object_dispose(&local_0x40, 8, 1, r11);

label_0x1c7c74: ;
    return v0;
    goto label_0x1c7c80;
    r15 = __Block_object_dispose(&local_0x40, 8);
    r16 = __Unwind_Resume(v0, 8);

label_0x1c7c68: ;
label_0x1c7c6c: ;
label_0x1c7c70: ;
label_0x1c7c80: ;
    return (DYVal)DYVal();
}

// [0x1c7c88..0x1c7dcc] // Refs: NSString
DYVal hook_or_fn_0x1c7c88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x40;
    DYVal v0, v30;
    if (!arg1) goto label_0x1c7db8;
    r1 = hook_or_fn_0x1c7fe4(arg1, @selector(layoutSubviews), v30, arg3);
    r2 = DYCallSDK(NSStringFromClass, r1, @selector(layoutSubviews), v30, arg3);
    r3 = DYMsg(r2, @selector(hasPrefix:), @"AWEIM");
    if ((r3 & 1)) goto label_0x1c7cdc;
    r4 = DYMsg(r2, @selector(hasPrefix:), @"IESIM");
    if (!r4) goto label_0x1c7db4;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|layout");
    r6 = DYMsg(arg0[0x20], @selector(containsObject:), r5);
    if ((r6 & 1)) goto label_0x1c7db0;
    r7 = DYCallSDK(class_getInstanceMethod, r1, @selector(layoutSubviews), r5, arg3);
    if (!r7) goto label_0x1c7db0;
    r8 = DYCallSDK(method_getImplementation, r7, @selector(layoutSubviews), r5, arg3);
    r9 = DYCallSDK(imp_implementationWithBlock, &local_0x10, @selector(layoutSubviews), r5, arg3);
    r10 = hook_or_fn_0x1cb920(r1, @selector(layoutSubviews), 0, 118);
    if (!r10) goto label_0x1c7da8;
    g_data_0x1c80f0 = r10;
    r11 = DYMsg(arg0[0x20], @selector(addObject:), r5);
    r12 = hook_or_fn_0x1c7434(r1, @selector(layoutSubviews), r5, 118);
    r13 = hook_or_fn_0x1c7490(r2, @"layoutSubviews", 1, r12);
    goto label_0x1c7dac;
    r14 = DYCallSDK(imp_removeBlock, r9, @"layoutSubviews", 1, r12);
    r15 = __Block_object_dispose(&local_0x40, 8, 1, r12);

label_0x1c7db8: ;
    return v0;
    goto label_0x1c7dc4;
    r16 = __Block_object_dispose(&local_0x40, 8);
    r17 = __Unwind_Resume(v0, 8);

label_0x1c7cdc: ;
label_0x1c7da8: ;
label_0x1c7dac: ;
label_0x1c7db0: ;
label_0x1c7db4: ;
label_0x1c7dc4: ;
    return (DYVal)DYVal();
}

// [0x1c7dcc..0x1c7f54] // Refs: NSMutableArray, UICollectionViewCell, UITableViewCell
DYVal hook_or_fn_0x1c7dcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x4c;
    DYVal v0, v30;
    r1 = DYCallSDK(objc_copyClassList, &local_0x4c, v30, arg2, arg3);
    if (!r1) goto label_0x1c7f4c;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x1c7e34: ;
    if (0 >= 0) goto label_0x1c7ef4;
    r3 = DYMsg(r2, @selector(count));
    if (r3 >= 8) goto label_0x1c7ef4;
    r4 = DYCallSDK(class_getName, r1[0]);
    if (!r4) goto label_0x1c7eec;
    r5 = DYCallSDK(strncmp, r4, "AWEIM", 5);
    if (!r5) goto label_0x1c7e80;
    r6 = DYCallSDK(strncmp, r4, "IESIM", 5);
    if (r6) goto label_0x1c7eec;
    r7 = DYCallSDK(strstr, r4, "Cell", 5);
    if (!r7) goto label_0x1c7eec;
    r8 = DYCallSDK(strstr, r4, "Message", 5);
    if (r8) goto label_0x1c7eb4;
    r9 = DYCallSDK(strstr, r4, "ReusableCommon", 5);
    if (!r9) goto label_0x1c7eec;

label_0x1c7eb4: ;

label_0x1c7eb8: ;
    r10 = DYCallSDK(class_getSuperclass, r1[0]);
    if (!r10) goto label_0x1c7eec;
    r11 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    if (r10 == r11) goto label_0x1c7ee4;
    r12 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    if (r10 != r12) goto label_0x1c7eb8;

label_0x1c7ee4: ;
    r13 = DYMsg(r2, @selector(addObject:), r1[0]);

label_0x1c7eec: ;
    goto label_0x1c7e34;
    r14 = DYCallSDK(free, r1);
    r15 = DYMsg(r2, @selector(count));
    if (!r15) goto label_0x1c7f48;
    r16 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10);

label_0x1c7f4c: ;
    return v0;

label_0x1c7e80: ;
label_0x1c7ef4: ;
label_0x1c7f48: ;
    return (DYVal)DYVal();
}

// [0x1c7f54..0x1c7fe4]
DYVal hook_or_fn_0x1c7f54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x1c7fcc;

label_0x1c7f80: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1c7f90;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x1c7f90: ;
    if (0 > 5) goto label_0x1c7fcc;
    r3 = DYMsg(arg0[0x28], @selector(count));
    return (arg0[0x30][0x10])(arg0[0x30], v8[0]);
    r4 = DYMsg(arg0[0x28], @selector(count));
    if ((0 + 1) < r1) goto label_0x1c7f84;
    r5 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x1c7f80;
    if (stack_chk_guard != arg0[0x30][0x10]) goto label_0x1c7fe0;
    return arg0[0x20];

label_0x1c7fe0: ;

label_0x1c7f84: ;
label_0x1c7fcc: ;
    return (DYVal)DYVal();
}

// [0x1c7fe4..0x1c80d8]
DYVal hook_or_fn_0x1c7fe4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0xc;
    if (!arg0) goto label_0x1c80ac;

label_0x1c8024: ;
    r1 = DYCallSDK(NSStringFromClass, arg0);
    r2 = DYMsg(r1, @selector(hasPrefix:), @"TIMX");
    if ((r2 & 1)) goto label_0x1c8064;
    r3 = DYMsg(r1, @selector(hasPrefix:), @"TIMO");
    if ((r3 & 1)) goto label_0x1c8064;
    r4 = DYMsg(r1, @selector(hasPrefix:), @"AWEIM");
    if ((r4 & 1)) goto label_0x1c8064;
    r5 = DYMsg(r1, @selector(hasPrefix:), @"IESIM");
    if (!(r5 & 1)) goto label_0x1c80d0;
    r6 = DYCallSDK(class_copyMethodList, arg0, &local_0xc, @"IESIM");

label_0x1c8078: ;
    if (0 >= 0) goto label_0x1c809c;
    r7 = DYCallSDK(method_getName, r6[0]);
    if (r7 != arg1) goto label_0x1c8078;
    goto label_0x1c80b4;
    r8 = DYCallSDK(free, r6);
    r9 = DYCallSDK(class_getSuperclass, arg0);
    if (r9) goto label_0x1c8024;
    goto label_0x1c80c4;
    r10 = DYCallSDK(free, r6);

label_0x1c80c4: ;
    return r9;
    goto label_0x1c80ac;

label_0x1c8064: ;
label_0x1c809c: ;
label_0x1c80ac: ;
label_0x1c80b4: ;
label_0x1c80d0: ;
    return (DYVal)DYVal();
}

// [0x1c80d8..0x1c8104]
DYVal hook_or_fn_0x1c80d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1c80f4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x1c8104(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x1c80f4: ;
    return (DYVal)DYVal();
}

// [0x1c8104..0x1c8d50] // Refs: DAIConfig, DAITheme, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x1c8104(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145;
    DYVal local_0x168, local_0x50, local_0x9c, local_0xa0, local_0xe8;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x1c8cf0;
    if ((g_data_0x88be1a & 1)) goto label_0x1c8cf0;
    r1 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x1c8158;
    r3 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1c8cf0;
    r5 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x1c8174;
    r7 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7, arg2, arg3);
    if (!(r8 & 1)) goto label_0x1c818c;

label_0x1c8174: ;
    r9 = DYMsg(arg0, @selector(contentView));
    goto label_0x1c8190;

label_0x1c818c: ;

label_0x1c8190: ;
    r10 = DYMsg(0, @selector(viewWithTag:), 0xe7a37);
    if (!r10) goto label_0x1c81bc;
    goto label_0x1c81d8;

label_0x1c81bc: ;
    r11 = DYMsg(arg0, @selector(viewWithTag:), 0xe7a37);
    r12 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r13 = DYMsg(r12, @selector(recallGuardEnabled));
    if (!(r13 & 1)) goto label_0x1c8668;
    r14 = hook_or_fn_0x1c8d50(arg0, 0xe7a37);
    if (!(r14 & 1)) goto label_0x1c8678;
    if (g_data_0x88d778 != -1) goto label_0x1c8d14;
    r15 = DYMsg(arg0, @selector(class));
    r16 = DYCallSDK(NSStringFromClass, r15, 0xe7a37);
    g_data_0x88d718 = r16;
    r17 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r18 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), 0x8012d0);
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), arg0);
    r20 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithObject:), r19);
    r21 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r22 = DYMsg(r17, @selector(count));
    if (r19 >= 27) goto label_0x1c868c;
    r23 = DYMsg(r17, @selector(objectAtIndexedSubscript:), r19);
    r24 = DYMsg(r18, @selector(objectAtIndexedSubscript:), r19);
    r25 = DYMsg(r24, @selector(integerValue));
    r26 = DYCallSDK(objc_getAssociatedObject, r23, 0x5c2819, r19);
    r27 = DYMsg(r26, @selector(boolValue));
    if ((r27 & 1)) goto label_0x1c8724;
    r28 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"ptr:%p");
    r29 = DYMsg(r28, @selector(addObject:), r28);
    r30 = DYMsg(r29, @selector(count));
    r31 = hook_or_fn_0x1c8db8(r23, 0x5c2819, r28);
    r32 = hook_or_fn_0x1c8f30(r31, 0x5c2819, r28);
    if (r32) goto label_0x1c8720;
    if (r25 > 2) goto label_0x1c843c;
    r33 = DYMsg(g_data_0x88d770, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x168, 16);
    if (!r33) goto label_0x1c8434;

label_0x1c8388: ;

label_0x1c838c: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x1c839c;
    r34 = DYCallSDK(objc_enumerationMutation, g_data_0x88d770);

label_0x1c839c: ;
    r35 = hook_or_fn_0x1c8fc8(r23, v8[0]);
    r36 = hook_or_fn_0x1c9030(r35, v8[0]);
    if (!r36) goto label_0x1c8414;
    r37 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), r35);
    r38 = DYMsg(r20, @selector(containsObject:), r37);
    if ((r38 & 1)) goto label_0x1c8410;
    r39 = DYMsg(r20, @selector(addObject:), r37);
    r40 = DYMsg(r17, @selector(addObject:), r35);
    r41 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r25 + 1));
    r42 = DYMsg(r18, @selector(addObject:), r41);
    if ((0 + 1) < r33) goto label_0x1c838c;
    r43 = DYMsg(g_data_0x88d770, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x168, 16);
    if (r43) goto label_0x1c8388;
    if (!r25) goto label_0x1c844c;
    goto label_0x1c82b8;
    r44 = DYMsg(r23, @selector(class));
    if (!r44) goto label_0x1c843c;

label_0x1c8458: ;
    if (0 > 3) goto label_0x1c843c;
    r45 = DYCallSDK(NSStringFromClass, r44);
    r46 = DYMsg(r45, @selector(hasPrefix:), @"AWEIM");
    if ((r46 & 1)) goto label_0x1c84a4;
    r47 = DYMsg(r45, @selector(hasPrefix:), @"IESIM");
    if ((r47 & 1)) goto label_0x1c84a4;
    r48 = DYMsg(r45, @selector(hasPrefix:), @"TIM");
    if (!(r48 & 1)) goto label_0x1c8660;

label_0x1c84a4: ;
    r49 = DYCallSDK(class_copyIvarList, r44, &local_0x9c);

label_0x1c84bc: ;
    if (0 >= 0) goto label_0x1c8648;
    r50 = DYCallSDK(ivar_getTypeEncoding, r49[0]);
    if (!r50) goto label_0x1c8640;
    if ((*DYVal(r50)) != 64) goto label_0x1c8640;
    r51 = DYCallSDK(ivar_getName, r49[0]);
    if (!r51) goto label_0x1c8640;
    r52 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), r51);
    r53 = DYMsg(r52, @selector(lowercaseString));
    r54 = DYMsg(r53, @selector(containsString:), @"msg");
    if ((r54 & 1)) goto label_0x1c85d8;
    r55 = DYMsg(r53, @selector(containsString:), @"message");
    if ((r55 & 1)) goto label_0x1c85d8;
    r56 = DYMsg(r53, @selector(containsString:), @"model");
    if ((r56 & 1)) goto label_0x1c85d8;
    r57 = DYMsg(r53, @selector(containsString:), @"prop");
    if ((r57 & 1)) goto label_0x1c85d8;
    r58 = DYMsg(r53, @selector(containsString:), @"presenter");
    if ((r58 & 1)) goto label_0x1c85d8;
    r59 = DYMsg(r53, @selector(containsString:), @"vm");
    if ((r59 & 1)) goto label_0x1c85d8;
    r60 = DYMsg(r53, @selector(containsString:), @"ctx");
    if ((r60 & 1)) goto label_0x1c85d8;
    r61 = DYMsg(r53, @selector(containsString:), @"context");
    if ((r61 & 1)) goto label_0x1c85d8;
    r62 = DYMsg(r53, @selector(containsString:), @"item");
    if ((r62 & 1)) goto label_0x1c85d8;
    r63 = DYMsg(r53, @selector(containsString:), @"data");
    if (!r63) goto label_0x1c863c;

label_0x1c85d8: ;
    r64 = DYCallSDK(object_getIvar, r23, r49[0]);
    r65 = hook_or_fn_0x1c9030(r64, r49[0]);
    if (!r65) goto label_0x1c8638;
    r66 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), r64);
    r67 = DYMsg(r20, @selector(containsObject:), r66);
    if ((r67 & 1)) goto label_0x1c8634;
    r68 = DYMsg(r20, @selector(addObject:), r66);
    r69 = DYMsg(r17, @selector(addObject:), r64);
    r70 = DYMsg(r18, @selector(addObject:), @(9007199261256542));

label_0x1c8640: ;
    goto label_0x1c84bc;
    r71 = DYCallSDK(free, r49);
    r72 = DYCallSDK(class_getSuperclass, r44);
    if (!r72) goto label_0x1c843c;
    goto label_0x1c8458;
    goto label_0x1c843c;

label_0x1c8668: ;
    if (!r11) goto label_0x1c8ce4;
    r73 = DYMsg(r11, @selector(setHidden:), 1);
    goto label_0x1c8ce4;

label_0x1c867c: ;
    if (!r11) goto label_0x1c8ce4;
    r74 = DYMsg(r11, @selector(setHidden:), 1);
    goto label_0x1c8ce0;
    r75 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xe8, 16);
    if (!r75) goto label_0x1c86f0;

label_0x1c86b4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1c86c4;
    r76 = DYCallSDK(objc_enumerationMutation);
    r77 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @"ptr:");
    if (!r77) goto label_0x1c89a0;
    if ((0 + 1) < r75) goto label_0x1c86b8;
    r78 = DYMsg(r77, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xe8, 16);
    if (r78) goto label_0x1c86b4;
    r79 = hook_or_fn_0x1c9158(arg0, 0, &local_0x50, &local_0xe8);
    if (!(r79 & 1)) goto label_0x1c867c;
    goto label_0x1c873c;

label_0x1c873c: ;
    r80 = DYMsg(((0 == 0) ? DYVal(arg0 ) : DYVal(0)), @selector(bounds));
    r81 = DYCallSDK(CGRectGetWidth, r80);
    if (d0 > 20) goto label_0x1c8770;
    r82 = DYMsg(((0 == 0) ? DYVal(arg0 ) : DYVal(0)), @selector(bounds));
    r83 = DYCallSDK(CGRectGetHeight, r82);
    if (d0 <= 12) goto label_0x1c89bc;
    r84 = DYMsg(arg0, @selector(bounds));
    r85 = DYMsg(arg0, @selector(bounds));
    if (d8 > 40) goto label_0x1c8cdc;
    g_data_0x88be1a = 1;
    r86 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r87 = DYCallSDK(objc_opt_isKindOfClass, r11, r86);
    if (((d8 != 40) ? DYVal(r11 ) : DYVal(0))) goto label_0x1c8938;
    r88 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r89 = DYMsg(r88, @selector(setTag:), 0xe7a37);
    r90 = DYMsg(r88, @selector(setText:), @"已防撤回");
    r91 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"已防撤回", v3);
    r92 = DYMsg(r88, @selector(setFont:), r91);
    r93 = DYMsg(objc_getClass("DAITheme"), @selector(amberAccent));
    r94 = DYMsg(r88, @selector(setTextColor:), r93);
    r95 = DYMsg(objc_getClass("DAITheme"), @selector(toastBg));
    r96 = DYMsg(r88, @selector(setBackgroundColor:), r95);
    r97 = DYMsg(r88, @selector(setTextAlignment:), 1);
    r98 = DYMsg(r88, @selector(setUserInteractionEnabled:), 0);
    r99 = DYMsg(r88, @selector(layer));
    r100 = DYMsg(r99, @selector(setCornerRadius:), 9);
    r101 = DYMsg(r88, @selector(layer));
    r102 = DYMsg(r101, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r103 = DYMsg(r88, @selector(layer));
    r104 = DYMsg(r103, @selector(setMasksToBounds:), 1);
    r105 = DYMsg(r88, @selector(layer));
    r106 = DYMsg(r105, @selector(setBorderWidth:), 0.8);
    r107 = DYMsg(objc_getClass("DAITheme"), @selector(amberAccent));
    r108 = DYMsg(r107, @selector(colorWithAlphaComponent:), 1);
    r109 = DYMsg(r108, @selector(CGColor));
    r110 = DYMsg(r88, @selector(layer));
    r111 = DYMsg(r110, @selector(setBorderColor:), r109);
    g_data_0x88d768 = (g_data_0x88d768 + 1);

label_0x1c8938: ;
    r112 = DYMsg(r88, @selector(superview));
    if (((r112 == arg0) & 1)) goto label_0x1c8960;
    r113 = DYMsg(r88, @selector(removeFromSuperview));
    r114 = DYMsg(arg0, @selector(addSubview:), r88);
    r115 = DYMsg(r88, @selector(setHidden:), 0);
    r116 = DYMsg(arg0, @selector(bounds));
    r117 = DYMsg(arg0, @selector(bounds));
    if (d10 <= 40) goto label_0x1c8a24;
    goto label_0x1c8b30;
    goto label_0x1c867c;

label_0x1c89bc: ;
    if (!0) goto label_0x1c8778;
    r118 = DYMsg(arg0, @selector(subviews));
    r119 = DYMsg(r118, @selector(lastObject));
    if (r119 == 0) goto label_0x1c8d08;
    r120 = DYMsg(0, @selector(transform));
    r121 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x168);
    if (!r121) goto label_0x1c8778;
    goto label_0x1c8774;

label_0x1c8a24: ;
    g_data_0x740800 = &local_0x168;
    r122 = (DYVal(&local_0x168[0x10]))(&local_0x168, arg0, 0);
    *(&local_0x168[0x10] + 0x28) = 0;
    r123 = __Block_object_dispose(&local_0xa0, 8, 0);
    r124 = __Block_object_dispose(&local_0x50, 8, 0);
    r125 = __Block_object_dispose(&local_0xe8, 8, 0);
    r126 = DYCallSDK(CGRectIsNull, arg0, 8, 0);
    if ((r126 & 1)) goto label_0x1c8c30;
    if (d11 < 20) goto label_0x1c8c30;
    r127 = DYCallSDK(CGRectGetMaxX, r126, 8, 0);
    if ((d8 - ((d9 + -18) + -4)) >= 66) goto label_0x1c8bdc;
    r128 = DYCallSDK(CGRectGetMinX, r127, 8, 0);
    if ((d8 - ((d9 + -18) + -4)) >= 66) goto label_0x1c8bfc;
    r129 = DYCallSDK(CGRectGetMaxX, r128, 8, 0);
    r130 = DYCallSDK(CGRectGetMaxY, r129, 8, 0);
    goto label_0x1c8c2c;
    r131 = DYCallSDK(CGRectGetMaxX, r130, 8, 0);
    r132 = DYCallSDK(CGRectGetMaxY, r131, 8, 0);
    goto label_0x1c8c20;
    r133 = DYCallSDK(CGRectGetMinX, r132, 8, 0);
    r134 = DYCallSDK(CGRectGetMaxY, r133, 8, 0);

label_0x1c8c20: ;

label_0x1c8c2c: ;

label_0x1c8c30: ;
    r135 = DYMsg(r88, @selector(frame));
    if (d0 > 0.5) goto label_0x1c8cb8;
    r136 = DYMsg(r88, @selector(frame));
    if (d0 > 0.5) goto label_0x1c8cb8;
    r137 = DYMsg(r88, @selector(frame));
    if ((d2 + -56) > 0.5) goto label_0x1c8cb8;
    r138 = DYMsg(r88, @selector(frame));
    if ((d3 + -18) <= 0.5) goto label_0x1c8cc8;
    r139 = DYMsg(r88, @selector(setFrame:), CGRectMake((d3 + -18), 0.5, 56, 18));
    r140 = DYMsg(arg0, @selector(bringSubviewToFront:), r88);
    g_data_0x88be1a = 0;

label_0x1c8ce0: ;
    if (stack_chk_guard != v8) goto label_0x1c8d2c;
    return arg0;
    goto label_0x1c8774;

label_0x1c8d14: ;
    r141 = DYCallSDK(dispatch_once, 0x88d778, __global_block_0x1c99cc);
    goto label_0x1c821c;

label_0x1c8d2c: ;
    r142 = __Block_object_dispose(&local_0xa0, 8);
    r143 = __Block_object_dispose(&local_0x50, 8);
    r144 = __Block_object_dispose(&local_0xe8, 8);
    goto label_0x1c8d4c;
    r145 = __Unwind_Resume(r144, 8);

label_0x1c8158: ;
label_0x1c81d8: ;
label_0x1c821c: ;
label_0x1c82b8: ;
label_0x1c8410: ;
label_0x1c8414: ;
label_0x1c8434: ;
label_0x1c843c: ;
label_0x1c844c: ;
label_0x1c8634: ;
label_0x1c8638: ;
label_0x1c863c: ;
label_0x1c8648: ;
label_0x1c8660: ;
label_0x1c8678: ;
label_0x1c868c: ;
label_0x1c86b8: ;
label_0x1c86c4: ;
label_0x1c86f0: ;
label_0x1c8720: ;
label_0x1c8724: ;
label_0x1c8770: ;
label_0x1c8774: ;
label_0x1c8778: ;
label_0x1c8960: ;
label_0x1c89a0: ;
label_0x1c8b30: ;
label_0x1c8bdc: ;
label_0x1c8bfc: ;
label_0x1c8cb8: ;
label_0x1c8cc8: ;
label_0x1c8cdc: ;
label_0x1c8ce4: ;
label_0x1c8cf0: ;
label_0x1c8d08: ;
label_0x1c8d4c: ;
    return (DYVal)DYVal();
}

// [0x1c8d50..0x1c8db8]
DYVal hook_or_fn_0x1c8d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x30, local_0x8;
    r1 = hook_or_fn_0x1c615c(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(dispatch_sync, g_data_0x88d6f0, &local_0x8, arg2, arg3);
    r3 = __Block_object_dispose(&local_0x30, 8, arg2, arg3);
    return &local_0x30[0x18];
}

// [0x1c8db8..0x1c8f30] // Refs: NSString
DYVal hook_or_fn_0x1c8db8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x1c8efc;
    if (!arg1) goto label_0x1c8efc;
    if (g_data_0x88d760 != -1) goto label_0x1c8f14;
    r1 = DYMsg(g_data_0x88d758, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r1) goto label_0x1c8ef8;

label_0x1c8e14: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x1c8e24;
    r2 = DYCallSDK(objc_enumerationMutation, g_data_0x88d758);

label_0x1c8e24: ;
    r3 = hook_or_fn_0x1c8fc8(arg0, v8[0]);
    r4 = hook_or_fn_0x1c994c(r3, v8[0]);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1c8ee0;
    r6 = DYMsg(r4, @selector(isEqualToString:), @"0");
    if ((r6 & 1)) goto label_0x1c8ee0;
    r7 = hook_or_fn_0x1c672c(r4, arg1, @"0");
    r8 = DYMsg(v8[0], @selector(isEqualToString:), @"serverMessageID");
    if ((r8 & 1)) goto label_0x1c8ec0;
    r9 = DYMsg(v8[0], @selector(isEqualToString:), @"identifier");
    if ((r9 & 1)) goto label_0x1c8ec0;
    r10 = DYMsg(v8[0], @selector(isEqualToString:), @"messageID");
    if (!r10) goto label_0x1c8ee0;
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"m:%@");
    r12 = DYMsg(arg1, @selector(addObject:), r11);
    if ((0 + 1) < r1) goto label_0x1c8e18;
    r13 = DYMsg(g_data_0x88d758, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x1c8e14;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1c8f2c;
    return arg0;

label_0x1c8f14: ;
    r14 = DYCallSDK(dispatch_once, 0x88d760, __global_block_0x1c99b4);
    goto label_0x1c8dec;

label_0x1c8f2c: ;

label_0x1c8dec: ;
label_0x1c8e18: ;
label_0x1c8ec0: ;
label_0x1c8ee0: ;
label_0x1c8ef8: ;
label_0x1c8efc: ;
    return (DYVal)DYVal();
}

// [0x1c8f30..0x1c8fc8]
DYVal hook_or_fn_0x1c8f30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x30;
    r1 = DYMsg(arg0, @selector(count));
    if (!r1) goto label_0x1c8fb4;
    r2 = hook_or_fn_0x1c615c(r1, arg1, arg2, arg3);
    r3 = DYCallSDK(dispatch_sync, g_data_0x88d6f0, &local_0x0, arg2, arg3);
    r4 = __Block_object_dispose(&local_0x30, 8, arg2, arg3);
    goto label_0x1c8fb8;

label_0x1c8fb4: ;
    return arg0;

label_0x1c8fb8: ;
    return (DYVal)DYVal();
}

// [0x1c8fc8..0x1c9030]
DYVal hook_or_fn_0x1c8fc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x1c9018;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1c9018;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1c9018;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1c901c;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x1c9018: ;
    return 0;

label_0x1c901c: ;
    return (DYVal)DYVal();
}

// [0x1c9030..0x1c9158] // Refs: CALayer, NSArray, NSData, NSDate
DYVal hook_or_fn_0x1c9030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    if (!arg0) goto label_0x1c912c;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x1c912c;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x1c912c;
    r5 = DYMsg(objc_getClass("NSData"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x1c912c;
    r7 = DYMsg(objc_getClass("NSDate"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7, arg2, arg3);
    if ((r8 & 1)) goto label_0x1c912c;
    r9 = DYMsg(objc_getClass("NSValue"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9, arg2, arg3);
    if ((r10 & 1)) goto label_0x1c912c;
    r11 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg0, r11, arg2, arg3);
    if ((r12 & 1)) goto label_0x1c912c;
    r13 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, arg0, r13, arg2, arg3);
    if ((r14 & 1)) goto label_0x1c912c;
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, arg0, r15, arg2, arg3);
    if ((r16 & 1)) goto label_0x1c912c;
    r17 = DYMsg(objc_getClass("NSSet"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, arg0, r17, arg2, arg3);
    if ((r18 & 1)) goto label_0x1c912c;
    r19 = DYMsg(objc_getClass("UIResponder"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, arg0, r19, arg2, arg3);
    if ((r20 & 1)) goto label_0x1c912c;
    r21 = DYMsg(objc_getClass("CALayer"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, arg0, r21, arg2, arg3);
    if ((r22 & 1)) goto label_0x1c912c;
    r23 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, arg0, r23, arg2, arg3);
    if ((r24 & 1)) goto label_0x1c912c;
    r25 = DYMsg(objc_getClass("UIFont"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, arg0, r25, arg2, arg3);
    if (!(r26 & 1)) goto label_0x1c9140;

label_0x1c912c: ;
    return arg0;

label_0x1c9140: ;
    r27 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, arg0, r27);
    goto label_0x1c9130;

label_0x1c9130: ;
    return (DYVal)DYVal();
}

// [0x1c9158..0x1c93ec] // Refs: NSAttributedString, NSCharacterSet, NSString, UILabel
DYVal hook_or_fn_0x1c9158(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x48, local_0x78, local_0x98;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x1c91b0;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x1c91b0;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x1c91b0;
    r3 = DYMsg(arg0, @selector(tag));
    if (r3 <= 0xe7a37) goto label_0x1c91dc;

label_0x1c91b0: ;
    if (stack_chk_guard != v8) goto label_0x1c93e8;
    return 0;
    r4 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if ((r5 & 1)) goto label_0x1c91f4;
    r6 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x1c92c8;

label_0x1c91f4: ;
    r8 = DYMsg(arg0, @selector(text));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x1c9314;
    r10 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r11 = DYMsg(r8, @selector(stringByTrimmingCharactersInSet:), r10);
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x1c9310;
    r13 = DYMsg(r11, @selector(length));
    if (!r13) goto label_0x1c930c;
    r14 = hook_or_fn_0x1c615c(r13, r10);
    r15 = DYCallSDK(dispatch_sync, g_data_0x88d6f0, &local_0x48, r10);
    r16 = __Block_object_dispose(&local_0x78, 8, r10);
    if (!(&local_0x78[0x18] & 1)) goto label_0x1c9310;

label_0x1c92c0: ;
    goto label_0x1c9370;

label_0x1c92c8: ;
    r17 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(text));
    if (!(r17 & 1)) goto label_0x1c937c;
    r18 = hook_or_fn_0x1c8fc8(arg0, @"text");
    r19 = DYMsg(objc_getClass("NSString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19);
    if (!(r20 & 1)) goto label_0x1c93d4;
    goto label_0x1c93d8;
    r21 = DYMsg(arg0, @selector(subviews));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x98, 16);
    if (!r22) goto label_0x1c936c;

label_0x1c9338: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1c9348;
    r23 = DYCallSDK(objc_enumerationMutation, r21);
    r24 = hook_or_fn_0x1c9158((*DYVal(v8))[0], (1 + 1));
    if ((r24 & 1)) goto label_0x1c92c0;
    if ((0 + 1) < r22) goto label_0x1c933c;
    r25 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x98, 16);
    if (r25) goto label_0x1c9338;

label_0x1c936c: ;
    goto label_0x1c91b4;

label_0x1c937c: ;
    r26 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(attributedText));
    if (!(r26 & 1)) goto label_0x1c93e0;
    r27 = hook_or_fn_0x1c8fc8(arg0, @"attributedText");
    r28 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x1c93d4;
    r30 = DYMsg(r27, @selector(string));
    goto label_0x1c93d8;

label_0x1c93d4: ;
    goto label_0x1c9208;

label_0x1c93e0: ;
    goto label_0x1c9208;

label_0x1c93e8: ;

label_0x1c91b4: ;
label_0x1c91dc: ;
label_0x1c9208: ;
label_0x1c930c: ;
label_0x1c9310: ;
label_0x1c9314: ;
label_0x1c933c: ;
label_0x1c9348: ;
label_0x1c9370: ;
label_0x1c93d8: ;
    return (DYVal)DYVal();
}

// [0x1c93ec..0x1c9408]
DYVal hook_or_fn_0x1c93ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    return arg1[0x28];
}

// [0x1c9408..0x1c940c]
DYVal hook_or_fn_0x1c9408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x1c940c..0x1c984c] // Refs: UIColor, UILabel, UITextView
DYVal hook_or_fn_0x1c940c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v3, v8, w8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d15 = 0.0;
    if (!arg1) goto label_0x1c9834;
    r1 = DYMsg(arg1, @selector(isHidden));
    if ((r1 & 1)) goto label_0x1c9834;
    r2 = DYMsg(arg1, @selector(alpha));
    if (d0 > 0.05) goto label_0x1c9834;
    r3 = DYMsg(arg1, @selector(tag));
    if (arg2 == 5) goto label_0x1c9834;
    r4 = DYMsg(arg1, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r5) goto label_0x1c982c;

label_0x1c94b4: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x1c94c4;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x1c94c4: ;
    r7 = DYMsg(v8[0], @selector(isHidden));
    if ((r7 & 1)) goto label_0x1c9624;
    r8 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d12) goto label_0x1c9624;
    r9 = DYMsg(v8[0], @selector(tag));
    if (r9 == 0xe7a37) goto label_0x1c9624;
    r10 = DYMsg(v8[0], @selector(bounds));
    r11 = DYMsg(v8[0], @selector(convertRect:toView:), arg0[0x20], v3);
    r12 = DYMsg(v8[0], @selector(class));
    r13 = DYCallSDK(NSStringFromClass, r12, arg0[0x20]);
    r14 = DYMsg(r13, @selector(lowercaseString));
    r15 = DYMsg(r14, @selector(containsString:), @"avatar");
    if ((r15 & 1)) goto label_0x1c95c4;
    r16 = DYMsg(r14, @selector(containsString:), @"head");
    if ((r16 & 1)) goto label_0x1c95c4;
    r17 = DYMsg(r14, @selector(containsString:), @"time");
    if ((r17 & 1)) goto label_0x1c95c4;
    r18 = DYMsg(r14, @selector(containsString:), @"date");
    if ((r18 & 1)) goto label_0x1c95c4;
    r19 = DYMsg(r14, @selector(containsString:), @"name");
    if ((r19 & 1)) goto label_0x1c95c4;
    r20 = DYMsg(r14, @selector(containsString:), @"nick");
    if ((r20 & 1)) goto label_0x1c95c4;
    r21 = DYMsg(r14, @selector(containsString:), @"badge");
    if ((r21 & 1)) goto label_0x1c95c4;
    r22 = DYMsg(r14, @selector(containsString:), @"status");
    if (!(r22 & 1)) goto label_0x1c9800;

label_0x1c95c4: ;
    if (!0) goto label_0x1c95fc;

label_0x1c95cc: ;
    if (d10 < d13) goto label_0x1c95fc;
    if (d10 hi (arg0[0x40] + -52)) goto label_0x1c95fc;
    if (d11 ls (arg0[0x48] + 2)) goto label_0x1c9630;

label_0x1c95fc: ;
    if (arg2 > 4) goto label_0x1c9620;
    if (!arg0[0x38][0x8][0x28]) goto label_0x1c9620;
    r23 = (arg0[0x38][0x8][0x28][0x10])(arg0[0x38][0x8][0x28], v8[0], (arg2 + 1));
    if ((0 + 1) < r5) goto label_0x1c94b8;
    goto label_0x1c981c;

label_0x1c9630: ;
    r24 = DYMsg(r14, @selector(containsString:), @"bubble");
    if (!(r24 & 1)) goto label_0x1c9650;
    goto label_0x1c96a8;

label_0x1c9650: ;
    r25 = DYMsg(r14, @selector(containsString:), @"text");
    if ((r25 & 1)) goto label_0x1c96a4;
    r26 = DYMsg(r14, @selector(containsString:), @"card");
    if ((r26 & 1)) goto label_0x1c96a4;
    r27 = DYMsg(r14, @selector(containsString:), @"media");
    if ((r27 & 1)) goto label_0x1c96a4;
    r28 = DYMsg(r14, @selector(containsString:), @"content");
    if (!r28) goto label_0x1c96a8;

label_0x1c96a4: ;

label_0x1c96a8: ;
    r29 = DYMsg(v8[0], @selector(layer));
    r30 = DYMsg(r29, @selector(cornerRadius));
    if (d0 >= 6) goto label_0x1c96cc;
    goto label_0x1c974c;

label_0x1c96cc: ;
    r31 = DYMsg(v8[0], @selector(backgroundColor));
    if (!r31) goto label_0x1c9724;
    r32 = DYMsg(v8[0], @selector(backgroundColor));
    r33 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x1c9728;

label_0x1c9724: ;
    r34 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r34);
    if ((r35 & 1)) goto label_0x1c9764;
    r36 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r36);
    if (!(r37 & 1)) goto label_0x1c976c;

label_0x1c9764: ;

label_0x1c976c: ;
    if (d0 <= 4) goto label_0x1c978c;
    goto label_0x1c97b4;
    r38 = DYCallSDK(CGRectGetMinX);
    if (46 > 20) goto label_0x1c95fc;
    r39 = DYCallSDK(CGRectGetMaxX, r38);

label_0x1c97b4: ;
    if (d15 <= 0.0) goto label_0x1c95fc;
    if (!w8) goto label_0x1c95fc;
    if ((((d10 * d11) / 400) + d15) <= arg0[0x28][0x8][0x18]) goto label_0x1c95fc;
    *(arg0[0x28][0x8] + 0x18) = (((d10 * d11) / 400) + d15);
    goto label_0x1c95fc;

label_0x1c9800: ;
    r40 = DYMsg(r14, @selector(containsString:), @"check");
    if (w8) goto label_0x1c95cc;
    goto label_0x1c95fc;
    r41 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r41) goto label_0x1c94b4;
    if (stack_chk_guard != v8) goto label_0x1c9848;
    return arg1;

label_0x1c9848: ;

label_0x1c94b8: ;
label_0x1c9620: ;
label_0x1c9624: ;
label_0x1c9728: ;
label_0x1c974c: ;
label_0x1c978c: ;
label_0x1c981c: ;
label_0x1c982c: ;
label_0x1c9834: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAIRecallGuard

@implementation DAIRecallGuard

// [0x1c6b50..0x1c7158]
+ (void)installIfEnabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x0, local_0x108, local_0x130, local_0x160, local_0x30, local_0x70, local_0xb8, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(recallGuardEnabled));
    if (!r2) goto label_0x1c7140;
    if ((g_data_0x88be18 & 1)) goto label_0x1c7140;
    g_data_0x88be18 = 1;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88d6e8 = r3;
    r4 = hook_or_fn_0x1c615c(g_data_0x88d6e8);
    if (!DYCallSDK(NSClassFromString, @"TIMXOMessage")) goto label_0x1c6e64;
    r5 = DYCallSDK(NSSelectorFromString, @"setContent:");
    r6 = hook_or_fn_0x1c738c(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r5, 118, "@");
    r7 = DYCallSDK(NSStringFromClass, ((0 == 0) ? DYCallSDK(NSClassFromString, @"TIMXOMessage") : 0), r5, 118, "@");
    r8 = hook_or_fn_0x1c7434(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r5, 118, "@");
    r9 = hook_or_fn_0x1c7490(r7, @"setContent:", r6, r8);
    r10 = DYCallSDK(NSSelectorFromString, @"content", @"setContent:", r6, r8);
    r11 = hook_or_fn_0x1c738c(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r10, 64, "");
    r12 = DYCallSDK(NSStringFromClass, ((0 == 0) ? DYCallSDK(NSClassFromString, @"TIMXOMessage") : 0), r10, 64, "");
    r13 = hook_or_fn_0x1c7434(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r10, 64, "");
    r14 = hook_or_fn_0x1c7490(r12, @"content", r11, r13);
    r15 = DYCallSDK(NSSelectorFromString, @"setRecalled:", @"content", r11, r13);
    r16 = hook_or_fn_0x1c738c(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r15, 118, "B");
    r17 = DYCallSDK(NSStringFromClass, ((0 == 0) ? DYCallSDK(NSClassFromString, @"TIMXOMessage") : 0), r15, 118, "B");
    r18 = hook_or_fn_0x1c7434(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r15, 118, "B");
    r19 = hook_or_fn_0x1c7490(r17, @"setRecalled:", r16, r18);
    r20 = DYCallSDK(NSSelectorFromString, @"recalled", @"setRecalled:", r16, r18);
    r21 = hook_or_fn_0x1c738c(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r20, 66, "");
    r22 = DYCallSDK(NSStringFromClass, ((0 == 0) ? DYCallSDK(NSClassFromString, @"TIMXOMessage") : 0), r20, 66, "");
    r23 = hook_or_fn_0x1c7434(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r20, 66, "");
    r24 = hook_or_fn_0x1c7490(r22, @"recalled", r21, r23);
    r25 = DYCallSDK(NSSelectorFromString, @"applyAttributesFromModel:", @"recalled", r21, r23);
    r26 = hook_or_fn_0x1c738c(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r25, 118, "@");
    r27 = DYCallSDK(NSStringFromClass, ((0 == 0) ? DYCallSDK(NSClassFromString, @"TIMXOMessage") : 0), r25, 118, "@");
    r28 = hook_or_fn_0x1c7434(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r25, 118, "@");
    r29 = hook_or_fn_0x1c7490(r27, @"applyAttributesFromModel:", r26, r28);
    r30 = DYCallSDK(NSSelectorFromString, @"applyAttributesFromModelV2:", @"applyAttributesFromModel:", r26, r28);
    r31 = hook_or_fn_0x1c738c(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r30, 118, "@");
    r32 = DYCallSDK(NSStringFromClass, ((0 == 0) ? DYCallSDK(NSClassFromString, @"TIMXOMessage") : 0), r30, 118, "@");
    r33 = hook_or_fn_0x1c7434(DYCallSDK(NSClassFromString, @"TIMXOMessage"), r30, 118, "@");
    r34 = hook_or_fn_0x1c7490(r32, @"applyAttributesFromModelV2:", r31, r33);
    goto label_0x1c6e84;

label_0x1c6e64: ;
    r35 = hook_or_fn_0x1c7490(@"TIMXOMessage", @"(class)", 0, @"未找到该类");

label_0x1c6e84: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageViewModel")) goto label_0x1c6f18;
    r36 = DYCallSDK(NSSelectorFromString, @"setupWithMessage:");
    r37 = hook_or_fn_0x1c738c(DYCallSDK(NSClassFromString, @"AWEIMMessageViewModel"), r36, 118, "@");
    r38 = DYCallSDK(NSStringFromClass, ((0 == 0) ? DYCallSDK(NSClassFromString, @"AWEIMMessageViewModel") : 0), r36, 118, "@");
    r39 = hook_or_fn_0x1c7434(DYCallSDK(NSClassFromString, @"AWEIMMessageViewModel"), r36, 118, "@");
    r40 = hook_or_fn_0x1c7490(r38, @"setupWithMessage:", r37, r39);
    r41 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r42 = DYMsg(@[@"AWEIMMessageListViewController", @"IESIMMessageListViewController", @"AWEIMMessageBaseViewController", @"AWEIMChatViewController", @"AWEIMMessageListComponent", @"AWEIMMessageListCollectionViewComponent"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xf0), 16);
    if (!r42) goto label_0x1c7050;

label_0x1c6ffc: ;

label_0x1c7000: ;
    if ((*DYVal(v8)) == g_data_0x1c7c88) goto label_0x1c7010;
    r43 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMMessageListViewController", @"IESIMMessageListViewController", @"AWEIMMessageBaseViewController", @"AWEIMChatViewController", @"AWEIMMessageListComponent", @"AWEIMMessageListCollectionViewComponent"]);

label_0x1c7010: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1c7038;
    (DYVal(&local_0x130[0x10]))(&local_0x130, DYCallSDK(NSClassFromString, v8[0]));
    return;
    (DYVal(&local_0x108[0x10]))(&local_0x108, DYCallSDK(NSClassFromString, v8[0]));
    return;
    (DYVal(&local_0xe0[0x10]))(&local_0xe0, DYCallSDK(NSClassFromString, v8[0]));
    return;
    if ((0 + 1) < r42) goto label_0x1c7000;
    r44 = DYMsg(@[@"AWEIMMessageListViewController", @"IESIMMessageListViewController", @"AWEIMMessageBaseViewController", @"AWEIMChatViewController", @"AWEIMMessageListComponent", @"AWEIMMessageListCollectionViewComponent"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xf0), 16);
    if (r44) goto label_0x1c6ffc;
    r45 = DYMsg(@[@"AWEIMMessageBaseTableViewCell", @"AWEIMMessageBaseCollectionViewCell", @"AWEIMReusableCommonCell", @"AWEIMBaseMessageTableViewCell", @"AWEIMMessageTableViewCell", @"AWEIMMessageCollectionViewCell", @"AWEIMUserMessageTableViewCell", @"AWEIMTextMessageTableViewCell", @"IESIMMessageBaseTableViewCell", @"IESIMMessageBaseCollectionViewCell"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x160, 16);
    if (!r45) goto label_0x1c70bc;

label_0x1c7078: ;
    if ((*DYVal(v8)) == (*&local_0xe0[0x10])) goto label_0x1c7088;
    r46 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMMessageBaseTableViewCell", @"AWEIMMessageBaseCollectionViewCell", @"AWEIMReusableCommonCell", @"AWEIMBaseMessageTableViewCell", @"AWEIMMessageTableViewCell", @"AWEIMMessageCollectionViewCell", @"AWEIMUserMessageTableViewCell", @"AWEIMTextMessageTableViewCell", @"IESIMMessageBaseTableViewCell", @"IESIMMessageBaseCollectionViewCell"]);

label_0x1c7088: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1c70a0;
    r47 = (DYVal(&local_0xb8[0x10]))(&local_0xb8, DYCallSDK(NSClassFromString, v8[0]));
    if ((0 + 1) < r45) goto label_0x1c707c;
    r48 = DYMsg(@[@"AWEIMMessageBaseTableViewCell", @"AWEIMMessageBaseCollectionViewCell", @"AWEIMReusableCommonCell", @"AWEIMBaseMessageTableViewCell", @"AWEIMMessageTableViewCell", @"AWEIMMessageCollectionViewCell", @"AWEIMUserMessageTableViewCell", @"AWEIMTextMessageTableViewCell", @"IESIMMessageBaseTableViewCell", @"IESIMMessageBaseCollectionViewCell"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x160, 16);
    if (r48) goto label_0x1c7078;

label_0x1c70bc: ;
    r49 = DYCallSDK(dispatch_time, 0, 0x10c388d00);
    r50 = DYCallSDK(dispatch_get_global_queue, 17, 0);
    r51 = DYCallSDK(dispatch_after, r49, r50, &local_0x0);
    if (stack_chk_guard != &hook_or_fn_0x1c7dcc) goto label_0x1c7154;
    return;

label_0x1c7154: ;

label_0x1c6f18: ;
label_0x1c7038: ;
label_0x1c7050: ;
label_0x1c707c: ;
label_0x1c70a0: ;
label_0x1c7140: ;
    return;
}

// [0x1c7158..0x1c71b8] // Keys: dai_v45_recall_archive_list
+ (NSUInteger)archivedRecallCount {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"dai_v45_recall_archive_list");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"dai_v45_recall_archive_list");
    if (!(r4 & 1)) goto label_0x1c71a4;
    r5 = DYMsg(r2, @selector(count));
    goto label_0x1c71a8;

label_0x1c71a4: ;
    return 0;

label_0x1c71a8: ;
    return (NSUInteger)DYVal();
}

// [0x1c71b8..0x1c7238]
+ (void)presentRecallArchiveFromViewController:(id)presentRecallArchiveFromViewController {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!presentRecallArchiveFromViewController) goto label_0x1c722c;
    r1 = DYMsg(DYMsg(objc_getClass("DAIRecallArchiveViewController"), @selector(alloc)), @selector(init));
    r2 = DYMsg(presentRecallArchiveFromViewController, @selector(navigationController));
    if (!r2) goto label_0x1c720c;
    r3 = DYMsg(presentRecallArchiveFromViewController, @selector(navigationController));
    r4 = DYMsg(r3, @selector(pushViewController:animated:), r1, 1);
    goto label_0x1c7224;

label_0x1c720c: ;
    r5 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r1);
    r6 = DYMsg(presentRecallArchiveFromViewController, @selector(presentViewController:animated:completion:), r5, 1, 0);

label_0x1c722c: ;
    return;

label_0x1c7224: ;
    return;
}

// [0x1c7238..0x1c72c0]
+ (id)summaryTextForCurrentConfig {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(recallGuardEnabled));
    if (!r2) goto label_0x1c729c;
    r3 = DYMsg(self, @selector(archivedRecallCount));
    if (!r3) goto label_0x1c72a8;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已开启 · %lu 条");
    goto label_0x1c72b0;

label_0x1c729c: ;
    goto label_0x1c72b0;

label_0x1c72a8: ;
    return @"已开启";

label_0x1c72b0: ;
    return (id)DYVal();
}

@end
