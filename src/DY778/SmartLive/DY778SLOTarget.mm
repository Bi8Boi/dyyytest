// ============================================================================
//  DY778SLOTarget.mm
//  Subsystem : DY778 / SmartLive
//  Hierarchy : DY778SLOTarget : NSObject
//  Layout    : Binary Class @ 0x886d58 | Instance Size: 88 bytes
//  Members   : 9 ivars, 9 properties, 19 methods, 45 helper/hook funcs
//  Class Refs: AWEBaseListWaterfallLayout, AWENewMVChannelViewController, DY778SLNativeCall, IESLiveAudienceViewController, IESLiveCommonNetworkRequester, IESLiveConfigurableShortTouchView, IESLiveJSNetworkJsonRequest, NSArray (+22 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x358b14..0x358c20] // Refs: IESLiveConfigurableShortTouchView
DYVal hook_or_fn_0x358b14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg1, DYCallSDK(NSClassFromString, @"IESLiveConfigurableShortTouchView"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x358c08;
    r2 = DYMsg(arg1, @selector(window));
    if (!r2) goto label_0x358bac;
    r3 = DYMsg(arg1, @selector(window));
    r4 = DYMsg(arg2, @selector(viewIfLoaded));
    r5 = DYMsg(r4, @selector(window));
    if (r3 != r5) goto label_0x358c04;
    r6 = hook_or_fn_0x3570cc(arg1, @"room", arg2, arg3);
    r7 = hook_or_fn_0x2f7764(r6, @"room", arg2, arg3);
    r8 = DYMsg(arg3, @selector(isEqual:), r7);
    if (!r8) goto label_0x358c04;
    r9 = hook_or_fn_0x3574c8(arg1, @"room", r7, arg3);
    r10 = hook_or_fn_0x358e68(arg0, r9, arg3, arg3);
    return arg0;

label_0x358bac: ;
label_0x358c04: ;
label_0x358c08: ;
    return (DYVal)DYVal();
}

// [0x358c20..0x358e68] // Refs: NSArray, NSNull
DYVal hook_or_fn_0x358c20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x20, local_0x60, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x2f751c(arg0, @"roomModel", v30, arg3);
    if (r1) goto label_0x358c74;
    r2 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x358c74: ;
    r3 = hook_or_fn_0x2f751c(arg0, @"roomGuarder");
    r4 = hook_or_fn_0x2f751c(r3, @"roomModel");
    if (r4) goto label_0x358cbc;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x358cbc: ;
    r6 = hook_or_fn_0x2f751c(arg0, @"roomGuarder");
    r7 = hook_or_fn_0x2f751c(r6, @"room");
    if (r7) goto label_0x358d04;
    r8 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x358d04: ;
    r9 = hook_or_fn_0x2f751c(arg0, @"roomDI");
    r10 = hook_or_fn_0x2f751c(r9, @"roomService");
    if (r10) goto label_0x358d58;
    r11 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x358d58: ;
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x60, 4);
    if (r10) goto label_0x358d7c;
    if (r7) goto label_0x358d8c;
    if (r4) goto label_0x358d9c;
    if (r1) goto label_0x358dac;
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (!r13) goto label_0x358e40;

label_0x358dcc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x358ddc;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x358ddc: ;
    r15 = hook_or_fn_0x2f751c(v8[0], @"roomModel");
    r16 = hook_or_fn_0x2f7764(((r15 == 0) ? DYVal(v8[0] ) : DYVal(r15)), @"roomModel");
    r17 = DYMsg(arg1, @selector(isEqual:), r16);
    if ((r17 & 1)) goto label_0x358e44;
    if ((0 + 1) < r13) goto label_0x358dd0;
    r18 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (r18) goto label_0x358dcc;

label_0x358e40: ;
    if (stack_chk_guard != v8) goto label_0x358e64;
    return 0;

label_0x358e64: ;

label_0x358d7c: ;
label_0x358d8c: ;
label_0x358d9c: ;
label_0x358dac: ;
label_0x358dd0: ;
label_0x358e44: ;
    return (DYVal)DYVal();
}

// [0x358e68..0x358f38]
DYVal hook_or_fn_0x358e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x70, local_0x8;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x3576c8(arg1, arg2, arg2, v30);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r2) goto label_0x358f1c;

label_0x358ecc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x358edc;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x358edc: ;
    r4 = DYMsg(arg0, @selector(indexOfObjectPassingTest:), &local_0x8);
    if (r4 != 9223372036854775807) goto label_0x358f04;
    r5 = DYMsg(arg0, @selector(addObject:), v8[0]);
    if ((0 + 1) < r2) goto label_0x358ed0;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r6) goto label_0x358ecc;
    if (stack_chk_guard != v8) goto label_0x358f34;
    return arg0;

label_0x358f34: ;

label_0x358ed0: ;
label_0x358f04: ;
label_0x358f1c: ;
    return (DYVal)DYVal();
}

// [0x358f38..0x358f98]
DYVal hook_or_fn_0x358f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"activityID");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"activityID");
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    return r3;
}

// [0x358f98..0x3591b0] // Refs: NSDictionary
DYVal hook_or_fn_0x358f98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x358c20(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x2f751c(r1, @"owner", arg2, v30);
    r3 = hook_or_fn_0x2f751c(r2, @"idStr", arg2, v30);
    r4 = hook_or_fn_0x356ffc(r3, @"idStr", arg2, v30);
    if (!r4) goto label_0x359028;
    goto label_0x359098;

label_0x359028: ;
    r5 = hook_or_fn_0x2f751c(r2, @"id_p");
    r6 = hook_or_fn_0x356ffc(r5, @"id_p");
    if (!r6) goto label_0x359064;
    goto label_0x359090;

label_0x359064: ;
    r7 = hook_or_fn_0x2f751c(r2, @"userID");
    r8 = hook_or_fn_0x356ffc(r7, @"userID");
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x359130;
    r10 = DYMsg(arg1, @selector(length));
    if (!r10) goto label_0x359130;
    r11 = DYMsg(arg2, @selector(length));
    if (!r11) goto label_0x359130;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r13 = DYMsg(r12, @selector(mutableCopy));
    r14 = hook_or_fn_0x2f751c(r2, @"secUid", &local_0x20, &local_0x8);
    r15 = hook_or_fn_0x356ffc(r14, @"secUid", &local_0x20, &local_0x8);
    if (!r15) goto label_0x359138;
    goto label_0x359164;

label_0x359130: ;
    goto label_0x359188;

label_0x359138: ;
    r16 = hook_or_fn_0x2f751c(r2, @"secUserID");
    r17 = hook_or_fn_0x356ffc(r16, @"secUserID");
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x359184;
    r19 = DYMsg(0, @selector(setObject:forKeyedSubscript:), r17, @"sec_owner");
    if (stack_chk_guard != stack_chk_guard) goto label_0x3591ac;
    return 0;

label_0x3591ac: ;

label_0x359090: ;
label_0x359098: ;
label_0x359164: ;
label_0x359184: ;
label_0x359188: ;
    return (DYVal)DYVal();
}

// [0x3591b0..0x359f38] // Refs: IESLiveCommonNetworkRequester, IESLiveJSNetworkJsonRequest, NSArray, NSDictionary
DYVal hook_or_fn_0x3591b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, tmp83;
    DYVal local_0x100, local_0x140, local_0x180, local_0x190, local_0x210, local_0x238, local_0x260, local_0x68, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v0, v1, v2, v29, v5, v8, w1;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x359374;
    r2 = hook_or_fn_0x359f98(arg0, arg1, v5, arg3);
    r3 = DYMsg(r2, @selector(account));
    r4 = hook_or_fn_0x356d4c(arg0, arg1, r3, arg3);
    if (!(r4 & 1)) goto label_0x3593a8;
    r5 = DYMsg(arg2, @selector(objectForKey:), @"activityID");
    r6 = hook_or_fn_0x356ffc(r5, arg1, @"activityID", arg3);
    r7 = hook_or_fn_0x356ffc(arg1, arg1, @"activityID", arg3);
    if (!r7) goto label_0x3593d4;
    if (!r6) goto label_0x3593d4;
    r8 = DYMsg(arg2, @selector(objectForKey:), @"roomID");
    r9 = DYMsg(arg1, @selector(isEqual:), r8);
    if (!r9) goto label_0x3593d0;
    r10 = DYMsg(@[@"detail", @"participate", @"execute_task"], @selector(containsObject:), arg3);
    if (!r10) goto label_0x3593d8;
    r11 = DYMsg(arg2, @selector(objectForKey:), @"detailQuery");
    r12 = hook_or_fn_0x358858(r11, arg1, @"detailQuery", arg3);
    r13 = DYMsg(r12, @selector(objectForKey:), @"room_id");
    if (!r13) goto label_0x3596d0;
    r14 = DYMsg(r12, @selector(objectForKey:), @"room_id");
    r15 = hook_or_fn_0x356ffc(r14, arg1, @"room_id", arg3);
    r16 = DYMsg(arg1, @selector(isEqual:), r15);
    if (r16) goto label_0x3596d0;
    goto label_0x35973c;

label_0x359374: ;
    r17 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0xd8);
    goto label_0x359e64;

label_0x3593a8: ;
    r18 = hook_or_fn_0x356dbc(2, @"当前直播间暂不可参与");
    r19 = DYMsg(r13, @selector(finish:error:), 0, r18);
    goto label_0x359e64;

label_0x3593d8: ;
    if (!0) goto label_0x359660;
    r20 = DYMsg(r2, @selector(account));
    r21 = hook_or_fn_0x358f98(r20, r20);
    r22 = hook_or_fn_0x353e84(r21, r20);
    r23 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveCommonNetworkRequester"), @selector(new));
    r24 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveJSNetworkJsonRequest"), @selector(new));
    r25 = hook_or_fn_0x35a04c(r23, @"request:numToString:callback:", "v", "@B@");
    if (!(r25 & 1)) goto label_0x359684;
    r26 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x190, 16);
    if (!r26) goto label_0x35959c;

label_0x3594a8: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x3594b8;
    r27 = DYCallSDK(objc_enumerationMutation, 0);

label_0x3594b8: ;
    r28 = DYMsg(0, @selector(objectForKeyedSubscript:), v8[0]);
    r29 = DYMsg(v8[0], @selector(length));
    if (!r29) goto label_0x359e04;
    r30 = DYMsg(v8[0], @selector(substringToIndex:), 1);
    r31 = DYMsg(r30, @selector(uppercaseString));
    r32 = DYMsg(v8[0], @selector(substringFromIndex:), 1);
    r33 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"set%@%@:");
    r34 = hook_or_fn_0x35a04c(r24, r33, "v", "@");
    if (!r34) goto label_0x359e00;
    r35 = DYCallSDK(NSSelectorFromString, r33, r33, "v", "@");
    r36 = DYMsg(r24, r35, r28);
    if ((0 + 1) < r26) goto label_0x3594ac;
    r37 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x190, 16);
    if (r37) goto label_0x3594a8;
    r38 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x180, 2);
    r39 = DYMsg(r2, @selector(setKeeper:), r38);
    r40 = DYMsg(r2, @selector(account));
    r41 = hook_or_fn_0x356d4c(r40, r35, r40, 2);
    if (!(r41 & 1)) goto label_0x3596a8;
    r42 = DYMsg(r2, @selector(setStarted:), 1);
    r43 = DYCallSDK(NSSelectorFromString, @"request:numToString:callback:", r35, 1, 2);
    r44 = DYMsg(r23, r43, r24);
    goto label_0x3596c0;

label_0x359660: ;
    r45 = hook_or_fn_0x356dbc(4, @"活动或任务参数不完整");
    r46 = DYMsg(r2, @selector(finish:error:), 0, r45);
    goto label_0x359e58;

label_0x359684: ;
    r47 = hook_or_fn_0x356dbc(5, @"当前版本的原生请求接口未就绪");
    r48 = DYMsg(r2, @selector(finish:error:), 0, r47);
    goto label_0x359e3c;
    r49 = hook_or_fn_0x356dbc(2, @"直播间或账号已切换", 0, r47);
    r50 = DYMsg(r2, @selector(finish:error:), 0, r49);
    goto label_0x359e3c;
    r51 = DYMsg(r24, @selector(objectForKey:), @"activity_id");
    if (!r51) goto label_0x359744;
    r52 = DYMsg(r24, @selector(objectForKey:), @"activity_id");
    r53 = hook_or_fn_0x356ffc(r52, @"直播间或账号已切换", @"activity_id", r49);
    r54 = DYMsg(r37, @selector(isEqual:), r53);
    if (!&local_0x68) goto label_0x359734;

label_0x359734: ;
    if ((r54 & 1)) goto label_0x359754;

label_0x35973c: ;
    goto label_0x359dc8;

label_0x359744: ;
    if (!&local_0x68) goto label_0x359754;

label_0x359754: ;
    r55 = DYMsg(@{@"b_type_new": @(0x801ff0), @"sub_b_type": @(9007199261256542)}, @selector(mutableCopy));
    r56 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r57 = DYMsg(r56, @selector(isEqual:), @"detail");
    if (!r57) goto label_0x359950;
    r58 = DYMsg(r53, @selector(count));
    if (r58) goto label_0x359a30;
    r59 = DYMsg(@[@"scene", @"sec_shop_id", @"extra"], @selector(countByEnumeratingWithState:objects:count:), &local_0x260, (v29 - 0xe8), 16);
    if (!r59) goto label_0x359840;

label_0x3597c0: ;

label_0x3597c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3597d4;
    r60 = DYCallSDK(objc_enumerationMutation, @[@"scene", @"sec_shop_id", @"extra"]);

label_0x3597d4: ;
    r61 = DYMsg(r24, @selector(objectForKey:), v8[0]);
    if (!r61) goto label_0x359820;
    r62 = DYMsg(objc_getClass("NSString"), @selector(class));
    r63 = DYCallSDK(objc_opt_isKindOfClass, r61, r62, v8[0]);
    if (!(r63 & 1)) goto label_0x359a38;
    r64 = DYMsg(r61, @selector(length));
    if (r64 > 0x2000) goto label_0x359a38;
    r65 = DYMsg(r55, @selector(setObject:forKey:), r61, v8[0]);
    if ((0 + 1) < r59) goto label_0x3597c4;
    r66 = DYMsg(@[@"scene", @"sec_shop_id", @"extra"], @selector(countByEnumeratingWithState:objects:count:), &local_0x260, (v29 - 0xe8), 16);
    if (r66) goto label_0x3597c0;

label_0x359840: ;
    r67 = DYMsg(r55, @selector(setObject:forKey:), v2, @"room_id");
    r68 = DYMsg(r55, @selector(setObject:forKey:), r37, @"activity_id");
    r69 = DYMsg(r55, @selector(objectForKey:), @"scene");
    if (!(r69 == 0)) goto label_0x3598a4;
    r70 = DYMsg(r55, @selector(setObject:forKey:), @"1", @"scene");

label_0x3598a4: ;

label_0x3598ac: ;
    r71 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://lianmengapi.snssdk.com/live/lottery/%@/");
    r72 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x238, &local_0x210, 5);
    goto label_0x359dbc;

label_0x359950: ;
    r73 = hook_or_fn_0x358858(r53);
    if (!r73) goto label_0x359a30;
    r74 = DYMsg(r53, @selector(objectForKey:), @"room_id");
    if (!r74) goto label_0x3599c4;
    r75 = DYMsg(r53, @selector(objectForKey:), @"room_id");
    r76 = hook_or_fn_0x356ffc(r75, @"room_id");
    r77 = DYMsg(r76, @selector(isEqual:), r76);
    if (r77) goto label_0x3599c4;
    goto label_0x359a30;
    r78 = DYMsg(r53, @selector(objectForKey:), @"activity_id");
    if (!r78) goto label_0x359a40;
    r79 = DYMsg(r53, @selector(objectForKey:), @"activity_id");
    r80 = hook_or_fn_0x356ffc(r79, @"activity_id");
    r81 = DYMsg(r37, @selector(isEqual:), r80);
    if (!r74) goto label_0x359a28;

label_0x359a28: ;
    if ((r81 & 1)) goto label_0x359a50;

label_0x359a30: ;
    goto label_0x359dc0;
    goto label_0x359db8;

label_0x359a40: ;
    if (!r74) goto label_0x359a50;

label_0x359a50: ;
    r82 = DYMsg(v0, @selector(isEqual:), @"participate");
    tmp83 = ((r82 != 0) ? DYVal(@[@"room_id", @"activity_id", @"task_ids", @"has_participate"] ) : DYVal(@[@"room_id", @"activity_id", @"task_id", @"task_type", @"task_activity_id"]));
    r84 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), tmp83);
    r85 = DYMsg(objc_getClass("NSSet"), @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xe8), 16);
    if (!r85) goto label_0x359af4;

label_0x359ab0: ;

label_0x359ab4: ;
    if ((*DYVal(v8)) == g_data_0x7fddd8) goto label_0x359ac4;
    r86 = DYCallSDK(objc_enumerationMutation);

label_0x359ac4: ;
    r87 = DYMsg(r84, @selector(containsObject:), v8[0]);
    if (!r87) goto label_0x359c70;
    if ((0 + 1) < r85) goto label_0x359ab4;
    r88 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xe8), 16);
    if (r88) goto label_0x359ab0;
    r89 = DYMsg((0 + 1), @selector(addEntriesFromDictionary:), &local_0x140);
    r90 = DYMsg((0 + 1), @selector(setObject:forKey:), &local_0x140, @"room_id");
    r91 = DYMsg((0 + 1), @selector(setObject:forKey:), r37, @"activity_id");
    r92 = DYMsg(r91, @selector(isEqual:), @"participate");
    if (!r92) goto label_0x359c78;
    r93 = DYMsg((0 + 1), @selector(objectForKey:), @"task_ids");
    r94 = DYMsg((0 + 1), @selector(objectForKey:), @"has_participate");
    if (!r93) goto label_0x359b98;
    r95 = DYMsg(objc_getClass("NSString"), @selector(class));
    r96 = DYCallSDK(objc_opt_isKindOfClass, r93, r95, @"has_participate", @"activity_id");
    if (!(r96 & 1)) goto label_0x359dac;
    r97 = DYMsg(r93, @selector(length));
    if (r97 > 0x800) goto label_0x359dac;
    r98 = DYMsg(r93, @selector(length));
    if (!r98) goto label_0x359c34;
    r99 = DYMsg(r93, @selector(componentsSeparatedByString:), @",");
    r100 = DYMsg(r99, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x260, 16);
    if (!r100) goto label_0x359c30;

label_0x359bdc: ;

label_0x359be0: ;
    if ((*DYVal(v8)) == (*&local_0x100)) goto label_0x359bf0;
    r101 = DYCallSDK(objc_enumerationMutation, r99);

label_0x359bf0: ;
    r102 = hook_or_fn_0x356ffc(v8[0]);
    if (((r102 == 0) & 1)) goto label_0x359da8;
    if ((0 + 1) < r100) goto label_0x359be0;
    r103 = DYMsg(r99, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x260, 16);
    if (r103) goto label_0x359bdc;

label_0x359c34: ;
    if (!r94) goto label_0x359c64;
    r104 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r105 = DYCallSDK(objc_opt_isKindOfClass, r94, r104);
    if (!(r105 & 1)) goto label_0x359dac;
    r106 = DYMsg(@[@(0x802020), @(9007199261256542)], @selector(containsObject:), r94);
    if (!r106) goto label_0x359dac;
    goto label_0x359d98;

label_0x359c70: ;
    goto label_0x359db0;

label_0x359c78: ;
    r107 = DYMsg((0 + 1), @selector(objectForKey:), @"task_id");
    if (!r107) goto label_0x359cd8;
    r108 = DYMsg((0 + 1), @selector(objectForKey:), @"task_id");
    r109 = hook_or_fn_0x356ffc(r108, @"task_id");
    if (((r109 == 0) & 1)) goto label_0x359db4;

label_0x359cd8: ;
    r110 = DYMsg((0 + 1), @selector(objectForKey:), @"task_activity_id");
    if (!r110) goto label_0x359d38;
    r111 = DYMsg((0 + 1), @selector(objectForKey:), @"task_activity_id");
    r112 = hook_or_fn_0x356ffc(r111, @"task_activity_id");
    if (((r112 == 0) & 1)) goto label_0x359db4;

label_0x359d38: ;
    r113 = DYMsg((0 + 1), @selector(objectForKey:), @"task_type");
    r114 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r115 = DYCallSDK(objc_opt_isKindOfClass, r113, r114, @"task_type");
    if (!(r115 & 1)) goto label_0x359db0;
    r116 = hook_or_fn_0x356ffc(r113, r114, @"task_type");
    if (!r116) goto label_0x359db0;
    r117 = DYMsg(r113, @selector(longLongValue));
    if (!(r117 == 6)) goto label_0x359db4;
    goto label_0x3598ac;

label_0x359db8: ;

label_0x359dbc: ;
    goto label_0x3593dc;
    goto label_0x359ec0;
    goto label_0x359ec0;
    goto label_0x359ec0;
    goto label_0x359ec0;
    goto label_0x359ec0;
    goto label_0x359ec0;
    if (!w1) goto label_0x359f34;
    if (w1 != 2) goto label_0x359ed8;
    r118 = DYCallSDK(objc_begin_catch, r24);
    r119 = DYCallSDK(objc_end_catch, r118);
    r120 = hook_or_fn_0x356dbc(5, @"当前版本的请求参数接口不匹配");
    r121 = DYMsg(r2, @selector(finish:error:), 0, r120);

label_0x359e48: ;
    r122 = hook_or_fn_0x353f40((0 + 1));
    if (0) goto label_0x359e98;
    if (stack_chk_guard != v8) goto label_0x359e94;
    return arg2;

label_0x359e94: ;

label_0x359e98: ;
    r123 = DYCallSDK(objc_exception_rethrow);
    goto label_0x359eb0;
    if (!0) goto label_0x359f34;

label_0x359eb0: ;
    r124 = DYCallSDK(objc_end_catch);
    goto label_0x359f34;
    if (!w1) goto label_0x359f30;
    r125 = DYCallSDK(objc_terminate, r124);

label_0x359ec0: ;
    if (v1) goto label_0x359ed8;
    goto label_0x359f34;
    if (!w1) goto label_0x359f34;

label_0x359ed8: ;
    if (w1 != 2) goto label_0x359f24;
    r126 = DYCallSDK(objc_begin_catch, v0);
    r127 = hook_or_fn_0x356dbc(5, @"原生请求接口暂不可用");
    r128 = DYMsg(r2, @selector(finish:error:), 0, r127);
    r129 = DYCallSDK(objc_end_catch, r126, @"原生请求接口暂不可用", 0, r127);
    goto label_0x359e48;
    if (!@"原生请求接口暂不可用") goto label_0x359f34;
    r130 = DYCallSDK(objc_end_catch, r129, @"原生请求接口暂不可用", 0, r127);
    r131 = DYCallSDK(objc_begin_catch, r129, @"原生请求接口暂不可用", 0, r127);
    goto label_0x359e4c;

label_0x359f30: ;
    r132 = __Unwind_Resume(v0);

label_0x3593d0: ;
label_0x3593d4: ;
label_0x3593dc: ;
label_0x3594ac: ;
label_0x35959c: ;
label_0x3596a8: ;
label_0x3596c0: ;
label_0x3596d0: ;
label_0x359820: ;
label_0x3599c4: ;
label_0x359a38: ;
label_0x359af4: ;
label_0x359b98: ;
label_0x359c30: ;
label_0x359c64: ;
label_0x359d98: ;
label_0x359da8: ;
label_0x359dac: ;
label_0x359db0: ;
label_0x359db4: ;
label_0x359dc0: ;
label_0x359dc8: ;
label_0x359e00: ;
label_0x359e04: ;
label_0x359e3c: ;
label_0x359e4c: ;
label_0x359e58: ;
label_0x359e64: ;
label_0x359f24: ;
label_0x359f34: ;
    return (DYVal)DYVal();
}

// [0x359f38..0x359f98]
DYVal hook_or_fn_0x359f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0[0x20]) goto label_0x359f90;
    r1 = hook_or_fn_0x356dbc(1, @"原生调用必须在主线程开始", arg2, arg3);
    r2 = hook_or_fn_0x356e44(r1, 0, arg2, arg3);
    return (arg0[0x20][0x10])(arg0[0x20], 0, r2, arg3);
    return r1;

label_0x359f90: ;
    return v0;
}

// [0x359f98..0x35a04c] // Refs: DY778SLNativeCall
DYVal hook_or_fn_0x359f98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("DY778SLNativeCall"), @selector(new));
    r2 = DYMsg(r1, @selector(setHost:), arg0);
    r3 = DYMsg(r1, @selector(setRoom:), arg1);
    r4 = hook_or_fn_0x191df0(arg1, arg1, arg1, arg3);
    r5 = DYMsg(r1, @selector(setAccount:), r4);
    r6 = DYMsg(r1, @selector(setResponse:), arg2);
    r7 = DYCallSDK(dispatch_time, 0, 0x4a817c800, arg2, arg3);
    r8 = DYCallSDK(dispatch_after, r7, dispatch_main_q, &local_0x8, arg3);
    return r1;
}

// [0x35a04c..0x35a0cc]
DYVal hook_or_fn_0x35a04c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x35a0b0;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35a0b0;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    r4 = hook_or_fn_0x3573a0(r3, arg2, arg3, arg3);
    goto label_0x35a0b4;
    if (arg2 != 1) goto label_0x35a0c8;
    r5 = DYCallSDK(objc_begin_catch, r3, arg2, arg3, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, arg2, arg3, arg3);

label_0x35a0b0: ;
    return 0;

label_0x35a0c8: ;
    r7 = __Unwind_Resume();

label_0x35a0b4: ;
    return (DYVal)DYVal();
}

// [0x35a0cc..0x35a1d8]
DYVal hook_or_fn_0x35a0cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = hook_or_fn_0x358858(arg2, arg1, arg2, v30);
    r2 = DYMsg(r1, @selector(objectForKey:), @"raw");
    r3 = hook_or_fn_0x358694(r2, arg1, @"raw", v30);
    r4 = hook_or_fn_0x358858(r3, arg1, @"raw", v30);
    if (!r4) goto label_0x35a144;

label_0x35a13c: ;
    goto label_0x35a1b8;

label_0x35a144: ;
    r5 = hook_or_fn_0x358858(arg2);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"status_code");
    if (!r6) goto label_0x35a194;
    r7 = hook_or_fn_0x358858(arg2, @"status_code");
    if (!r7) goto label_0x35a194;
    goto label_0x35a13c;

label_0x35a194: ;
    r8 = hook_or_fn_0x356dbc(((0 == 0) ? DYVal(6 ) : DYVal(0)), @"服务器未返回完整活动数据");

label_0x35a1b8: ;
    r9 = DYMsg(arg0[0x20], @selector(finish:error:), 0, r8);
    return arg2;
}

// [0x35a1d8..0x35a210]
DYVal hook_or_fn_0x35a1d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x356dbc(3, @"请求超时，等待核对参与结果", arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(finish:error:), 0, r1);
    return r1;
}

// [0x35a210..0x35a274]
DYVal hook_or_fn_0x35a210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0[0x20]) goto label_0x35a26c;
    r1 = hook_or_fn_0x356dbc(1, @"原生调用必须在主线程开始", arg2, arg3);
    r2 = hook_or_fn_0x356e44(r1, 0, arg2, arg3);
    return (arg0[0x20][0x10])(arg0[0x20], 0, r2, arg3);
    return r1;

label_0x35a26c: ;
    return v0;
}

// [0x35a274..0x35a2dc]
DYVal hook_or_fn_0x35a274(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!arg0[0x20]) goto label_0x35a2d4;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"success");
    r2 = DYMsg(r1, @selector(boolValue));
    r3 = (arg0[0x20][0x10])(arg0[0x20], ((arg2 != 0) ? DYVal(0 ) : DYVal(r2)), arg2, arg3);
    return r1;

label_0x35a2d4: ;
    return v0;
}

// [0x35a2dc..0x35a3cc] // Refs: TKKSChatBackingState, UITextField, UITextView
DYVal hook_or_fn_0x35a2dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x35a308;
    if (!(*DYVal(arg1))) goto label_0x35a308;
    r1 = DYMsg(arg0, @selector(isHidden));
    if (!(r1 & 1)) goto label_0x35a324;

label_0x35a308: ;
    if (stack_chk_guard != v8) goto label_0x35a3c8;
    return 0;

label_0x35a324: ;
    *0 = ((*0) - 1);
    r2 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2);
    if ((r3 & 1)) goto label_0x35a358;
    r4 = DYMsg(objc_getClass("UITextField"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x35a368;
    r6 = DYMsg(arg0, @selector(isFirstResponder));
    if (!(r6 & 1)) goto label_0x35a368;
    goto label_0x35a30c;
    r7 = DYMsg(arg0, @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x35a3b4;

label_0x35a384: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x35a394;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x35a2dc((*DYVal(v8))[0], 1);
    if ((r10 & 1)) goto label_0x35a3bc;
    if ((0 + 1) < r8) goto label_0x35a388;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x35a384;

label_0x35a3b4: ;
    goto label_0x35a3c0;

label_0x35a3bc: ;
    goto label_0x35a30c;

label_0x35a3c8: ;

label_0x35a30c: ;
label_0x35a358: ;
label_0x35a368: ;
label_0x35a388: ;
label_0x35a394: ;
label_0x35a3c0: ;
    return (DYVal)DYVal();
}

// [0x35a3cc..0x35a47c] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x35a3cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    if (!(arg1 & 1)) goto label_0x35a434;
    goto label_0x35a450;

label_0x35a434: ;
    r3 = hook_or_fn_0x356dbc(11, @"评论未发送成功");
    r4 = DYMsg(arg0[0x20], @selector(finish:error:), r2, r3);
    if ((arg1 & 1)) goto label_0x35a460;
    if (stack_chk_guard != stack_chk_guard) goto label_0x35a478;
    return r1;

label_0x35a478: ;

label_0x35a450: ;
label_0x35a460: ;
    return (DYVal)DYVal();
}

// [0x35a574..0x35a704] // Refs: IESLiveAudienceViewController, NSThread, UIApplication
DYVal hook_or_fn_0x35a574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x35a5f4;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (r3) goto label_0x35a5e8;
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg1, DYCallSDK(NSClassFromString, @"IESLiveAudienceViewController"), arg2, v30);
    if (!(r4 & 1)) goto label_0x35a5e8;
    r5 = DYMsg(arg1, @selector(isBeingDismissed));
    if ((r5 & 1)) goto label_0x35a5e8;
    r6 = DYMsg(arg1, @selector(isMovingFromParentViewController));
    if (!(r6 & 1)) goto label_0x35a614;

label_0x35a5e8: ;
    goto label_0x35a5f8;

label_0x35a5f4: ;
    return 0;

label_0x35a614: ;
    r7 = DYMsg(arg1, @selector(viewIfLoaded));
    r8 = DYMsg(r7, @selector(window));
    if (!r8) goto label_0x35a6a4;
    r9 = DYMsg(arg0, @selector(window));
    r10 = DYMsg(r9, @selector(windowScene));
    r11 = DYMsg(arg1, @selector(viewIfLoaded));
    r12 = DYMsg(r11, @selector(window));
    r13 = DYMsg(r12, @selector(windowScene));
    if (r10 == r13) goto label_0x35a6ac;
    goto label_0x35a6e4;

label_0x35a6a4: ;
    goto label_0x35a6f8;

label_0x35a6ac: ;
    r14 = hook_or_fn_0x2f7764(arg1);
    r15 = DYMsg(arg2, @selector(isEqual:), r14);
    if (!r15) goto label_0x35a6dc;
    r16 = hook_or_fn_0x35a704(arg0, arg0, r14);
    goto label_0x35a6e0;

label_0x35a6dc: ;
    goto label_0x35a5ec;

label_0x35a5ec: ;
label_0x35a5f8: ;
label_0x35a6e0: ;
label_0x35a6e4: ;
label_0x35a6f8: ;
    return (DYVal)DYVal();
}

// [0x35a704..0x35a868] // Refs: UIView
DYVal hook_or_fn_0x35a704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x35a850;
    r3 = DYMsg(arg0, @selector(window));
    if (!r3) goto label_0x35a84c;
    r4 = DYMsg(arg0, @selector(isDescendantOfView:), arg1);
    if (!r4) goto label_0x35a84c;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYCallSDK(CGRectIsEmpty, r5, r1, arg1, arg3);
    if ((r6 & 1)) goto label_0x35a850;
    if (!arg0) goto label_0x35a7b0;
    r7 = DYMsg(arg0, @selector(isHidden));
    if ((r7 & 1)) goto label_0x35a84c;
    r8 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x35a84c;
    r9 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r9) goto label_0x35a84c;
    r10 = DYMsg(arg0, @selector(superview));
    if (r10) goto label_0x35a778;
    r11 = DYMsg(arg0, @selector(bounds));
    r12 = DYMsg(arg0, @selector(convertRect:toView:), arg1, arg3);
    r13 = DYMsg(arg1, @selector(bounds));
    r14 = DYCallSDK(CGRectIntersection, r13, r1, arg1, arg3);
    r15 = DYCallSDK(CGRectIsNull, r14, r1, arg1, arg3);
    if ((r15 & 1)) goto label_0x35a854;
    if (0.05 > 2) goto label_0x35a854;
    r16 = DYMsg(arg0, @selector(bounds));
    r17 = DYCallSDK(CGRectGetMidX, r16, r1, arg1, arg3);
    r18 = DYMsg(arg0, @selector(bounds));
    r19 = DYCallSDK(CGRectGetMidY, r18, r1, arg1, arg3);
    r20 = DYMsg(arg0, @selector(superview));
    if (!r20) goto label_0x35a844;
    r21 = DYMsg(r20, @selector(clipsToBounds));
    if (!r21) goto label_0x35a828;
    r22 = DYMsg(r20, @selector(bounds));
    r23 = DYMsg(arg0, @selector(convertPoint:toView:), r20, arg3);
    r24 = DYCallSDK(CGRectContainsPoint, r23, r1, r20, arg3);
    if (!r24) goto label_0x35a84c;

label_0x35a828: ;
    r25 = DYMsg(r20, @selector(superview));
    if (r25) goto label_0x35a800;

label_0x35a844: ;
    goto label_0x35a854;

label_0x35a850: ;
    return 0;

label_0x35a778: ;
label_0x35a7b0: ;
label_0x35a800: ;
label_0x35a84c: ;
label_0x35a854: ;
    return (DYVal)DYVal();
}

// [0x35a868..0x35aa68] // Refs: UIButton, UILabel
DYVal hook_or_fn_0x35a868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35a8e0;
    r3 = DYMsg(arg0, @selector(currentTitle));
    if (r3) goto label_0x35a8c4;
    r4 = DYMsg(arg0, @selector(currentAttributedTitle));

label_0x35a8c4: ;
    r5 = hook_or_fn_0x35bb9c(r4);
    if (!r3) goto label_0x35aa50;
    goto label_0x35aa54;

label_0x35a8e0: ;
    r6 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x35a91c;
    r8 = DYMsg(arg0, @selector(text));
    r9 = hook_or_fn_0x35bb9c(r8, r6);
    goto label_0x35aa54;

label_0x35a91c: ;
    r10 = DYMsg(arg0, @selector(accessibilityLabel));
    r11 = hook_or_fn_0x35bb9c(r10);
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x35a954;
    goto label_0x35aa54;

label_0x35a954: ;
    r13 = hook_or_fn_0x35ae00(arg0, @"text");
    r14 = hook_or_fn_0x35bb9c(r13, @"text");
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x35a994;
    goto label_0x35aa50;

label_0x35a994: ;
    r16 = hook_or_fn_0x35ae00(arg0, @"label");
    r17 = hook_or_fn_0x35bb9c(r16, @"label");
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x35a9d8;
    goto label_0x35aa50;

label_0x35a9d8: ;
    r19 = hook_or_fn_0x35ae00(arg0, @"textRenderer");
    r20 = hook_or_fn_0x35ae00(r19, @"attrStr");
    if (r20) goto label_0x35aa2c;
    r21 = hook_or_fn_0x35ae00(r19, @"textStorage");

label_0x35aa2c: ;
    r22 = hook_or_fn_0x35bb9c(r21);
    if (r20) goto label_0x35aa48;
    return r22;

label_0x35aa48: ;
label_0x35aa50: ;
label_0x35aa54: ;
    return (DYVal)DYVal();
}

// [0x35aa68..0x35aaf0]
DYVal hook_or_fn_0x35aa68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg1) goto label_0x35aab8;
    r1 = hook_or_fn_0x35bb9c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x35bb9c(arg1, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    goto label_0x35aadc;

label_0x35aab8: ;
    r4 = DYMsg(arg0, @selector(containsString:), @"超级福袋");
    if (!r4) goto label_0x35aad8;
    r5 = hook_or_fn_0x35bdf0(arg0, @"超级福袋");
    goto label_0x35aadc;

label_0x35aad8: ;
    return 0;

label_0x35aadc: ;
    return (DYVal)DYVal();
}

// [0x35aaf0..0x35ac78]
DYVal hook_or_fn_0x35aaf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal cond, stack_chk_guard, v0, v29, v8;
    r1 = DYMsg(arg0, @selector(isEnabled));
    if (!r1) goto label_0x35ac40;
    r2 = DYMsg(arg0, @selector(allControlEvents));
    if (cond == 0) goto label_0x35ac40;
    r3 = DYMsg(arg0, @selector(allTargets));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r4) goto label_0x35ac38;

label_0x35ab54: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x35ab68;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x35ab68: ;
    r6 = DYMsg(arg0, @selector(actionsForTarget:forControlEvent:), v8[0], arg1);
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r7) goto label_0x35ac18;

label_0x35ab9c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x35abac;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x35abac: ;
    r9 = hook_or_fn_0x35ae90(v8[0], v8[0], @"v", NSArray0__struct);
    if ((r9 & 1)) goto label_0x35ac48;
    r10 = hook_or_fn_0x35ae90(v8[0], v8[0], @"v", @[@"@"]);
    if ((r10 & 1)) goto label_0x35ac48;
    r11 = hook_or_fn_0x35ae90(v8[0], v8[0], @"v", @[@"@", @"@"]);
    if ((r11 & 1)) goto label_0x35ac48;
    if ((0 + 1) < r7) goto label_0x35aba0;
    r12 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r12) goto label_0x35ab9c;
    if ((0 + 1) < v0) goto label_0x35ab5c;
    r13 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r13) goto label_0x35ab54;

label_0x35ac38: ;
    goto label_0x35ac54;

label_0x35ac40: ;
    goto label_0x35ac58;
    if (stack_chk_guard != v8) goto label_0x35ac74;
    return 1;

label_0x35ac74: ;

label_0x35ab5c: ;
label_0x35aba0: ;
label_0x35ac18: ;
label_0x35ac48: ;
label_0x35ac54: ;
label_0x35ac58: ;
    return (DYVal)DYVal();
}

// [0x35ac78..0x35ae00]
DYVal hook_or_fn_0x35ac78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(arg0, @selector(listener));
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(arg0, @selector(point));
    r4 = hook_or_fn_0x35b174(r1, r2, arg1, arg3);
    if (!r4) goto label_0x35ad00;
    r5 = DYMsg(arg0, @selector(leaf));
    if (r4 == r5) goto label_0x35ad08;
    goto label_0x35ade4;

label_0x35ad00: ;
    goto label_0x35ade8;

label_0x35ad08: ;
    r6 = DYMsg(arg0, @selector(event));
    r7 = DYMsg(arg0, @selector(nodes));
    r8 = hook_or_fn_0x35b2c0(r4, r6, r7);
    r9 = DYMsg(arg0, @selector(listener));
    if (r8 == r9) goto label_0x35ad5c;
    goto label_0x35add4;

label_0x35ad5c: ;
    r10 = DYMsg(arg0, @selector(listener));
    r11 = hook_or_fn_0x35b43c(r10);
    r12 = DYMsg(arg0, @selector(event));
    r13 = DYMsg(r11, @selector(isEqual:), r12);
    if (!r13) goto label_0x35adc4;
    r14 = DYMsg(arg0, @selector(marker));
    r15 = hook_or_fn_0x35b528(r14, r12);
    goto label_0x35adc8;

label_0x35adc4: ;
    return 0;

label_0x35adc8: ;
label_0x35add4: ;
label_0x35ade4: ;
label_0x35ade8: ;
    return (DYVal)DYVal();
}

// [0x35ae00..0x35ae90] // Refs: NSDictionary
DYVal hook_or_fn_0x35ae00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35ae38;
    r3 = DYMsg(arg0, @selector(objectForKey:), arg1);
    goto label_0x35ae68;

label_0x35ae38: ;
    r4 = hook_or_fn_0x35ae90(arg0, arg1, @"@", NSArray0__struct);
    if (!r4) goto label_0x35ae78;
    r5 = DYCallSDK(NSSelectorFromString, arg1, arg1, @"@", NSArray0__struct);
    r6 = DYMsg(arg0, r5, @"@");

label_0x35ae68: ;
    goto label_0x35ae7c;
    r7 = DYCallSDK(objc_begin_catch);
    r8 = DYCallSDK(objc_end_catch, r7);

label_0x35ae78: ;
    return 0;

label_0x35ae7c: ;
    return (DYVal)DYVal();
}

// [0x35ae90..0x35af1c]
DYVal hook_or_fn_0x35ae90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x35aef8;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35aef8;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    r4 = hook_or_fn_0x35afac(r3, arg2, arg3, arg3);
    goto label_0x35aefc;
    if (arg2 != 1) goto label_0x35af18;
    r5 = DYCallSDK(objc_begin_catch, r3, arg2, arg3, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, arg2, arg3, arg3);

label_0x35aef8: ;
    return 0;

label_0x35af18: ;
    r7 = __Unwind_Resume();

label_0x35aefc: ;
    return (DYVal)DYVal();
}

// [0x35af1c..0x35afac] // Refs: NSMethodSignature
DYVal hook_or_fn_0x35af1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x35af94;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceMethod, arg0, r1, arg2, arg3);
    if (!r2) goto label_0x35af90;
    r3 = DYCallSDK(method_getTypeEncoding, r2, r1, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r3);
    r5 = hook_or_fn_0x35afac(r4, @"@", arg2, arg3);
    goto label_0x35af94;
    if (@"@" != 1) goto label_0x35afa8;
    r6 = DYCallSDK(objc_begin_catch, r4, @"@", arg2, arg3);
    r7 = DYCallSDK(objc_end_catch, r6, @"@", arg2, arg3);

label_0x35af90: ;
    return 0;

label_0x35afa8: ;
    r8 = __Unwind_Resume();

label_0x35af94: ;
    return (DYVal)DYVal();
}

// [0x35afac..0x35b05c]
DYVal hook_or_fn_0x35afac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x35b038;
    r1 = DYMsg(arg0, @selector(numberOfArguments));
    r2 = DYMsg(arg2, @selector(count));
    if (r1 != (r2 + 2)) goto label_0x35b038;
    r3 = DYMsg(arg0, @selector(methodReturnType));
    r4 = hook_or_fn_0x35b05c(r3, arg1, arg2, arg3);
    if (!r4) goto label_0x35b038;
    r5 = DYMsg(arg2, @selector(count));
    if (0 >= r5) goto label_0x35b054;
    r6 = DYMsg(arg0, @selector(getArgumentTypeAtIndex:), (0 + 2));
    r7 = DYMsg(arg2, @selector(objectAtIndex:), 0);
    r8 = hook_or_fn_0x35b05c(r6, r7, 0, arg3);
    if ((r8 & 1)) goto label_0x35affc;

label_0x35b038: ;
    return 0;

label_0x35b054: ;
    goto label_0x35b03c;

label_0x35affc: ;
label_0x35b03c: ;
    return (DYVal)DYVal();
}

// [0x35b05c..0x35b174]
DYVal hook_or_fn_0x35b05c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x35b098;

label_0x35b07c: ;
    if (!(*DYVal(arg0))) goto label_0x35b09c;
    r1 = DYCallSDK(memchr, "rnNoORV", (*DYVal(arg0)), 8);
    if (!r1) goto label_0x35b09c;
    if ((arg0 + 1)) goto label_0x35b07c;

label_0x35b098: ;

label_0x35b09c: ;
    r2 = DYMsg(arg1, @selector(isEqual:), @"@");
    if (!r2) goto label_0x35b0c8;
    if (g_data_0x611b95 != 64) goto label_0x35b128;
    goto label_0x35b164;

label_0x35b0c8: ;
    r3 = DYMsg(arg1, @selector(isEqual:), @"B");
    if (!r3) goto label_0x35b0f8;
    if ((*(g_data_0x611b96 != 63)) == 0x63) goto label_0x35b11c;
    if ((*(g_data_0x611b96 != 63)) == 0x43) goto label_0x35b11c;
    if ((*(g_data_0x611b96 != 63)) == 0x42) goto label_0x35b11c;
    goto label_0x35b128;

label_0x35b0f8: ;
    r4 = DYMsg(arg1, @selector(isEqual:), @"q");
    if (!r4) goto label_0x35b130;
    if ((*(g_data_0x611b96 != 63)) == 0x51) goto label_0x35b11c;
    if ((*(g_data_0x611b96 != 63)) != 0x71) goto label_0x35b128;

label_0x35b11c: ;
    goto label_0x35b160;

label_0x35b128: ;
    goto label_0x35b164;

label_0x35b130: ;
    r5 = DYMsg(arg1, @selector(isEqual:), @"CGPoint");
    if (!r5) goto label_0x35b14c;
    goto label_0x35b158;
    r6 = DYMsg(arg1, @selector(UTF8String));
    r7 = DYCallSDK(strcmp, 0, r6, @"CGPoint");

label_0x35b160: ;
    return (r7 == 0);

label_0x35b14c: ;
label_0x35b158: ;
label_0x35b164: ;
    return (DYVal)DYVal();
}

// [0x35b174..0x35b2c0]
DYVal hook_or_fn_0x35b174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v10, v30, v8;
    r1 = hook_or_fn_0x35ae00(arg0, @"context", arg2, v30);
    r2 = hook_or_fn_0x35ae00(r1, @"eventHandler", arg2, v30);
    r3 = hook_or_fn_0x35ae00(r2, @"rootView", arg2, v30);
    r4 = hook_or_fn_0x35a704(arg1, arg2, arg2, v30);
    if (!r4) goto label_0x35b2a0;
    r5 = hook_or_fn_0x35a704(r3, arg2, arg2, v30);
    if (!r5) goto label_0x35b2a0;
    r6 = DYMsg(arg1, @selector(isDescendantOfView:), r3);
    if (!r6) goto label_0x35b2a4;
    if (((v8 > 9218868437227405311) & 1)) goto label_0x35b2a4;
    if (((v10 > 9218868437227405311) & 1)) goto label_0x35b2a4;
    r7 = DYMsg(arg1, @selector(bounds));
    r8 = DYCallSDK(CGRectContainsPoint, r7, arg2, r3, v30);
    if (!r8) goto label_0x35b2a0;
    r9 = hook_or_fn_0x35ae90(r2, @"hitTestInner:withEvent:", @"@", @[@"CGPoint", @"@"]);
    if (!r9) goto label_0x35b2a0;
    r10 = DYMsg(arg1, @selector(convertPoint:toView:), r3, @[@"CGPoint", @"@"]);
    r11 = DYMsg(r3, @selector(bounds));
    r12 = DYCallSDK(CGRectContainsPoint, r11, @"hitTestInner:withEvent:", r3, @[@"CGPoint", @"@"]);
    if (!r12) goto label_0x35b2a0;
    r13 = DYCallSDK(NSSelectorFromString, @"hitTestInner:withEvent:", @"hitTestInner:withEvent:", r3, @[@"CGPoint", @"@"]);
    r14 = DYMsg(r2, r13, 0);
    goto label_0x35b2a4;

label_0x35b2a0: ;
    return 0;

label_0x35b2a4: ;
    return (DYVal)DYVal();
}

// [0x35b2c0..0x35b43c] // Refs: NSDictionary, NSHashTable, NSNull
DYVal hook_or_fn_0x35b2c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);

label_0x35b310: ;
    if (!arg0) goto label_0x35b420;
    if (0 > 31) goto label_0x35b420;
    r2 = DYMsg(arg2, @selector(indexOfObjectIdenticalTo:), arg0);
    if (r2 == 9223372036854775807) goto label_0x35b41c;
    r3 = DYMsg(r1, @selector(containsObject:), arg0);
    if ((r3 & 1)) goto label_0x35b41c;
    r4 = hook_or_fn_0x35bc5c(arg0, arg0);
    if (!r4) goto label_0x35b41c;
    r5 = hook_or_fn_0x35b6d4(arg0, arg0);
    r6 = hook_or_fn_0x35bdf0(r5, arg0);
    if ((r6 & 1)) goto label_0x35b41c;
    r7 = DYMsg(r1, @selector(addObject:), arg0);
    r8 = hook_or_fn_0x35ae00(arg0, @"eventSet", arg0);
    if (!r8) goto label_0x35b390;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, arg0);
    if (!(r10 & 1)) goto label_0x35b418;
    r11 = DYMsg(r8, @selector(objectForKey:), arg1);
    if (!r11) goto label_0x35b3d8;
    r12 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r11 == r12) goto label_0x35b3d8;
    goto label_0x35b3dc;

label_0x35b3d8: ;
    if (!1) goto label_0x35b410;
    r13 = hook_or_fn_0x35ae00(arg0, @"parent");
    goto label_0x35b310;

label_0x35b410: ;
    goto label_0x35b420;

label_0x35b41c: ;
    return 0;

label_0x35b390: ;
label_0x35b3dc: ;
label_0x35b418: ;
label_0x35b420: ;
    return (DYVal)DYVal();
}

// [0x35b43c..0x35b528] // Refs: NSDictionary, NSNull
DYVal hook_or_fn_0x35b43c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x35ae00(arg0, @"eventSet", arg2, arg3);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x35b4fc;
    r4 = DYMsg(@[@"tap", @"click"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x35b4fc;

label_0x35b49c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x35b4ac;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"tap", @"click"]);
    r6 = DYMsg(r1, @selector(objectForKey:), (*DYVal(v8))[0]);
    if (!r6) goto label_0x35b4e4;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r6 != r7) goto label_0x35b504;
    if ((0 + 1) < r4) goto label_0x35b4a0;
    r8 = DYMsg(@[@"tap", @"click"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x35b49c;

label_0x35b4fc: ;
    goto label_0x35b50c;
    if (stack_chk_guard != v8) goto label_0x35b524;
    return 0;

label_0x35b524: ;

label_0x35b4a0: ;
label_0x35b4ac: ;
label_0x35b4e4: ;
label_0x35b504: ;
label_0x35b50c: ;
    return (DYVal)DYVal();
}

// [0x35b528..0x35b6d4] // Refs: NSMutableOrderedSet, TKKSChatBackingState
DYVal hook_or_fn_0x35b528(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x35b6d4(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x35aa68(r1, @"发送评论 参与抽奖", arg2, arg3);
    if (!(r2 & 1)) goto label_0x35b574;
    goto label_0x35b6b4;

label_0x35b574: ;
    r3 = hook_or_fn_0x35b43c(arg0);
    if (!r3) goto label_0x35b5b8;
    r4 = hook_or_fn_0x35ba08(arg0);
    if (!r4) goto label_0x35b5b0;
    r5 = DYMsg(r4, @selector(count));
    if (r5 <= 32) goto label_0x35b5c0;

label_0x35b5b0: ;
    goto label_0x35b6b0;

label_0x35b5b8: ;
    goto label_0x35b6b4;
    r6 = hook_or_fn_0x35ae00(arg0, @"view");
    r7 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r8) goto label_0x35b66c;

label_0x35b600: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x35b610;
    r9 = DYCallSDK(objc_enumerationMutation, r4);
    r10 = hook_or_fn_0x35ae00((*DYVal(v8))[0], @"view");
    r11 = hook_or_fn_0x35a704(r10, r6);
    if (!r11) goto label_0x35b654;
    r12 = hook_or_fn_0x35b6d4((*DYVal(v8))[0], r6);
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x35b650;
    r14 = DYMsg(r7, @selector(addObject:), r12);
    if ((0 + 1) < r8) goto label_0x35b604;
    r15 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r15) goto label_0x35b600;
    r16 = DYMsg(r7, @selector(array));
    r17 = DYMsg(r16, @selector(componentsJoinedByString:), @"");
    r18 = hook_or_fn_0x35aa68(r17, @"发送评论 参与抽奖", @"", &local_0x40);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x35b6d0;
    return r18;

label_0x35b6d0: ;

label_0x35b5c0: ;
label_0x35b604: ;
label_0x35b610: ;
label_0x35b650: ;
label_0x35b654: ;
label_0x35b66c: ;
label_0x35b6b0: ;
label_0x35b6b4: ;
    return (DYVal)DYVal();
}

// [0x35b6d4..0x35ba08] // Refs: NSArray, NSNull
DYVal hook_or_fn_0x35b6d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x160, local_0x170, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x35ae00(arg0, @"view", arg2, arg3);
    r2 = hook_or_fn_0x35ae00(arg0, @"renderer", arg2, arg3);
    if (r2) goto label_0x35b748;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x35b748: ;
    r4 = hook_or_fn_0x35ae00(r1, @"textRenderer");
    if (r4) goto label_0x35b780;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x35b780: ;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    if (r4) goto label_0x35b7a8;

label_0x35b7a8: ;
    if (r2) goto label_0x35b7b8;
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r7) goto label_0x35b868;

label_0x35b7e0: ;

label_0x35b7e4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x35b7f4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x35b7f4: ;
    r9 = hook_or_fn_0x35ae00(v8[0], @"attrStr");
    if (r9) goto label_0x35b828;
    r10 = hook_or_fn_0x35ae00(v8[0], @"textStorage");

label_0x35b828: ;
    r11 = hook_or_fn_0x35bb9c();
    if (r9) goto label_0x35b840;
    r12 = DYMsg(r11, @selector(length));
    if (r12) goto label_0x35b9c0;
    if ((0 + 1) < r7) goto label_0x35b7e4;
    r13 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r13) goto label_0x35b7e0;
    if (arg0) goto label_0x35b890;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x35b890: ;
    if (r1) goto label_0x35b8b4;
    r15 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x35b8b4: ;
    r16 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x160, 2);
    if (!r1) goto label_0x35b9e8;
    if (!arg0) goto label_0x35b9f0;

label_0x35b8e0: ;
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x170, 16);
    if (!r17) goto label_0x35b9f8;

label_0x35b904: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x35b914;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x35b914: ;
    r19 = DYMsg(@[@"text", @"label", @"accessibilityText", @"lynxAccessibilityLabel", @"accessibilityLabel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r19) goto label_0x35b994;

label_0x35b934: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x35b944;
    r20 = DYCallSDK(objc_enumerationMutation, @[@"text", @"label", @"accessibilityText", @"lynxAccessibilityLabel", @"accessibilityLabel"]);

label_0x35b944: ;
    r21 = hook_or_fn_0x35ae00(v8[0], v8[0]);
    r22 = hook_or_fn_0x35bb9c(r21, v8[0]);
    r23 = DYMsg(r22, @selector(length));
    if (r23) goto label_0x35b9c0;
    if ((0 + 1) < r19) goto label_0x35b938;
    r24 = DYMsg(@[@"text", @"label", @"accessibilityText", @"lynxAccessibilityLabel", @"accessibilityLabel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (r24) goto label_0x35b934;

label_0x35b994: ;
    if ((0 + 1) < v8) goto label_0x35b908;
    r25 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x170, 16);
    if (r25) goto label_0x35b904;

label_0x35b9c0: ;
    if (stack_chk_guard != v8) goto label_0x35ba04;
    return @"";
    if (arg0) goto label_0x35b8e0;
    goto label_0x35b8e0;

label_0x35b9f8: ;
    goto label_0x35b9c4;

label_0x35ba04: ;

label_0x35b7b8: ;
label_0x35b840: ;
label_0x35b868: ;
label_0x35b908: ;
label_0x35b938: ;
label_0x35b9c4: ;
label_0x35b9e8: ;
label_0x35b9f0: ;
    return (DYVal)DYVal();
}

// [0x35ba08..0x35bb9c] // Refs: NSArray, NSHashTable, NSMutableArray
DYVal hook_or_fn_0x35ba08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x35bb4c;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r4 = DYMsg(r1, @selector(count));
    if (!r4) goto label_0x35bb54;
    r5 = DYMsg(r2, @selector(count));
    if (r5 > 0x1ff) goto label_0x35bb54;
    r6 = DYMsg(r1, @selector(lastObject));
    r7 = DYMsg(r1, @selector(removeLastObject));
    r8 = DYMsg(r3, @selector(containsObject:), r6);
    if ((r8 & 1)) goto label_0x35bb6c;
    r9 = DYMsg(r3, @selector(addObject:), r6);
    r10 = DYMsg(r2, @selector(addObject:), r6);
    r11 = hook_or_fn_0x35ae00(r6, @"children", r6, arg3);
    if (!r11) goto label_0x35bad8;
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, r6, arg3);
    if (!(r13 & 1)) goto label_0x35bb68;
    r14 = DYMsg(r11, @selector(count));
    if (r14 > 0x200) goto label_0x35bb68;
    r15 = DYMsg(r11, @selector(reverseObjectEnumerator));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r16) goto label_0x35bb3c;

label_0x35bb0c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x35bb1c;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r16) goto label_0x35bb10;
    r19 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x35bb0c;
    goto label_0x35ba68;

label_0x35bb4c: ;
    goto label_0x35bb80;
    r20 = DYMsg(r1, @selector(count));
    goto label_0x35bb74;
    if (stack_chk_guard != v8) goto label_0x35bb98;
    return 0;

label_0x35bb98: ;

label_0x35ba68: ;
label_0x35bad8: ;
label_0x35bb10: ;
label_0x35bb1c: ;
label_0x35bb3c: ;
label_0x35bb54: ;
label_0x35bb68: ;
label_0x35bb6c: ;
label_0x35bb74: ;
label_0x35bb80: ;
    return (DYVal)DYVal();
}

// [0x35bb9c..0x35bc5c] // Refs: NSAttributedString, NSCharacterSet, NSString
DYVal hook_or_fn_0x35bb9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35bbdc;
    r3 = DYMsg(arg0, @selector(string));

label_0x35bbdc: ;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x35bbfc;
    r6 = DYMsg(r3, @selector(length));
    if (r6 <= 0x800) goto label_0x35bc08;

label_0x35bbfc: ;
    goto label_0x35bc4c;

label_0x35bc08: ;
    r7 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r8 = DYMsg(r3, @selector(componentsSeparatedByCharactersInSet:), r7);
    r9 = DYMsg(r8, @selector(componentsJoinedByString:), @"");
    return r9;

label_0x35bc4c: ;
    return (DYVal)DYVal();
}

// [0x35bc5c..0x35bdf0] // Refs: NSDictionary, NSNull
DYVal hook_or_fn_0x35bc5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x35ae00(arg0, @"lynxProps", arg2, arg3);
    if (!r1) goto label_0x35bca0;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x35bdcc;

label_0x35bca0: ;
    r4 = DYMsg(@[@"disabled", @"aria-disabled", @"ariaDisabled"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x35bd78;

label_0x35bcd4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x35bce4;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"disabled", @"aria-disabled", @"ariaDisabled"]);
    r6 = DYMsg(r1, @selector(objectForKey:), (*DYVal(v8))[0]);
    if (!r6) goto label_0x35bd40;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r6 == r7) goto label_0x35bd38;
    r8 = DYMsg(r6, @selector(isEqual:), kCFBooleanFalse);
    if ((r8 & 1)) goto label_0x35bd38;
    r9 = DYMsg(r6, @selector(isEqual:), @"false");
    if (!(r9 & 1)) goto label_0x35bd4c;
    if ((0 + 1) < r4) goto label_0x35bcd8;
    goto label_0x35bd6c;

label_0x35bd4c: ;
    r10 = DYMsg(r6, @selector(isEqual:), @"0");
    if (!(r10 & 1)) goto label_0x35bdc0;
    goto label_0x35bd40;
    r11 = DYMsg(@[@"disabled", @"aria-disabled", @"ariaDisabled"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r11) goto label_0x35bcd4;

label_0x35bd78: ;
    r12 = hook_or_fn_0x35ae00(arg0, @"lynxAccessibilityStatus");
    r13 = hook_or_fn_0x35bb9c(r12, @"lynxAccessibilityStatus");
    r14 = DYMsg(r13, @selector(isEqual:), @"disabled");
    goto label_0x35bdd0;

label_0x35bdc0: ;
    goto label_0x35bdd0;

label_0x35bdcc: ;
    if (stack_chk_guard != v8) goto label_0x35bdec;
    return 0;

label_0x35bdec: ;

label_0x35bcd8: ;
label_0x35bce4: ;
label_0x35bd38: ;
label_0x35bd40: ;
label_0x35bd6c: ;
label_0x35bdd0: ;
    return (DYVal)DYVal();
}

// [0x35bdf0..0x35be38]
DYVal hook_or_fn_0x35bdf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0, @selector(containsString:), @"红包");
    if (!(r1 & 1)) goto label_0x35be18;
    goto label_0x35be28;

label_0x35be18: ;
    r2 = DYMsg(arg0, @selector(containsString:), @"优惠券");
    return r2;

label_0x35be28: ;
    return (DYVal)DYVal();
}

// [0x35bf3c..0x35bf9c]
DYVal hook_or_fn_0x35bf3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    r1 = (g_data_0x88ee18)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x35c25c(arg2, arg3, arg2, arg3);
    return v30;
}

// [0x35bf9c..0x35c048] // Refs: AWENewMVChannelViewController
DYVal hook_or_fn_0x35bf9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30;
    r1 = (g_data_0x88ee28)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(containerVC));
    if (g_data_0x88ee60) goto label_0x35c004;
    g_data_0x88ee60 = DYCallSDK(objc_getClass, "AWENewMVChannelViewController");
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(objc_getClass, "AWENewMVChannelViewController"), arg2, arg3);
    if (!(r3 & 1)) goto label_0x35c028;
    r4 = hook_or_fn_0x35c25c(arg2, arg3, arg2, arg3);
    return v30;

label_0x35c004: ;
label_0x35c028: ;
    return (DYVal)DYVal();
}

// [0x35c048..0x35c09c]
DYVal hook_or_fn_0x35c048(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ee38)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(collectionView));
    r3 = hook_or_fn_0x35c224(r2, arg1, arg2, arg3);
    return r2;
}

// [0x35c09c..0x35c0f0]
DYVal hook_or_fn_0x35c09c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ee48)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(collectionView));
    r3 = hook_or_fn_0x35c224(r2, arg1, arg2, arg3);
    return r2;
}

// [0x35c0f0..0x35c1cc] // Refs: AWEBaseListWaterfallLayout
DYVal hook_or_fn_0x35c0f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    double d2 = 0.0;
    r1 = (g_data_0x88ee58)(arg0, arg1, arg2, v30);
    r2 = DYMsg(arg0, @selector(collectionView));
    r3 = DYMsg(r2, @selector(collectionViewLayout));
    if (g_data_0x88ee68) goto label_0x35c16c;
    g_data_0x88ee68 = DYCallSDK(objc_getClass, "AWEBaseListWaterfallLayout");
    r4 = DYCallSDK(objc_opt_isKindOfClass, r3, DYCallSDK(objc_getClass, "AWEBaseListWaterfallLayout"), arg2, v30);
    if (!(r4 & 1)) goto label_0x35c1b4;
    r5 = hook_or_fn_0x35c1cc(r2, DYCallSDK(objc_getClass, "AWEBaseListWaterfallLayout"), arg2, v30);
    if (d2 <= 0.0) goto label_0x35c1b4;
    r6 = DYMsg(r2, @selector(numberOfSections));
    return r2;

label_0x35c16c: ;
label_0x35c1b4: ;
    return (DYVal)DYVal();
}

// [0x35c1cc..0x35c224]
DYVal hook_or_fn_0x35c1cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bea4, arg2, arg3);
    if (!r1) goto label_0x35c20c;
    r2 = DYMsg(r1, @selector(UIEdgeInsetsValue));
    goto label_0x35c214;
    return r1;

label_0x35c20c: ;
label_0x35c214: ;
    return (DYVal)DYVal();
}

// [0x35c224..0x35c25c]
DYVal hook_or_fn_0x35c224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x35c1cc(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x35c25c..0x35c4d0] // Refs: NSHashTable, NSNumber, NSValue
DYVal hook_or_fn_0x35c25c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v2, v30, v8;
    double d0 = 0.0, d1 = 0.0, d13 = 0.0, d15 = 0.0;
    if (g_data_0x88ee08) goto label_0x35c2bc;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88ee08 = r1;
    r2 = DYMsg(g_data_0x88ee08, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x01578c(r2, arg1, arg0, arg3);
    if (!r3) goto label_0x35c30c;
    r4 = DYMsg(arg0, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, arg1, arg0, arg3);
    r7 = DYCallSDK(CGRectGetMaxY, r6, arg1, arg0, arg3);

label_0x35c30c: ;
    r8 = hook_or_fn_0x35c1cc(arg1);
    if (d15 == d1) goto label_0x35c37c;
    r9 = DYMsg(objc_getClass("NSValue"), @selector(valueWithUIEdgeInsets:), v2);
    r10 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88bea4, r9, 1);
    r11 = DYMsg(arg1, @selector(collectionViewLayout));
    r12 = DYMsg(r11, @selector(invalidateLayout));
    r13 = DYMsg(arg1, @selector(superview));
    r14 = DYMsg(r13, @selector(constraints));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r15) goto label_0x35c48c;

label_0x35c3c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x35c3d0;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x35c3d0: ;
    r17 = DYMsg(v8[0], @selector(secondItem));
    if (r17 != arg1) goto label_0x35c474;
    r18 = DYMsg(v8[0], @selector(firstAttribute));
    if (r18 != 4) goto label_0x35c474;
    r19 = DYMsg(v8[0], @selector(secondAttribute));
    if (r19 != 4) goto label_0x35c478;
    r20 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bea5);
    if (r20) goto label_0x35c450;
    r21 = DYMsg(v8[0], @selector(constant));
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r23 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bea5, r22, 1);
    r24 = DYMsg(r22, @selector(doubleValue));
    r25 = DYMsg(v8[0], @selector(constant));
    if (d0 == (d0 - d13)) goto label_0x35c474;
    r26 = DYMsg(v8[0], @selector(setConstant:), r22);
    if ((0 + 1) < r15) goto label_0x35c3c4;
    r27 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r27) goto label_0x35c3c0;
    if (stack_chk_guard != v8) goto label_0x35c4cc;
    return v30;

label_0x35c4cc: ;

label_0x35c2bc: ;
label_0x35c37c: ;
label_0x35c3c4: ;
label_0x35c450: ;
label_0x35c474: ;
label_0x35c478: ;
label_0x35c48c: ;
    return (DYVal)DYVal();
}

// [0x35c4d0..0x35c55c]
DYVal hook_or_fn_0x35c4d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88ee08, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x35c544;

label_0x35c508: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x35c518;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(viewIfLoaded));
    r5 = DYMsg(r4, @selector(setNeedsLayout));
    if ((0 + 1) < r2) goto label_0x35c50c;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x35c508;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x35c558;
    return r1;

label_0x35c558: ;

label_0x35c50c: ;
label_0x35c518: ;
label_0x35c544: ;
    return (DYVal)DYVal();
}

// [0x35c55c..0x35e760] // Refs: NSArray, NSCharacterSet, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x35c55c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r29, r30, r31, r32, r34;
    DYVal r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50;
    DYVal r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66;
    DYVal r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82;
    DYVal r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98;
    DYVal r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113, r114;
    DYVal r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129, r130;
    DYVal r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145, r146;
    DYVal r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r160, r161, r162, r163;
    DYVal r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177, r178, r179;
    DYVal r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192, r193, r194, r195;
    DYVal r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208, r209, r210, r211;
    DYVal r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224, r225, r226, r227;
    DYVal r228, r229, r230, r231, tmp28, tmp33, tmp159;
    DYVal local_0x190, local_0x1d0, local_0x1d8, local_0x1e0, local_0x1e8, local_0x1f0, local_0x238, local_0x240, local_0x248, local_0x254, local_0x255, local_0x256;
    DYVal local_0x257, local_0x258, local_0x260, local_0x2a8, local_0x3a8, local_0x4a8, local_0x4b0, local_0x530, local_0x560, local_0x590, local_0x5c0, local_0x5f0;
    DYVal local_0x670;
    DYVal stack_chk_guard, v10, v2, v30, v8;
    double d0 = 0.0, d10 = 0.0, d13 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x35e760(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x35e798(arg1, arg1, arg2, v30);
    r3 = hook_or_fn_0x35e798(arg2, arg1, arg2, v30);
    r4 = DYMsg(r1, @selector(objectForKey:), @"activity_id");
    r5 = hook_or_fn_0x35e798(r4, arg1, @"activity_id", v30);
    if (!r1) goto label_0x35c60c;
    r6 = DYMsg(r1, @selector(count));
    if (r6 <= 0x80) goto label_0x35c61c;

label_0x35c60c: ;
    goto label_0x35c6b0;

label_0x35c61c: ;
    if (!r2) goto label_0x35c6a4;
    if (!r3) goto label_0x35c6a4;
    r7 = DYMsg(r3, @selector(isEqual:), r5);
    if (!r7) goto label_0x35c6a4;
    r8 = DYMsg(r1, @selector(objectForKey:), @"room_id");
    if (!r8) goto label_0x35c698;
    r9 = DYMsg(r1, @selector(objectForKey:), @"room_id");
    r10 = hook_or_fn_0x35e798(r9, @"room_id");
    r11 = DYMsg(r2, @selector(isEqual:), r10);
    if (!(r11 & 1)) goto label_0x35c6a4;

label_0x35c698: ;
    goto label_0x35c6b0;

label_0x35c6a4: ;

label_0x35c6b0: ;
    r12 = DYMsg(r1, @selector(objectForKey:), @"_dy778SLResponseFailure");
    if (!r12) goto label_0x35c700;
    r13 = hook_or_fn_0x35e870(r12, &local_0x257, @"_dy778SLResponseFailure");
    goto label_0x35c704;

label_0x35c700: ;

label_0x35c704: ;
    r14 = DYMsg(r1, @selector(objectForKey:), @"truncated");
    if (!r14) goto label_0x35c748;
    r15 = hook_or_fn_0x35e870(r14, &local_0x256, @"truncated");
    if (!r15) goto label_0x35c740;
    if (!(0 & 1)) goto label_0x35c748;

label_0x35c740: ;

label_0x35c748: ;
    if (!0) goto label_0x35c7c4;
    r16 = DYMsg(r1, @selector(objectForKey:), @"status_code");
    r17 = hook_or_fn_0x35e8e4(r16, &local_0x258, @"status_code");
    if (((-1 != 0) & 1)) goto label_0x35c7b8;
    r18 = DYMsg(r1, @selector(objectForKey:), @"_dy778SLSource");
    r19 = DYMsg(r18, @selector(isEqual:), @"page-report");
    if (!(r19 & 1)) goto label_0x35e514;

label_0x35c7bc: ;

label_0x35c7c4: ;
    r20 = DYMsg(r1, @selector(objectForKey:), @"has_participate");
    r21 = hook_or_fn_0x35e870(r20, &local_0x255, @"has_participate");
    r22 = DYMsg(r1, @selector(objectForKey:), @"user_activity_status");
    r23 = hook_or_fn_0x35e8e4(r22, &local_0x248, @"user_activity_status");
    if (!(r23 & 1)) goto label_0x35c858;
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), 0);
    r25 = DYMsg(@[@(9007199261256542), @(0x802050), @(9007199261256542), @(0x802080), @(9007199261256542)], @selector(containsObject:), r24);
    if (!r25) goto label_0x35c85c;
    goto label_0x35c85c;

label_0x35c85c: ;
    r26 = DYMsg(r1, @selector(objectForKey:), @"can_participate");
    r27 = hook_or_fn_0x35e870(r26, &local_0x254, @"can_participate");
    tmp28 = ((((@"unverified-response" == 0) ? r21 : (0 + 1)) != 0) ? @"unverified-response" : @"missing-participation-state");
    r29 = DYMsg(r1, @selector(objectForKey:), @"open_time");
    r30 = hook_or_fn_0x35ea18(r29, &local_0x240, @"open_time");
    r31 = DYMsg(r1, @selector(objectForKey:), @"server_time");
    r32 = hook_or_fn_0x35ea18(r31, &local_0x238, @"server_time");
    if (tmp28 != -1) goto label_0x35c998;
    if (d9 <= 1e+12) goto label_0x35c99c;
    tmp33 = ((d8 <= 1e+12) ? 0 : ((@"missing-participation-state" + 0xfff0000000000000) < 0x3ff));
    if (((@"missing-participation-state" + 0xfff0000000000000) < 0x3ff) != 1) goto label_0x35c99c;
    if (1e+12 <= d8) goto label_0x35c99c;
    goto label_0x35c99c;

label_0x35c998: ;

label_0x35c99c: ;
    r34 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r35 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r36 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r37 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r38 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r39 = DYMsg(r1, @selector(objectForKey:), @"task_infos_v2");
    r40 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r39, r40, @"task_infos_v2");
    if (!(r41 & 1)) goto label_0x35ca24;
    r42 = DYMsg(r39, @selector(count));
    if (!r42) goto label_0x35ca24;
    r43 = DYMsg(r39, @selector(count));
    if (r43 <= 32) goto label_0x35d478;

label_0x35ca24: ;
    r44 = DYMsg(r1, @selector(objectForKey:), @"condition_label");
    r45 = hook_or_fn_0x35eab8(r44, 1024, @"condition_label");
    r46 = DYMsg(r1, @selector(objectForKey:), @"button_label");
    r47 = hook_or_fn_0x35eab8(r46, 1024, @"button_label");
    if (!r45) goto label_0x35caa8;
    r48 = DYMsg(r36, @selector(addObject:), r45);

label_0x35caa8: ;
    r49 = hook_or_fn_0x35eb18(r1);
    if ((r49 & 1)) goto label_0x35cad0;
    r50 = hook_or_fn_0x35ec98(r45);
    if ((r50 & 1)) goto label_0x35cad0;
    r51 = hook_or_fn_0x35ec98(r47);
    if (!(r51 & 1)) goto label_0x35e548;

label_0x35cad0: ;

label_0x35cad8: ;
    r52 = DYMsg(r1, @selector(objectForKey:), @"task_thresholds");
    r53 = hook_or_fn_0x35e978(r52, @"task_thresholds");
    r54 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    if ((r53 & 1)) goto label_0x35cca4;
    r55 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r56 = DYCallSDK(objc_opt_isKindOfClass, r52, r55, @"task_thresholds");
    if (!(r56 & 1)) goto label_0x35cb28;
    goto label_0x35cb4c;

label_0x35cb28: ;
    r57 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4a8, 1);
    r58 = DYMsg(r57, @selector(count));

label_0x35cb6c: ;
    if (((r58 < 32) ? DYVal(r58 ) : DYVal(32)) == 0) goto label_0x35cc7c;
    r59 = DYMsg(r57, @selector(objectAtIndex:), 0);
    r60 = hook_or_fn_0x35e760(r59, 0);
    r61 = DYMsg(r60, @selector(objectForKey:), @"condition_label");
    r62 = hook_or_fn_0x35eab8(r61, 1024, @"condition_label");
    if (!r62) goto label_0x35cbd0;
    goto label_0x35cc40;

label_0x35cbd0: ;
    r63 = DYMsg(r60, @selector(objectForKey:), @"task_desc");
    r64 = hook_or_fn_0x35eab8(r63, 1024, @"task_desc");
    r65 = DYMsg(r54, @selector(addObject:), ((r64 == 0) ? DYVal(@"未确认的附加门槛" ) : DYVal(r64)));
    r66 = hook_or_fn_0x35ec98(((r64 == 0) ? DYVal(@"未确认的附加门槛" ) : DYVal(r64)), 1024, ((r64 == 0) ? DYVal(@"未确认的附加门槛" ) : DYVal(r64)));
    if ((r66 & 1)) goto label_0x35cc64;
    r67 = hook_or_fn_0x35eb18(r60, 1024, ((r64 == 0) ? DYVal(@"未确认的附加门槛" ) : DYVal(r64)));
    if (!r67) goto label_0x35cc6c;

label_0x35cc64: ;
    goto label_0x35cb6c;

label_0x35cc7c: ;
    r68 = DYMsg(r36, @selector(addObjectsFromArray:), r54);

label_0x35cca4: ;
    if (d10 <= 0.0) goto label_0x35ccdc;
    if (r30 != 1) goto label_0x35ccdc;
    goto label_0x35cce0;

label_0x35ccdc: ;
    if (!tmp28) goto label_0x35d29c;

label_0x35cce8: ;
    if (d10 <= 0.0) goto label_0x35cd0c;

label_0x35ccf4: ;
    r69 = DYMsg(@[@"shopFans", @"comment", @"watch", @"startWatch"], @selector(containsObject:), v2);
    goto label_0x35cd18;

label_0x35cd0c: ;

label_0x35cd18: ;
    if (!(0 & 1)) goto label_0x35cd38;
    r70 = DYMsg(r35, @selector(copy));
    goto label_0x35cd3c;

label_0x35cd3c: ;
    r71 = DYMsg(r1, @selector(objectForKey:), @"product_info");
    r72 = hook_or_fn_0x35e760(r71, @"product_info");
    r73 = DYMsg(@{@"comment": @"准备发送指定评论", @"duplicate-task": @"任务标识重复，已跳过", @"expired": @"活动已到开奖时间", @"free-shop-fans-unverified": @"购物粉丝团尚未完成，且未确认可免费加入，已跳过", @"invalid-clock": @"当前时间尚未确认，已跳过", @"invalid-detail": @"活动详情不完整，已跳过", @"invalid-shop-condition": @"购物粉丝团条件尚未确认，已跳过", @"invalid-task": @"参与任务字段不完整，已跳过", @"joined": @"已确认参与，等待开奖", @"missing-deadline": @"开奖时间尚未确认，已跳过", @"missing-participation-state": @"是否已参与尚未明确，已跳过", @"missing-tasks": @"完整参与条件尚未取得，已跳过", /* +16 more */}, @selector(objectForKey:), tmp28);
    r74 = DYMsg(r1, @selector(objectForKey:), @"task_activity_id");
    r75 = hook_or_fn_0x35e798(r74, @"task_activity_id");
    r76 = DYMsg(r34, @selector(copy));
    r77 = DYMsg(r36, @selector(copy));
    r78 = DYMsg(NSArray0__struct, @selector(componentsJoinedByString:), @",");
    r79 = DYMsg(v2, @selector(isEqual:), @"comment");
    r80 = DYMsg(v2, @selector(isEqual:), @"comment");
    r81 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r82 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r83 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    r84 = DYMsg(r38, @selector(componentsJoinedByString:), @",");
    r85 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), @",");
    r86 = DYMsg(v2, @selector(isEqual:), @"shopFans");
    r87 = DYMsg(r72, @selector(objectForKey:), @"product_name");
    r88 = hook_or_fn_0x35eab8(r87, 256, @"product_name");
    r89 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), ((tmp28 == 0) ? DYVal(0 ) : DYVal(0)));
    r90 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), ((r27 != 0) ? DYVal(0 ) : DYVal(0)));
    r91 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), ((r27 != 0) ? DYVal(0 ) : DYVal(0)));
    r92 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), ((r27 != 0) ? DYVal(0 ) : DYVal(0)));
    r93 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), ((r27 != 0) ? DYVal(0 ) : DYVal(0)));
    r94 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), r53);
    if (!r30) goto label_0x35d20c;
    r95 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    goto label_0x35d21c;

label_0x35d20c: ;
    r96 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x35d21c: ;
    if (!(1 & 1)) goto label_0x35d280;
    r97 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    if (!r30) goto label_0x35d354;
    r98 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 - d8));
    goto label_0x35d368;

label_0x35d280: ;
    r99 = DYMsg(r98[0xc70], @selector(null));
    goto label_0x35d354;

label_0x35d29c: ;
    if ((0 & 1)) goto label_0x35cce8;
    if (!r30) goto label_0x35cce8;
    if (d8 >= d0) goto label_0x35e56c;
    r100 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r101 = DYMsg(r47, @selector(componentsSeparatedByCharactersInSet:), r100);
    r102 = DYMsg(r101, @selector(componentsJoinedByString:), @"");
    r103 = DYMsg(r102, @selector(isEqual:), @"抽奖剩余时间不足，下次再来参与吧");
    if (!r103) goto label_0x35e624;
    goto label_0x35e638;

label_0x35d354: ;
    r104 = DYMsg(r102[0xc70], @selector(null));

label_0x35d368: ;
    r105 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x3a8, &local_0x2a8, 32);
    if (stack_chk_guard != 1) goto label_0x35e75c;
    return r105;
    r106 = DYMsg(r104, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x5f0, 16);
    if (!r106) goto label_0x35e5e8;

label_0x35d4bc: ;

label_0x35d4c0: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x35d4d4;
    r107 = DYCallSDK(objc_enumerationMutation, r39);

label_0x35d4d4: ;
    r108 = hook_or_fn_0x35e760(v8[0]);
    r109 = DYMsg(r108, @selector(objectForKey:), @"task_id");
    r110 = hook_or_fn_0x35e798(r109, @"task_id");
    r111 = DYMsg(r108, @selector(objectForKey:), @"task_desc");
    r112 = hook_or_fn_0x35eab8(r111, 1024, @"task_desc");
    r113 = DYMsg(r108, @selector(objectForKey:), @"task_type");
    r114 = hook_or_fn_0x35e8e4(r113, &local_0x1e8, @"task_type");
    r115 = DYMsg(r108, @selector(objectForKey:), @"task_state");
    r116 = hook_or_fn_0x35e8e4(r115, &local_0x1e0, @"task_state");
    if (!r116) goto label_0x35d5c0;
    if ((*DYVal(v8)) == (*1)) goto label_0x35d5c8;
    goto label_0x35d5cc;

label_0x35d5c0: ;
    goto label_0x35d5cc;

label_0x35d5c8: ;
    if (!r108) goto label_0x35d63c;
    r117 = DYMsg(r108, @selector(count));
    if (r117 > 32) goto label_0x35d63c;
    if (!r110) goto label_0x35d63c;
    if ((((r101 <= -1) ? 0 : (((1 != 2) ? DYVal(0 ) : DYVal(1)) != 0)) & 1)) goto label_0x35d620;
    if (!r115) goto label_0x35d670;

label_0x35d620: ;
    goto label_0x35d648;

label_0x35d63c: ;
    if (!0) goto label_0x35d670;
    if (!r110) goto label_0x35d67c;
    r118 = DYMsg(r37, @selector(containsObject:), r110);
    if (!r118) goto label_0x35d68c;
    goto label_0x35d6a0;

label_0x35d670: ;
    if (r110) goto label_0x35d648;

label_0x35d67c: ;
    goto label_0x35d6a0;

label_0x35d68c: ;
    r119 = DYMsg(r37, @selector(addObject:), r110);
    r120 = DYMsg(r35, @selector(addObject:), r110);

label_0x35d6a0: ;
    r121 = DYMsg(r108, @selector(objectForKey:), @"comment");
    r122 = hook_or_fn_0x35e760(r121, @"comment");
    r123 = DYMsg(r122, @selector(objectForKey:), @"text");
    r124 = hook_or_fn_0x35eab8(r123, 1024, @"text");
    if (!((1 != 2) ? DYVal(0 ) : DYVal(1))) goto label_0x35d824;
    r125 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r101);
    r126 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), 2);
    r127 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x5c0, &local_0x590, 6);
    r128 = DYMsg(r34, @selector(addObject:), r127);
    r129 = DYMsg(r36, @selector(addObject:), ((r112 == 0) ? DYVal(@"已达成的参与条件" ) : DYVal(r112)));
    goto label_0x35e00c;

label_0x35d824: ;
    r130 = DYMsg(r108, @selector(objectForKey:), @"condition_label");
    r131 = hook_or_fn_0x35eab8(r130, 1024, @"condition_label");
    r132 = hook_or_fn_0x35eb18(r108, 1024, @"condition_label");
    if (!(r132 & 1)) goto label_0x35d864;
    goto label_0x35d870;

label_0x35d864: ;
    r133 = hook_or_fn_0x35ec98(r131);

label_0x35d870: ;
    if (r124 != 3) goto label_0x35d8c8;
    if (!r124) goto label_0x35d8c8;
    r134 = DYMsg(@"发送评论：", @selector(stringByAppendingString:), r124);
    r135 = DYMsg(r112, @selector(isEqual:), r134);
    if (!(r135 & 1)) goto label_0x35d8c8;
    if (!(r133 & 1)) goto label_0x35d8ec;
    goto label_0x35d950;

label_0x35d8c8: ;
    r136 = hook_or_fn_0x35ec98(r112);
    if (!(v8 & 1)) goto label_0x35d8f0;
    goto label_0x35d94c;

label_0x35d8ec: ;

label_0x35d8f0: ;
    r137 = DYMsg(r108, @selector(objectForKey:), @"task_thresholds");
    r138 = hook_or_fn_0x35e978(r137, @"task_thresholds");
    if (!(r138 & 1)) goto label_0x35d938;
    r139 = DYMsg(r108, @selector(objectForKey:), @"condition_label");
    r140 = hook_or_fn_0x35e978(r139, @"condition_label");
    if (!(r140 & 1)) goto label_0x35dcf8;
    goto label_0x35d950;

label_0x35d938: ;

label_0x35d94c: ;

label_0x35d950: ;
    r141 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r124);
    r142 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), 1);
    r143 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    r144 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x560, &local_0x530, 6);
    r145 = DYMsg(r144, @selector(mutableCopy));
    if (r124 == 2) goto label_0x35dbac;
    if (r124 == 6) goto label_0x35dac8;
    if (r124 != 3) goto label_0x35dc40;
    if (!r124) goto label_0x35decc;
    if (@"invalid-task") goto label_0x35dd2c;
    goto label_0x35dfc4;

label_0x35dac8: ;
    r146 = DYMsg(r108, @selector(objectForKey:), @"shop_fans_group");
    r147 = hook_or_fn_0x35e760(r146, @"shop_fans_group");
    r148 = DYMsg(r147, @selector(objectForKey:), @"need_level");
    r149 = hook_or_fn_0x35e8e4(r148, &local_0x1d8, @"need_level");
    if (!r149) goto label_0x35db70;
    if (((r142 >> 63) & 1)) goto label_0x35db70;
    r150 = DYMsg(r147, @selector(objectForKey:), @"current_level");
    r151 = hook_or_fn_0x35e8e4(r150, &local_0x1d0, @"current_level");
    r152 = DYMsg(r112, @selector(isEqual:), @"加入购物粉丝团");
    if (!r152) goto label_0x35dc70;
    if (!r147) goto label_0x35dc70;
    if (!(((-1 <= -1) ? DYVal(0 ) : DYVal(r151)) & 1)) goto label_0x35dc70;
    r153 = hook_or_fn_0x35eb18(r147, &local_0x1d0, @"加入购物粉丝团");
    if (!(r153 & 1)) goto label_0x35dd14;
    goto label_0x35dc84;

label_0x35dbac: ;
    r154 = DYMsg(r108, @selector(objectForKey:), @"watch");
    r155 = hook_or_fn_0x35e760(r154, @"watch");
    r156 = DYMsg(r155, @selector(objectForKey:), @"task_time");
    r157 = hook_or_fn_0x35e8e4(r156, &local_0x670, @"task_time");
    if (!r157) goto label_0x35dd34;
    if ((0 - 1) >= 0x15180) goto label_0x35dd38;
    r158 = hook_or_fn_0x35f238(r112, &local_0x670, @"task_time");
    goto label_0x35dd38;

label_0x35dc40: ;

label_0x35dc68: ;
    goto label_0x35dfcc;

label_0x35dc70: ;

label_0x35dc80: ;
    tmp159 = ((((v8 == 0) ? DYVal(@"unsupported-task" ) : DYVal(v8)) == 0) ? v8 : ((v8 == 0) ? DYVal(@"unsupported-task" ) : DYVal(v8)));

label_0x35dc84: ;
    if (!r112) goto label_0x35dce4;

label_0x35dc8c: ;
    r160 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), 0);
    r161 = DYMsg(r145, @selector(setObject:forKey:), r160, @"needLevel");
    r162 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r160);
    r163 = DYMsg(r145, @selector(setObject:forKey:), r162, @"currentLevel");

label_0x35dce4: ;
    goto label_0x35dfc4;

label_0x35dcf8: ;
    if (!r110) goto label_0x35ded8;
    r164 = DYMsg(@[@"参与后请留在直播间至开奖，中途离开会失去抽奖资格哦", @"请勿离开直播间，否则会失去抽奖资格哦", @"参与后请留在直播间至开奖"], @selector(containsObject:), r110);
    if ((r164 & 1)) goto label_0x35d950;
    goto label_0x35dedc;

label_0x35dd14: ;
    if (r110 >= r164) goto label_0x35def0;
    goto label_0x35dc80;

label_0x35dd2c: ;
    goto label_0x35dfcc;

label_0x35dd34: ;
    r165 = hook_or_fn_0x35f238(r112);
    r166 = DYMsg(@[@"comment", @"shop_fans_group", @"fans_club", @"follow", @"gift", @"purchase"], @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x4b0, 16);
    if (!r166) goto label_0x35ddf4;

label_0x35dd8c: ;

label_0x35dd90: ;
    if ((*DYVal(v8)) == (*((d0 != d13) ? (d0 <= 0.0) : (0 + 1)))) goto label_0x35dda8;
    r167 = DYCallSDK(objc_enumerationMutation, @[@"comment", @"shop_fans_group", @"fans_club", @"follow", @"gift", @"purchase"]);

label_0x35dda8: ;
    r168 = DYMsg(r108, @selector(objectForKey:), v8[0]);
    r169 = hook_or_fn_0x35e978(r168, v8[0]);
    if ((0 + 1) < r166) goto label_0x35dd90;
    r170 = DYMsg(@[@"comment", @"shop_fans_group", @"fans_club", @"follow", @"gift", @"purchase"], @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x4b0, 16);
    if (r170) goto label_0x35dd8c;

label_0x35ddf4: ;
    if (1 != 1) goto label_0x35debc;
    if (!r147) goto label_0x35dfa8;
    r171 = DYMsg(r155, @selector(objectForKey:), @"finish_time");
    r172 = hook_or_fn_0x35ea18(r171, &local_0x1d8, @"finish_time");
    if (!r172) goto label_0x35df08;
    r173 = DYMsg(r155, @selector(objectForKey:), @"report_cycle");
    r174 = hook_or_fn_0x35e8e4(r173, &local_0x260, @"report_cycle");
    if (!r174) goto label_0x35deb0;
    if ((0 - 1) >= 0x15180) goto label_0x35deb0;
    r175 = DYMsg(r1, @selector(objectForKey:), @"task_activity_id");
    r176 = hook_or_fn_0x35e798(r175, &local_0x260, @"task_activity_id");
    goto label_0x35df0c;

label_0x35debc: ;
    if ((r176 != 0)) goto label_0x35df14;
    goto label_0x35dfa8;

label_0x35decc: ;
    goto label_0x35dc68;

label_0x35dedc: ;
    if (tmp159) goto label_0x35d950;
    goto label_0x35d94c;

label_0x35def0: ;
    if (!v8) goto label_0x35e03c;
    if (!(0 & 1)) goto label_0x35e334;
    goto label_0x35e348;

label_0x35df08: ;
    if (!0) goto label_0x35dfa8;

label_0x35df14: ;
    if (v8) goto label_0x35dfa8;
    if ((r110 & 1)) goto label_0x35df64;
    r177 = DYMsg(r38, @selector(addObject:), (r176 != 0));

label_0x35df64: ;
    r178 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), 0);
    r179 = DYMsg(r145, @selector(setObject:forKey:), r178, @"watchRequiredSeconds");
    goto label_0x35dfc4;

label_0x35dfa8: ;

label_0x35dfc4: ;
    r180 = DYMsg(r145, @selector(copy));
    r181 = DYMsg(r34, @selector(addObject:), r180);
    r182 = DYMsg(r145, @selector(objectForKey:), @"desc");
    r183 = DYMsg(r36, @selector(addObject:), r182);

label_0x35e00c: ;
    if ((0 + 1) < r106) goto label_0x35d4c0;
    goto label_0x35e4fc;
    r184 = DYMsg(r112, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x670, 16);
    if (!r184) goto label_0x35e0b0;

label_0x35e068: ;

label_0x35e06c: ;
    if ((*DYVal(v8)) == (*DYVal(r106))) goto label_0x35e07c;
    r185 = DYCallSDK(objc_enumerationMutation, r112);

label_0x35e07c: ;
    r186 = DYMsg(@[@"need_level", @"current_level", @"schema", @"price", @"fee", @"amount", @"cost", @"pay_amount", @"join_price", @"join_cost", @"required_amount", @"diamond_count", /* +5 more */], @selector(containsObject:), v8[0]);
    if (!r186) goto label_0x35e1a0;
    if ((0 + 1) < r184) goto label_0x35e06c;
    r187 = DYMsg(r112, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x670, 16);
    if (r187) goto label_0x35e068;
    r188 = DYMsg(r112, @selector(objectForKey:), @"schema");
    r189 = hook_or_fn_0x35ed38(r188, 1, @"schema", &local_0x670);
    r190 = DYMsg(r189, @selector(objectForKey:), @"query");
    r191 = hook_or_fn_0x35e760(r190, 1, @"query", &local_0x670);
    r192 = DYMsg(r189, @selector(objectForKey:), @"scheme");
    r193 = DYMsg(r192, @selector(isEqual:), @"sslocal");
    if (!r193) goto label_0x35e1c4;
    r194 = DYMsg(r189, @selector(objectForKey:), @"route");
    r195 = DYMsg(r194, @selector(isEqual:), @"webcast_lynxview");
    if (!r195) goto label_0x35e1d4;
    r196 = DYMsg(r191, @selector(count));
    if (!r196) goto label_0x35e194;
    r197 = DYMsg(r191, @selector(count));
    if (r197 <= 64) goto label_0x35e1e0;

label_0x35e198: ;
    goto label_0x35e318;

label_0x35e1a0: ;
    if (!(0 & 1)) goto label_0x35e334;
    goto label_0x35e348;
    goto label_0x35e31c;
    goto label_0x35e318;

label_0x35e1e0: ;
    r198 = DYMsg(r191, @selector(objectForKey:), @"type");
    r199 = DYMsg(r198, @selector(isEqual:), @"popup");
    if (!r199) goto label_0x35e274;
    r200 = DYMsg(r191, @selector(objectForKey:), @"room_id");
    r201 = hook_or_fn_0x35e798(r200, @"room_id");
    r202 = DYMsg(r2, @selector(isEqual:), r201);
    if (!r202) goto label_0x35e280;
    r203 = DYMsg(0, @selector(objectForKey:), @"truncated");
    if (!r203) goto label_0x35e290;
    goto label_0x35e304;

label_0x35e278: ;
    goto label_0x35e314;

label_0x35e284: ;
    goto label_0x35e30c;

label_0x35e290: ;
    r204 = DYMsg(0, @selector(objectForKey:), @"path");
    r205 = hook_or_fn_0x35e978(r204, @"path");
    if (!r205) goto label_0x35e2fc;
    r206 = hook_or_fn_0x35eb18(r191, @"path");
    if (!(r206 & 1)) goto label_0x35e3a8;
    goto label_0x35e320;

label_0x35e304: ;
    if ((0 & 1)) goto label_0x35e348;

label_0x35e334: ;
    if (((tmp159 == 0) ? DYVal(@"invalid-task" ) : DYVal(tmp159))) goto label_0x35e348;
    goto label_0x35e368;

label_0x35e348: ;
    if (((0 != 0) ? DYVal(0 ) : DYVal(0)) != 1) goto label_0x35e368;

label_0x35e368: ;
    r207 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    r208 = DYMsg(r145, @selector(setObject:forKey:), r207, @"freeShoppingConfirmed");
    if (r168) goto label_0x35dc8c;
    goto label_0x35dce4;

label_0x35e3a8: ;
    r209 = DYMsg(r188, @selector(objectForKey:), @"url");
    r210 = hook_or_fn_0x35ed38(r209, 0, @"url");
    r211 = DYMsg(r210, @selector(objectForKey:), @"scheme");
    r212 = DYMsg(r211, @selector(isEqual:), @"https");
    if (!r212) goto label_0x35e490;
    r213 = DYMsg(r210, @selector(objectForKey:), @"host");
    r214 = DYMsg(r213, @selector(isEqual:), @"lf-webcast-sourcecdn-tos.bytegecko.com");
    if (!r214) goto label_0x35e498;
    r215 = DYMsg(r210, @selector(objectForKey:), @"path");
    r216 = DYMsg(r215, @selector(isEqual:), @"/obj/byte-gurd-source/webcast/ecom/lynx/fe_lynx_ecommerce_fans_club/entrance/template.js");
    if (!r216) goto label_0x35e4a0;
    r217 = DYMsg(r210, @selector(objectForKey:), @"truncated");
    if (!r217) goto label_0x35e4ac;
    goto label_0x35e284;
    goto label_0x35e198;
    goto label_0x35e278;
    goto label_0x35e310;

label_0x35e4ac: ;
    r218 = DYMsg(r210, @selector(objectForKey:), @"query");
    r219 = hook_or_fn_0x35e760(r218, @"query");
    r220 = hook_or_fn_0x35eb18(r219, @"query");
    goto label_0x35e304;
    r221 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x5f0, 16);
    if (r221) goto label_0x35d4bc;
    goto label_0x35e604;

label_0x35e514: ;
    r222 = DYMsg(r168, @selector(objectForKey:), @"error");
    r223 = hook_or_fn_0x35e978(r222, @"error");
    if (!(r223 & 1)) goto label_0x35c7bc;
    goto label_0x35c7c4;
    r224 = DYMsg(r168, @selector(objectForKey:), @"condition_label");
    r225 = hook_or_fn_0x35e978(r224, @"condition_label");
    if (!(r225 & 1)) goto label_0x35e57c;
    goto label_0x35e594;

label_0x35e56c: ;

label_0x35e574: ;
    goto label_0x35cce8;

label_0x35e57c: ;
    if (!0) goto label_0x35e658;
    r226 = DYMsg(@[@"参与后请留在直播间至开奖，中途离开会失去抽奖资格哦", @"请勿离开直播间，否则会失去抽奖资格哦", @"参与后请留在直播间至开奖"], @selector(containsObject:), 0);
    if (!(r226 & 1)) goto label_0x35e65c;

label_0x35e594: ;
    r227 = DYMsg(r168, @selector(objectForKey:), @"shark_reason");
    r228 = hook_or_fn_0x35e978(r227, @"shark_reason");
    if (!(r228 & 1)) goto label_0x35e648;
    r229 = DYMsg(r168, @selector(objectForKey:), @"user_shark_decision");
    r230 = hook_or_fn_0x35e978(r229, @"user_shark_decision");
    if (!(r230 & 1)) goto label_0x35e64c;
    goto label_0x35cad8;

label_0x35e604: ;
    goto label_0x35ca44;

label_0x35e624: ;
    r231 = DYMsg(r227, @selector(isEqual:), @"抽奖剩余时间不足，下次再来参与吧。");
    if (!(r231 & 1)) goto label_0x35e668;

label_0x35e638: ;
    goto label_0x35cce8;

label_0x35e64c: ;
    goto label_0x35cad8;

label_0x35e65c: ;
    goto label_0x35cad8;

label_0x35e668: ;
    if (!@"unknown-condition") goto label_0x35e67c;
    goto label_0x35cce8;

label_0x35e67c: ;
    if (((v10 != 0) ? DYVal(0 ) : DYVal(r27)) != 1) goto label_0x35e640;
    if (!((d10 <= 0.0) & 1)) goto label_0x35e6c0;
    if (!0) goto label_0x35e6cc;
    goto label_0x35e574;

label_0x35e6c0: ;
    goto label_0x35e640;

label_0x35e6cc: ;
    if ((0 & 1)) goto label_0x35e6ec;
    if (d10 > 0.0) goto label_0x35e6ec;
    goto label_0x35cce8;

label_0x35e6ec: ;
    if (!v8) goto label_0x35e700;
    goto label_0x35e574;

label_0x35e700: ;
    if (d10 <= 0.0) goto label_0x35e730;
    goto label_0x35ccf4;

label_0x35e730: ;
    goto label_0x35cd18;

label_0x35e75c: ;

label_0x35c7b8: ;
label_0x35c858: ;
label_0x35ca44: ;
label_0x35cb4c: ;
label_0x35cc40: ;
label_0x35cc6c: ;
label_0x35cce0: ;
label_0x35cd38: ;
label_0x35d478: ;
label_0x35d5cc: ;
label_0x35d648: ;
label_0x35db70: ;
label_0x35dd38: ;
label_0x35deb0: ;
label_0x35ded8: ;
label_0x35df0c: ;
label_0x35dfcc: ;
label_0x35e03c: ;
label_0x35e0b0: ;
label_0x35e194: ;
label_0x35e1c4: ;
label_0x35e1d4: ;
label_0x35e274: ;
label_0x35e280: ;
label_0x35e2fc: ;
label_0x35e30c: ;
label_0x35e310: ;
label_0x35e314: ;
label_0x35e318: ;
label_0x35e31c: ;
label_0x35e320: ;
label_0x35e490: ;
label_0x35e498: ;
label_0x35e4a0: ;
label_0x35e4fc: ;
label_0x35e548: ;
label_0x35e5e8: ;
label_0x35e640: ;
label_0x35e648: ;
label_0x35e658: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778SLOTarget

@implementation DY778SLOTarget

// [0x35a47c..0x35a480]
- (id)control {
    return self->_control;
}

// [0x35a480..0x35a49c]
- (void)setControl:(id)control {
    self->_control = control;
    return;
}

// [0x35a49c..0x35a4a0]
- (id)listener {
    return self->_listener;
}

// [0x35a4a0..0x35a4bc]
- (void)setListener:(id)listener {
    self->_listener = listener;
    return;
}

// [0x35a4bc..0x35a4c0]
- (id)leaf {
    return self->_leaf;
}

// [0x35a4c0..0x35a4dc]
- (void)setLeaf:(id)leaf {
    self->_leaf = leaf;
    return;
}

// [0x35a4dc..0x35a4e0]
- (id)marker {
    return self->_marker;
}

// [0x35a4e0..0x35a4fc]
- (void)setMarker:(id)marker {
    self->_marker = marker;
    return;
}

// [0x35a4fc..0x35a500]
- (id)view {
    return self->_view;
}

// [0x35a500..0x35a51c]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x35a51c..0x35a520]
- (id)nodes {
    return self->_nodes;
}

// [0x35a520..0x35a524]
- (void)setNodes:(id)nodes {
    self->_nodes = nodes;
    return;
}

// [0x35a524..0x35a528]
- (id)event {
    return self->_event;
}

// [0x35a528..0x35a52c]
- (void)setEvent:(id)event {
    self->_event = event;
    return;
}

// [0x35a52c..0x35a534]
- (CGPoint)point {
    return self->_point;
}

// [0x35a534..0x35a53c]
- (void)setPoint:(CGPoint)point {
    self->_point = point;
    return;
}

// [0x35a53c..0x35a540]
- (NSUInteger)controlEvent {
    return self->_controlEvent;
}

// [0x35a540..0x35a544]
- (void)setControlEvent:(NSUInteger)controlEvent {
    self->_controlEvent = controlEvent;
    return;
}


@end
