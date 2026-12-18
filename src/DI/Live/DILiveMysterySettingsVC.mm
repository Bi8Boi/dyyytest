// ============================================================================
//  DILiveMysterySettingsVC.mm
//  Subsystem : DI / Live
//  Hierarchy : DILiveMysterySettingsVC : DY778RadarTableController
//  Layout    : Binary Class @ 0x883ae0 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 9 methods, 27 helper/hook funcs
//  Pref Keys : DYInsLiveMysteryCardButtonEnabled, DYInsLiveMysteryDataChangedNotification, DYInsLiveMysteryProbeEnabled, DYInsLiveMysteryRevealEnabled
//  Class Refs: AWENetworkService, DAITheme, DILiveMysteryProfile, DILiveMysteryRecord, DILiveMysteryRosterVC, HTSLiveUser, IESLiveIMMessageDispatcher, NSArray (+23 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1ff790..0x1ffa64] // Refs: AWENetworkService, NSDictionary, NSError, NSMutableDictionary
DYVal hook_or_fn_0x1ff790(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v1, v19, v20, v29, v30;
    if (!arg0[0x40]) goto label_0x1ff7bc;
    if (arg0[0x40] != 0x88b180) goto label_0x1ff8ec;

label_0x1ff7bc: ;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(v19, @selector(length));
    if (!r2) goto label_0x1ff840;
    r3 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), v19, @"sec_user_id");
    r4 = DYMsg(v20, @selector(length));
    if (!r4) goto label_0x1ff854;
    r5 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), v20, @"user_id");

label_0x1ff854: ;
    r6 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), @"0", @"from");
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x1ff9b4;
    r7 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:timeout:completion:", @"0", @"from");
    r8 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), r7, @"0", @"from");
    if (!(r8 & 1)) goto label_0x1ff940;
    r9 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r7, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/");
    goto label_0x1ffa20;

label_0x1ff8ec: ;
    r10 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DILiveMystery", 499, 0);
    r11 = hook_or_fn_0x1ff630(r1[0x20], 0, r10, 499);
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x1ffa5c;
    return r10;
    if (v30 != 1) goto label_0x1ffa60;
    r12 = DYCallSDK(objc_begin_catch, r10, v30, r10, 499);
    r13 = DYCallSDK(objc_end_catch, r12, v30, r10, 499);

label_0x1ff940: ;
    r14 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:");
    r15 = DYCallSDK(objc_opt_respondsToSelector, &local_0x0, r14);
    if (!(r15 & 1)) goto label_0x1ff9b4;
    r16 = DYMsg(&local_0x0, r14, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/");
    goto label_0x1ffa20;
    if (r14 != 1) goto label_0x1ffa60;
    r17 = DYCallSDK(objc_begin_catch, &local_0x48, r14, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r1);
    r18 = DYCallSDK(objc_end_catch, r17, r14, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r1);

label_0x1ff9b4: ;
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), (v29 - 0x78), 1);
    r20 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DILiveMystery", -10, r19);
    return (DYVal(@selector(iconOnlyMode)))(&local_0x0, 0, r20, -10);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1ffa5c;
    return v19;

label_0x1ffa5c: ;

label_0x1ffa60: ;
    r21 = __Unwind_Resume();

label_0x1ff840: ;
label_0x1ffa20: ;
    return (DYVal)DYVal();
}

// [0x1ffa64..0x2001c4] // Refs: DILiveMysteryProfile, NSArray, NSDictionary, NSError
DYVal hook_or_fn_0x1ffa64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73;
    DYVal local_0x38;
    DYVal stack_chk_guard, v1, v2, v22, v23, v29, v30, v8;
    if (!arg1) goto label_0x200070;
    if (arg2) goto label_0x200070;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1ffc4c;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"status_code");
    if (!r3) goto label_0x1ffaec;
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(integerValue), @"status_code", v30);
    if (!(r4 & 1)) goto label_0x1ffaec;
    r5 = DYMsg(r3, @selector(integerValue));
    if (r5) goto label_0x1ffc60;

label_0x1ffaec: ;
    r6 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"user");
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"user");
    if (!(r8 & 1)) goto label_0x1ffc54;
    r9 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"user");
    if (!r9) goto label_0x1ffc60;
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"nickname");
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"nickname");
    if (!(r12 & 1)) goto label_0x1ffb80;
    r13 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"nickname");
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x1ffc68;
    r15 = DYMsg(objc_getClass("DILiveMysteryProfile"), @selector(new));
    r16 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"sec_uid");
    r17 = hook_or_fn_0x1ff340(r16, r11, @"sec_uid");
    r18 = DYMsg(r15, @selector(setSecUid:), ((r17 == 0) ? DYVal(@"" ) : DYVal(r17)));
    r19 = DYMsg(r15, @selector(secUid));
    r20 = DYMsg(r19, @selector(length));
    if (r20) goto label_0x1ffc1c;
    r21 = DYMsg(r15, @selector(setSecUid:), ((v22 == 0) ? DYVal(@"" ) : DYVal(v22)));

label_0x1ffc1c: ;
    r22 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"uid");
    if (!r22) goto label_0x1ffc70;
    goto label_0x1ffcc0;

label_0x1ffc4c: ;
    goto label_0x200050;

label_0x1ffc54: ;
    goto label_0x200048;

label_0x1ffc60: ;
    goto label_0x20004c;

label_0x1ffc68: ;
    goto label_0x200044;

label_0x1ffc70: ;
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"id_str");
    if (!r23) goto label_0x1ffc9c;
    goto label_0x1ffcc0;

label_0x1ffc9c: ;
    r24 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"id");

label_0x1ffcc0: ;
    r25 = hook_or_fn_0x1ff404(r24);
    r26 = DYMsg(0, @selector(setUid:), ((r25 == 0) ? DYVal(@"" ) : DYVal(r25)));
    if (!1) goto label_0x1ffcf8;

label_0x1ffcf8: ;
    if (r22) goto label_0x1ffd04;
    r27 = DYMsg(0, @selector(uid));
    r28 = DYMsg(r27, @selector(length));
    if (r28) goto label_0x1ffd3c;
    r29 = DYMsg(0, @selector(setUid:), ((v23 == 0) ? DYVal(@"" ) : DYVal(v23)));

label_0x1ffd3c: ;
    r30 = DYMsg(0, @selector(setNickname:), r13);
    r31 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"unique_id");
    r32 = DYMsg(objc_getClass("NSString"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r31, r32, @"unique_id");
    if (!(r33 & 1)) goto label_0x1ffd98;
    r34 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"unique_id");

label_0x1ffd98: ;
    r35 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"short_id");
    r36 = hook_or_fn_0x2a18cc(r35, @"short_id");
    r37 = DYMsg(v1, @selector(length));
    if (r37) goto label_0x1ffdf4;
    r38 = hook_or_fn_0x200284(r36, @"short_id");
    r39 = DYMsg(0, @selector(setDouyinId:), ((r38 != 0) ? DYVal(@"" ) : DYVal(r36)));
    r40 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"ip_location");
    r41 = DYMsg(objc_getClass("NSString"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r40, r41, @"ip_location");
    if (!(r42 & 1)) goto label_0x1ffe48;
    r43 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"ip_location");
    goto label_0x1ffe50;

label_0x1ffe48: ;
    r44 = DYMsg(0, @selector(setIpLocation:), @"");
    if (!(r42 & 1)) goto label_0x1ffe60;
    r45 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"follower_count");
    r46 = DYCallSDK(objc_opt_respondsToSelector, r45, @selector(longLongValue), @"follower_count");
    if (!(r46 & 1)) goto label_0x1ffea0;
    r47 = DYMsg(r45, @selector(longLongValue));
    goto label_0x1ffea4;

label_0x1ffea0: ;

label_0x1ffea4: ;
    r48 = DYMsg(0, @selector(setFollowerCount:), v2);
    r49 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"avatar_300x300");
    r50 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, r49, r50, @"avatar_300x300");
    if (!(r51 & 1)) goto label_0x1ffef8;
    r52 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"avatar_300x300");
    goto label_0x1fff48;

label_0x1ffef8: ;
    r53 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"avatar_thumb");
    r54 = DYMsg(r52[0xc18], @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r53, r54, @"avatar_thumb");
    if (!(r55 & 1)) goto label_0x1fff40;
    r56 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"avatar_thumb");
    goto label_0x1fff44;

label_0x1fff40: ;
    r57 = DYMsg(0, @selector(objectForKeyedSubscript:), @"url_list");
    r58 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r59 = DYCallSDK(objc_opt_isKindOfClass, r57, r58, @"url_list");
    if (!(r59 & 1)) goto label_0x1fff98;
    r60 = DYMsg(0, @selector(objectForKeyedSubscript:), @"url_list");
    goto label_0x1fff9c;

label_0x1fff98: ;

label_0x1fff9c: ;
    r61 = DYMsg(0, @selector(firstObject));
    r62 = DYMsg(objc_getClass("NSString"), @selector(class));
    r63 = DYCallSDK(objc_opt_isKindOfClass, r61, r62);
    if (!(r63 & 1)) goto label_0x1fffe8;
    r64 = DYMsg(0, @selector(firstObject));
    goto label_0x1ffff0;

label_0x1fffe8: ;
    r65 = DYMsg(0, @selector(setAvatarURL:), @"");
    if (!(r63 & 1)) goto label_0x200000;
    r66 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r67 = DYMsg(r66, @selector(systemUptime));
    r68 = DYMsg(0, @selector(setFetchedAt:), @"");
    if (!0) goto label_0x200070;
    goto label_0x2001a0;

label_0x200070: ;
    if (arg0[0x38] > 1) goto label_0x20012c;
    if (!arg0[0x40]) goto label_0x200094;
    if (arg0[0x40] != 0x88b180) goto label_0x20012c;

label_0x200094: ;
    r69 = DYCallSDK(dispatch_time, 0, ((v8 == 0) ? DYVal(0x3b9aca00 ) : DYVal(0x77359400)));
    r70 = DYCallSDK(dispatch_after, r69, g_data_0x88e028, &local_0x38);
    goto label_0x2001a4;

label_0x20012c: ;
    if (!arg2) goto label_0x20013c;
    goto label_0x200194;

label_0x20013c: ;
    r71 = DYMsg(arg0[0x28][0xc18], @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x68), (v29 - 0x70), 1);
    r72 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DILiveMystery", -2, r71);

label_0x200194: ;

label_0x2001a0: ;
    r73 = hook_or_fn_0x1ff630();
    if (stack_chk_guard != v8) goto label_0x2001c0;
    return arg1;

label_0x2001c0: ;

label_0x1ffb80: ;
label_0x1ffd04: ;
label_0x1ffdf4: ;
label_0x1ffe50: ;
label_0x1ffe60: ;
label_0x1fff44: ;
label_0x1fff48: ;
label_0x1ffff0: ;
label_0x200000: ;
label_0x200044: ;
label_0x200048: ;
label_0x20004c: ;
label_0x200050: ;
label_0x2001a4: ;
    return (DYVal)DYVal();
}

// [0x2001c4..0x200224] // Refs: NSDictionary
DYVal hook_or_fn_0x2001c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond, v0;
    if (!arg0[0x20]) goto label_0x20021c;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    r3 = (arg0[0x20][0x10])(arg0[0x20], ((cond != 0) ? DYVal(arg1 ) : DYVal(0)), arg2, arg3);
    return arg1;

label_0x20021c: ;
    return v0;
}

// [0x200224..0x200284] // Refs: NSDictionary
DYVal hook_or_fn_0x200224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond, v0;
    if (!arg0[0x20]) goto label_0x20027c;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    r3 = (arg0[0x20][0x10])(arg0[0x20], ((cond != 0) ? DYVal(arg1 ) : DYVal(0)), arg2, arg3);
    return arg1;

label_0x20027c: ;
    return v0;
}

// [0x200284..0x200320] // Refs: NSCharacterSet
DYVal hook_or_fn_0x200284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2002f8;
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r3 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r2);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x2002ec;
    r5 = DYMsg(r3, @selector(isEqualToString:), @"0");
    if ((r5 & 1)) goto label_0x2002ec;
    r6 = DYMsg(r3, @selector(isEqualToString:), @"111111");
    if (!(r6 & 1)) goto label_0x20030c;

label_0x2002ec: ;
    goto label_0x2002fc;

label_0x2002f8: ;
    return 1;

label_0x20030c: ;
    r7 = DYMsg(r3, @selector(isEqualToString:), @"?");
    goto label_0x2002f0;

label_0x2002f0: ;
label_0x2002fc: ;
    return (DYVal)DYVal();
}

// [0x200320..0x200338]
DYVal hook_or_fn_0x200320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8, v9;
    return hook_or_fn_0x1ff514(v8, arg1, arg2, (v9 + 1));
}

// [0x200338..0x2003b0]
DYVal hook_or_fn_0x200338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x200398;

label_0x200364: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x200374;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);
    r3 = ((*DYVal(v8))[0][0x10])((*DYVal(v8))[0]);
    if ((0 + 1) < r1) goto label_0x200368;
    r4 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x200364;
    if (stack_chk_guard != (*DYVal(v8))[0][0x10]) goto label_0x2003ac;
    return arg0[0x20];

label_0x2003ac: ;

label_0x200368: ;
label_0x200374: ;
label_0x200398: ;
    return (DYVal)DYVal();
}

// [0x2003b0..0x200494] // GlobalBlock struct @ 0x742ac0 | Refs: NSMutableArray, NSMutableDictionary, NSMutableSet
DYVal __global_block_invoke_0x2003b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), 128);
    g_data_0x88dff0 = r1;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), 32);
    g_data_0x88dff8 = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), 64);
    g_data_0x88e000 = r3;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), 64);
    g_data_0x88e008 = r4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), 64);
    g_data_0x88e010 = r5;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 64);
    g_data_0x88e018 = r6;
    r7 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithCapacity:), 64);
    g_data_0x88e020 = r7;
    r8 = DYCallSDK(dispatch_queue_create, "com.dyins.live.mystery.lookup", 0, 64, arg3);
    g_data_0x88e028 = r8;
    return g_data_0x88e028;
}

// [0x200494..0x20077c]
DYVal hook_or_fn_0x200494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    if (!arg0) goto label_0x20076c;
    r1 = DYMsg(arg1, @selector(nickname));
    r2 = DYMsg(arg0, @selector(displayAlias));
    r3 = hook_or_fn_0x20077c(r1, r2, arg2, arg3);
    if (!r3) goto label_0x200604;
    r4 = DYMsg(arg1, @selector(nickname));
    r5 = DYMsg(arg0, @selector(setRealNickname:), r4);
    r6 = DYMsg(arg0, @selector(setState:), 2);
    r7 = DYMsg(arg0, @selector(displayAlias));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x200560;
    r9 = DYMsg(arg1, @selector(nickname));
    r10 = DYMsg(arg0, @selector(displayAlias));
    r11 = DYMsg(g_data_0x88e008, @selector(setObject:forKeyedSubscript:), r9, r10);

label_0x200560: ;
    r12 = DYMsg(arg0, @selector(secUid));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x2005b4;
    r14 = DYMsg(arg1, @selector(nickname));
    r15 = DYMsg(arg0, @selector(secUid));
    r16 = DYMsg(g_data_0x88e010, @selector(setObject:forKeyedSubscript:), r14, r15);

label_0x2005b4: ;
    r17 = DYMsg(arg0, @selector(uid));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x200604;
    r19 = DYMsg(arg1, @selector(nickname));
    r20 = DYMsg(arg0, @selector(uid));
    r21 = DYMsg(g_data_0x88e010, @selector(setObject:forKeyedSubscript:), r19, r20);

label_0x200604: ;
    r22 = DYMsg(arg1, @selector(douyinId));
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x20063c;
    r24 = DYMsg(arg1, @selector(douyinId));
    r25 = DYMsg(arg0, @selector(setDouyinId:), r24);

label_0x20063c: ;
    r26 = DYMsg(arg1, @selector(ipLocation));
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x200674;
    r28 = DYMsg(arg1, @selector(ipLocation));
    r29 = DYMsg(arg0, @selector(setIpLocation:), r28);

label_0x200674: ;
    r30 = DYMsg(arg1, @selector(avatarURL));
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x2006ac;
    r32 = DYMsg(arg1, @selector(avatarURL));
    r33 = DYMsg(arg0, @selector(setAvatarURL:), r32);
    r34 = DYMsg(arg1, @selector(followerCount));
    if (r34 < 1) goto label_0x2006c4;
    r35 = DYMsg(arg1, @selector(followerCount));
    r36 = DYMsg(arg0, @selector(setFollowerCount:), r35);

label_0x2006c4: ;
    r37 = DYMsg(arg0, @selector(secUid));
    r38 = DYMsg(r37, @selector(length));
    if (r38) goto label_0x200714;
    r39 = DYMsg(arg1, @selector(secUid));
    r40 = DYMsg(r39, @selector(length));
    if (!r40) goto label_0x200718;
    r41 = DYMsg(arg1, @selector(secUid));
    r42 = DYMsg(arg0, @selector(setSecUid:), r41);

label_0x200718: ;
    r43 = DYMsg(arg0, @selector(uid));
    r44 = DYMsg(r43, @selector(length));
    if (r44) goto label_0x200768;
    r45 = DYMsg(arg1, @selector(uid));
    r46 = DYMsg(r45, @selector(length));
    if (!r46) goto label_0x20076c;
    r47 = DYMsg(arg1, @selector(uid));
    r48 = DYMsg(arg0, @selector(setUid:), r47);
    return arg0;

label_0x2006ac: ;
label_0x200714: ;
label_0x200768: ;
label_0x20076c: ;
    return (DYVal)DYVal();
}

// [0x20077c..0x200844] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x20077c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x20081c;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x200810;
    r6 = DYMsg(r4, @selector(isEqualToString:), @"?");
    if ((r6 & 1)) goto label_0x200810;
    r7 = DYMsg(r4, @selector(isEqualToString:), @"-");
    if ((r7 & 1)) goto label_0x200810;
    r8 = DYMsg(r4, @selector(isEqualToString:), @"未知");
    if ((r8 & 1)) goto label_0x200810;
    r9 = DYMsg(arg1, @selector(length));
    if (!r9) goto label_0x200834;
    r10 = DYMsg(r4, @selector(isEqualToString:), arg1);
    if (!(r10 & 1)) goto label_0x200834;

label_0x200810: ;
    goto label_0x200820;

label_0x20081c: ;
    return 0;

label_0x200834: ;
    r11 = hook_or_fn_0x200844(r4);
    goto label_0x200814;

label_0x200814: ;
label_0x200820: ;
    return (DYVal)DYVal();
}

// [0x200844..0x200924] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x200844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x20089c;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(length));
    if (r5 >= 4) goto label_0x2008a4;
    goto label_0x2008f8;

label_0x20089c: ;
    goto label_0x2008fc;

label_0x2008a4: ;
    r6 = DYMsg(r4, @selector(hasPrefix:), @"神秘人");
    if (!(r6 & 1)) goto label_0x2008bc;
    goto label_0x2008f8;

label_0x2008bc: ;
    if (g_data_0x88e040 != -1) goto label_0x20090c;

label_0x2008cc: ;
    r7 = DYMsg(r4, @selector(length));
    r8 = DYMsg(g_data_0x88e038, @selector(firstMatchInString:options:range:), r4, 0, 0);
    return (r8 != 0);

label_0x20090c: ;
    r9 = DYCallSDK(dispatch_once, 0x88e040, __global_block_0x200924);
    goto label_0x2008cc;

label_0x2008f8: ;
label_0x2008fc: ;
    return (DYVal)DYVal();
}

// [0x200924..0x200964] // GlobalBlock struct @ 0x742b50 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x200924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"^dou\\d{5,}$", 1, 0);
    g_data_0x88e038 = r1;
    return g_data_0x88e038;
}

// [0x200964..0x2009a0] // Keys: DYInsLiveMysteryRevealEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x200964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsLiveMysteryRevealEnabled");
    return r2;
}

// [0x2009a0..0x2009a8]
DYVal hook_or_fn_0x2009a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(reloadSnapshot));
}

// [0x2009a8..0x200a08] // GlobalBlock struct @ 0x742a80
DYVal __global_block_invoke_0x2009a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg1, @selector(lastSeenAt));
    r2 = DYMsg(arg2, @selector(lastSeenAt));
    if (d8 <= d0) goto label_0x2009e0;
    goto label_0x2009f4;
    r3 = DYMsg(arg1, @selector(lastSeenAt));
    r4 = DYMsg(arg2, @selector(lastSeenAt));
    return (d8 > d0);

label_0x2009e0: ;
label_0x2009f4: ;
    return (DYVal)DYVal();
}

// [0x2011e4..0x201200] // Refs: DILiveMysteryRosterVC
DYVal hook_or_fn_0x2011e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("DILiveMysteryRosterVC"), @selector(new));
    return r1;
}

// [0x201200..0x201228]
DYVal hook_or_fn_0x201200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88baf0 != -1) goto label_0x201214;
    return arg0;

label_0x201214: ;
    return DYCallSDK(dispatch_once, 0x88baf0, __global_block_0x201228);
}

// [0x201228..0x201670] // GlobalBlock struct @ 0x742a40 | Refs: HTSLiveUser, IESLiveIMMessageDispatcher, UIView, UIViewController
DYVal __global_block_invoke_0x201228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x0, local_0x140, local_0x170, local_0x180, local_0x30, local_0x60, local_0xa0, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d9 = 0.0;
    r1 = hook_or_fn_0x1ff318(v30, arg1, arg2, arg3);
    r2 = DYMsg(@[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xc0, 16);
    if (!r2) goto label_0x201388;

label_0x201290: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2012a0;
    r3 = DYCallSDK(objc_enumerationMutation, @[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"]]);
    r4 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 1);
    r6 = DYCallSDK(NSSelectorFromString, r5, 1);
    r7 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, r4), r6, 1);
    if (!r7) goto label_0x201370;
    r8 = DYCallSDK(method_getNumberOfArguments, r7, r6, 1);
    if (r8 != 3) goto label_0x201370;
    r9 = DYCallSDK(method_getReturnType, r7, (v29 - 0xb0), 12);
    r10 = DYCallSDK(method_getArgumentType, r7, 2, &local_0x140, 12);
    if ((*DYVal(v8)) != 0x76) goto label_0x201370;
    if (0 != 64) goto label_0x201370;
    r11 = DYCallSDK(imp_implementationWithBlock, &local_0x30, 2, &local_0x140, 12);
    r12 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, r4), r6, r11, 0x745de8);
    if ((r12 & 1)) goto label_0x20136c;
    r13 = DYCallSDK(imp_removeBlock, r11, r6, r11, 0x745de8);
    r14 = __Block_object_dispose(&local_0x180, 8, r11, 0x745de8);
    if ((0 + 1) < r2) goto label_0x201294;
    r15 = DYMsg(@[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xc0, 16);
    if (r15) goto label_0x201290;

label_0x201388: ;
    r16 = DYCallSDK(NSSelectorFromString, @"messageDidDispatch:");
    r17 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveIMMessageDispatcher"), r16);
    if (!r17) goto label_0x201418;
    r18 = DYCallSDK(method_getNumberOfArguments, r17, r16);
    if (r18 != 3) goto label_0x201418;
    r19 = DYCallSDK(imp_implementationWithBlock, &local_0x0, r16);
    r20 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveIMMessageDispatcher"), r16, r19, (&local_0x180 + 0x18));
    if ((r20 & 1)) goto label_0x201414;
    r21 = DYCallSDK(imp_removeBlock, r19, r16, r19, (&local_0x180 + 0x18));
    r22 = __Block_object_dispose(&local_0x180, 8, r19, (&local_0x180 + 0x18));

label_0x201418: ;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveUser")) goto label_0x201538;
    r23 = DYMsg(@[@"desensitizedNickname", @"nickname"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x180, 16);
    if (!r23) goto label_0x201538;

label_0x201474: ;

label_0x201478: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x201488;
    r24 = DYCallSDK(objc_enumerationMutation, @[@"desensitizedNickname", @"nickname"]);

label_0x201488: ;
    r25 = DYCallSDK(NSSelectorFromString, v8[0]);
    r26 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLiveUser"), r25);
    if (!r26) goto label_0x20151c;
    r27 = DYCallSDK(method_getNumberOfArguments, r26, r25);
    if (r27 != 2) goto label_0x20151c;
    r28 = DYCallSDK(method_getReturnType, r26, &local_0x170, 12);
    if (0 != 64) goto label_0x20151c;
    r29 = DYCallSDK(imp_implementationWithBlock, &local_0x140, &local_0x170, 12);
    r30 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"HTSLiveUser"), r25, r29, 0x201f94);
    if ((r30 & 1)) goto label_0x201518;
    r31 = DYCallSDK(imp_removeBlock, r29, r25, r29, 0x201f94);
    r32 = __Block_object_dispose(&local_0xa0, 8, r29, 0x201f94);
    if ((0 + 1) < r23) goto label_0x201478;
    r33 = DYMsg(@[@"desensitizedNickname", @"nickname"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x180, 16);
    if (r33) goto label_0x201474;

label_0x201538: ;
    r34 = DYCallSDK(imp_implementationWithBlock, &local_0x180);
    r35 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r36 = hook_or_fn_0x190c48(r35, @selector(viewDidAppear:), r34, (d9 + 0x18));
    if ((r36 & 1)) goto label_0x2015ac;
    r37 = DYCallSDK(imp_removeBlock, r34, @selector(viewDidAppear:), r34, (d9 + 0x18));

label_0x2015ac: ;
    r38 = DYCallSDK(imp_implementationWithBlock, (v29 - 0xb0));
    r39 = DYMsg(objc_getClass("UIView"), @selector(class));
    r40 = hook_or_fn_0x190c48(r39, @selector(didMoveToWindow), r38, @selector(setDanmakuGlass:));
    if ((r40 & 1)) goto label_0x201610;
    r41 = DYCallSDK(imp_removeBlock, r38, @selector(didMoveToWindow), r38, @selector(setDanmakuGlass:));
    r42 = __Block_object_dispose(&local_0xa0, 8, r38, @selector(setDanmakuGlass:));
    r43 = __Block_object_dispose(&local_0x140, 8, r38, @selector(setDanmakuGlass:));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x20162c;
    return r43;

label_0x20162c: ;
    goto label_0x201658;
    r44 = __Block_object_dispose(&local_0xa0, 8);
    goto label_0x201644;

label_0x201644: ;
    goto label_0x201660;
    goto label_0x201660;

label_0x201658: ;
    r45 = __Block_object_dispose(&local_0x180, 8);
    goto label_0x20166c;
    r46 = __Unwind_Resume(r45, 8);

label_0x201294: ;
label_0x2012a0: ;
label_0x20136c: ;
label_0x201370: ;
label_0x201414: ;
label_0x201518: ;
label_0x20151c: ;
label_0x201610: ;
label_0x201660: ;
label_0x20166c: ;
    return (DYVal)DYVal();
}

// [0x201670..0x201cc0] // Refs: NSArray, NSData
DYVal hook_or_fn_0x201670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x200964(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x201c94;
    r2 = hook_or_fn_0x200964(arg2, arg1, arg2, v30);
    if (!arg2) goto label_0x201c90;
    if (!r2) goto label_0x201c90;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x2016c8;
    goto label_0x2016fc;

label_0x2016c8: ;
    r5 = hook_or_fn_0x203a4c(arg2, @"object");
    r6 = hook_or_fn_0x203a4c(r5, @"messagesArray");
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7);
    if ((r8 & 1)) goto label_0x201728;
    r9 = hook_or_fn_0x203a4c(arg2, @"messages");
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10);
    if (!(r11 & 1)) goto label_0x201c8c;
    r12 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0xe0, 16);
    if (!r12) goto label_0x201c80;

label_0x201764: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x201774;
    r13 = DYCallSDK(objc_enumerationMutation, r9);

label_0x201774: ;
    if (!300) goto label_0x201c80;
    r14 = hook_or_fn_0x203a4c(v8[0], @"method");
    r15 = hook_or_fn_0x2a18cc(r14, @"method");
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x2017cc;
    r17 = hook_or_fn_0x203a4c(v8[0], @"payload");
    goto label_0x201848;

label_0x2017cc: ;
    r18 = hook_or_fn_0x203a4c(r17, @"common");
    r19 = hook_or_fn_0x203a4c(r18, @"method");
    r20 = hook_or_fn_0x2a18cc(r19, @"method");
    r21 = hook_or_fn_0x203a4c(r17, @"data");

label_0x201848: ;
    r22 = DYMsg(objc_getClass("NSData"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x201c58;
    r24 = DYMsg(r21, @selector(length));
    if (!r24) goto label_0x201c58;
    r25 = hook_or_fn_0x200964(r21, r22);
    if (!r25) goto label_0x201c50;
    r26 = DYMsg(r20, @selector(length));
    if (!r26) goto label_0x201c50;
    r27 = DYMsg(r21, @selector(length));
    if (!r27) goto label_0x201c50;
    r28 = DYMsg(r21, @selector(length));
    if (r28 > 0x400000) goto label_0x201c50;
    r29 = DYMsg(r20, @selector(isEqualToString:), @"WebcastMemberMessage");
    if (!(r29 & 1)) goto label_0x2018b0;
    goto label_0x2018cc;

label_0x2018b0: ;
    r30 = DYMsg(r20, @selector(isEqualToString:), @"WebcastChatMessage");
    if (!(r30 & 1)) goto label_0x201970;

label_0x2018cc: ;

label_0x2018d4: ;
    r31 = hook_or_fn_0x2a6710(r21);
    r32 = hook_or_fn_0x2a4d9c(r31);
    r33 = DYMsg(r32, @selector(count));
    if (!r33) goto label_0x201c4c;
    r34 = hook_or_fn_0x2a4ffc(r32, 1);
    r35 = hook_or_fn_0x2a4d9c(r34, 1);
    r36 = hook_or_fn_0x2a50d0(r35, 3);
    r37 = hook_or_fn_0x2a1c1c(r36, 3);
    if (!r37) goto label_0x201998;
    goto label_0x2019fc;

label_0x201970: ;
    r38 = DYMsg(r37, @selector(isEqualToString:), @"WebcastGiftMessage");
    if (!r38) goto label_0x201c50;
    goto label_0x2018d4;

label_0x201998: ;
    r39 = hook_or_fn_0x2a5074(7, 27);
    r40 = hook_or_fn_0x2a1c1c(r39, 27);
    r41 = hook_or_fn_0x2a4ffc(r36, 2);
    r42 = DYMsg(r41, @selector(length));
    if (!r42) goto label_0x201c40;
    r43 = hook_or_fn_0x2a4d9c(r41, 2);
    r44 = DYMsg(r43, @selector(count));
    if (!r44) goto label_0x201c38;
    r45 = hook_or_fn_0x2a50d0(r43, 0x404);
    r46 = hook_or_fn_0x2a1c1c(r45, 0x404);
    if (!r46) goto label_0x201a7c;
    goto label_0x201ad4;
    r47 = hook_or_fn_0x2a50d0(r43, 1);
    r48 = hook_or_fn_0x2a1c1c(r47, 1);
    r49 = hook_or_fn_0x2a5074(r43, 3);
    r50 = hook_or_fn_0x2a5074(r43, 38);
    r51 = DYMsg(r50, @selector(length));
    if (!r51) goto label_0x201b18;
    goto label_0x201b30;
    r52 = hook_or_fn_0x2a50d0(r43, 2);

label_0x201b30: ;
    r53 = hook_or_fn_0x2a5074(r43, 46);
    r54 = hook_or_fn_0x2a50d0(r43, 66);
    r55 = DYMsg(r54, @selector(integerValue));
    r56 = hook_or_fn_0x2a5074(r43, 68);
    r57 = hook_or_fn_0x2a50d0(r43, 71);
    r58 = DYMsg(r57, @selector(integerValue));
    r59 = hook_or_fn_0x2a50d0(r43, 72);
    r60 = DYMsg(r59, @selector(integerValue));
    r61 = hook_or_fn_0x2a5074(r43, 73);
    r62 = hook_or_fn_0x203bdc(((r40 == 0) ? DYVal(@"" ) : DYVal(r40)), @"送礼", r53, ((r48 == 0) ? DYVal(@"" ) : DYVal(r48)));
    if ((r45 + 1) < r12) goto label_0x201768;
    r63 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0xe0, 16);
    if (r63) goto label_0x201764;
    if (!(r45 + 1)[0x20][0x8][0x18]) goto label_0x201ca4;
    return ((r45 + 1)[0x20][0x8][0x18])(@"method", (r45 + 1)[0x28], (*DYVal(v8)), &local_0xe0);
    if (stack_chk_guard != (r45 + 1)[0x20][0x8][0x18]) goto label_0x201cbc;
    return @"method";

label_0x201cbc: ;

label_0x2016fc: ;
label_0x201728: ;
label_0x201768: ;
label_0x2019fc: ;
label_0x201a7c: ;
label_0x201ad4: ;
label_0x201b18: ;
label_0x201c38: ;
label_0x201c40: ;
label_0x201c4c: ;
label_0x201c50: ;
label_0x201c58: ;
label_0x201c80: ;
label_0x201c8c: ;
label_0x201c90: ;
label_0x201c94: ;
label_0x201ca4: ;
    return (DYVal)DYVal();
}

// [0x201cc0..0x201f7c]
DYVal hook_or_fn_0x201cc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v30;
    r1 = hook_or_fn_0x200964(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x201f60;
    r2 = hook_or_fn_0x200964(arg2, arg1, arg2, v30);
    if (!arg2) goto label_0x201f58;
    if (!r2) goto label_0x201f58;
    r3 = DYMsg(arg2, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, arg1, arg2, v30);
    r5 = hook_or_fn_0x2f751c(arg2, @"common", arg2, v30);
    if (!r5) goto label_0x201d80;
    r6 = hook_or_fn_0x2f751c(r5, @"roomId", arg2, v30);
    r7 = hook_or_fn_0x2a1c1c(r6, @"roomId", arg2, v30);
    r8 = hook_or_fn_0x203b00(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), arg1, arg2, v30);
    r9 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(containsString:), @"MemberMessage");
    if (!(r9 & 1)) goto label_0x201da4;
    goto label_0x201dd8;

label_0x201da4: ;
    r10 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(containsString:), @"ChatMessage");
    if (!(r10 & 1)) goto label_0x201dc0;
    goto label_0x201dd8;

label_0x201dc0: ;
    r11 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(containsString:), @"GiftMessage");
    if (!r11) goto label_0x201f4c;

label_0x201dd8: ;
    r12 = hook_or_fn_0x2f751c(arg2, @"user");
    if (!r12) goto label_0x201f48;
    r13 = hook_or_fn_0x202d94(r12, @"user");
    if (!r13) goto label_0x201e28;
    r14 = hook_or_fn_0x202dd8(arg2, @"Msg");
    r15 = hook_or_fn_0x202dd8(r12, @"LiveUser");

label_0x201e28: ;
    r16 = hook_or_fn_0x203430(r12, @[@"secUid", @"secUserID", @"sec_uid"]);
    r17 = hook_or_fn_0x203430(r12, @[@"idStr", @"id_p", @"userID", @"id_str"]);
    r18 = hook_or_fn_0x203430(r12, @[@"webcastUid", @"webcast_uid"]);
    r19 = hook_or_fn_0x203430(r12, @[@"nickname", @"nickName"]);
    r20 = hook_or_fn_0x203430(r12, @[@"desensitizedNickname", @"desensitized_nickname"]);
    r21 = hook_or_fn_0x203430(r12, @[@"displayId", @"displayID", @"uniqueID", @"shortId"]);
    r22 = hook_or_fn_0x2034fc(r12, @[@"mysteryMan", @"mystery_man"]);
    r23 = hook_or_fn_0x2034fc(r12, @[@"isAnonymous", @"is_anonymous"]);
    r24 = hook_or_fn_0x2034fc(r12, @[@"consumeDiamondLevel", @"level"]);
    r25 = hook_or_fn_0x203bdc(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @[@"consumeDiamondLevel", @"level"], r16, r22);
    if (!arg0[0x20][0x8][0x18]) goto label_0x201f6c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, r22);
    return arg1;

label_0x201d80: ;
label_0x201f48: ;
label_0x201f4c: ;
label_0x201f58: ;
label_0x201f60: ;
label_0x201f6c: ;
    return (DYVal)DYVal();
}

// [0x201f7c..0x2021bc] // Refs: NSString
DYVal hook_or_fn_0x201f7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x201fb4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    goto label_0x201fb8;

label_0x201fb4: ;

label_0x201fb8: ;
    r2 = hook_or_fn_0x203a20();
    r3 = (g_data_0x88b678)(0x88b678);
    if (!r2) goto label_0x202044;
    if (((*DYVal(r3)) & 1)) goto label_0x202044;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, 0, r4);
    if (!(r5 & 1)) goto label_0x202044;
    r6 = DYMsg(0, @selector(length));
    if (!r6) goto label_0x202044;
    r7 = hook_or_fn_0x200844(0, r4);
    if (!(r7 & 1)) goto label_0x202044;
    *r3 = 1;
    r8 = hook_or_fn_0x203a20(0, r4);
    if (!r8) goto label_0x20203c;
    r9 = DYMsg(0, @selector(length));
    if (!r9) goto label_0x20203c;
    r10 = DYMsg(0, @selector(containsString:), @" (");
    if (!r10) goto label_0x202060;
    r11 = DYMsg(0, @selector(hasSuffix:), @")");
    if (!(r11 & 1)) goto label_0x202060;

label_0x20203c: ;
    goto label_0x202174;
    return 0;

label_0x202060: ;
    r12 = hook_or_fn_0x1ff318();
    r13 = hook_or_fn_0x203a4c(arg1, @"secUid");
    r14 = hook_or_fn_0x1ff340(r13, @"secUid");
    r15 = hook_or_fn_0x203a4c(arg1, @"idStr");
    r16 = hook_or_fn_0x1ff404(r15, @"idStr");
    r17 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, @"idStr");
    r18 = DYMsg(r14, @selector(length));
    if (!r18) goto label_0x2020e8;
    r19 = DYMsg(g_data_0x88e010, @selector(objectForKeyedSubscript:), r14);
    goto label_0x2020ec;

label_0x2020e8: ;
    r20 = DYMsg(0, @selector(length));
    if (r20) goto label_0x202118;
    r21 = DYMsg(r16, @selector(length));
    if (!r21) goto label_0x202118;
    r22 = DYMsg(g_data_0x88e010, @selector(objectForKeyedSubscript:), r16);
    r23 = DYMsg(r22, @selector(length));
    if (r23) goto label_0x202148;
    r24 = hook_or_fn_0x200844(0, r16);
    if (!r24) goto label_0x202148;
    r25 = DYMsg(g_data_0x88e008, @selector(objectForKeyedSubscript:), 0);
    r26 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, 0);
    r27 = hook_or_fn_0x20077c(r25, 0, 0);
    if (!r27) goto label_0x202164;
    goto label_0x202168;

label_0x202164: ;
    *0 = 0;
    r28 = DYMsg(0, @selector(length));
    if (!r28) goto label_0x2021ac;
    r29 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ (%@)");
    goto label_0x2021b4;
    goto label_0x20204c;

label_0x202044: ;
label_0x20204c: ;
label_0x2020ec: ;
label_0x202118: ;
label_0x202148: ;
label_0x202168: ;
label_0x202174: ;
label_0x2021ac: ;
label_0x2021b4: ;
    return (DYVal)DYVal();
}

// [0x2021bc..0x202248]
DYVal hook_or_fn_0x2021bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    if (!arg0[0x20][0x8][0x18]) goto label_0x2021e0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x2021e0: ;
    r1 = hook_or_fn_0x2022ec();
    if (!r1) goto label_0x20223c;
    r2 = DYMsg(arg1, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2);
    r4 = hook_or_fn_0x202318(r3);
    if (!r4) goto label_0x202238;
    *&local_0x28 = /* weak */ arg1;
    r5 = DYCallSDK(dispatch_time, 0, 0xaba9500);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, &local_0x0);
    return arg1;

label_0x202238: ;
label_0x20223c: ;
    return (DYVal)DYVal();
}

// [0x202248..0x2022ec]
DYVal hook_or_fn_0x202248(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    if (!arg0[0x20][0x8][0x18]) goto label_0x20226c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x20226c: ;
    r1 = hook_or_fn_0x2022ec();
    if (!r1) goto label_0x2022e0;
    r2 = DYMsg(arg1, @selector(window));
    if (!r2) goto label_0x2022e0;
    r3 = DYMsg(arg1, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3);
    r5 = hook_or_fn_0x202318(r4);
    if (!r5) goto label_0x2022dc;
    *&local_0x28 = /* weak */ arg1;
    r6 = DYCallSDK(dispatch_time, 0, 0xbebc200);
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, &local_0x0);
    return arg1;

label_0x2022dc: ;
label_0x2022e0: ;
    return (DYVal)DYVal();
}

// [0x2022ec..0x202318] // Keys: DYInsLiveMysteryCardButtonEnabled
DYVal hook_or_fn_0x2022ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x200964(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x202310;
    return hook_or_fn_0x203934(@"DYInsLiveMysteryCardButtonEnabled", 1, arg2, arg3);

label_0x202310: ;
    return v0;
}

// [0x202318..0x2023b0]
DYVal hook_or_fn_0x202318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x202388;
    r2 = DYMsg(arg0, @selector(hasPrefix:), @"IESLive");
    if ((r2 & 1)) goto label_0x202350;
    r3 = DYMsg(arg0, @selector(hasPrefix:), @"HTSLive");
    if (!r3) goto label_0x202388;

label_0x202350: ;
    r4 = DYMsg(arg0, @selector(containsString:), @"UserPreview");
    if ((r4 & 1)) goto label_0x202380;
    r5 = DYMsg(arg0, @selector(containsString:), @"UserCard");
    if ((r5 & 1)) goto label_0x202380;
    r6 = DYMsg(arg0, @selector(containsString:), @"AudienceCard");
    if (!(r6 & 1)) goto label_0x20239c;

label_0x202380: ;
    goto label_0x20238c;

label_0x202388: ;
    return 0;

label_0x20239c: ;
    r7 = DYMsg(arg0, @selector(containsString:), @"ProfileCard");
    goto label_0x20238c;

label_0x20238c: ;
    return (DYVal)DYVal();
}

// [0x2023b0..0x202414]
DYVal hook_or_fn_0x2023b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x20240c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x20240c;
    r2 = hook_or_fn_0x202414(*(arg0 + 0x20), *(arg0 + 0x20), arg2, arg3);
    return *(arg0 + 0x20);

label_0x20240c: ;
    return v0;
}

// [0x202414..0x202d94] // Refs: DAITheme, DILiveMysteryRecord, NSArray, NSLayoutConstraint
DYVal hook_or_fn_0x202414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111;
    DYVal local_0x48, local_0x70, local_0xb0, local_0xb8, local_0xd0;
    DYVal stack_chk_guard, v2, v30, v8;
    r1 = hook_or_fn_0x2022ec(arg1, arg1, v30, arg3);
    if (!arg1) goto label_0x202d68;
    if (!r1) goto label_0x202d68;
    r2 = DYMsg(arg1, @selector(window));
    if (!r2) goto label_0x202d68;
    r3 = DYMsg(arg1, @selector(viewWithTag:), 0x4d595354);
    if (r3) goto label_0x202d68;
    r4 = hook_or_fn_0x202d94(r3, arg1, 0x4d595354, arg3);
    if (!r4) goto label_0x2024a4;
    r5 = hook_or_fn_0x202dd8(arg0, @"UserCardOwner", 0x4d595354, arg3);
    if (arg1 == arg0) goto label_0x2024a4;
    r6 = hook_or_fn_0x202dd8(arg1, @"UserCardView", 0x4d595354, arg3);
    r7 = hook_or_fn_0x1ff318(arg1, @"UserCardView", 0x4d595354, arg3);
    r8 = hook_or_fn_0x2031fc(arg0, 0, 0x4d595354, arg3);
    if (!r8) goto label_0x202528;

label_0x2024c8: ;
    r9 = hook_or_fn_0x203430(r8, @[@"secUid", @"secUserID", @"sec_uid"]);
    r10 = hook_or_fn_0x1ff340(r9, @[@"secUid", @"secUserID", @"sec_uid"]);
    r11 = hook_or_fn_0x203430(r8, @[@"idStr", @"id_p", @"userID", @"uid"]);
    r12 = hook_or_fn_0x1ff404(r11, @[@"idStr", @"id_p", @"userID", @"uid"]);
    goto label_0x202560;

label_0x202528: ;
    if (arg1 == arg0) goto label_0x20254c;
    r13 = hook_or_fn_0x2031fc(arg1, 0);
    if (r13) goto label_0x2024c8;
    goto label_0x202550;

label_0x20254c: ;

label_0x202550: ;
    r14 = DYMsg(@"", @selector(length));
    if (!arg0) goto label_0x2025a0;
    if (r14) goto label_0x2025a0;
    r15 = hook_or_fn_0x203430(arg0, @[@"secUid", @"secUserID", @"sec_uid", @"targetSecUid", @"secTargetUid"]);
    r16 = hook_or_fn_0x1ff340(r15, @[@"secUid", @"secUserID", @"sec_uid", @"targetSecUid", @"secTargetUid"]);
    r17 = DYMsg(@"", @selector(length));
    if (!arg0) goto label_0x2025e0;
    if (r17) goto label_0x2025e0;
    r18 = hook_or_fn_0x203430(arg0, @[@"userID", @"targetUid", @"targetUserID", @"uid", @"idStr"]);
    r19 = hook_or_fn_0x1ff404(r18, @[@"userID", @"targetUid", @"targetUserID", @"uid", @"idStr"]);
    r20 = DYMsg(r16, @selector(length));
    if (arg1 == arg0) goto label_0x202624;
    if (r20) goto label_0x202624;
    r21 = hook_or_fn_0x203430(arg1, @[@"secUid", @"secUserID", @"sec_uid", @"targetSecUid"]);
    r22 = hook_or_fn_0x1ff340(r21, @[@"secUid", @"secUserID", @"sec_uid", @"targetSecUid"]);
    r23 = DYMsg(r19, @selector(length));
    if (arg1 == arg0) goto label_0x202668;
    if (r23) goto label_0x202668;
    r24 = hook_or_fn_0x203430(arg1, @[@"userID", @"targetUid", @"targetUserID", @"uid", @"idStr"]);
    r25 = hook_or_fn_0x1ff404(r24, @[@"userID", @"targetUid", @"targetUserID", @"uid", @"idStr"]);

label_0x202668: ;
    if (!(1 & 1)) goto label_0x202680;
    goto label_0x2026e8;

label_0x202680: ;
    r26 = hook_or_fn_0x203430(0, @[@"nickname", @"nickName"]);
    r27 = hook_or_fn_0x203430(0, @[@"desensitizedNickname", @"desensitized_nickname"]);
    r28 = hook_or_fn_0x2034fc(0, @[@"mysteryMan", @"mystery_man"]);
    r29 = hook_or_fn_0x2034fc(0, @[@"isAnonymous", @"is_anonymous"]);

label_0x2026e8: ;
    r30 = hook_or_fn_0x2035ac(arg1, &local_0xb0);
    if (((r28 != 1) & 1)) goto label_0x20272c;
    r31 = hook_or_fn_0x200844(r27, &local_0xb0);
    if ((r31 & 1)) goto label_0x20272c;
    r32 = hook_or_fn_0x200844(r26, &local_0xb0);
    if ((r32 & 1)) goto label_0x20272c;
    r33 = DYMsg(r30, @selector(length));
    if (!r33) goto label_0x202d80;

label_0x20272c: ;
    r34 = hook_or_fn_0x200844(r27);
    if ((r34 & 1)) goto label_0x202760;
    r35 = hook_or_fn_0x200844(r26);

label_0x202760: ;
    r36 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0);
    r37 = DYMsg(r22, @selector(length));
    if (!r37) goto label_0x2027ac;
    r38 = DYMsg(@"sec:", @selector(stringByAppendingString:), r22);
    r39 = DYMsg(g_data_0x88e000, @selector(objectForKeyedSubscript:), r38);
    if (r39) goto label_0x2028bc;
    r40 = DYMsg(r25, @selector(length));
    if (!r40) goto label_0x2027e4;
    r41 = DYMsg(@"uid:", @selector(stringByAppendingString:), r25);
    r42 = DYMsg(g_data_0x88e000, @selector(objectForKeyedSubscript:), r41);
    if (r42) goto label_0x2028bc;
    r43 = DYMsg(((r35 != 0) ? r26 : ((r30 == 0) ? DYVal(@"神秘人" ) : DYVal(r30))), @selector(length));
    if (!r43) goto label_0x202898;
    r44 = DYMsg(g_data_0x88e000, @selector(allValues));
    r45 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xd0, 16);
    if (!r45) goto label_0x2028a0;

label_0x202820: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x202830;
    r46 = DYCallSDK(objc_enumerationMutation, r44);

label_0x202830: ;
    r47 = DYMsg(v8[0], @selector(displayAlias));
    r48 = DYMsg(r47, @selector(isEqualToString:), ((r35 != 0) ? r26 : ((r30 == 0) ? DYVal(@"神秘人" ) : DYVal(r30))));
    if (r48) goto label_0x2028a8;
    r49 = DYMsg(v8[0], @selector(aliasHistory));
    r50 = DYMsg(r49, @selector(containsObject:), ((r35 != 0) ? r26 : ((r30 == 0) ? DYVal(@"神秘人" ) : DYVal(r30))));
    if (r50) goto label_0x2028ac;
    if ((0 + 1) < r45) goto label_0x202824;
    r51 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xd0, 16);
    if (r51) goto label_0x202820;
    goto label_0x2028b0;

label_0x202898: ;
    goto label_0x2028bc;

label_0x2028a0: ;
    goto label_0x2028b8;

label_0x2028b0: ;
    r52 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0);
    if (!0) goto label_0x2028d0;
    goto label_0x2029e0;

label_0x2028d0: ;
    r53 = DYMsg(objc_getClass("DILiveMysteryRecord"), @selector(new));
    r54 = DYMsg((*DYVal(v8)), @selector(length));
    if (!r54) goto label_0x202910;
    r55 = DYMsg(@"sec:", @selector(stringByAppendingString:), (*DYVal(v8)));
    goto label_0x202960;

label_0x202910: ;
    r56 = DYMsg(r50, @selector(length));
    if (!r56) goto label_0x20293c;
    r57 = DYMsg(@"uid:", @selector(stringByAppendingString:), r50);
    goto label_0x202960;

label_0x20293c: ;
    r58 = DYMsg(@"alias:", @selector(stringByAppendingString:), ((r35 != 0) ? r26 : ((r30 == 0) ? DYVal(@"神秘人" ) : DYVal(r30))));
    r59 = DYMsg(r53, @selector(setRecordKey:), r58);
    if (!1) goto label_0x202970;

label_0x202970: ;
    if (!0) goto label_0x202978;

label_0x202978: ;
    if (!r54) goto label_0x202984;

label_0x202984: ;
    r60 = DYMsg(r53, @selector(setSecUid:), (*DYVal(v8)));
    r61 = DYMsg(r53, @selector(setUid:), r50);
    r62 = DYMsg(r53, @selector(setDisplayAlias:), ((r35 != 0) ? r26 : ((r30 == 0) ? DYVal(@"神秘人" ) : DYVal(r30))));
    r63 = hook_or_fn_0x20077c(r26, ((r35 != 0) ? r26 : ((r30 == 0) ? DYVal(@"神秘人" ) : DYVal(r30))), ((r35 != 0) ? r26 : ((r30 == 0) ? DYVal(@"神秘人" ) : DYVal(r30))));
    if (!r63) goto label_0x2029d0;
    r64 = DYMsg(r53, @selector(setRealNickname:), r26);

label_0x2029c4: ;
    r65 = DYMsg(r53, @selector(setState:), v2);
    goto label_0x2029e0;
    r66 = DYMsg((*DYVal(v8)), @selector(length));
    if (r66) goto label_0x2029e0;
    r67 = DYMsg(r50, @selector(length));
    if (!r67) goto label_0x202d88;
    if (!r53) goto label_0x202d64;
    r68 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r69 = DYMsg(r68, @selector(setTag:), 0x4d595354);
    r70 = DYMsg(r68, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r71 = DYMsg(r53, @selector(realNickname));
    r72 = DYMsg(r71, @selector(length));
    if (!r72) goto label_0x202a94;
    r73 = DYMsg(r53, @selector(realNickname));
    r74 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"真身：%@");
    goto label_0x202a9c;

label_0x202a94: ;

label_0x202a9c: ;
    r75 = DYMsg(r68, @selector(setTitle:forState:), @"查真身", 0);
    r76 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"查真身", 0);
    r77 = DYMsg(r68, @selector(titleLabel));
    r78 = DYMsg(r77, @selector(setFont:), r76);
    r79 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r80 = DYMsg(r68, @selector(setTitleColor:forState:), r79, 0);
    r81 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r82 = DYMsg(r68, @selector(setBackgroundColor:), r81);
    r83 = DYMsg(r68, @selector(setContentEdgeInsets:), r81);
    r84 = DYMsg(r68, @selector(layer));
    r85 = DYMsg(r84, @selector(setCornerRadius:), 14);
    r86 = DYMsg(r68, @selector(layer));
    r87 = DYMsg(r86, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r88 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r89 = DYMsg(r88, @selector(CGColor));
    r90 = DYMsg(r68, @selector(layer));
    r91 = DYMsg(r90, @selector(setShadowColor:), r89);
    r92 = DYMsg(r68, @selector(layer));
    r93 = DYMsg(r92, @selector(setShadowOpacity:), r89);
    r94 = DYMsg(r68, @selector(layer));
    r95 = DYMsg(r94, @selector(setShadowRadius:), r89);
    r96 = DYMsg(r68, @selector(layer));
    r97 = DYMsg(r96, @selector(setShadowOffset:), r89);
    r98 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x48);
    r99 = DYMsg(r68, @selector(addAction:forControlEvents:), r98, 64);
    r100 = DYMsg(arg1, @selector(addSubview:), r68);
    r101 = DYMsg(r68, @selector(topAnchor));
    r102 = DYMsg(arg1, @selector(safeAreaLayoutGuide));
    r103 = DYMsg(r102, @selector(topAnchor));
    r104 = DYMsg(r101, @selector(constraintEqualToAnchor:constant:), r103, 64);
    r105 = DYMsg(r68, @selector(trailingAnchor));
    r106 = DYMsg(arg1, @selector(trailingAnchor));
    r107 = DYMsg(r105, @selector(constraintEqualToAnchor:constant:), r106, 64);
    r108 = DYMsg(r68, @selector(heightAnchor));
    r109 = DYMsg(r108, @selector(constraintEqualToConstant:), r106);
    r110 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb8, 3);
    r111 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r110);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x202d90;
    return arg0;

label_0x202d80: ;
    goto label_0x2029f0;

label_0x202d88: ;
    goto label_0x2029c4;

label_0x202d90: ;

label_0x2024a4: ;
label_0x202560: ;
label_0x2025a0: ;
label_0x2025e0: ;
label_0x202624: ;
label_0x2027ac: ;
label_0x2027e4: ;
label_0x202824: ;
label_0x2028a8: ;
label_0x2028ac: ;
label_0x2028b8: ;
label_0x2028bc: ;
label_0x202960: ;
label_0x2029d0: ;
label_0x2029e0: ;
label_0x2029f0: ;
label_0x202d64: ;
label_0x202d68: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DILiveMysterySettingsVC

@implementation DILiveMysterySettingsVC

// [0x200a08..0x200a74] // Keys: DYInsLiveMysteryDataChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(setTitle:), @"神秘人真实信息");
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveMysterySettingsVC")), @selector(viewDidLoad));
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(addObserver:selector:name:object:), self, @selector(refresh), @"DYInsLiveMysteryDataChangedNotification", 0);
    return;
}

// [0x200a74..0x200ac0]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveMysterySettingsVC")), @selector(dealloc));
    return;
}

// [0x200ac0..0x200b20]
- (void)refresh {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x200afc;
    r2 = DYMsg(self, @selector(tableView));
    r3 = DYMsg(r2, @selector(reloadData));
    return;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;

label_0x200afc: ;
    return;
}

// [0x200b20..0x200b24]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 3;
}

// [0x200b24..0x200b38]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return ((numberOfRowsInSection == 0) ? DYVal(4 ) : DYVal(2));
}

// [0x200b38..0x200b64]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal tmp1;
    tmp1 = ((titleForHeaderInSection == 0) ? @"功能开关" : ((titleForHeaderInSection == 1) ? DYVal(@"本场名单与缓存" ) : DYVal(@"Runtime 探针")));
    return tmp1;
}

// [0x200b64..0x201030] // Keys: DYInsLiveMysteryProbeEnabled, DYInsLiveMysteryRevealEnabled
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x10, local_0x38, local_0x60, local_0x88, local_0xb0, local_0xd8;
    DYVal stack_chk_guard, v0, v29, v8;
    r1 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r1) goto label_0x200bb8;
    r2 = DYMsg(cellForRowAtIndexPath, @selector(section));
    r3 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r2 != 1) goto label_0x200dd4;
    if (!r3) goto label_0x200f1c;
    goto label_0x200de8;

label_0x200bb8: ;
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa8), (v29 - 0xd0), 5);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xd8, &local_0xb0, 5);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x60, 5);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x10, 5);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 4);
    r9 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r10 = DYMsg(r8, @selector(objectAtIndexedSubscript:), r9);
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"k");
    r12 = DYMsg(r11, @selector(isEqualToString:), @"DYInsLiveMysteryRevealEnabled");
    if (!r12) goto label_0x200e00;
    r13 = hook_or_fn_0x200964(r12, @"DYInsLiveMysteryRevealEnabled", 4);
    goto label_0x200e2c;

label_0x200dd4: ;
    if (!v0) goto label_0x200f74;
    r14 = hook_or_fn_0x316648(@"复制探针采样日志", 0, @"doc.on.doc", 1);
    goto label_0x201008;

label_0x200e00: ;
    r15 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"d");
    r16 = DYMsg(r15, @selector(boolValue));
    r17 = hook_or_fn_0x203934(r11, r16, @"d");

label_0x200e2c: ;
    r18 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"t");
    r19 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"s");
    r20 = hook_or_fn_0x316648(r18, 0, r19, 0);
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r17, self, @selector(onSwitch:));
    r22 = DYMsg(r21, @selector(setAccessibilityIdentifier:), r11);
    r23 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"t");
    r24 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"i");
    r25 = hook_or_fn_0x316cd0(r21, self, r23, r24);
    r26 = DYMsg(r20, @selector(setAccessoryView:), r25);
    r27 = DYMsg(r20, @selector(setSelectionStyle:), 0);
    goto label_0x201000;

label_0x200f1c: ;
    r28 = hook_or_fn_0x2046a4();
    r29 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 位");
    r30 = hook_or_fn_0x316ab8(@"查看本场神秘人名单", r29, @"person.2.fill", 1);
    goto label_0x201004;

label_0x200f74: ;
    r31 = hook_or_fn_0x316648(@"轻量 Runtime 探针模式", 0, @"ladybug", 0);
    r32 = hook_or_fn_0x202d94(r31, 0, @"ladybug", 0);
    r33 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r32, r29, @selector(onSwitch:));
    r34 = DYMsg(r33, @selector(setAccessibilityIdentifier:), @"DYInsLiveMysteryProbeEnabled");
    r35 = hook_or_fn_0x316cd0(r33, r29, @"Runtime 探针", @"开启后进入直播间或点击神秘人资料卡时记录真实类继承链、property 与 ivar，便于核对不同抖音版本字段。");
    r36 = DYMsg(r31, @selector(setAccessoryView:), r35);
    r37 = DYMsg(r31, @selector(setSelectionStyle:), 0);

label_0x201000: ;

label_0x201004: ;
    if (stack_chk_guard != v8) goto label_0x20102c;
    return r31;

label_0x20102c: ;

label_0x200de8: ;
label_0x201008: ;
    return (id)DYVal();
}

// [0x201030..0x2010c4] // Keys: DYInsLiveMysteryRevealEnabled
- (void)onSwitch:(id)onSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(onSwitch, @selector(accessibilityIdentifier));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x2010b4;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(onSwitch, @selector(isOn));
    r5 = DYMsg(r3, @selector(setBool:forKey:), r4, r1);
    r6 = DYMsg(r1, @selector(isEqualToString:), @"DYInsLiveMysteryRevealEnabled");
    if (!r6) goto label_0x20109c;
    r7 = DYMsg(onSwitch, @selector(isOn));
    if (!r7) goto label_0x20109c;
    r8 = hook_or_fn_0x201200(r7, @"DYInsLiveMysteryRevealEnabled", r1);

label_0x20109c: ;
    r9 = DYMsg(self, @selector(tableView));
    r10 = DYMsg(r9, @selector(reloadData));
    return;

label_0x2010b4: ;
    return;
}

// [0x2010c4..0x2011e4]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r2 != 1) goto label_0x201114;
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!r3) goto label_0x2011a8;
    r4 = hook_or_fn_0x1ff318(r3, didSelectRowAtIndexPath, 1);
    r5 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, didSelectRowAtIndexPath, 1);
    r6 = DYMsg(g_data_0x88dff0, @selector(removeAllObjects));
    r7 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, didSelectRowAtIndexPath, 1);
    goto label_0x20119c;
    r8 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r8 != 2) goto label_0x2011d8;
    r9 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r9 != 1) goto label_0x2011d8;
    r10 = hook_or_fn_0x1ff318(r9, didSelectRowAtIndexPath, 1);
    r11 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, didSelectRowAtIndexPath, 1);
    r12 = DYMsg(g_data_0x88e018, @selector(componentsJoinedByString:), @"\n");
    r13 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, @"\n", 1);
    r14 = DYMsg(r12, @selector(length));
    r15 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r16 = DYMsg(r15, @selector(setString:), ((r14 == 0) ? DYVal(@"暂无探针记录（开启探针模式后进入直播间或点开神秘人资料卡自动采样）" ) : DYVal(r12)));

label_0x20119c: ;
    r17 = hook_or_fn_0x1fefa4(2);
    goto label_0x2011d8;

label_0x2011a8: ;
    r18 = DYMsg(((r14 == 0) ? DYVal(@"暂无探针记录（开启探针模式后进入直播间或点开神秘人资料卡自动采样）" ) : DYVal(r12)), @selector(navigationController));
    r19 = hook_or_fn_0x2011e4(r18);
    r20 = DYMsg(r18, @selector(pushViewController:animated:), r19, 1);

label_0x2011d8: ;
    return;

label_0x201114: ;
    return;
}

@end
