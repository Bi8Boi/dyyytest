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
    r1 = [NSMutableDictionary dictionary];
    r2 = [(id)v19 length];
    if (!r2) goto label_0x1ff840;
    r3 = [(id)r1 setObject:v19 forKeyedSubscript:@"sec_user_id"];
    r4 = [(id)v20 length];
    if (!r4) goto label_0x1ff854;
    r5 = [(id)r1 setObject:v20 forKeyedSubscript:@"user_id"];

label_0x1ff854: ;
    r6 = [(id)r1 setObject:@"0" forKeyedSubscript:@"from"];
    if (!DY_SDK_CALL(NSClassFromString, @"AWENetworkService")) goto label_0x1ff9b4;
    r7 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:timeout:completion:", @"0", @"from");
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r7, @"0", @"from");
    if (!(r8 & 1)) goto label_0x1ff940;
    r9 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r7, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/");
    goto label_0x1ffa20;

label_0x1ff8ec: ;
    r10 = [NSError errorWithDomain:@"DILiveMystery" code:499 userInfo:0];
    r11 = hook_or_fn_0x1ff630(r1[0x20], 0, r10, 499);
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x1ffa5c;
    return r10;
    if (v30 != 1) goto label_0x1ffa60;
    r12 = DY_SDK_CALL(objc_begin_catch, r10, v30, r10, 499);
    r13 = DY_SDK_CALL(objc_end_catch, r12, v30, r10, 499);

label_0x1ff940: ;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:completion:");
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, &local_0x0, r14);
    if (!(r15 & 1)) goto label_0x1ff9b4;
    r16 = objc_msgSend(&local_0x0, r14, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/");
    goto label_0x1ffa20;
    if (r14 != 1) goto label_0x1ffa60;
    r17 = DY_SDK_CALL(objc_begin_catch, &local_0x48, r14, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r1);
    r18 = DY_SDK_CALL(objc_end_catch, r17, r14, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r1);

label_0x1ff9b4: ;
    r19 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:(v29 - 0x78) count:1];
    r20 = [NSError errorWithDomain:@"DILiveMystery" code:-10 userInfo:r19];
    return (@selector(iconOnlyMode))(&local_0x0, 0, r20, -10);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1ffa5c;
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1ffc4c;
    r3 = [(id)arg1 objectForKeyedSubscript:@"status_code"];
    if (!r3) goto label_0x1ffaec;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, @selector(integerValue), @"status_code", v30);
    if (!(r4 & 1)) goto label_0x1ffaec;
    r5 = [(id)r3 integerValue];
    if (r5) goto label_0x1ffc60;

label_0x1ffaec: ;
    r6 = [(id)arg1 objectForKeyedSubscript:@"user"];
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, @"user");
    if (!(r8 & 1)) goto label_0x1ffc54;
    r9 = [(id)arg1 objectForKeyedSubscript:@"user"];
    if (!r9) goto label_0x1ffc60;
    r10 = [(id)r9 objectForKeyedSubscript:@"nickname"];
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"nickname");
    if (!(r12 & 1)) goto label_0x1ffb80;
    r13 = [(id)r9 objectForKeyedSubscript:@"nickname"];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x1ffc68;
    r15 = [DILiveMysteryProfile new];
    r16 = [(id)r9 objectForKeyedSubscript:@"sec_uid"];
    r17 = hook_or_fn_0x1ff340(r16, r11, @"sec_uid");
    r18 = [(id)r15 setSecUid:((r17 == 0) ? @"" : r17)];
    r19 = [(id)r15 secUid];
    r20 = [(id)r19 length];
    if (r20) goto label_0x1ffc1c;
    r21 = [(id)r15 setSecUid:((v22 == 0) ? @"" : v22)];

label_0x1ffc1c: ;
    r22 = [(id)r9 objectForKeyedSubscript:@"uid"];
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
    r23 = [(id)r22 objectForKeyedSubscript:@"id_str"];
    if (!r23) goto label_0x1ffc9c;
    goto label_0x1ffcc0;

label_0x1ffc9c: ;
    r24 = [(id)r22 objectForKeyedSubscript:@"id"];

label_0x1ffcc0: ;
    r25 = hook_or_fn_0x1ff404(r24);
    r26 = [0 setUid:((r25 == 0) ? @"" : r25)];
    if (!1) goto label_0x1ffcf8;

label_0x1ffcf8: ;
    if (r22) goto label_0x1ffd04;
    r27 = [0 uid];
    r28 = [(id)r27 length];
    if (r28) goto label_0x1ffd3c;
    r29 = [0 setUid:((v23 == 0) ? @"" : v23)];

label_0x1ffd3c: ;
    r30 = [0 setNickname:r13];
    r31 = [(id)r22 objectForKeyedSubscript:@"unique_id"];
    r32 = [NSString class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r31, r32, @"unique_id");
    if (!(r33 & 1)) goto label_0x1ffd98;
    r34 = [(id)r22 objectForKeyedSubscript:@"unique_id"];

label_0x1ffd98: ;
    r35 = [(id)r22 objectForKeyedSubscript:@"short_id"];
    r36 = hook_or_fn_0x2a18cc(r35, @"short_id");
    r37 = [(id)v1 length];
    if (r37) goto label_0x1ffdf4;
    r38 = hook_or_fn_0x200284(r36, @"short_id");
    r39 = [0 setDouyinId:((r38 != 0) ? @"" : r36)];
    r40 = [(id)r22 objectForKeyedSubscript:@"ip_location"];
    r41 = [NSString class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r40, r41, @"ip_location");
    if (!(r42 & 1)) goto label_0x1ffe48;
    r43 = [(id)r22 objectForKeyedSubscript:@"ip_location"];
    goto label_0x1ffe50;

label_0x1ffe48: ;
    r44 = [0 setIpLocation:@""];
    if (!(r42 & 1)) goto label_0x1ffe60;
    r45 = [(id)r22 objectForKeyedSubscript:@"follower_count"];
    r46 = DY_SDK_CALL(objc_opt_respondsToSelector, r45, @selector(longLongValue), @"follower_count");
    if (!(r46 & 1)) goto label_0x1ffea0;
    r47 = [(id)r45 longLongValue];
    goto label_0x1ffea4;

label_0x1ffea0: ;

label_0x1ffea4: ;
    r48 = [0 setFollowerCount:v2];
    r49 = [(id)r22 objectForKeyedSubscript:@"avatar_300x300"];
    r50 = [NSDictionary class];
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, r49, r50, @"avatar_300x300");
    if (!(r51 & 1)) goto label_0x1ffef8;
    r52 = [(id)r22 objectForKeyedSubscript:@"avatar_300x300"];
    goto label_0x1fff48;

label_0x1ffef8: ;
    r53 = [(id)r22 objectForKeyedSubscript:@"avatar_thumb"];
    r54 = [r52[0xc18] class];
    r55 = DY_SDK_CALL(objc_opt_isKindOfClass, r53, r54, @"avatar_thumb");
    if (!(r55 & 1)) goto label_0x1fff40;
    r56 = [(id)r22 objectForKeyedSubscript:@"avatar_thumb"];
    goto label_0x1fff44;

label_0x1fff40: ;
    r57 = [0 objectForKeyedSubscript:@"url_list"];
    r58 = [NSArray class];
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, r57, r58, @"url_list");
    if (!(r59 & 1)) goto label_0x1fff98;
    r60 = [0 objectForKeyedSubscript:@"url_list"];
    goto label_0x1fff9c;

label_0x1fff98: ;

label_0x1fff9c: ;
    r61 = [0 firstObject];
    r62 = [NSString class];
    r63 = DY_SDK_CALL(objc_opt_isKindOfClass, r61, r62);
    if (!(r63 & 1)) goto label_0x1fffe8;
    r64 = [0 firstObject];
    goto label_0x1ffff0;

label_0x1fffe8: ;
    r65 = [0 setAvatarURL:@""];
    if (!(r63 & 1)) goto label_0x200000;
    r66 = [NSProcessInfo processInfo];
    r67 = [(id)r66 systemUptime];
    r68 = [0 setFetchedAt:@""];
    if (!0) goto label_0x200070;
    goto label_0x2001a0;

label_0x200070: ;
    if (arg0[0x38] > 1) goto label_0x20012c;
    if (!arg0[0x40]) goto label_0x200094;
    if (arg0[0x40] != 0x88b180) goto label_0x20012c;

label_0x200094: ;
    r69 = DY_SDK_CALL(dispatch_time, 0, ((v8 == 0) ? 0x3b9aca00 : 0x77359400));
    r70 = DY_SDK_CALL(dispatch_after, r69, g_data_0x88e028, &local_0x38);
    goto label_0x2001a4;

label_0x20012c: ;
    if (!arg2) goto label_0x20013c;
    goto label_0x200194;

label_0x20013c: ;
    r71 = [arg0[0x28][0xc18] dictionaryWithObjects:(v29 - 0x68) forKeys:(v29 - 0x70) count:1];
    r72 = [NSError errorWithDomain:@"DILiveMystery" code:-2 userInfo:r71];

label_0x200194: ;

label_0x2001a0: ;
    r73 = hook_or_fn_0x1ff630();
    if ((*stack_chk_guard) != v8) goto label_0x2001c0;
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    r3 = (arg0[0x20][0x10])(arg0[0x20], ((cond != 0) ? arg1 : 0), arg2, arg3);
    return arg1;

label_0x20021c: ;
    return v0;
}

// [0x200224..0x200284] // Refs: NSDictionary
DYVal hook_or_fn_0x200224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond, v0;
    if (!arg0[0x20]) goto label_0x20027c;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    r3 = (arg0[0x20][0x10])(arg0[0x20], ((cond != 0) ? arg1 : 0), arg2, arg3);
    return arg1;

label_0x20027c: ;
    return v0;
}

// [0x200284..0x200320] // Refs: NSCharacterSet
DYVal hook_or_fn_0x200284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2002f8;
    r2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r3 = [(id)arg0 stringByTrimmingCharactersInSet:r2];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x2002ec;
    r5 = [(id)r3 isEqualToString:@"0"];
    if ((r5 & 1)) goto label_0x2002ec;
    r6 = [(id)r3 isEqualToString:@"111111"];
    if (!(r6 & 1)) goto label_0x20030c;

label_0x2002ec: ;
    goto label_0x2002fc;

label_0x2002f8: ;
    return 1;

label_0x20030c: ;
    r7 = [(id)r3 isEqualToString:@"?"];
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
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x200398;

label_0x200364: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x200374;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);
    r3 = ((*v8)[0][0x10])((*v8)[0]);
    if ((0 + 1) < r1) goto label_0x200368;
    r4 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x200364;
    if ((*stack_chk_guard) != (*v8)[0][0x10]) goto label_0x2003ac;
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
    r1 = [NSMutableDictionary dictionaryWithCapacity:128];
    g_data_0x88dff0 = r1;
    r2 = [NSMutableDictionary dictionaryWithCapacity:32];
    g_data_0x88dff8 = r2;
    r3 = [NSMutableDictionary dictionaryWithCapacity:64];
    g_data_0x88e000 = r3;
    r4 = [NSMutableDictionary dictionaryWithCapacity:64];
    g_data_0x88e008 = r4;
    r5 = [NSMutableDictionary dictionaryWithCapacity:64];
    g_data_0x88e010 = r5;
    r6 = [NSMutableArray arrayWithCapacity:64];
    g_data_0x88e018 = r6;
    r7 = [NSMutableSet setWithCapacity:64];
    g_data_0x88e020 = r7;
    r8 = DY_SDK_CALL(dispatch_queue_create, "com.dyins.live.mystery.lookup", 0, 64, arg3);
    g_data_0x88e028 = r8;
    return g_data_0x88e028;
}

// [0x200494..0x20077c]
DYVal hook_or_fn_0x200494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    if (!arg0) goto label_0x20076c;
    r1 = [(id)arg1 nickname];
    r2 = [(id)arg0 displayAlias];
    r3 = hook_or_fn_0x20077c(r1, r2, arg2, arg3);
    if (!r3) goto label_0x200604;
    r4 = [(id)arg1 nickname];
    r5 = [(id)arg0 setRealNickname:r4];
    r6 = [(id)arg0 setState:2];
    r7 = [(id)arg0 displayAlias];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x200560;
    r9 = [(id)arg1 nickname];
    r10 = [(id)arg0 displayAlias];
    r11 = [(id)g_data_0x88e008 setObject:r9 forKeyedSubscript:r10];

label_0x200560: ;
    r12 = [(id)arg0 secUid];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x2005b4;
    r14 = [(id)arg1 nickname];
    r15 = [(id)arg0 secUid];
    r16 = [(id)g_data_0x88e010 setObject:r14 forKeyedSubscript:r15];

label_0x2005b4: ;
    r17 = [(id)arg0 uid];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x200604;
    r19 = [(id)arg1 nickname];
    r20 = [(id)arg0 uid];
    r21 = [(id)g_data_0x88e010 setObject:r19 forKeyedSubscript:r20];

label_0x200604: ;
    r22 = [(id)arg1 douyinId];
    r23 = [(id)r22 length];
    if (!r23) goto label_0x20063c;
    r24 = [(id)arg1 douyinId];
    r25 = [(id)arg0 setDouyinId:r24];

label_0x20063c: ;
    r26 = [(id)arg1 ipLocation];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x200674;
    r28 = [(id)arg1 ipLocation];
    r29 = [(id)arg0 setIpLocation:r28];

label_0x200674: ;
    r30 = [(id)arg1 avatarURL];
    r31 = [(id)r30 length];
    if (!r31) goto label_0x2006ac;
    r32 = [(id)arg1 avatarURL];
    r33 = [(id)arg0 setAvatarURL:r32];
    r34 = [(id)arg1 followerCount];
    if (r34 < 1) goto label_0x2006c4;
    r35 = [(id)arg1 followerCount];
    r36 = [(id)arg0 setFollowerCount:r35];

label_0x2006c4: ;
    r37 = [(id)arg0 secUid];
    r38 = [(id)r37 length];
    if (r38) goto label_0x200714;
    r39 = [(id)arg1 secUid];
    r40 = [(id)r39 length];
    if (!r40) goto label_0x200718;
    r41 = [(id)arg1 secUid];
    r42 = [(id)arg0 setSecUid:r41];

label_0x200718: ;
    r43 = [(id)arg0 uid];
    r44 = [(id)r43 length];
    if (r44) goto label_0x200768;
    r45 = [(id)arg1 uid];
    r46 = [(id)r45 length];
    if (!r46) goto label_0x20076c;
    r47 = [(id)arg1 uid];
    r48 = [(id)arg0 setUid:r47];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x20081c;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x200810;
    r6 = [(id)r4 isEqualToString:@"?"];
    if ((r6 & 1)) goto label_0x200810;
    r7 = [(id)r4 isEqualToString:@"-"];
    if ((r7 & 1)) goto label_0x200810;
    r8 = [(id)r4 isEqualToString:@"未知"];
    if ((r8 & 1)) goto label_0x200810;
    r9 = [(id)arg1 length];
    if (!r9) goto label_0x200834;
    r10 = [(id)r4 isEqualToString:arg1];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x20089c;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 length];
    if (r5 >= 4) goto label_0x2008a4;
    goto label_0x2008f8;

label_0x20089c: ;
    goto label_0x2008fc;

label_0x2008a4: ;
    r6 = [(id)r4 hasPrefix:@"神秘人"];
    if (!(r6 & 1)) goto label_0x2008bc;
    goto label_0x2008f8;

label_0x2008bc: ;
    if (g_data_0x88e040 != -1) goto label_0x20090c;

label_0x2008cc: ;
    r7 = [(id)r4 length];
    r8 = [(id)g_data_0x88e038 firstMatchInString:r4 options:0 range:0];
    return (r8 != 0);

label_0x20090c: ;
    r9 = DY_SDK_CALL(dispatch_once, 0x88e040, __global_block_0x200924);
    goto label_0x2008cc;

label_0x2008f8: ;
label_0x2008fc: ;
    return (DYVal)DYVal();
}

// [0x200924..0x200964] // GlobalBlock struct @ 0x742b50 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x200924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSRegularExpression regularExpressionWithPattern:@"^dou\\d{5,}$" options:1 error:0];
    g_data_0x88e038 = r1;
    return g_data_0x88e038;
}

// [0x200964..0x2009a0] // Keys: DYInsLiveMysteryRevealEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x200964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsLiveMysteryRevealEnabled"];
    return r2;
}

// [0x2009a0..0x2009a8]
DYVal hook_or_fn_0x2009a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] reloadSnapshot];
}

// [0x2009a8..0x200a08] // GlobalBlock struct @ 0x742a80
DYVal __global_block_invoke_0x2009a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    r1 = [(id)arg1 lastSeenAt];
    r2 = [(id)arg2 lastSeenAt];
    if (d8 <= d0) goto label_0x2009e0;
    goto label_0x2009f4;
    r3 = [(id)arg1 lastSeenAt];
    r4 = [(id)arg2 lastSeenAt];
    return (d8 > d0);

label_0x2009e0: ;
label_0x2009f4: ;
    return (DYVal)DYVal();
}

// [0x2011e4..0x201200] // Refs: DILiveMysteryRosterVC
DYVal hook_or_fn_0x2011e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [DILiveMysteryRosterVC new];
    return r1;
}

// [0x201200..0x201228]
DYVal hook_or_fn_0x201200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88baf0 != -1) goto label_0x201214;
    return arg0;

label_0x201214: ;
    return DY_SDK_CALL(dispatch_once, 0x88baf0, __global_block_0x201228);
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
    r2 = [@[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"]] countByEnumeratingWithState:&local_0x60 objects:&local_0xc0 count:16];
    if (!r2) goto label_0x201388;

label_0x201290: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2012a0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"]]);
    r4 = [(*v8)[0] objectAtIndexedSubscript:0];
    r5 = [(*v8)[0] objectAtIndexedSubscript:1];
    r6 = DY_SDK_CALL(NSSelectorFromString, r5, 1);
    r7 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, r4), r6, 1);
    if (!r7) goto label_0x201370;
    r8 = DY_SDK_CALL(method_getNumberOfArguments, r7, r6, 1);
    if (r8 != 3) goto label_0x201370;
    r9 = DY_SDK_CALL(method_getReturnType, r7, (v29 - 0xb0), 12);
    r10 = DY_SDK_CALL(method_getArgumentType, r7, 2, &local_0x140, 12);
    if ((*v8) != 0x76) goto label_0x201370;
    if (0 != 64) goto label_0x201370;
    r11 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x30, 2, &local_0x140, 12);
    r12 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, r4), r6, r11, 0x745de8);
    if ((r12 & 1)) goto label_0x20136c;
    r13 = DY_SDK_CALL(imp_removeBlock, r11, r6, r11, 0x745de8);
    r14 = __Block_object_dispose(&local_0x180, 8, r11, 0x745de8);
    if ((0 + 1) < r2) goto label_0x201294;
    r15 = [@[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"]] countByEnumeratingWithState:&local_0x60 objects:&local_0xc0 count:16];
    if (r15) goto label_0x201290;

label_0x201388: ;
    r16 = DY_SDK_CALL(NSSelectorFromString, @"messageDidDispatch:");
    r17 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"IESLiveIMMessageDispatcher"), r16);
    if (!r17) goto label_0x201418;
    r18 = DY_SDK_CALL(method_getNumberOfArguments, r17, r16);
    if (r18 != 3) goto label_0x201418;
    r19 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x0, r16);
    r20 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"IESLiveIMMessageDispatcher"), r16, r19, (&local_0x180 + 0x18));
    if ((r20 & 1)) goto label_0x201414;
    r21 = DY_SDK_CALL(imp_removeBlock, r19, r16, r19, (&local_0x180 + 0x18));
    r22 = __Block_object_dispose(&local_0x180, 8, r19, (&local_0x180 + 0x18));

label_0x201418: ;
    if (!DY_SDK_CALL(NSClassFromString, @"HTSLiveUser")) goto label_0x201538;
    r23 = [@[@"desensitizedNickname", @"nickname"] countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x180 count:16];
    if (!r23) goto label_0x201538;

label_0x201474: ;

label_0x201478: ;
    if ((*v8) == (*v8)) goto label_0x201488;
    r24 = DY_SDK_CALL(objc_enumerationMutation, @[@"desensitizedNickname", @"nickname"]);

label_0x201488: ;
    r25 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r26 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"HTSLiveUser"), r25);
    if (!r26) goto label_0x20151c;
    r27 = DY_SDK_CALL(method_getNumberOfArguments, r26, r25);
    if (r27 != 2) goto label_0x20151c;
    r28 = DY_SDK_CALL(method_getReturnType, r26, &local_0x170, 12);
    if (0 != 64) goto label_0x20151c;
    r29 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x140, &local_0x170, 12);
    r30 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"HTSLiveUser"), r25, r29, 0x201f94);
    if ((r30 & 1)) goto label_0x201518;
    r31 = DY_SDK_CALL(imp_removeBlock, r29, r25, r29, 0x201f94);
    r32 = __Block_object_dispose(&local_0xa0, 8, r29, 0x201f94);
    if ((0 + 1) < r23) goto label_0x201478;
    r33 = [@[@"desensitizedNickname", @"nickname"] countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x180 count:16];
    if (r33) goto label_0x201474;

label_0x201538: ;
    r34 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x180);
    r35 = [UIViewController class];
    r36 = hook_or_fn_0x190c48(r35, @selector(viewDidAppear:), r34, (d9 + 0x18));
    if ((r36 & 1)) goto label_0x2015ac;
    r37 = DY_SDK_CALL(imp_removeBlock, r34, @selector(viewDidAppear:), r34, (d9 + 0x18));

label_0x2015ac: ;
    r38 = DY_SDK_CALL(imp_implementationWithBlock, (v29 - 0xb0));
    r39 = [UIView class];
    r40 = hook_or_fn_0x190c48(r39, @selector(didMoveToWindow), r38, @selector(setDanmakuGlass:));
    if ((r40 & 1)) goto label_0x201610;
    r41 = DY_SDK_CALL(imp_removeBlock, r38, @selector(didMoveToWindow), r38, @selector(setDanmakuGlass:));
    r42 = __Block_object_dispose(&local_0xa0, 8, r38, @selector(setDanmakuGlass:));
    r43 = __Block_object_dispose(&local_0x140, 8, r38, @selector(setDanmakuGlass:));
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x20162c;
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
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x2016c8;
    goto label_0x2016fc;

label_0x2016c8: ;
    r5 = hook_or_fn_0x203a4c(arg2, @"object");
    r6 = hook_or_fn_0x203a4c(r5, @"messagesArray");
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7);
    if ((r8 & 1)) goto label_0x201728;
    r9 = hook_or_fn_0x203a4c(arg2, @"messages");
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10);
    if (!(r11 & 1)) goto label_0x201c8c;
    r12 = [(id)r9 countByEnumeratingWithState:&local_0xa0 objects:&local_0xe0 count:16];
    if (!r12) goto label_0x201c80;

label_0x201764: ;
    if ((*v8) == (*v8)) goto label_0x201774;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x201774: ;
    if (!300) goto label_0x201c80;
    r14 = hook_or_fn_0x203a4c(v8[0], @"method");
    r15 = hook_or_fn_0x2a18cc(r14, @"method");
    r16 = [(id)r15 length];
    if (!r16) goto label_0x2017cc;
    r17 = hook_or_fn_0x203a4c(v8[0], @"payload");
    goto label_0x201848;

label_0x2017cc: ;
    r18 = hook_or_fn_0x203a4c(r17, @"common");
    r19 = hook_or_fn_0x203a4c(r18, @"method");
    r20 = hook_or_fn_0x2a18cc(r19, @"method");
    r21 = hook_or_fn_0x203a4c(r17, @"data");

label_0x201848: ;
    r22 = [NSData class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x201c58;
    r24 = [(id)r21 length];
    if (!r24) goto label_0x201c58;
    r25 = hook_or_fn_0x200964(r21, r22);
    if (!r25) goto label_0x201c50;
    r26 = [(id)r20 length];
    if (!r26) goto label_0x201c50;
    r27 = [(id)r21 length];
    if (!r27) goto label_0x201c50;
    r28 = [(id)r21 length];
    if (r28 hi 0x400000) goto label_0x201c50;
    r29 = [(id)r20 isEqualToString:@"WebcastMemberMessage"];
    if (!(r29 & 1)) goto label_0x2018b0;
    goto label_0x2018cc;

label_0x2018b0: ;
    r30 = [(id)r20 isEqualToString:@"WebcastChatMessage"];
    if (!(r30 & 1)) goto label_0x201970;

label_0x2018cc: ;

label_0x2018d4: ;
    r31 = hook_or_fn_0x2a6710(r21);
    r32 = hook_or_fn_0x2a4d9c(r31);
    r33 = [(id)r32 count];
    if (!r33) goto label_0x201c4c;
    r34 = hook_or_fn_0x2a4ffc(r32, 1);
    r35 = hook_or_fn_0x2a4d9c(r34, 1);
    r36 = hook_or_fn_0x2a50d0(r35, 3);
    r37 = hook_or_fn_0x2a1c1c(r36, 3);
    if (!r37) goto label_0x201998;
    goto label_0x2019fc;

label_0x201970: ;
    r38 = [(id)r37 isEqualToString:@"WebcastGiftMessage"];
    if (!r38) goto label_0x201c50;
    goto label_0x2018d4;

label_0x201998: ;
    r39 = hook_or_fn_0x2a5074(7, 27);
    r40 = hook_or_fn_0x2a1c1c(r39, 27);
    r41 = hook_or_fn_0x2a4ffc(r36, 2);
    r42 = [(id)r41 length];
    if (!r42) goto label_0x201c40;
    r43 = hook_or_fn_0x2a4d9c(r41, 2);
    r44 = [(id)r43 count];
    if (!r44) goto label_0x201c38;
    r45 = hook_or_fn_0x2a50d0(r43, 0x404);
    r46 = hook_or_fn_0x2a1c1c(r45, 0x404);
    if (!r46) goto label_0x201a7c;
    goto label_0x201ad4;
    r47 = hook_or_fn_0x2a50d0(r43, 1);
    r48 = hook_or_fn_0x2a1c1c(r47, 1);
    r49 = hook_or_fn_0x2a5074(r43, 3);
    r50 = hook_or_fn_0x2a5074(r43, 38);
    r51 = [(id)r50 length];
    if (!r51) goto label_0x201b18;
    goto label_0x201b30;
    r52 = hook_or_fn_0x2a50d0(r43, 2);

label_0x201b30: ;
    r53 = hook_or_fn_0x2a5074(r43, 46);
    r54 = hook_or_fn_0x2a50d0(r43, 66);
    r55 = [(id)r54 integerValue];
    r56 = hook_or_fn_0x2a5074(r43, 68);
    r57 = hook_or_fn_0x2a50d0(r43, 71);
    r58 = [(id)r57 integerValue];
    r59 = hook_or_fn_0x2a50d0(r43, 72);
    r60 = [(id)r59 integerValue];
    r61 = hook_or_fn_0x2a5074(r43, 73);
    r62 = hook_or_fn_0x203bdc(((r40 == 0) ? @"" : r40), @"送礼", r53, ((r48 == 0) ? @"" : r48));
    if ((r45 + 1) < r12) goto label_0x201768;
    r63 = [(id)r9 countByEnumeratingWithState:&local_0xa0 objects:&local_0xe0 count:16];
    if (r63) goto label_0x201764;
    if (!(r45 + 1)[0x20][0x8][0x18]) goto label_0x201ca4;
    return ((r45 + 1)[0x20][0x8][0x18])(@"method", (r45 + 1)[0x28], (*v8), &local_0xe0);
    if ((*stack_chk_guard) != (r45 + 1)[0x20][0x8][0x18]) goto label_0x201cbc;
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
    r3 = [(id)arg2 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, arg1, arg2, v30);
    r5 = hook_or_fn_0x2f751c(arg2, @"common", arg2, v30);
    if (!r5) goto label_0x201d80;
    r6 = hook_or_fn_0x2f751c(r5, @"roomId", arg2, v30);
    r7 = hook_or_fn_0x2a1c1c(r6, @"roomId", arg2, v30);
    r8 = hook_or_fn_0x203b00(((r7 == 0) ? @"" : r7), arg1, arg2, v30);
    r9 = [((r4 == 0) ? @"" : r4) containsString:@"MemberMessage"];
    if (!(r9 & 1)) goto label_0x201da4;
    goto label_0x201dd8;

label_0x201da4: ;
    r10 = [((r4 == 0) ? @"" : r4) containsString:@"ChatMessage"];
    if (!(r10 & 1)) goto label_0x201dc0;
    goto label_0x201dd8;

label_0x201dc0: ;
    r11 = [((r4 == 0) ? @"" : r4) containsString:@"GiftMessage"];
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
    r25 = hook_or_fn_0x203bdc(((r7 == 0) ? @"" : r7), @[@"consumeDiamondLevel", @"level"], r16, r22);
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
    if (((*r3) & 1)) goto label_0x202044;
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r4);
    if (!(r5 & 1)) goto label_0x202044;
    r6 = [0 length];
    if (!r6) goto label_0x202044;
    r7 = hook_or_fn_0x200844(0, r4);
    if (!(r7 & 1)) goto label_0x202044;
    *r3 = 1;
    r8 = hook_or_fn_0x203a20(0, r4);
    if (!r8) goto label_0x20203c;
    r9 = [0 length];
    if (!r9) goto label_0x20203c;
    r10 = [0 containsString:@" ("];
    if (!r10) goto label_0x202060;
    r11 = [0 hasSuffix:@")"];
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
    r17 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, @"idStr");
    r18 = [(id)r14 length];
    if (!r18) goto label_0x2020e8;
    r19 = [(id)g_data_0x88e010 objectForKeyedSubscript:r14];
    goto label_0x2020ec;

label_0x2020e8: ;
    r20 = [0 length];
    if (r20) goto label_0x202118;
    r21 = [(id)r16 length];
    if (!r21) goto label_0x202118;
    r22 = [(id)g_data_0x88e010 objectForKeyedSubscript:r16];
    r23 = [(id)r22 length];
    if (r23) goto label_0x202148;
    r24 = hook_or_fn_0x200844(0, r16);
    if (!r24) goto label_0x202148;
    r25 = [(id)g_data_0x88e008 objectForKeyedSubscript:0];
    r26 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, 0);
    r27 = hook_or_fn_0x20077c(r25, 0, 0);
    if (!r27) goto label_0x202164;
    goto label_0x202168;

label_0x202164: ;
    *0 = 0;
    r28 = [0 length];
    if (!r28) goto label_0x2021ac;
    r29 = [NSString stringWithFormat:@"%@ (%@)"];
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
    r2 = [(id)arg1 class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2);
    r4 = hook_or_fn_0x202318(r3);
    if (!r4) goto label_0x202238;
    *&local_0x28 = /* weak */ arg1;
    r5 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500);
    r6 = DY_SDK_CALL(dispatch_after, r5, dispatch_main_q, &local_0x0);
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
    r2 = [(id)arg1 window];
    if (!r2) goto label_0x2022e0;
    r3 = [(id)arg1 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3);
    r5 = hook_or_fn_0x202318(r4);
    if (!r5) goto label_0x2022dc;
    *&local_0x28 = /* weak */ arg1;
    r6 = DY_SDK_CALL(dispatch_time, 0, 0xbebc200);
    r7 = DY_SDK_CALL(dispatch_after, r6, dispatch_main_q, &local_0x0);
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x202388;
    r2 = [(id)arg0 hasPrefix:@"IESLive"];
    if ((r2 & 1)) goto label_0x202350;
    r3 = [(id)arg0 hasPrefix:@"HTSLive"];
    if (!r3) goto label_0x202388;

label_0x202350: ;
    r4 = [(id)arg0 containsString:@"UserPreview"];
    if ((r4 & 1)) goto label_0x202380;
    r5 = [(id)arg0 containsString:@"UserCard"];
    if ((r5 & 1)) goto label_0x202380;
    r6 = [(id)arg0 containsString:@"AudienceCard"];
    if (!(r6 & 1)) goto label_0x20239c;

label_0x202380: ;
    goto label_0x20238c;

label_0x202388: ;
    return 0;

label_0x20239c: ;
    r7 = [(id)arg0 containsString:@"ProfileCard"];
    goto label_0x20238c;

label_0x20238c: ;
    return (DYVal)DYVal();
}

// [0x2023b0..0x202414]
DYVal hook_or_fn_0x2023b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x20240c;
    r1 = [(id)*(arg0 + 0x20) window];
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
    r2 = [(id)arg1 window];
    if (!r2) goto label_0x202d68;
    r3 = [(id)arg1 viewWithTag:0x4d595354];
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
    r14 = [@"" length];
    if (!arg0) goto label_0x2025a0;
    if (r14) goto label_0x2025a0;
    r15 = hook_or_fn_0x203430(arg0, @[@"secUid", @"secUserID", @"sec_uid", @"targetSecUid", @"secTargetUid"]);
    r16 = hook_or_fn_0x1ff340(r15, @[@"secUid", @"secUserID", @"sec_uid", @"targetSecUid", @"secTargetUid"]);
    r17 = [@"" length];
    if (!arg0) goto label_0x2025e0;
    if (r17) goto label_0x2025e0;
    r18 = hook_or_fn_0x203430(arg0, @[@"userID", @"targetUid", @"targetUserID", @"uid", @"idStr"]);
    r19 = hook_or_fn_0x1ff404(r18, @[@"userID", @"targetUid", @"targetUserID", @"uid", @"idStr"]);
    r20 = [(id)r16 length];
    if (arg1 == arg0) goto label_0x202624;
    if (r20) goto label_0x202624;
    r21 = hook_or_fn_0x203430(arg1, @[@"secUid", @"secUserID", @"sec_uid", @"targetSecUid"]);
    r22 = hook_or_fn_0x1ff340(r21, @[@"secUid", @"secUserID", @"sec_uid", @"targetSecUid"]);
    r23 = [(id)r19 length];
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
    r33 = [(id)r30 length];
    if (!r33) goto label_0x202d80;

label_0x20272c: ;
    r34 = hook_or_fn_0x200844(r27);
    if ((r34 & 1)) goto label_0x202760;
    r35 = hook_or_fn_0x200844(r26);

label_0x202760: ;
    r36 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0);
    r37 = [(id)r22 length];
    if (!r37) goto label_0x2027ac;
    r38 = [@"sec:" stringByAppendingString:r22];
    r39 = [(id)g_data_0x88e000 objectForKeyedSubscript:r38];
    if (r39) goto label_0x2028bc;
    r40 = [(id)r25 length];
    if (!r40) goto label_0x2027e4;
    r41 = [@"uid:" stringByAppendingString:r25];
    r42 = [(id)g_data_0x88e000 objectForKeyedSubscript:r41];
    if (r42) goto label_0x2028bc;
    r43 = [((r35 != 0) ? r26 : ((r30 == 0) ? @"神秘人" : r30)) length];
    if (!r43) goto label_0x202898;
    r44 = [(id)g_data_0x88e000 allValues];
    r45 = [(id)r44 countByEnumeratingWithState:&local_0x70 objects:&local_0xd0 count:16];
    if (!r45) goto label_0x2028a0;

label_0x202820: ;
    if ((*v8) == (*v8)) goto label_0x202830;
    r46 = DY_SDK_CALL(objc_enumerationMutation, r44);

label_0x202830: ;
    r47 = [v8[0] displayAlias];
    r48 = [(id)r47 isEqualToString:((r35 != 0) ? r26 : ((r30 == 0) ? @"神秘人" : r30))];
    if (r48) goto label_0x2028a8;
    r49 = [v8[0] aliasHistory];
    r50 = [(id)r49 containsObject:((r35 != 0) ? r26 : ((r30 == 0) ? @"神秘人" : r30))];
    if (r50) goto label_0x2028ac;
    if ((0 + 1) < r45) goto label_0x202824;
    r51 = [(id)r44 countByEnumeratingWithState:&local_0x70 objects:&local_0xd0 count:16];
    if (r51) goto label_0x202820;
    goto label_0x2028b0;

label_0x202898: ;
    goto label_0x2028bc;

label_0x2028a0: ;
    goto label_0x2028b8;

label_0x2028b0: ;
    r52 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0);
    if (!0) goto label_0x2028d0;
    goto label_0x2029e0;

label_0x2028d0: ;
    r53 = [DILiveMysteryRecord new];
    r54 = [(*v8) length];
    if (!r54) goto label_0x202910;
    r55 = [@"sec:" stringByAppendingString:(*v8)];
    goto label_0x202960;

label_0x202910: ;
    r56 = [(id)r50 length];
    if (!r56) goto label_0x20293c;
    r57 = [@"uid:" stringByAppendingString:r50];
    goto label_0x202960;

label_0x20293c: ;
    r58 = [@"alias:" stringByAppendingString:((r35 != 0) ? r26 : ((r30 == 0) ? @"神秘人" : r30))];
    r59 = [(id)r53 setRecordKey:r58];
    if (!1) goto label_0x202970;

label_0x202970: ;
    if (!0) goto label_0x202978;

label_0x202978: ;
    if (!r54) goto label_0x202984;

label_0x202984: ;
    r60 = [(id)r53 setSecUid:(*v8)];
    r61 = [(id)r53 setUid:r50];
    r62 = [(id)r53 setDisplayAlias:((r35 != 0) ? r26 : ((r30 == 0) ? @"神秘人" : r30))];
    r63 = hook_or_fn_0x20077c(r26, ((r35 != 0) ? r26 : ((r30 == 0) ? @"神秘人" : r30)), ((r35 != 0) ? r26 : ((r30 == 0) ? @"神秘人" : r30)));
    if (!r63) goto label_0x2029d0;
    r64 = [(id)r53 setRealNickname:r26];

label_0x2029c4: ;
    r65 = [(id)r53 setState:v2];
    goto label_0x2029e0;
    r66 = [(*v8) length];
    if (r66) goto label_0x2029e0;
    r67 = [(id)r50 length];
    if (!r67) goto label_0x202d88;
    if (!r53) goto label_0x202d64;
    r68 = [UIButton buttonWithType:1];
    r69 = [(id)r68 setTag:0x4d595354];
    r70 = [(id)r68 setTranslatesAutoresizingMaskIntoConstraints:0];
    r71 = [(id)r53 realNickname];
    r72 = [(id)r71 length];
    if (!r72) goto label_0x202a94;
    r73 = [(id)r53 realNickname];
    r74 = [NSString stringWithFormat:@"真身：%@"];
    goto label_0x202a9c;

label_0x202a94: ;

label_0x202a9c: ;
    r75 = [(id)r68 setTitle:@"查真身" forState:0];
    r76 = [UIFont systemFontOfSize:@"查真身" weight:0];
    r77 = [(id)r68 titleLabel];
    r78 = [(id)r77 setFont:r76];
    r79 = [DAITheme monoAccentFg];
    r80 = [(id)r68 setTitleColor:r79 forState:0];
    r81 = [DAITheme monoAccentBg];
    r82 = [(id)r68 setBackgroundColor:r81];
    r83 = [(id)r68 setContentEdgeInsets:r81];
    r84 = [(id)r68 layer];
    r85 = [(id)r84 setCornerRadius:14];
    r86 = [(id)r68 layer];
    r87 = [(id)r86 setCornerCurve:(*kCACornerCurveContinuous)];
    r88 = [UIColor blackColor];
    r89 = [(id)r88 CGColor];
    r90 = [(id)r68 layer];
    r91 = [(id)r90 setShadowColor:r89];
    r92 = [(id)r68 layer];
    r93 = [(id)r92 setShadowOpacity:r89];
    r94 = [(id)r68 layer];
    r95 = [(id)r94 setShadowRadius:r89];
    r96 = [(id)r68 layer];
    r97 = [(id)r96 setShadowOffset:r89];
    r98 = [UIAction actionWithHandler:&local_0x48];
    r99 = [(id)r68 addAction:r98 forControlEvents:64];
    r100 = [(id)arg1 addSubview:r68];
    r101 = [(id)r68 topAnchor];
    r102 = [(id)arg1 safeAreaLayoutGuide];
    r103 = [(id)r102 topAnchor];
    r104 = [(id)r101 constraintEqualToAnchor:r103 constant:64];
    r105 = [(id)r68 trailingAnchor];
    r106 = [(id)arg1 trailingAnchor];
    r107 = [(id)r105 constraintEqualToAnchor:r106 constant:64];
    r108 = [(id)r68 heightAnchor];
    r109 = [(id)r108 constraintEqualToConstant:r106];
    r110 = [NSArray arrayWithObjects:&local_0xb8 count:3];
    r111 = [NSLayoutConstraint activateConstraints:r110];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x202d90;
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
    r1 = [self setTitle:@"神秘人真实信息"];
    r2 = [super viewDidLoad];
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 addObserver:self selector:@selector(refresh) name:@"DYInsLiveMysteryDataChangedNotification" object:0];
    return;
}

// [0x200a74..0x200ac0]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x200ac0..0x200b20]
- (void)refresh {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x200afc;
    r2 = [self tableView];
    r3 = [(id)r2 reloadData];
    return;
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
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
    return ((numberOfRowsInSection == 0) ? 4 : 2);
}

// [0x200b38..0x200b64]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal tmp1;
    tmp1 = ((titleForHeaderInSection == 0) ? @"功能开关" : ((titleForHeaderInSection == 1) ? @"本场名单与缓存" : @"Runtime 探针"));
    return tmp1;
}

// [0x200b64..0x201030] // Keys: DYInsLiveMysteryProbeEnabled, DYInsLiveMysteryRevealEnabled
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x10, local_0x38, local_0x60, local_0x88, local_0xb0, local_0xd8;
    DYVal stack_chk_guard, v0, v29, v8;
    r1 = [cellForRowAtIndexPath section];
    if (!r1) goto label_0x200bb8;
    r2 = [cellForRowAtIndexPath section];
    r3 = [cellForRowAtIndexPath row];
    if (r2 != 1) goto label_0x200dd4;
    if (!r3) goto label_0x200f1c;
    goto label_0x200de8;

label_0x200bb8: ;
    r4 = [NSDictionary dictionaryWithObjects:(v29 - 0xa8) forKeys:(v29 - 0xd0) count:5];
    r5 = [NSDictionary dictionaryWithObjects:&local_0xd8 forKeys:&local_0xb0 count:5];
    r6 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x60 count:5];
    r7 = [NSDictionary dictionaryWithObjects:&local_0x38 forKeys:&local_0x10 count:5];
    r8 = [NSArray arrayWithObjects:(v29 - 0x80) count:4];
    r9 = [cellForRowAtIndexPath row];
    r10 = [(id)r8 objectAtIndexedSubscript:r9];
    r11 = [(id)r10 objectForKeyedSubscript:@"k"];
    r12 = [(id)r11 isEqualToString:@"DYInsLiveMysteryRevealEnabled"];
    if (!r12) goto label_0x200e00;
    r13 = hook_or_fn_0x200964(r12, @"DYInsLiveMysteryRevealEnabled", 4);
    goto label_0x200e2c;

label_0x200dd4: ;
    if (!v0) goto label_0x200f74;
    r14 = hook_or_fn_0x316648(@"复制探针采样日志", 0, @"doc.on.doc", 1);
    goto label_0x201008;

label_0x200e00: ;
    r15 = [(id)r10 objectForKeyedSubscript:@"d"];
    r16 = [(id)r15 boolValue];
    r17 = hook_or_fn_0x203934(r11, r16, @"d");

label_0x200e2c: ;
    r18 = [(id)r10 objectForKeyedSubscript:@"t"];
    r19 = [(id)r10 objectForKeyedSubscript:@"s"];
    r20 = hook_or_fn_0x316648(r18, 0, r19, 0);
    r21 = [DAITheme amberSwitchOn:r17 target:self action:@selector(onSwitch:)];
    r22 = [(id)r21 setAccessibilityIdentifier:r11];
    r23 = [(id)r10 objectForKeyedSubscript:@"t"];
    r24 = [(id)r10 objectForKeyedSubscript:@"i"];
    r25 = hook_or_fn_0x316cd0(r21, self, r23, r24);
    r26 = [(id)r20 setAccessoryView:r25];
    r27 = [(id)r20 setSelectionStyle:0];
    goto label_0x201000;

label_0x200f1c: ;
    r28 = hook_or_fn_0x2046a4();
    r29 = [NSString stringWithFormat:@"%lu 位"];
    r30 = hook_or_fn_0x316ab8(@"查看本场神秘人名单", r29, @"person.2.fill", 1);
    goto label_0x201004;

label_0x200f74: ;
    r31 = hook_or_fn_0x316648(@"轻量 Runtime 探针模式", 0, @"ladybug", 0);
    r32 = hook_or_fn_0x202d94(r31, 0, @"ladybug", 0);
    r33 = [DAITheme amberSwitchOn:r32 target:r29 action:@selector(onSwitch:)];
    r34 = [(id)r33 setAccessibilityIdentifier:@"DYInsLiveMysteryProbeEnabled"];
    r35 = hook_or_fn_0x316cd0(r33, r29, @"Runtime 探针", @"开启后进入直播间或点击神秘人资料卡时记录真实类继承链、property 与 ivar，便于核对不同抖音版本字段。");
    r36 = [(id)r31 setAccessoryView:r35];
    r37 = [(id)r31 setSelectionStyle:0];

label_0x201000: ;

label_0x201004: ;
    if ((*stack_chk_guard) != v8) goto label_0x20102c;
    return r31;

label_0x20102c: ;

label_0x200de8: ;
label_0x201008: ;
    return (id)DYVal();
}

// [0x201030..0x2010c4] // Keys: DYInsLiveMysteryRevealEnabled
- (void)onSwitch:(id)onSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [onSwitch accessibilityIdentifier];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x2010b4;
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [onSwitch isOn];
    r5 = [(id)r3 setBool:r4 forKey:r1];
    r6 = [(id)r1 isEqualToString:@"DYInsLiveMysteryRevealEnabled"];
    if (!r6) goto label_0x20109c;
    r7 = [onSwitch isOn];
    if (!r7) goto label_0x20109c;
    r8 = hook_or_fn_0x201200(r7, @"DYInsLiveMysteryRevealEnabled", r1);

label_0x20109c: ;
    r9 = [self tableView];
    r10 = [(id)r9 reloadData];
    return;

label_0x2010b4: ;
    return;
}

// [0x2010c4..0x2011e4]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath section];
    if (r2 != 1) goto label_0x201114;
    r3 = [didSelectRowAtIndexPath row];
    if (!r3) goto label_0x2011a8;
    r4 = hook_or_fn_0x1ff318(r3, didSelectRowAtIndexPath, 1);
    r5 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, didSelectRowAtIndexPath, 1);
    r6 = [(id)g_data_0x88dff0 removeAllObjects];
    r7 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, didSelectRowAtIndexPath, 1);
    goto label_0x20119c;
    r8 = [didSelectRowAtIndexPath section];
    if (r8 != 2) goto label_0x2011d8;
    r9 = [didSelectRowAtIndexPath row];
    if (r9 != 1) goto label_0x2011d8;
    r10 = hook_or_fn_0x1ff318(r9, didSelectRowAtIndexPath, 1);
    r11 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, didSelectRowAtIndexPath, 1);
    r12 = [(id)g_data_0x88e018 componentsJoinedByString:@"\n"];
    r13 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, @"\n", 1);
    r14 = [(id)r12 length];
    r15 = [UIPasteboard generalPasteboard];
    r16 = [(id)r15 setString:((r14 == 0) ? @"暂无探针记录（开启探针模式后进入直播间或点开神秘人资料卡自动采样）" : r12)];

label_0x20119c: ;
    r17 = hook_or_fn_0x1fefa4(2);
    goto label_0x2011d8;

label_0x2011a8: ;
    r18 = [((r14 == 0) ? @"暂无探针记录（开启探针模式后进入直播间或点开神秘人资料卡自动采样）" : r12) navigationController];
    r19 = hook_or_fn_0x2011e4(r18);
    r20 = [(id)r18 pushViewController:r19 animated:1];

label_0x2011d8: ;
    return;

label_0x201114: ;
    return;
}

@end
