// ============================================================================
//  DY778GuestBrowserController.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778GuestBrowserController : DY778CredentialPage
//  Layout    : Binary Class @ 0x885b60 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 2 methods, 37 helper/hook funcs
//  Pref Keys : DY778.liveGuest.audienceContext, DY778.liveGuest.requestConstruction
//  Class Refs: NSCharacterSet, NSData, NSDate, NSDictionary, NSHTTPCookie, NSJSONSerialization, NSNull, NSNumber (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2d5cc0..0x2d5d2c] // Keys: DY778.liveGuest.audienceContext | Refs: NSThread
DYVal hook_or_fn_0x2d5cc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r2 = DYMsg(r1, @selector(threadDictionary));
    if (!arg0) goto label_0x2d5d10;
    r3 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), arg0, @"DY778.liveGuest.audienceContext");
    goto label_0x2d5d1c;

label_0x2d5d10: ;
    r4 = DYMsg(r2, @selector(removeObjectForKey:), @"DY778.liveGuest.audienceContext");
    return arg0;

label_0x2d5d1c: ;
    return (DYVal)DYVal();
}

// [0x2d5d2c..0x2d5d90] // Keys: DY778.liveGuest.audienceContext | Refs: NSThread
DYVal hook_or_fn_0x2d5d2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r2 = DYMsg(r1, @selector(threadDictionary));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"DY778.liveGuest.audienceContext");
    r4 = DYMsg(r3, @selector(boolValue));
    return r4;
}

// [0x2d5d90..0x2d5dc0] // GlobalBlock struct @ 0x745f90
DYVal __global_block_invoke_0x2d5d90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x2d5d2c(arg2, arg1, arg2, arg3);
    return ((r1 != 0) ? DYVal(0 ) : DYVal(arg2));
}

// [0x2d5dc0..0x2d5f50] // Refs: NSDictionary
DYVal hook_or_fn_0x2d5dc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = (stack_chk_guard[0x8][0x18])(arg1, arg1, arg2, v30);
    r2 = hook_or_fn_0x2db760(arg1, arg2, arg2, v30);
    if (!(r2 & 1)) goto label_0x2d5e30;
    if (arg0[0x30] != 1) goto label_0x2d5e3c;
    r3 = hook_or_fn_0x2d5f50(r2, arg2, arg2, v30);
    r4 = hook_or_fn_0x2d8048(r1, r3, arg2, v30);
    goto label_0x2d5f28;
    goto label_0x2d5f2c;

label_0x2d5e3c: ;
    r5 = hook_or_fn_0x2d81c4(r1);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x2d5f20;
    r8 = DYMsg(r5, @selector(mutableCopy));
    r9 = DYMsg(@[@"user_id", @"user_unique_id", @"uid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r9) goto label_0x2d5ee4;

label_0x2d5e9c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2d5eac;
    r10 = DYCallSDK(objc_enumerationMutation, @[@"user_id", @"user_unique_id", @"uid"]);
    r11 = DYMsg(r8, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    if (!r11) goto label_0x2d5ed0;
    r12 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), @"0", (*DYVal(v8))[0]);
    if ((0 + 1) < r9) goto label_0x2d5ea0;
    r13 = DYMsg(@[@"user_id", @"user_unique_id", @"uid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x2d5e9c;

label_0x2d5ee4: ;
    r14 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"sec_user_id");
    if (!r14) goto label_0x2d5f18;
    r15 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), @"", @"sec_user_id");

label_0x2d5f18: ;
    goto label_0x2d5f28;
    if (stack_chk_guard != v8) goto label_0x2d5f4c;
    return @selector(iconOnlyMode);

label_0x2d5f4c: ;

label_0x2d5e30: ;
label_0x2d5ea0: ;
label_0x2d5eac: ;
label_0x2d5ed0: ;
label_0x2d5f20: ;
label_0x2d5f28: ;
label_0x2d5f2c: ;
    return (DYVal)DYVal();
}

// [0x2d5f50..0x2d5fc4]
DYVal hook_or_fn_0x2d5f50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x191bfc(@"liveTools.ttwid", arg1, arg2, arg3);
    r2 = hook_or_fn_0x2d7874(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x2d5fac;
    r4 = DYMsg(@"ttwid=", @selector(stringByAppendingString:), r2);
    goto label_0x2d5fb4;

label_0x2d5fac: ;
    return @"";

label_0x2d5fb4: ;
    return (DYVal)DYVal();
}

// [0x2d5fc4..0x2d6024] // GlobalBlock struct @ 0x745db0
DYVal __global_block_invoke_0x2d5fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2d6024(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x2d6008;
    r2 = hook_or_fn_0x2d8048(arg2, r1, arg2, arg3);
    goto label_0x2d6010;
    return arg2;

label_0x2d6008: ;
label_0x2d6010: ;
    return (DYVal)DYVal();
}

// [0x2d6024..0x2d60c4] // Refs: NSNull, NSString
DYVal hook_or_fn_0x2d6024(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bb96, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r1 == r2) goto label_0x2d60ac;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2d608c;
    goto label_0x2d60b0;
    r5 = hook_or_fn_0x2db760(arg0, 0, arg2, arg3);
    if (!r5) goto label_0x2d60ac;
    r6 = hook_or_fn_0x2d5f50(r5, 0, arg2, arg3);
    goto label_0x2d60b0;

label_0x2d60ac: ;
    return 0;

label_0x2d608c: ;
label_0x2d60b0: ;
    return (DYVal)DYVal();
}

// [0x2d60c4..0x2d6110] // GlobalBlock struct @ 0x745d90
DYVal __global_block_invoke_0x2d60c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x2d6024(arg1, arg1, arg2, arg3);
    return ((r1 == 0) ? DYVal(arg2 ) : DYVal(@""));
}

// [0x2d6110..0x2d616c] // GlobalBlock struct @ 0x745d40
DYVal __global_block_invoke_0x2d6110(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2db760(arg1, 0, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2d6154;
    r2 = hook_or_fn_0x2d5f50(r1, 0, arg2, arg3);
    r3 = hook_or_fn_0x2d8048(arg2, r2, arg2, arg3);
    goto label_0x2d615c;
    return arg2;

label_0x2d6154: ;
label_0x2d615c: ;
    return (DYVal)DYVal();
}

// [0x2d616c..0x2d61c4]
DYVal hook_or_fn_0x2d616c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v21, v8;
    r1 = (v8[0x8][0x18])(arg1, v21, arg2, arg3);
    r2 = (arg0[0x20][0x10])(arg0[0x20], arg1, r1, arg3);
    return r2;
}

// [0x2d61c4..0x2d6218] // GlobalBlock struct @ 0x745d20
DYVal __global_block_invoke_0x2d61c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2db760(arg1, 0, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2d6200;
    r2 = hook_or_fn_0x2d8314(arg2, @"https://webcast.amemv.com/webcast/im/fetch/", arg2, arg3);
    goto label_0x2d6208;
    return arg2;

label_0x2d6200: ;
label_0x2d6208: ;
    return (DYVal)DYVal();
}

// [0x2d6218..0x2d6284]
DYVal hook_or_fn_0x2d6218(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    if (!(arg0[0x30] & 1)) goto label_0x2d6248;
    r1 = hook_or_fn_0x2d6284(arg1, arg1, arg2, arg3);
    goto label_0x2d6258;

label_0x2d6248: ;
    r2 = hook_or_fn_0x2d6024(arg1);
    if (!r2) goto label_0x2d6268;
    goto label_0x2d6274;
    r3 = (v8[0x8][0x18])(arg1);
    return r3;

label_0x2d6258: ;
label_0x2d6268: ;
label_0x2d6274: ;
    return (DYVal)DYVal();
}

// [0x2d6284..0x2d62cc]
DYVal hook_or_fn_0x2d6284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x190d78(arg0, @"URL", arg2, arg3);
    r2 = hook_or_fn_0x2d62cc(arg0, r1, arg2, arg3);
    return r2;
}

// [0x2d62cc..0x2d63c0] // Refs: NSNull
DYVal hook_or_fn_0x2d62cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal w0;
    r1 = hook_or_fn_0x2d63c0(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bb95, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r2 == r3) goto label_0x2d6344;
    r4 = hook_or_fn_0x2d7d44(arg1, 0x88bb95, arg2, arg3);
    if (!r2) goto label_0x2d634c;
    goto label_0x2d63a8;

label_0x2d6344: ;
    goto label_0x2d63a8;

label_0x2d634c: ;
    if (!w0) goto label_0x2d63a4;
    r5 = hook_or_fn_0x2d66a4(arg1, 0);
    if (!(r5 & 1)) goto label_0x2d6380;
    r6 = hook_or_fn_0x2d5f50(r5, 0);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bb95, r6, 3);
    goto label_0x2d63a8;

label_0x2d6380: ;
    r8 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bb95, r8, 769);
    return 0;

label_0x2d63a4: ;
label_0x2d63a8: ;
    return (DYVal)DYVal();
}

// [0x2d63c0..0x2d66a4] // Keys: DY778.liveGuest.requestConstruction | Refs: NSThread
DYVal hook_or_fn_0x2d63c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v30;
    if (!arg0) goto label_0x2d6694;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bb95, v30, arg3);
    if (r1) goto label_0x2d6694;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r3 = DYMsg(r2, @selector(threadDictionary));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"DY778.liveGuest.requestConstruction");
    r5 = hook_or_fn_0x2d7a4c(arg1, 0x88bb95, @"DY778.liveGuest.requestConstruction", arg3);
    r6 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"endpoint");
    if (!r5) goto label_0x2d6688;
    if (!r6) goto label_0x2d6688;
    r7 = DYMsg(r5, @selector(host));
    r8 = DYMsg(r7, @selector(lowercaseString));
    r9 = DYMsg(r6, @selector(host));
    r10 = DYMsg(r9, @selector(lowercaseString));
    r11 = DYMsg(r8, @selector(isEqual:), r10);
    if (!r11) goto label_0x2d663c;
    r12 = DYMsg(r5, @selector(scheme));
    r13 = DYMsg(r12, @selector(lowercaseString));
    r14 = DYMsg(r6, @selector(scheme));
    r15 = DYMsg(r14, @selector(lowercaseString));
    r16 = DYMsg(r13, @selector(isEqual:), r15);
    if (!r16) goto label_0x2d6644;
    r17 = DYMsg(r5, @selector(path));
    r18 = DYMsg(r6, @selector(path));
    r19 = DYMsg(r17, @selector(isEqual:), r18);
    if (!r19) goto label_0x2d6658;
    r20 = DYMsg(r5, @selector(port));
    r21 = DYMsg(r6, @selector(port));
    r22 = DYMsg(r21, @selector(isEqual:), ((r21 == 0) ? DYVal(0x801c30 ) : DYVal(r21)));
    if (!r22) goto label_0x2d6688;
    r23 = hook_or_fn_0x2d7ab8(arg1, 0, ((r21 == 0) ? DYVal(0x801c30 ) : DYVal(r21)), arg3);
    r24 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"room");
    r25 = DYMsg(r23, @selector(length));
    if (!r25) goto label_0x2d6610;
    r26 = DYMsg(r24, @selector(length));
    if (!r26) goto label_0x2d6610;
    r27 = DYMsg(r23, @selector(isEqual:), r24);
    if (!r27) goto label_0x2d6680;
    r28 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"identity");
    if (!r28) goto label_0x2d667c;
    r29 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bb95, r28, 769);
    goto label_0x2d667c;
    goto label_0x2d667c;
    goto label_0x2d6670;

label_0x2d6670: ;
    return arg0;

label_0x2d6610: ;
label_0x2d663c: ;
label_0x2d6644: ;
label_0x2d6658: ;
label_0x2d667c: ;
label_0x2d6680: ;
label_0x2d6688: ;
label_0x2d6694: ;
    return (DYVal)DYVal();
}

// [0x2d66a4..0x2d680c]
DYVal hook_or_fn_0x2d66a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v30;
    r1 = hook_or_fn_0x2d7d44(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x2d6734;
    r2 = hook_or_fn_0x2d7ab8(arg0, arg1, v30, arg3);
    r3 = hook_or_fn_0x2d7a4c(arg0, arg1, v30, arg3);
    r4 = DYMsg(r3, @selector(path));
    r5 = DYMsg(r4, @selector(lowercaseString));
    r6 = DYMsg(r5, @selector(UTF8String));
    r7 = hook_or_fn_0x2d680c(r6, arg1, v30, arg3);
    if (!r7) goto label_0x2d673c;
    r8 = DYMsg(r2, @selector(length));
    if (r8) goto label_0x2d6748;
    goto label_0x2d67d8;

label_0x2d6734: ;
    goto label_0x2d67f8;

label_0x2d6748: ;
    r9 = hook_or_fn_0x2d7a4c(arg0);
    r10 = DYMsg(r9, @selector(path));
    r11 = DYMsg(r10, @selector(lowercaseString));
    r12 = DYMsg(r11, @selector(UTF8String));
    if (!r12) goto label_0x2d67e0;
    r13 = DYCallSDK(strncmp, r12, "/webcast/ranklist/", 18);
    if (!r13) goto label_0x2d67c0;
    r14 = DYCallSDK(strncmp, r12, "/ranklist/", 10);
    if (!r14) goto label_0x2d67c0;
    r15 = hook_or_fn_0x2d680c(r12, "/ranklist/", 10);
    if (!r15) goto label_0x2d67e0;

label_0x2d67c0: ;
    r16 = hook_or_fn_0x2db9dc(r2);
    if ((r16 & 1)) goto label_0x2d67ec;

label_0x2d67d8: ;
    goto label_0x2d67f4;
    r17 = hook_or_fn_0x2dad14(r2);
    return r17;

label_0x2d673c: ;
label_0x2d67e0: ;
label_0x2d67ec: ;
label_0x2d67f4: ;
label_0x2d67f8: ;
    return (DYVal)DYVal();
}

// [0x2d680c..0x2d68ac]
DYVal hook_or_fn_0x2d680c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (!arg0) goto label_0x2d68a8;
    r1 = DYCallSDK(strncmp, arg0, "/webcast/", 9, arg3);
    r2 = DYCallSDK(strlen, (arg0 + ((r1 == 0) ? DYVal(8 ) : DYVal(0))), "/webcast/", 9, arg3);

label_0x2d684c: ;
    if (0 == 32) goto label_0x2d6894;
    r3 = DYCallSDK(strcmp, (arg0 + ((r1 == 0) ? DYVal(8 ) : DYVal(0))), DYVal(0x7465d8)[0]);
    if (!r3) goto label_0x2d688c;
    r4 = DYCallSDK(strlen, DYVal(0x7465d8)[0], DYVal(0x7465d8)[0]);
    if ((r2 + 1) != r4) goto label_0x2d6884;
    r5 = DYCallSDK(strncmp, (arg0 + ((r1 == 0) ? DYVal(8 ) : DYVal(0))), DYVal(0x7465d8)[0], r2);
    if (!r5) goto label_0x2d688c;

label_0x2d6884: ;
    goto label_0x2d684c;

label_0x2d688c: ;
    goto label_0x2d6898;

label_0x2d6894: ;

label_0x2d6898: ;

label_0x2d68a8: ;
    return v0;
}

// [0x2d68ac..0x2d6970] // Refs: NSNull
DYVal hook_or_fn_0x2d68ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v8;
    r1 = hook_or_fn_0x2f7764(arg2, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2dae1c(arg2, r1, arg2, arg3);
    r3 = DYMsg(r1, @selector(length));
    if (!r3) goto label_0x2d6904;
    r4 = hook_or_fn_0x2dad14(r1, r1, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2d6904;
    r5 = hook_or_fn_0x2d5f50(r4, r1, arg2, arg3);
    goto label_0x2d6918;

label_0x2d6904: ;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d6918: ;
    r7 = (v8[0x8][0x18])(arg1, arg2);
    r8 = hook_or_fn_0x2dae1c(r7, r1, arg2);
    if (!r7) goto label_0x2d6958;
    r9 = DYMsg(r1, @selector(length));
    if (!r9) goto label_0x2d6958;
    r10 = DYCallSDK(objc_setAssociatedObject, r7, 0x88bb96, v0, 769);
    return r7;

label_0x2d6958: ;
    return (DYVal)DYVal();
}

// [0x2d6970..0x2d6a50]
DYVal hook_or_fn_0x2d6970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal v2, v30, v8;
    r1 = hook_or_fn_0x2f7764(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x2d69b0;
    goto label_0x2d69c4;

label_0x2d69b0: ;
    r2 = hook_or_fn_0x2f7764(arg1);
    r3 = hook_or_fn_0x2f274c(r2);
    r4 = hook_or_fn_0x2db760(arg1, arg2);
    if (!r4) goto label_0x2d6a34;
    r5 = hook_or_fn_0x2d44e8(r4, arg2);
    if (!r5) goto label_0x2d6a34;
    r6 = DYCallSDK(NSSelectorFromString, @"cancelRoomAisle", arg2);
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg2, r6);
    if (!(r7 & 1)) goto label_0x2d6a08;
    r8 = DYCallSDK(NSSelectorFromString, @"cancelRoomAisle", r6);
    r9 = DYMsg(arg2, r8, v2);
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    goto label_0x2d6a3c;

label_0x2d6a34: ;
    return (v8[0x8][0x18])(arg1, arg2);
    return arg1;

label_0x2d69c4: ;
label_0x2d6a08: ;
label_0x2d6a3c: ;
    return (DYVal)DYVal();
}

// [0x2d6a50..0x2d6a6c]
DYVal hook_or_fn_0x2d6a50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x192894(@"liveTools", arg0[0x20], 0, 0);
}

// [0x2d6a6c..0x2d6ae4] // Refs: NSString
DYVal hook_or_fn_0x2d6a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8;
    r1 = hook_or_fn_0x2d63c0(arg1, arg2, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88bb95, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2d6acc;
    r5 = hook_or_fn_0x2d84f4(arg2, r3, arg2, arg3);

label_0x2d6acc: ;
    return (v8[0x8][0x18])(arg1, r5);
    return arg1;
}

// [0x2d6ae4..0x2d6bfc] // Refs: NSString
DYVal hook_or_fn_0x2d6ae4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30, v8;
    r1 = hook_or_fn_0x2d6284(arg1, arg1, arg2, v30);
    if (!r1) goto label_0x2d6bbc;
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x2d6bbc;
    r4 = DYMsg(arg2, @selector(lowercaseString));
    r5 = DYMsg(r4, @selector(isEqualToString:), @"cookie");
    if (!r5) goto label_0x2d6b54;
    goto label_0x2d6be0;

label_0x2d6b54: ;
    r6 = DYMsg(r4, @selector(isEqualToString:), @"cli_need_drop_request");
    if (!r6) goto label_0x2d6b6c;
    r7 = DYMsg(r1, @selector(length));
    if (!r7) goto label_0x2d6bd8;

label_0x2d6b6c: ;
    r8 = DYMsg(r4, @selector(isEqualToString:), @"content-length");
    if ((r8 & 1)) goto label_0x2d6bb0;
    r9 = DYMsg(r4, @selector(UTF8String));
    if (!r9) goto label_0x2d6bb8;

label_0x2d6b94: ;
    if (0 == 0xe0) goto label_0x2d6bb8;
    r10 = DYCallSDK(strcmp, r9, DYVal(0x7460d8)[0]);
    if (r10) goto label_0x2d6b94;

label_0x2d6bb0: ;
    goto label_0x2d6be0;

label_0x2d6bbc: ;
    r11 = (v8[0x8][0x18])(arg1, arg2);
    goto label_0x2d6be4;

label_0x2d6bd8: ;
    return @"1";

label_0x2d6bb8: ;
label_0x2d6be0: ;
label_0x2d6be4: ;
    return (DYVal)DYVal();
}

// [0x2d6bfc..0x2d6c80]
DYVal hook_or_fn_0x2d6bfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x2d6284(arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88bb95, arg2, arg3);
    r3 = (arg0[0x20][0x8][0x18])(arg1, @selector(copyWithZone:), arg2, arg3);
    if (!r3) goto label_0x2d6c70;
    if (!r2) goto label_0x2d6c70;
    r4 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bb95, r2, 769);
    return r3;

label_0x2d6c70: ;
    return (DYVal)DYVal();
}

// [0x2d6c80..0x2d6cc4] // GlobalBlock struct @ 0x745ee0
DYVal __global_block_invoke_0x2d6c80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x2d6284(arg1, arg1, arg2, arg3);
    return ((r1 == 0) ? DYVal(arg2 ) : DYVal(0));
}

// [0x2d6cc4..0x2d7020] // GlobalBlock struct @ 0x745ec0 | Refs: NSData, NSDictionary, NSJSONSerialization, NSString
DYVal __global_block_invoke_0x2d6cc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x2d6284(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x2d6d90;
    r2 = hook_or_fn_0x190d78(arg1, @"allHTTPHeaderFields", arg2, arg3);
    r3 = hook_or_fn_0x190d78(arg1, @"URL", arg2, arg3);
    r4 = DYMsg(objc_getClass("NSData"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg2, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x2d6d60;
    r6 = DYMsg(arg2, @selector(length));
    if (!r6) goto label_0x2d6d60;
    r7 = DYMsg(arg2, @selector(length));
    if (r7 <= 0x100000) goto label_0x2d6db8;
    goto label_0x2d6d98;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2d701c;
    return arg2;

label_0x2d6db8: ;
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r2, r8);
    r10 = DYMsg(((stack_chk_guard != @selector(iconOnlyMode)) ? r2 : NSDictionary0__struct), @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r10) goto label_0x2d6eb4;

label_0x2d6e04: ;
    if ((*DYVal(v8)) == DYVal(NSDictionary0__struct)) goto label_0x2d6e14;
    r11 = DYCallSDK(objc_enumerationMutation, ((stack_chk_guard != @selector(iconOnlyMode)) ? r2 : NSDictionary0__struct));

label_0x2d6e14: ;
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x2d6e9c;
    r14 = DYMsg(v8[0], @selector(caseInsensitiveCompare:), @"Content-Type");
    if (r14) goto label_0x2d6e9c;
    r15 = DYMsg(r2, @selector(objectForKey:), v8[0]);
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, v8[0]);
    if (!(r17 & 1)) goto label_0x2d6e84;
    r18 = DYMsg(r15, @selector(lowercaseString));
    if (!(r17 & 1)) goto label_0x2d6e94;
    if ((0 + 1) < r10) goto label_0x2d6e08;
    r19 = DYMsg(((stack_chk_guard != @selector(iconOnlyMode)) ? r2 : NSDictionary0__struct), @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r19) goto label_0x2d6e04;
    goto label_0x2d6ebc;

label_0x2d6eb4: ;
    r20 = DYMsg(@"", @selector(containsString:), @"application/json");
    if (!r20) goto label_0x2d6f2c;
    r21 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), (0 + 1), 0, 0);
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22, (0 + 1), 0);
    if (!(r23 & 1)) goto label_0x2d6f94;
    r24 = hook_or_fn_0x2d8314(r21, r18, (0 + 1), 0);
    r25 = DYMsg(r24, @selector(isEqual:), r21);
    if (!r25) goto label_0x2d6fa8;
    goto label_0x2d6fcc;

label_0x2d6f2c: ;
    r26 = DYMsg(r24, @selector(containsString:), @"application/x-www-form-urlencoded");
    if (!r26) goto label_0x2d6f98;
    r27 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), (0 + 1), 4);
    if (!r27) goto label_0x2d6fe0;
    r28 = hook_or_fn_0x2d843c(r18, (0 + 1), 4);
    r29 = hook_or_fn_0x2d87c0(r27, r28, (0 + 1), 4);
    r30 = DYMsg(r27, @selector(isEqualToString:), r29);
    if (!r30) goto label_0x2d6ff0;
    goto label_0x2d7004;
    goto label_0x2d7014;

label_0x2d6fa8: ;
    r31 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r29, 0, 0);
    goto label_0x2d7014;
    goto label_0x2d7010;
    r32 = DYMsg(r24, @selector(dataUsingEncoding:), 4);
    goto label_0x2d6d68;

label_0x2d701c: ;

label_0x2d6d60: ;
label_0x2d6d68: ;
label_0x2d6d90: ;
label_0x2d6d98: ;
label_0x2d6e08: ;
label_0x2d6e84: ;
label_0x2d6e94: ;
label_0x2d6e9c: ;
label_0x2d6ebc: ;
label_0x2d6f94: ;
label_0x2d6f98: ;
label_0x2d6fcc: ;
label_0x2d6fe0: ;
label_0x2d6ff0: ;
label_0x2d7004: ;
label_0x2d7010: ;
label_0x2d7014: ;
    return (DYVal)DYVal();
}

// [0x2d7020..0x2d709c] // GlobalBlock struct @ 0x745ea0
DYVal __global_block_invoke_0x2d7020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2d6284(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x2d707c;
    r2 = hook_or_fn_0x190d78(arg1, @"URL", arg2, arg3);
    r3 = hook_or_fn_0x2d8314(arg2, r2, arg2, arg3);
    goto label_0x2d7084;
    return arg2;

label_0x2d707c: ;
label_0x2d7084: ;
    return (DYVal)DYVal();
}

// [0x2d709c..0x2d711c] // GlobalBlock struct @ 0x745e80
DYVal __global_block_invoke_0x2d709c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x2d6284(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x2d7100;
    r2 = hook_or_fn_0x2d8048(arg2, r1, arg2, arg3);
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(r1, @selector(length));
    if (r4) goto label_0x2d7108;
    r5 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), @"1", @"cli_need_drop_request");
    goto label_0x2d7108;
    return arg2;

label_0x2d7100: ;
label_0x2d7108: ;
    return (DYVal)DYVal();
}

// [0x2d711c..0x2d717c] // GlobalBlock struct @ 0x745e60
DYVal __global_block_invoke_0x2d711c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2d62cc(arg1, arg2, arg2, arg3);
    if (!r1) goto label_0x2d7160;
    r2 = hook_or_fn_0x2d84f4(arg2, arg2, arg2, arg3);
    goto label_0x2d7168;
    return arg2;

label_0x2d7160: ;
label_0x2d7168: ;
    return (DYVal)DYVal();
}

// [0x2d717c..0x2d72cc] // Refs: NSDictionary, NSNull
DYVal hook_or_fn_0x2d717c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30;
    if (!arg2) goto label_0x2d71c8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg2, 0x88bb95, arg2, v30);
    if (!r1) goto label_0x2d71c8;
    goto label_0x2d71dc;

label_0x2d71c8: ;
    r2 = hook_or_fn_0x2d7d44(arg0);
    if (!r2) goto label_0x2d72a8;

label_0x2d71dc: ;
    r3 = hook_or_fn_0x2d7a4c(arg0);
    if (!r3) goto label_0x2d7214;
    if (!1) goto label_0x2d7238;
    r4 = hook_or_fn_0x2d66a4(arg0, arg1);
    if (!r4) goto label_0x2d721c;
    r5 = hook_or_fn_0x2d5f50(r4, arg1);
    goto label_0x2d7230;

label_0x2d7214: ;
    goto label_0x2d729c;

label_0x2d721c: ;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d7238: ;
    r7 = hook_or_fn_0x2d7ab8(arg0, arg1);
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2d72c8;
    return r8;

label_0x2d72c8: ;

label_0x2d7230: ;
label_0x2d729c: ;
label_0x2d72a8: ;
    return (DYVal)DYVal();
}

// [0x2d72cc..0x2d7350] // Keys: DY778.liveGuest.requestConstruction | Refs: NSThread
DYVal hook_or_fn_0x2d72cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r2 = DYMsg(r1, @selector(threadDictionary));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"DY778.liveGuest.requestConstruction");
    if (!arg0) goto label_0x2d7334;
    r4 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), arg0, @"DY778.liveGuest.requestConstruction");
    goto label_0x2d733c;
    r5 = DYMsg(r2, @selector(removeObjectForKey:), @"DY778.liveGuest.requestConstruction");
    return r3;

label_0x2d7334: ;
label_0x2d733c: ;
    return (DYVal)DYVal();
}

// [0x2d7350..0x2d73b8] // Keys: DY778.liveGuest.requestConstruction | Refs: NSThread
DYVal hook_or_fn_0x2d7350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r2 = DYMsg(r1, @selector(threadDictionary));
    if (!arg0) goto label_0x2d73a0;
    r3 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), arg0, @"DY778.liveGuest.requestConstruction");
    goto label_0x2d73a8;
    r4 = DYMsg(r2, @selector(removeObjectForKey:), @"DY778.liveGuest.requestConstruction");
    return arg0;

label_0x2d73a0: ;
label_0x2d73a8: ;
    return (DYVal)DYVal();
}

// [0x2d7508..0x2d7874] // Refs: NSDate, NSDictionary, NSHTTPCookie
DYVal hook_or_fn_0x2d7508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x30, local_0x70, local_0x78, local_0x80;
    DYVal stack_chk_guard, v2, v8;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x80, 16);
    if (!r2) goto label_0x2d77dc;

label_0x2d7574: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2d7588;
    r3 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x2d7588: ;
    r4 = DYMsg(objc_getClass("NSHTTPCookie"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r4);
    if (!(r5 & 1)) goto label_0x2d7798;
    r6 = DYMsg(v8[0], @selector(domain));
    r7 = DYMsg(r6, @selector(hasPrefix:), @".");
    r8 = DYMsg(v8[0], @selector(domain));
    if (!r7) goto label_0x2d75f0;
    r9 = DYMsg(r8, @selector(substringFromIndex:), 1);
    r10 = DYMsg(r9, @selector(lowercaseString));
    r11 = DYMsg(r10, @selector(UTF8String));
    r12 = hook_or_fn_0x2d79cc(r11, "douyin.com", 1);
    if (!r12) goto label_0x2d7790;
    r13 = DYMsg(v8[0], @selector(expiresDate));
    if (!r13) goto label_0x2d7698;
    r14 = DYMsg(v8[0], @selector(expiresDate));
    if (r1) goto label_0x2d7670;
    r15 = DYMsg(objc_getClass("NSDate"), @selector(date));

label_0x2d7670: ;
    r16 = DYMsg(r14, @selector(compare:), v2);
    if (r1) goto label_0x2d7684;
    if (r16 != 1) goto label_0x2d7790;

label_0x2d7698: ;
    r17 = DYMsg(v8[0], @selector(name));
    r18 = DYMsg(r17, @selector(lowercaseString));
    r19 = DYMsg(@[@"sessionid", @"sessionid_ss", @"sid_tt", @"sid_guard", @"uid_tt", @"uid_tt_ss", @"sid_ucp_v1", @"ssid_ucp_v1"], @selector(containsObject:), r18);
    if (!r19) goto label_0x2d76ec;
    r20 = DYMsg(v8[0], @selector(value));
    r21 = DYMsg(r20, @selector(length));
    goto label_0x2d76f0;

label_0x2d76ec: ;
    r22 = DYMsg(v8[0], @selector(name));
    r23 = DYMsg(r22, @selector(isEqualToString:), @"ttwid");
    if (!r23) goto label_0x2d7768;
    r24 = DYMsg(v8[0], @selector(value));
    r25 = hook_or_fn_0x2d7874(r24, @"ttwid");
    if ((0 & 1)) goto label_0x2d7770;
    r26 = DYMsg(r25, @selector(length));
    if (!r26) goto label_0x2d7770;
    if (!r26) goto label_0x2d77a4;
    r27 = DYMsg(r26, @selector(isEqualToString:), r25);
    goto label_0x2d7774;

label_0x2d7768: ;
    if (0) goto label_0x2d77c0;
    goto label_0x2d7790;

label_0x2d7770: ;
    r28 = DYMsg(r25, @selector(length));
    if (!r28) goto label_0x2d7788;
    if ((1 & 1)) goto label_0x2d77c0;
    if ((0 + 1) < r2) goto label_0x2d757c;
    goto label_0x2d77ac;

label_0x2d77a4: ;
    goto label_0x2d7774;
    r29 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x80, 16);
    if (r29) goto label_0x2d7574;
    goto label_0x2d77e0;
    goto label_0x2d77f0;

label_0x2d77dc: ;

label_0x2d77f0: ;
    r30 = DYMsg(0, @selector(length));
    if (!r30) goto label_0x2d7844;
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x78, &local_0x70, 1);
    goto label_0x2d7848;

label_0x2d7844: ;

label_0x2d7848: ;
    r32 = (arg0[0x20][0x10])(arg0[0x20], 0, 0);
    if (!r30) goto label_0x2d785c;
    if (stack_chk_guard != arg0[0x20][0x10]) goto label_0x2d7870;
    return 0;

label_0x2d7870: ;

label_0x2d757c: ;
label_0x2d75f0: ;
label_0x2d7684: ;
label_0x2d76f0: ;
label_0x2d7774: ;
label_0x2d7788: ;
label_0x2d7790: ;
label_0x2d7798: ;
label_0x2d77ac: ;
label_0x2d77c0: ;
label_0x2d77e0: ;
label_0x2d785c: ;
    return (DYVal)DYVal();
}

// [0x2d7874..0x2d79cc] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x2d7874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, w10;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2d7960;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(hasPrefix:), @"ttwid=");
    if (!r5) goto label_0x2d78e4;
    r6 = DYMsg(r4, @selector(substringFromIndex:), 6);

label_0x2d78e4: ;
    r7 = DYMsg(r6, @selector(hasSuffix:), @";");
    if (!r7) goto label_0x2d7910;
    r8 = DYMsg(r6, @selector(length));
    r9 = DYMsg(r6, @selector(substringToIndex:), (r8 - 1));

label_0x2d7910: ;
    r10 = DYMsg(r9, @selector(containsString:), @"ttwid=");
    if ((r10 & 1)) goto label_0x2d7954;
    r11 = DYMsg(r9, @selector(containsString:), @"sessionid=");
    if ((r11 & 1)) goto label_0x2d7954;
    r12 = DYMsg(r9, @selector(UTF8String));
    if (!r12) goto label_0x2d7958;
    r13 = DYCallSDK(strlen, r12, @"sessionid=");
    if ((r13 + -4097) >= -0xff1) goto label_0x2d7974;

label_0x2d7954: ;
    goto label_0x2d7964;

label_0x2d7960: ;
    return 0;

label_0x2d7974: ;
    if (!v0) goto label_0x2d79c0;

label_0x2d7988: ;
    if ((w10 - 0x21) > 0x5d) goto label_0x2d7954;
    if ((w10 - 0x22) != 58) goto label_0x2d7954;
    if ((v0 - 1)) goto label_0x2d7988;
    goto label_0x2d7958;

label_0x2d7958: ;
label_0x2d7964: ;
label_0x2d79c0: ;
    return (DYVal)DYVal();
}

// [0x2d79cc..0x2d7a4c]
DYVal hook_or_fn_0x2d79cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!arg0) goto label_0x2d7a20;
    if (!arg1) goto label_0x2d7a20;
    r1 = DYCallSDK(strlen, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(strlen, arg1, arg1, arg2, arg3);
    if (r1 < r2) goto label_0x2d7a1c;
    r3 = DYCallSDK(strcmp, ((arg0 + r1) - r2), arg1, arg2, arg3);
    if (!r3) goto label_0x2d7a28;

label_0x2d7a1c: ;

label_0x2d7a20: ;
    return v0;

label_0x2d7a28: ;
    if (r1 != r2) goto label_0x2d7a38;
    goto label_0x2d7a20;

label_0x2d7a38: ;
    goto label_0x2d7a20;
    return (DYVal)DYVal();
}

// [0x2d7a4c..0x2d7ab8] // Refs: NSString, NSURL
DYVal hook_or_fn_0x2d7a4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2d7a7c;
    goto label_0x2d7aa8;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2d7aa4;
    r5 = DYMsg(arg0[0xf68], @selector(URLWithString:), arg0);
    goto label_0x2d7aa8;

label_0x2d7aa4: ;
    return 0;

label_0x2d7a7c: ;
label_0x2d7aa8: ;
    return (DYVal)DYVal();
}

// [0x2d7ab8..0x2d7d44] // Refs: NSDictionary, NSNumber, NSString, NSURLComponents
DYVal hook_or_fn_0x2d7ab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2d7be4;
    r3 = DYMsg(@[@"room_id", @"roomID", @"room_id_str"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r3) goto label_0x2d7be4;

label_0x2d7b24: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2d7b34;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"room_id", @"roomID", @"room_id_str"]);

label_0x2d7b34: ;
    r5 = DYMsg(arg1, @selector(objectForKey:), v8[0]);
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, v8[0]);
    if ((r7 & 1)) goto label_0x2d7b94;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r5, r8, v8[0]);
    if (!(r9 & 1)) goto label_0x2d7b90;
    r10 = DYMsg(r5, @selector(stringValue));
    goto label_0x2d7b98;

label_0x2d7b90: ;
    r11 = DYMsg(0, @selector(length));
    if (!r11) goto label_0x2d7bac;
    r12 = DYMsg(0, @selector(isEqualToString:), @"0");
    if (!(r12 & 1)) goto label_0x2d7bb4;

label_0x2d7bac: ;
    goto label_0x2d7bc0;
    if (!0) goto label_0x2d7d24;
    if ((0 + 1) < r3) goto label_0x2d7b28;
    r13 = DYMsg(@[@"room_id", @"roomID", @"room_id_str"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r13) goto label_0x2d7b24;

label_0x2d7be4: ;
    r14 = hook_or_fn_0x2d7a4c(arg0);
    if (!r14) goto label_0x2d7c1c;
    r15 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithURL:resolvingAgainstBaseURL:), r14, 0);
    goto label_0x2d7c20;

label_0x2d7c1c: ;
    r16 = DYMsg(0, @selector(queryItems));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r17) goto label_0x2d7d14;

label_0x2d7c54: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2d7c64;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x2d7c64: ;
    r19 = DYMsg(v8[0], @selector(name));
    r20 = DYMsg(r19, @selector(isEqualToString:), @"room_id");
    if (!r20) goto label_0x2d7cd8;
    r21 = DYMsg(v8[0], @selector(value));
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x2d7cd4;
    r23 = DYMsg(v8[0], @selector(value));
    r24 = DYMsg(r23, @selector(isEqualToString:), @"0");
    if (!(r24 & 1)) goto label_0x2d7cf8;
    goto label_0x2d7cdc;
    if ((0 + 1) < r17) goto label_0x2d7c58;
    r25 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r25) goto label_0x2d7c54;
    goto label_0x2d7d0c;

label_0x2d7cf8: ;
    r26 = DYMsg(v8[0], @selector(value));

label_0x2d7d0c: ;
    goto label_0x2d7d18;

label_0x2d7d14: ;
    if (stack_chk_guard != v8) goto label_0x2d7d40;
    return 0;

label_0x2d7d40: ;

label_0x2d7b28: ;
label_0x2d7b94: ;
label_0x2d7b98: ;
label_0x2d7bb4: ;
label_0x2d7bc0: ;
label_0x2d7c20: ;
label_0x2d7c58: ;
label_0x2d7cd4: ;
label_0x2d7cd8: ;
label_0x2d7cdc: ;
label_0x2d7d18: ;
label_0x2d7d24: ;
    return (DYVal)DYVal();
}

// [0x2d7d44..0x2d7fc4]
DYVal hook_or_fn_0x2d7d44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v30;
    r1 = hook_or_fn_0x2d7a4c(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(scheme));
    r3 = DYMsg(r2, @selector(lowercaseString));
    r4 = DYMsg(r3, @selector(isEqual:), @"https");
    if ((r4 & 1)) goto label_0x2d7ddc;
    r5 = DYMsg(r1, @selector(scheme));
    r6 = DYMsg(r5, @selector(lowercaseString));
    r7 = DYMsg(r6, @selector(isEqual:), @"http");
    if (!r7) goto label_0x2d7ea4;

label_0x2d7ddc: ;
    r8 = DYMsg(r1, @selector(host));
    r9 = DYMsg(r8, @selector(lowercaseString));
    r10 = DYMsg(r9, @selector(UTF8String));
    r11 = DYMsg(r1, @selector(path));
    r12 = DYMsg(r11, @selector(lowercaseString));
    r13 = DYMsg(r12, @selector(UTF8String));
    if (!r13) goto label_0x2d7e84;
    r14 = hook_or_fn_0x2d79cc(r10, "amemv.com");
    if ((r14 & 1)) goto label_0x2d7e74;
    r15 = hook_or_fn_0x2d79cc(r10, "douyin.com");
    if ((r15 & 1)) goto label_0x2d7e74;
    r16 = hook_or_fn_0x2d79cc(r10, "snssdk.com");
    if ((r16 & 1)) goto label_0x2d7e74;
    r17 = hook_or_fn_0x2d79cc(r10, "iesdouyin.com");
    if (!r17) goto label_0x2d7fb4;

label_0x2d7e74: ;
    r18 = hook_or_fn_0x2d7fc4(r13);
    if (!(r18 & 1)) goto label_0x2d7ecc;

label_0x2d7e84: ;
    if (!(r4 & 1)) goto label_0x2d7ea8;
    goto label_0x2d7eb0;

label_0x2d7ea4: ;
    return 0;

label_0x2d7ecc: ;
    r19 = DYCallSDK(strlen, 0);

label_0x2d7ef0: ;
    if (0 == 0x68) goto label_0x2d7f48;
    r20 = DYCallSDK(strcmp, 0, DYVal(0x746070)[0]);
    if (!r20) goto label_0x2d7f30;
    r21 = DYCallSDK(strlen, DYVal(0x746070)[0], DYVal(0x746070)[0]);
    if ((r19 + 1) != r21) goto label_0x2d7f28;
    r22 = DYCallSDK(strncmp, 0, DYVal(0x746070)[0], r19);
    if (!r22) goto label_0x2d7f30;

label_0x2d7f28: ;
    goto label_0x2d7ef0;

label_0x2d7f30: ;
    goto label_0x2d7e88;

label_0x2d7f48: ;
    r23 = DYCallSDK(strncmp, 1, "/webcast/im/", 12);
    if (!r23) goto label_0x2d7fa8;
    r24 = DYCallSDK(strncmp, 1, "/webcast/stream/", 16);
    if (!r24) goto label_0x2d7fbc;
    r25 = DYCallSDK(strncmp, 1, "/webcast/play/", 14);
    goto label_0x2d7e88;

label_0x2d7fa8: ;
    goto label_0x2d7e88;

label_0x2d7fb4: ;
    goto label_0x2d7e84;

label_0x2d7fbc: ;
    goto label_0x2d7e88;

label_0x2d7e88: ;
label_0x2d7ea8: ;
label_0x2d7eb0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778GuestBrowserController

@implementation DY778GuestBrowserController

// [0x2d73b8..0x2d7480]
- (void)readCandidate:(id /* block */)readCandidate {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x302aec(readCandidate, v30, readCandidate);
    if (!r1) goto label_0x2d73f0;
    r2 = (readCandidate[0x10])(readCandidate, 0, @"请退出直播间后再更新游客 ttwid。");
    goto label_0x2d7474;

label_0x2d73f0: ;
    r3 = DYMsg(self, @selector(web));
    r4 = DYMsg(r3, @selector(configuration));
    r5 = DYMsg(r4, @selector(websiteDataStore));
    r6 = DYMsg(r5, @selector(httpCookieStore));
    r7 = DYMsg(r6, @selector(getAllCookies:), &local_0x8);
    return;

label_0x2d7474: ;
    return;
}

// [0x2d7480..0x2d7508]
- (BOOL)storeCandidate:(id)storeCandidate {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x302aec(storeCandidate, storeCandidate);
    if (!(r1 & 1)) goto label_0x2d74a4;
    goto label_0x2d74f8;

label_0x2d74a4: ;
    r2 = DYMsg(storeCandidate, @selector(objectForKeyedSubscript:), @"identity");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x2d74f0;
    r4 = hook_or_fn_0x191c70(@"liveTools.ttwid", r2, @"identity");
    r5 = hook_or_fn_0x191bfc(@"liveTools.ttwid", r2, @"identity");
    r6 = DYMsg(r2, @selector(isEqual:), r5);
    goto label_0x2d74f4;

label_0x2d74f0: ;
    return 0;

label_0x2d74f4: ;
label_0x2d74f8: ;
    return (BOOL)DYVal();
}

@end
