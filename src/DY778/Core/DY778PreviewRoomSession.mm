// ============================================================================
//  DY778PreviewRoomSession.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778PreviewRoomSession : NSObject
//  Layout    : Binary Class @ 0x886100 | Instance Size: 66 bytes
//  Members   : 9 ivars, 7 properties, 17 methods, 33 helper/hook funcs
//  Class Refs: AWENetworkService, DY778RadarNetwork, IESLiveRequestBridgeMethodImpl, IESLiveRequestParamModel, NSArray, NSDictionary, NSError, NSHTTPURLResponse (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2f5498..0x2f54a0]
DYVal hook_or_fn_0x2f5498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2f54a0(arg0, 0, arg2, arg3);
}

// [0x2f54a0..0x2f57dc] // Refs: NSArray, NSDictionary, NSError, NSNumber
DYVal hook_or_fn_0x2f54a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x0, local_0x140, local_0x188, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x2f5798;
    if (arg1 > 4) goto label_0x2f5798;
    r1 = DYMsg(objc_getClass("NSError"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2f5514;
    r3 = DYMsg(arg0, @selector(code));
    if (r3 == 0x191) goto label_0x2f5508;
    r4 = DYMsg(arg0, @selector(code));
    if (r4 == 0x193) goto label_0x2f5508;
    r5 = DYMsg(arg0, @selector(code));
    if (r5 != 0x1ad) goto label_0x2f5768;

label_0x2f5508: ;
    goto label_0x2f5798;

label_0x2f5514: ;
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x2f56cc;
    r8 = DYMsg(@[@"status_code", @"code"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xd8), 16);
    if (!r8) goto label_0x2f55e4;

label_0x2f5558: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2f5568;
    r9 = DYCallSDK(objc_enumerationMutation, @[@"status_code", @"code"]);

label_0x2f5568: ;
    r10 = DYMsg(arg0, @selector(objectForKey:), v8[0]);
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, v8[0]);
    if ((r12 & 1)) goto label_0x2f55a4;
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r10, r13, v8[0]);
    if (!(r14 & 1)) goto label_0x2f55c8;
    r15 = DYMsg(r10, @selector(integerValue));
    if (r15 == 0x191) goto label_0x2f5758;
    r16 = DYMsg(r10, @selector(integerValue));
    if (r16 == 0x193) goto label_0x2f5758;
    r17 = DYMsg(r10, @selector(integerValue));
    if (r17 == 0x1ad) goto label_0x2f5758;
    if ((0 + 1) < r8) goto label_0x2f555c;
    r18 = DYMsg(@[@"status_code", @"code"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xd8), 16);
    if (r18) goto label_0x2f5558;
    r19 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x140, 9);
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x188, 16);
    if (!r20) goto label_0x2f56c8;

label_0x2f5678: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2f5688;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x2f5688: ;
    r22 = DYMsg(arg0, @selector(objectForKey:), v8[0]);
    r23 = hook_or_fn_0x2f54a0(r22, (arg1 + 1), v8[0]);
    if ((r23 & 1)) goto label_0x2f578c;
    if ((0 + 1) < r20) goto label_0x2f567c;
    r24 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x188, 16);
    if (r24) goto label_0x2f5678;

label_0x2f56cc: ;
    r25 = DYMsg(objc_getClass("NSString"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, arg0, r25);
    if (!(r26 & 1)) goto label_0x2f5750;
    r27 = DYMsg(arg0, @selector(lowercaseString));
    r28 = DYMsg(@[@"登录验证", @"环境存在风险", @"安全验证", @"验证码", @"请登录", @"访问频繁", @"频繁请求", @"请求频繁", @"操作频繁", @"操作过于频繁", @"环境异常", @"环境风险", /* +11 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc0, 16);
    if (!r28) goto label_0x2f574c;

label_0x2f5714: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f5724;
    r29 = DYCallSDK(objc_enumerationMutation, @[@"登录验证", @"环境存在风险", @"安全验证", @"验证码", @"请登录", @"访问频繁", @"频繁请求", @"请求频繁", @"操作频繁", @"操作过于频繁", @"环境异常", @"环境风险", /* +11 more */]);
    r30 = DYMsg(r27, @selector(rangeOfString:), (*DYVal(v8))[0]);
    if (r30 != 9223372036854775807) goto label_0x2f5760;
    if ((0 + 1) < r28) goto label_0x2f5718;
    r31 = DYMsg(@[@"登录验证", @"环境存在风险", @"安全验证", @"验证码", @"请登录", @"访问频繁", @"频繁请求", @"请求频繁", @"操作频繁", @"操作过于频繁", @"环境异常", @"环境风险", /* +11 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc0, 16);
    if (r31) goto label_0x2f5714;

label_0x2f5750: ;
    goto label_0x2f5798;

label_0x2f5758: ;
    goto label_0x2f5790;

label_0x2f5760: ;
    goto label_0x2f5790;

label_0x2f5768: ;
    r32 = DYMsg(arg0, @selector(localizedDescription));
    r33 = hook_or_fn_0x2f54a0(r32, (r27 + 1));
    if (!(r33 & 1)) goto label_0x2f57b4;
    goto label_0x2f57d0;

label_0x2f578c: ;

label_0x2f5790: ;
    if (stack_chk_guard != v8) goto label_0x2f57d8;
    return 1;

label_0x2f57b4: ;
    r34 = DYMsg(arg0, @selector(userInfo));
    r35 = hook_or_fn_0x2f54a0(r34, (r27 + 1));
    goto label_0x2f550c;

label_0x2f57d8: ;

label_0x2f550c: ;
label_0x2f555c: ;
label_0x2f55a4: ;
label_0x2f55c8: ;
label_0x2f55e4: ;
label_0x2f567c: ;
label_0x2f56c8: ;
label_0x2f5718: ;
label_0x2f5724: ;
label_0x2f574c: ;
label_0x2f5798: ;
label_0x2f57d0: ;
    return (DYVal)DYVal();
}

// [0x2f57dc..0x2f5878]
DYVal hook_or_fn_0x2f57dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg1) goto label_0x2f583c;
    if (!arg0) goto label_0x2f5834;

label_0x2f5804: ;
    r1 = DYMsg(arg0, @selector(dy778_previewIsVisible));
    if (!r1) goto label_0x2f5844;
    if (arg0 == arg1) goto label_0x2f584c;
    r2 = DYMsg(arg0, @selector(dy778_previewParent));
    if (r2) goto label_0x2f5804;

label_0x2f5834: ;
    goto label_0x2f5854;

label_0x2f583c: ;
    goto label_0x2f5864;

label_0x2f5844: ;
    goto label_0x2f5850;

label_0x2f584c: ;

label_0x2f5850: ;

label_0x2f5854: ;
    return (0 != 0);

label_0x2f5864: ;
    return (DYVal)DYVal();
}

// [0x2f5878..0x2f5c20] // Refs: DY778RadarNetwork, NSURL, NSURLComponents
DYVal hook_or_fn_0x2f5878(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x28;
    DYVal v6;
    r1 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), arg0);
    r2 = DYMsg(r1, @selector(scheme));
    r3 = DYMsg(r2, @selector(isEqual:), @"https");
    if (!r3) goto label_0x2f590c;
    r4 = DYMsg(r1, @selector(user));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x2f59e8;

label_0x2f590c: ;
    if (!(0 & 1)) goto label_0x2f5ab0;
    r6 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r7 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), arg0);
    r8 = DYMsg(r7, @selector(path));
    r9 = DYMsg(r6, @selector(perform:owner:start:completion:), r8, arg3, &local_0x28, v6);
    goto label_0x2f5adc;

label_0x2f59e8: ;
    r10 = DYMsg(r6, @selector(password));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x2f5a0c;
    goto label_0x2f5a30;

label_0x2f5a0c: ;
    r12 = DYMsg(r6, @selector(query));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x2f5a44;

label_0x2f5a30: ;
    goto label_0x2f5910;

label_0x2f5a44: ;
    r14 = DYMsg(r6, @selector(fragment));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x2f5a74;
    goto label_0x2f5908;

label_0x2f5a74: ;
    r16 = DYMsg(r6, @selector(port));
    if (!r16) goto label_0x2f5b04;

label_0x2f5ab0: ;
    r17 = hook_or_fn_0x313cb0(400, @"直播请求不在已核对的业务范围内。");
    return (v6[0x10])(v6, 0, r17);

label_0x2f5adc: ;
    return arg0;

label_0x2f5b04: ;
    r18 = DYMsg(r17, @selector(host));
    r19 = DYMsg(r18, @selector(isEqual:), @"webcast.amemv.com");
    if (!r19) goto label_0x2f5b64;
    r20 = DYMsg(arg1, @selector(isEqual:), @"GET");
    if (!r20) goto label_0x2f5b68;
    r21 = DYMsg(r17, @selector(path));
    r22 = DYMsg(@[@"/webcast/quiz/box/enter", @"/webcast/quiz/box/refresh", @"/webcast/quiz/box/status", @"/webcast/quiz/box/click", @"/webcast/fansclub/user_auto_light_up_list/"], @selector(containsObject:), r21);
    goto label_0x2f5910;

label_0x2f5b68: ;
    r23 = DYMsg(r17, @selector(host));
    r24 = DYMsg(r23, @selector(isEqual:), @"fandom.starplaylet.com");
    if (!r24) goto label_0x2f5aa8;
    r25 = DYMsg(arg1, @selector(isEqual:), @"GET");
    if (!r25) goto label_0x2f5bd0;
    r26 = DYMsg(r17, @selector(path));
    r27 = DYMsg(@[@"/ent/fandom/user/calendar/", @"/ent/fandom/user/fandoms/"], @selector(containsObject:), r26);
    if (!(r27 & 1)) goto label_0x2f5bd0;
    goto label_0x2f5910;

label_0x2f5bd0: ;
    r28 = DYMsg(arg1, @selector(isEqual:), @"POST");
    if (!(r28 & 1)) goto label_0x2f5c18;
    r29 = DYMsg(r17, @selector(path));
    r30 = DYMsg(r29, @selector(isEqual:), @"/ent/fandom/join/");
    if ((1 & 1)) goto label_0x2f5910;
    goto label_0x2f5914;

label_0x2f5c18: ;
    if ((r30 & 1)) goto label_0x2f590c;
    goto label_0x2f5aa8;

label_0x2f5908: ;
label_0x2f5910: ;
label_0x2f5914: ;
label_0x2f5aa8: ;
label_0x2f5b64: ;
    return (DYVal)DYVal();
}

// [0x2f5c20..0x2f61cc] // Refs: AWENetworkService, IESLiveRequestBridgeMethodImpl, IESLiveRequestParamModel, NSMutableArray
DYVal hook_or_fn_0x2f5c20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x30, local_0x78;
    DYVal v30;
    r1 = (arg2[0x10])(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x2f5cbc;
    if (!arg0[0x38]) goto label_0x2f5c58;
    return (arg0[0x38][0x10])(arg0[0x38], arg1, arg2, v30);
    if (!(arg0[0x38] & 1)) goto label_0x2f5cbc;

label_0x2f5c58: ;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r3 = hook_or_fn_0x2f61cc(arg0[0x20]);
    if (!r3) goto label_0x2f5ce8;
    r4 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), arg0[0x20]);
    r5 = DYMsg(r4, @selector(lastPathComponent));
    r6 = DYMsg(@[@"enter", @"refresh", @"status"], @selector(containsObject:), r5);
    goto label_0x2f5cec;

label_0x2f5cbc: ;
    r7 = hook_or_fn_0x313cb0(-999, @"任务上下文已变更。");
    return (arg1[0x10])(arg1, 0, r7);
    goto label_0x2f6110;

label_0x2f5ce8: ;

label_0x2f5cec: ;
    r8 = hook_or_fn_0x2f61cc(arg0[0x20]);
    if (!r8) goto label_0x2f5dc4;
    r9 = hook_or_fn_0x312f84(DYCallSDK(NSClassFromString, @"TTNetworkManagerChromium"), @"shareInstance", "@", "");
    if (!r9) goto label_0x2f5dc4;
    r10 = DYCallSDK(NSSelectorFromString, @"shareInstance", @"shareInstance", "@", "");
    r11 = DYMsg(DYCallSDK(NSClassFromString, @"TTNetworkManagerChromium"), r10, "@");
    r12 = DYCallSDK(NSSelectorFromString, @"requestForJSONWithResponse:params:method:needCommonParams:callback:", r10, "@", "");
    r13 = DYMsg(r11, @selector(methodSignatureForSelector:), r12);
    r14 = hook_or_fn_0x312f84(r11, @"requestForJSONWithResponse:params:method:needCommonParams:callback:", "@", "@@@B@");
    if ((r14 & 1)) goto label_0x2f5d98;
    r15 = hook_or_fn_0x312f84(r11, @"requestForJSONWithResponse:params:method:needCommonParams:callback:", "@", "@@@C@");
    if (!r15) goto label_0x2f6130;
    r16 = DYMsg(r13, @selector(getArgumentTypeAtIndex:), 6);
    if ((*DYVal(r16)) != 64) goto label_0x2f6124;
    if (r16[0x1] != 63) goto label_0x2f6124;
    goto label_0x2f6128;

label_0x2f5dc4: ;

label_0x2f5dc8: ;
    if (!r3) goto label_0x2f5ed4;
    if ((0 & 1)) goto label_0x2f5dd8;
    r17 = DYMsg(r2, @selector(count));
    if (r17) goto label_0x2f5ed8;
    r18 = hook_or_fn_0x312f84(DYCallSDK(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:needCommonParams:completion:", "@", "@@B@");
    if ((r18 & 1)) goto label_0x2f5e18;
    r19 = hook_or_fn_0x312f84(DYCallSDK(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:needCommonParams:completion:", "@", "@@C@");
    if (!r19) goto label_0x2f5ed4;
    r20 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:needCommonParams:completion:", @"getWithURLString:params:needCommonParams:completion:", "@", "@@C@");
    r21 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), @selector(methodSignatureForSelector:), r20);
    r22 = DYMsg(r21, @selector(getArgumentTypeAtIndex:), 5);
    if ((*DYVal(r22)) != 64) goto label_0x2f5ed0;
    if (r22[0x1] != 63) goto label_0x2f5ed0;
    if (r22[0x2]) goto label_0x2f5ed4;
    r23 = DYMsg(r2, @selector(addObject:), &local_0x30);

label_0x2f5ed4: ;
    if ((0 & 1)) goto label_0x2f5ee0;
    r24 = DYMsg(r2, @selector(count));
    if (r24) goto label_0x2f60b0;

label_0x2f5ee0: ;
    r25 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveRequestBridgeMethodImpl"), @selector(new));
    r26 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveRequestParamModel"), @selector(new));
    r27 = DYCallSDK(NSSelectorFromString, @"callWithParamModel:completionHandler:");
    r28 = DYMsg(r25, @selector(methodSignatureForSelector:), r27);
    r29 = DYMsg(r28, @selector(numberOfArguments));
    if (r29 < 4) goto label_0x2f5f70;
    r30 = DYMsg(r28, @selector(getArgumentTypeAtIndex:), 3);
    goto label_0x2f5f78;

label_0x2f5f70: ;

label_0x2f5f78: ;
    r31 = hook_or_fn_0x312f84(r25, @"callWithParamModel:completionHandler:", "v", "@@");
    if (!r31) goto label_0x2f6064;
    r32 = DYMsg(r28, @selector(numberOfArguments));
    if (r32 != 4) goto label_0x2f6064;
    if (g_data_0x611b95 != 64) goto label_0x2f6064;
    if (g_data_0x611b96 != 63) goto label_0x2f6068;
    if (!r26) goto label_0x2f606c;
    goto label_0x2f606c;

label_0x2f6064: ;

label_0x2f6068: ;
    if (!0) goto label_0x2f60a8;
    r33 = DYMsg(r22[0x2], @selector(addObject:), 0);
    r34 = DYMsg(r22[0x2], @selector(count));
    if (!r34) goto label_0x2f60e0;
    r35 = hook_or_fn_0x2f6890(r22[0x2], 0, arg0[0x20], arg2);
    goto label_0x2f6108;

label_0x2f60e0: ;
    r36 = hook_or_fn_0x313cb0(503, @"39.9直播请求入口不可用。");
    return (arg1[0x10])(arg1, 0, r36);
    return 0;

label_0x2f6124: ;
    goto label_0x2f6134;

label_0x2f6130: ;
    if (!0) goto label_0x2f5dc8;
    r37 = DYMsg(r22[0x2], @selector(addObject:), &local_0x78);
    goto label_0x2f5dc8;

label_0x2f5d98: ;
label_0x2f5dd8: ;
label_0x2f5e18: ;
label_0x2f5ed0: ;
label_0x2f5ed8: ;
label_0x2f606c: ;
label_0x2f60a8: ;
label_0x2f60b0: ;
label_0x2f6108: ;
label_0x2f6110: ;
label_0x2f6128: ;
label_0x2f6134: ;
    return (DYVal)DYVal();
}

// [0x2f61cc..0x2f6228] // Refs: NSURL
DYVal hook_or_fn_0x2f61cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), arg0);
    r2 = DYMsg(r1, @selector(path));
    r3 = DYMsg(r2, @selector(hasPrefix:), @"/webcast/quiz/box/");
    return r3;
}

// [0x2f6228..0x2f63f8]
DYVal hook_or_fn_0x2f6228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x78;
    DYVal v20, v21, v22, v30;
    r1 = DYCallSDK(NSSelectorFromString, @"requestForJSONWithResponse:params:method:needCommonParams:callback:", arg1, v30, arg3);
    if (!arg0) goto label_0x2f62f4;
    r2 = (arg0[0x10])(arg0, arg1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2f6334;

label_0x2f62f4: ;
    r3 = DYMsg(v20, r1, v21);
    r4 = DYMsg(&local_0x10, @selector(copy));
    goto label_0x2f6358;
    r5 = hook_or_fn_0x313cb0(-999, @"领取任务状态已变更。", v21, v22);
    return (arg1[0x10])(arg1, 0, r5, v22);
    r6 = __Block_object_dispose(&local_0x78, 8, r5, v22);
    return 0;
    r7 = __Block_object_dispose(&local_0x78, 8, r5, v22);
    r8 = __Unwind_Resume(0, 8, r5, v22);
    if (8 != 1) goto label_0x2f639c;
    r9 = DYCallSDK(objc_begin_catch, r8, 8, r5, v22);
    *(arg1[0x10] + 0x18) = 1;
    r10 = hook_or_fn_0x313cb0(503, @"积分请求入口异常，已暂停本次领取。", r5, v22);
    return (arg1[0x10])(arg1, 0, r10, v22);
    r11 = DYCallSDK(objc_end_catch, r9, 0, r10, v22);
    goto label_0x2f6318;
    r12 = DYCallSDK(objc_end_catch, r11, 0, r10, v22);
    goto label_0x2f639c;

label_0x2f6318: ;
label_0x2f6334: ;
label_0x2f6358: ;
label_0x2f639c: ;
    return (DYVal)DYVal();
}

// [0x2f63f8..0x2f65f4] // Refs: AWENetworkService, NSMutableDictionary
DYVal hook_or_fn_0x2f63f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x78;
    DYVal v20, v21;
    r1 = DYMsg(v21, @selector(mutableCopy));
    if (!r1) goto label_0x2f64ac;
    goto label_0x2f64bc;

label_0x2f64ac: ;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r3 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), @"lynx", @"request_tag_from");
    if (!arg0[0x40]) goto label_0x2f64e8;
    r4 = (arg0[0x40][0x10])(arg0[0x40], @"lynx", @"request_tag_from");
    if (!(r4 & 1)) goto label_0x2f652c;
    r5 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:needCommonParams:completion:", @"lynx", @"request_tag_from");
    r6 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r5, v20);
    r7 = DYMsg(&local_0x10, @selector(copy));
    goto label_0x2f6550;
    r8 = hook_or_fn_0x313cb0(-999, @"领取任务状态已变更。", v20, r2);
    return (arg1[0x10])(arg1, 0, r8, r2);
    r9 = __Block_object_dispose(&local_0x78, 8, r8, r2);
    return 0;
    goto label_0x2f6594;
    if (8 != 1) goto label_0x2f65ec;
    r10 = DYCallSDK(objc_begin_catch, 0, 8, r8, r2);
    *(arg1[0x10] + 0x18) = 1;
    r11 = hook_or_fn_0x313cb0(503, @"积分请求入口异常，等待回读领取状态。", r8, r2);
    return (arg1[0x10])(arg1, 0, r11, r2);
    r12 = DYCallSDK(objc_end_catch, r10, 0, r11, r2);
    goto label_0x2f6510;
    r13 = DYCallSDK(objc_end_catch, r12, 0, r11, r2);
    goto label_0x2f65ec;
    r14 = __Block_object_dispose(&local_0x78, 8, r11, r2);
    r15 = __Unwind_Resume(r13, 8, r11, r2);

label_0x2f64bc: ;
label_0x2f64e8: ;
label_0x2f6510: ;
label_0x2f652c: ;
label_0x2f6550: ;
label_0x2f6594: ;
label_0x2f65ec: ;
    return (DYVal)DYVal();
}

// [0x2f65f4..0x2f6890]
DYVal hook_or_fn_0x2f65f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0;
    DYVal v29, v30;
    r1 = hook_or_fn_0x312f34(arg1, @"url", v30, arg3);
    if (!r1) goto label_0x2f6688;
    r2 = hook_or_fn_0x312f34(arg0[0x20], @"method", arg0[0x30], arg3);
    if (!r2) goto label_0x2f6688;
    r3 = hook_or_fn_0x312f34(arg0[0x20], @"params", arg0[0x38], arg3);
    if (!r3) goto label_0x2f6688;
    r4 = hook_or_fn_0x312f34(arg0[0x20], @"responseType", @"json", arg3);
    if (!r4) goto label_0x2f6688;
    r5 = hook_or_fn_0x312f34(arg0[0x20], @"needCommonParams", kCFBooleanTrue, arg3);
    goto label_0x2f668c;

label_0x2f6688: ;

label_0x2f668c: ;
    r6 = DYMsg(arg0[0x30], @selector(isEqual:), @"POST");
    if (!r6) goto label_0x2f66e4;
    if (!0) goto label_0x2f66bc;
    r7 = hook_or_fn_0x312f34(arg0[0x20], @"body", NSDictionary0__struct);
    if ((r7 & 1)) goto label_0x2f66e8;

label_0x2f66bc: ;
    r8 = hook_or_fn_0x313cb0(503, @"直播请求模型不兼容。");
    return (arg1[0x10])(arg1, 0, r8);
    goto label_0x2f6814;

label_0x2f66e4: ;
    if (!(0 & 1)) goto label_0x2f66bc;

label_0x2f66e8: ;
    r9 = DYCallSDK(NSSelectorFromString, @"callWithParamModel:completionHandler:");
    if (!r8[0x58]) goto label_0x2f6778;
    r10 = (r8[0x58][0x10])(r8[0x58]);
    if (!(r10 & 1)) goto label_0x2f67d4;

label_0x2f6778: ;
    r11 = DYMsg(r8[0x40], r9, r8[0x20]);

label_0x2f678c: ;
    r12 = DYMsg(&local_0x0, @selector(copy));
    goto label_0x2f67f8;
    r13 = hook_or_fn_0x313cb0(-999, @"领取任务状态已变更。");
    return (arg1[0x10])(arg1, 0, r13);
    r14 = __Block_object_dispose((v29 - 0x60), 8, r13);
    return 0;
    r15 = __Block_object_dispose((v29 - 0x60), 8, r13);
    r16 = __Unwind_Resume(0, 8, r13);
    if (8 != 1) goto label_0x2f6838;
    r17 = DYCallSDK(objc_begin_catch, r16, 8, r13);
    r18 = hook_or_fn_0x313cb0(503, @"直播请求适配异常，已暂停。", r13);
    return (arg1[0x10])(arg1, 0, r18);
    r19 = DYCallSDK(objc_end_catch, r17, 0, r18);
    goto label_0x2f678c;
    r20 = DYCallSDK(objc_end_catch, r19, 0, r18);
    goto label_0x2f6838;

label_0x2f67d4: ;
label_0x2f67f8: ;
label_0x2f6814: ;
label_0x2f6838: ;
    return (DYVal)DYVal();
}

// [0x2f6890..0x2f6ab0]
DYVal hook_or_fn_0x2f6890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x40, local_0x8, local_0xa8;
    DYVal v29, v5;
    r1 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), arg1);
    r2 = DYMsg(arg0, @selector(count));
    if ((arg1 + 1) != r2) goto label_0x2f6904;
    r3 = (r1[0x10])(r1, v5, arg1, arg3);
    goto label_0x2f6a74;

label_0x2f6904: ;
    r4 = (r1[0x10])(r1, (v29 - 0xb8));
    r5 = DYCallSDK(dispatch_time, 0, 0xb2d05e00);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, &local_0x40);
    r7 = DYMsg(&local_0x8, @selector(copy));
    r8 = __Block_object_dispose(&local_0xa8, 8, &local_0x40);
    r9 = __Block_object_dispose((v29 - 0x88), 8, &local_0x40);
    return r7;
    r10 = __Block_object_dispose(&local_0xa8, 8, &local_0x40);
    goto label_0x2f6aa8;
    r11 = __Block_object_dispose((v29 - 0x88), 8, &local_0x40);
    r12 = __Unwind_Resume(r10, 8, &local_0x40);

label_0x2f6a74: ;
label_0x2f6aa8: ;
    return (DYVal)DYVal();
}

// [0x2f6ab0..0x2f6ad4]
DYVal hook_or_fn_0x2f6ab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8;
    if (!(arg0[0x28][0x8][0x18] & 1)) goto label_0x2f6ac4;
    return arg0;

label_0x2f6ac4: ;
    *(v8 + 0x18) = 1;
    return (v0[0x20][0x10])(v0[0x20], v0[0x20][0x10]);
}

// [0x2f6ad4..0x2f6af0]
DYVal hook_or_fn_0x2f6ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    return arg1[0x28];
}

// [0x2f6af0..0x2f6af4]
DYVal hook_or_fn_0x2f6af0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x2f6af4..0x2f6b78]
DYVal hook_or_fn_0x2f6af4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if ((arg0[0x50][0x8][0x18] & 1)) goto label_0x2f6b70;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if (!arg0[0x30]) goto label_0x2f6b70;
    if (!arg0[0x38]) goto label_0x2f6b2c;
    return (arg0[0x38][0x10])(arg0[0x38], arg1, arg2, arg3);
    if (!arg0[0x38]) goto label_0x2f6b70;

label_0x2f6b2c: ;
    *(arg0[0x50][0x8] + 0x18) = 1;
    if (!arg0[0x40]) goto label_0x2f6b40;
    return (arg0[0x40][0x10])(arg0[0x40]);

label_0x2f6b40: ;
    r1 = hook_or_fn_0x2f6890((arg0[0x60] + 1));
    *(arg0[0x58][0x8] + 0x28) = r1;
    return arg0[0x58][0x8][0x28];

label_0x2f6b70: ;
    return v0;
}

// [0x2f6b78..0x2f6bb8]
DYVal hook_or_fn_0x2f6b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    *(arg0[0x28][0x8] + 0x18) = 1;
    if (!arg0[0x20]) goto label_0x2f6b98;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);

label_0x2f6b98: ;
    if (!arg0[0x30][0x8][0x28]) goto label_0x2f6bb0;
    return (arg0[0x30][0x8][0x28][0x10])(arg0[0x30][0x8][0x28], arg0[0x30][0x8][0x28][0x10]);

label_0x2f6bb0: ;
    return v0;
}

// [0x2f6bb8..0x2f6bf0]
DYVal hook_or_fn_0x2f6bb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    r4 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
    r5 = __Block_object_assign((arg0 + 0x50), arg1[0x50], 8, arg3);
    return __Block_object_assign((arg0 + 0x58), arg1[0x58], 8, arg3);
}

// [0x2f6bf0..0x2f6c2c]
DYVal hook_or_fn_0x2f6bf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_dispose(arg0[0x58], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x50], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x2f6c2c..0x2f6c64]
DYVal hook_or_fn_0x2f6c2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x50), arg1[0x50], 7, arg3);
    return __Block_object_assign((arg0 + 0x58), arg1[0x58], 7, arg3);
}

// [0x2f6c64..0x2f6c9c]
DYVal hook_or_fn_0x2f6c64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x2f6c9c..0x2f6d28]
DYVal hook_or_fn_0x2f6c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x2f6d28..0x2f6d3c]
DYVal hook_or_fn_0x2f6d28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    *(arg0[0x30][0x8] + 0x18) = 1;
    return v30;
}

// [0x2f6d3c..0x2f6d64]
DYVal hook_or_fn_0x2f6d3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    return __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
}

// [0x2f6d64..0x2f6f28] // Refs: NSDictionary, NSJSONSerialization, NSNumber, NSString
DYVal hook_or_fn_0x2f6d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0;
    if ((arg0[0x48][0x8][0x18] & 1)) goto label_0x2f6e7c;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if (!arg0[0x30]) goto label_0x2f6e7c;
    if (!arg0[0x38]) goto label_0x2f6da4;
    return (arg0[0x38][0x10])(arg0[0x38], arg1, arg2, arg3);
    if (!arg0[0x38]) goto label_0x2f6e7c;

label_0x2f6da4: ;
    r1 = hook_or_fn_0x312bd4(arg0[0x20], @"clientCode");
    r2 = hook_or_fn_0x312bd4(arg0[0x20], @"httpCode");
    r3 = hook_or_fn_0x312bd4(arg0[0x20], @"response");
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r1, r4);
    if (!(r5 & 1)) goto label_0x2f6e3c;
    r6 = DYMsg(r1, @selector(integerValue));
    if (r6) goto label_0x2f6e3c;
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r2, r7);
    if (!(r8 & 1)) goto label_0x2f6e3c;
    r9 = DYMsg(r2, @selector(integerValue));
    if (r9 < 0xc8) goto label_0x2f6e3c;
    r10 = DYMsg(r2, @selector(integerValue));
    if (r10 < 0x12c) goto label_0x2f6e84;

label_0x2f6e3c: ;

label_0x2f6e48: ;
    r11 = hook_or_fn_0x313cb0(502);
    return (arg0[0x40][0x10])(arg0[0x40], 0, r11);
    return r1;

label_0x2f6e7c: ;
    return v0;

label_0x2f6e84: ;
    r12 = hook_or_fn_0x2f61cc(arg0[0x40][0x28]);
    if (!r12) goto label_0x2f6ea8;
    r13 = hook_or_fn_0x2eb19c(r3);
    goto label_0x2f6ef0;

label_0x2f6ea8: ;
    r14 = DYMsg(objc_getClass("NSString"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r3, r14);
    if (!(r15 & 1)) goto label_0x2f6ef8;
    r16 = DYMsg(r3, @selector(dataUsingEncoding:), 4);
    r17 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r16, 0, 0);

label_0x2f6ef8: ;
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x2f6f1c;
    return (arg0[0x40][0x40][0x10])(arg0[0x40][0x40], r17, 0);
    goto label_0x2f6e68;

label_0x2f6f1c: ;
    goto label_0x2f6e48;

label_0x2f6e68: ;
label_0x2f6ef0: ;
    return (DYVal)DYVal();
}

// [0x2f6f28..0x2f6f54]
DYVal hook_or_fn_0x2f6f28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    return __Block_object_assign((arg0 + 0x48), arg1[0x48], 8, arg3);
}

// [0x2f6f54..0x2f6f7c]
DYVal hook_or_fn_0x2f6f54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    return __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
}

// [0x2f6f7c..0x2f700c]
DYVal hook_or_fn_0x2f6f7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x2f700c..0x2f7020]
DYVal hook_or_fn_0x2f700c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    *(arg0[0x20][0x8] + 0x18) = 1;
    return v30;
}

// [0x2f7020..0x2f7044]
DYVal hook_or_fn_0x2f7020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
}

// [0x2f7044..0x2f7190] // Refs: NSError
DYVal hook_or_fn_0x2f7044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    if ((arg0[0x48][0x8][0x18] & 1)) goto label_0x2f70a8;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if (!arg0[0x30]) goto label_0x2f70a8;
    if (!arg0[0x38]) goto label_0x2f7080;
    return (arg0[0x38][0x10])(arg0[0x38], arg1, arg2, arg3);
    if (!arg0[0x38]) goto label_0x2f70a8;

label_0x2f7080: ;
    *(arg0[0x48][0x8] + 0x18) = 1;
    r1 = DYMsg(objc_getClass("NSError"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r1);
    if (!(r2 & 1)) goto label_0x2f70b0;
    goto label_0x2f70d0;

label_0x2f70a8: ;
    return v0;

label_0x2f70b0: ;
    r3 = DYMsg(objc_getClass("NSError"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r3);
    if (!(r4 & 1)) goto label_0x2f70cc;
    goto label_0x2f70d0;

label_0x2f70cc: ;
    r5 = hook_or_fn_0x2eb19c(arg0[0x20]);
    if (!r5) goto label_0x2f70f8;
    goto label_0x2f710c;

label_0x2f70f8: ;
    r6 = hook_or_fn_0x2eb19c(arg0[0x28]);
    if (!0) goto label_0x2f7130;
    return (arg0[0x40][0x10])(arg0[0x40], 0, 0);
    if (0) goto label_0x2f7160;
    goto label_0x2f7160;

label_0x2f7130: ;
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"status_code");
    if (!r7) goto label_0x2f7170;
    r8 = (arg0[0x40][0x40][0x10])(arg0[0x40][0x40], r6, 0);
    return 0;

label_0x2f7170: ;
    r9 = hook_or_fn_0x313cb0(502, @"积分请求缺少业务回执。");
    goto label_0x2f711c;

label_0x2f70d0: ;
label_0x2f710c: ;
label_0x2f711c: ;
label_0x2f7160: ;
    return (DYVal)DYVal();
}

// [0x2f7190..0x2f71c4]
DYVal hook_or_fn_0x2f7190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    return __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
}

// [0x2f71c4..0x2f7274]
DYVal hook_or_fn_0x2f71c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg2;
}

// [0x2f7274..0x2f7288]
DYVal hook_or_fn_0x2f7274(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    *(arg0[0x20][0x8] + 0x18) = 1;
    return v30;
}

// [0x2f7288..0x2f74cc] // Refs: NSArray, NSDictionary, NSHTTPURLResponse, NSNull
DYVal hook_or_fn_0x2f7288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    if ((arg0[0x50][0x8][0x18] & 1)) goto label_0x2f74a8;
    return (arg0[0x38][0x10])(arg0[0x38], v30, arg2, arg3);
    if (!arg0[0x38]) goto label_0x2f74a8;
    if (!arg0[0x40]) goto label_0x2f72d0;
    return (arg0[0x40][0x10])(arg0[0x40], v30, arg2, arg3);
    if (!arg0[0x40]) goto label_0x2f74a8;

label_0x2f72d0: ;
    *(arg0[0x50][0x8] + 0x18) = 1;
    if (arg0[0x20]) goto label_0x2f7300;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2f7300: ;
    if (arg0[0x28]) goto label_0x2f7328;
    r2 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2f7328: ;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 2);
    if (arg0[0x28]) goto label_0x2f7350;

label_0x2f7350: ;
    if (arg0[0x20]) goto label_0x2f7358;

label_0x2f7358: ;
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r4) goto label_0x2f7430;

label_0x2f7380: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f7390;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x2f7390: ;
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x2f73b8;
    goto label_0x2f73f4;

label_0x2f73b8: ;
    r8 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if ((r9 & 1)) goto label_0x2f73dc;
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"TTHttpResponse"));
    if (!(r10 & 1)) goto label_0x2f7400;
    r11 = hook_or_fn_0x312bd4(v8[0], @"statusCode");
    if ((0 + 1) < r4) goto label_0x2f7384;
    goto label_0x2f741c;

label_0x2f7400: ;
    if (v8[0]) goto label_0x2f73f4;
    r12 = hook_or_fn_0x2eb19c(r11);
    goto label_0x2f73f4;

label_0x2f741c: ;
    r13 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r13) goto label_0x2f7380;
    goto label_0x2f7434;
    if (arg0[0x30]) goto label_0x2f7474;
    if (!0) goto label_0x2f7474;
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, 0, r14, &local_0x10, &local_0x60);
    if (!(r15 & 1)) goto label_0x2f7474;
    r16 = DYMsg(0, @selector(integerValue));
    if (r16 < 0xc8) goto label_0x2f7474;
    r17 = DYMsg(0, @selector(integerValue));
    if (r17 < 0x12c) goto label_0x2f74b8;

label_0x2f7474: ;
    r18 = hook_or_fn_0x313cb0(502, @"未取得有效的积分 HTTP 回执，已暂停本次领取。");
    return (arg0[0x48][0x10])(arg0[0x48], 0, r18);
    if (stack_chk_guard != arg0[0x48][0x10]) goto label_0x2f74c8;
    return 0;

label_0x2f74b8: ;
    return (arg0[0x48][0x48][0x10])(arg0[0x48][0x48], 0, 0);
    goto label_0x2f74a0;

label_0x2f74c8: ;

label_0x2f7384: ;
label_0x2f73dc: ;
label_0x2f73f4: ;
label_0x2f7430: ;
label_0x2f7434: ;
label_0x2f74a0: ;
label_0x2f74a8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778PreviewRoomSession

@implementation DY778PreviewRoomSession

// [0x2f509c..0x2f510c]
- (BOOL)bindRoomID:(id)bindRoomID {
    DYVal r1, r2, r3, r4, r5;
    if (self[0x8] == bindRoomID) goto label_0x2f50c4;
    r1 = DYMsg(self[0x8], @selector(isEqualToString:), bindRoomID);
    if (!(r1 & 1)) goto label_0x2f50cc;

label_0x2f50c4: ;
    goto label_0x2f50fc;

label_0x2f50cc: ;
    r2 = DYMsg(self, @selector(invalidateRequest));
    r3 = DYMsg(self, @selector(setRoomID:), bindRoomID);
    r4 = DYMsg(self, @selector(setViewerCount:), 0);
    r5 = DYMsg(self, @selector(setLastModelCount:), 0);
    *(self + 0x38) = 0;
    *(self + 0x41) = 0;
    return 1;

label_0x2f50fc: ;
    return (BOOL)DYVal();
}

// [0x2f510c..0x2f5120]
- (void)invalidateRequest {
    *(self + 0x30) = (self[0x30] + 1);
    *(self + 0x40) = 0;
    return;
}

// [0x2f5120..0x2f51b0]
- (void)observeModelCount:(id)observeModelCount start:(double)start {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8;
    double d8 = 0.0;
    r1 = DYMsg(self[0x8], @selector(length));
    if (!r1) goto label_0x2f51a4;
    if (!observeModelCount) goto label_0x2f5174;
    r2 = DYMsg(observeModelCount, @selector(longLongValue));
    if (((r2 >> 63) & 1)) goto label_0x2f516c;
    if (!self[0x10]) goto label_0x2f5164;
    r3 = DYMsg(self[0x18], @selector(isEqualToNumber:), observeModelCount);
    if ((r3 & 1)) goto label_0x2f516c;
    r4 = DYMsg(self, @selector(setViewerCount:), observeModelCount);
    r5 = DYMsg(self, @selector(setLastModelCount:), observeModelCount);

label_0x2f5174: ;
    if (self[0x20] != 0.0) goto label_0x2f51a4;
    if (v8 > 0) goto label_0x2f51a4;
    *(self + 0x20) = d8;

label_0x2f51a4: ;
    return;

label_0x2f5164: ;
label_0x2f516c: ;
    return;
}

// [0x2f51b0..0x2f5280]
- (NSUInteger)beginRequestAt:(double)beginRequestAt interval:(double)interval {
    DYVal r1, r2, r3, r4;
    DYVal v0, v8;
    double d8 = 0.0;
    r1 = DYMsg(self[0x8], @selector(length));
    if (!r1) goto label_0x2f51e4;
    if (!(self[0x40] & 1)) goto label_0x2f51ec;

label_0x2f51e0: ;

label_0x2f51e4: ;
    return v0;

label_0x2f51ec: ;
    if (v8 > 9218868437227405311) goto label_0x2f51e4;
    if ((self[0x41] & 1)) goto label_0x2f51e4;
    if (d8 > self[0x28]) goto label_0x2f51e0;
    r2 = DYMsg(objc_getClass("DY778PreviewRoomSession"), @selector(class));
    r3 = DYCallSDK(objc_sync_enter, r2);
    r4 = DYCallSDK(objc_sync_exit, r2);
    if (d8 > 0) goto label_0x2f51e0;
    *(self + 0x40) = 1;
    *(self + 0x28) = (d8 + 10);
    *(self + 0x30) = (self[0x30] + 1);
    goto label_0x2f51e4;
    return (NSUInteger)DYVal();
}

// [0x2f5280..0x2f52fc]
- (void)suspendRequestsForVerificationAt:(double)suspendRequestsForVerificationAt {
    DYVal r1, r2, r3, r4;
    *(self + 0x41) = 1;
    r1 = DYMsg(self, @selector(invalidateRequest));
    if (1 <= 9218868437227405311) goto label_0x2f52b8;
    return;

label_0x2f52b8: ;
    r2 = DYMsg(objc_getClass("DY778PreviewRoomSession"), @selector(class));
    r3 = DYCallSDK(objc_sync_enter, r2);
    g_data_0x88bbc0 = 0;
    r4 = DYCallSDK(objc_sync_exit, r2);
    return;
}

// [0x2f52fc..0x2f5418]
- (BOOL)finishRequest:(NSUInteger)finishRequest roomID:(id)roomID count:(id)count start:(double)start at:(double)at {
    DYVal r1, r2, r3, r4;
    DYVal v8, v9;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    if (self[0x40] != 1) goto label_0x2f5388;
    if (finishRequest != self[0x30]) goto label_0x2f5388;
    r1 = DYMsg(self[0x8], @selector(isEqualToString:), roomID);
    if (!r1) goto label_0x2f5388;
    *(self + 0x40) = 0;
    *(self + 0x30) = (self[0x30] + 1);
    if (!count) goto label_0x2f53a0;
    r2 = DYMsg(count, @selector(longLongValue));
    if (((r2 >> 63) & 1)) goto label_0x2f53d0;
    r3 = DYMsg(self, @selector(setViewerCount:), count);
    if ((((v9 + 0xfff0000000000000) < 0x3ff) & 1)) goto label_0x2f53c0;
    goto label_0x2f53c4;

label_0x2f5388: ;
    return 0;

label_0x2f53a0: ;
    if (v8 >= -1) goto label_0x2f53d4;

label_0x2f53c0: ;
    *(self + 0x20) = d9;

label_0x2f53c4: ;
    *(self + 0x38) = 0;
    goto label_0x2f538c;

label_0x2f53d0: ;
    if (1) goto label_0x2f53c0;

label_0x2f53d4: ;
    *(self + 0x38) = (((self[0x38] + 1) >= 4) ? 4 : (self[0x38] + 1));
    r4 = DYCallSDK(exp2);
    *(self + 0x28) = (d8 + d0);
    if ((self[0x38] + 1) < 3) goto label_0x2f538c;
    *(self + 0x41) = 1;
    goto label_0x2f538c;

label_0x2f538c: ;
    return (BOOL)DYVal();
}

// [0x2f5418..0x2f541c]
- (id)roomID {
    return self->_roomID;
}

// [0x2f541c..0x2f5420]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x2f5420..0x2f5424]
- (id)viewerCount {
    return self->_viewerCount;
}

// [0x2f5424..0x2f5440]
- (void)setViewerCount:(id)viewerCount {
    self->_viewerCount = viewerCount;
    return;
}

// [0x2f5440..0x2f5444]
- (id)lastModelCount {
    return self->_lastModelCount;
}

// [0x2f5444..0x2f5460]
- (void)setLastModelCount:(id)lastModelCount {
    self->_lastModelCount = lastModelCount;
    return;
}

// [0x2f5460..0x2f5464]
- (double)roomStart {
    return self->_roomStart;
}

// [0x2f5464..0x2f5468]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x2f5468..0x2f5470]
- (BOOL)requestInFlight {
    return self->_requestInFlight;
}

// [0x2f5470..0x2f5478]
- (BOOL)requestsSuspended {
    return self->_requestsSuspended;
}


@end
