// ============================================================================
//  DY778LiveFloatingButton.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveFloatingButton : UIControl
//  Layout    : Binary Class @ 0x886c40 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 28 methods, 23 helper/hook funcs
//  Pref Keys : DY778.liveGuest.audienceContext
//  Class Refs: DY778LiveEntryDockMemory, DY778LiveEntryRecord, IESLiveIMBaseActionCreator, NSArray, NSNumber, NSString, NSThread, NSUserDefaults (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2d2b90..0x2d2bc0]
DYVal hook_or_fn_0x2d2b90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be71, arg2, arg3);
    r2 = DYMsg(r1, @selector(refresh));
    return r1;
}

// [0x2d2bc0..0x2d2d44]
DYVal hook_or_fn_0x2d2bc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x2d2c04;
    r2 = DYCallSDK(CGRectIsEmpty, r1, arg1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2d2c14;

label_0x2d2c08: ;
    return arg0;
    r3 = DYCallSDK(CGRectIsNull, arg0);
    if ((r3 & 1)) goto label_0x2d2c08;
    r4 = hook_or_fn_0x2d28ac(arg0);
    r5 = DYMsg(r4, @selector(interacting));
    if ((r5 & 1)) goto label_0x2d2c04;
    r6 = DYMsg(r4, @selector(parent));
    r7 = DYMsg(arg0, @selector(superview));
    if (r6 == r7) goto label_0x2d2c74;
    goto label_0x2d2cac;

label_0x2d2c74: ;
    r8 = DYMsg(r4, @selector(parentBounds));
    r9 = DYMsg(arg0, @selector(superview));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectEqualToRect, r10);
    if ((r11 & 1)) goto label_0x2d2cd4;

label_0x2d2cac: ;
    r12 = DYMsg(r4, @selector(cancel));
    r13 = DYMsg(r4, @selector(setTouching:), 0);
    r14 = DYMsg(arg0, @selector(layer));
    r15 = DYMsg(r14, @selector(removeAllAnimations));

label_0x2d2cd4: ;
    r16 = DYMsg(arg0, @selector(superview));
    r17 = DYMsg(r4, @selector(setParent:), r16);
    r18 = DYMsg(arg0, @selector(superview));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYMsg(r4, @selector(setParentBounds:), r16);
    r21 = DYMsg(r4, @selector(setRestingFrame:), r16);
    r22 = DYMsg(r4, @selector(setPlaced:), 1);
    r23 = DYMsg(r4, @selector(touching));
    if ((r23 & 1)) goto label_0x2d2d38;
    r24 = DYMsg(r4, @selector(applyAnimated:), arg1);

label_0x2d2d38: ;
    r25 = DYMsg(r4, @selector(schedule));
    goto label_0x2d2c04;

label_0x2d2c04: ;
label_0x2d2c14: ;
    return (DYVal)DYVal();
}

// [0x2d2d44..0x2d2e04]
DYVal hook_or_fn_0x2d2d44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = hook_or_fn_0x2d28ac(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(cancel));
    r3 = DYMsg(r1, @selector(setInteracting:), arg1);
    if (!arg1) goto label_0x2d2de0;
    r4 = DYMsg(r1, @selector(memory));
    r5 = DYMsg(r4, @selector(activity));
    r6 = DYMsg(r4, @selector(setActivity:), (r5 + 1));
    r7 = DYMsg(r1, @selector(memory));
    r8 = DYMsg(r7, @selector(setIdle:), 0);
    r9 = DYMsg(r1, @selector(setTouching:), 0);
    r10 = DYMsg(arg0, @selector(layer));
    r11 = DYMsg(r10, @selector(removeAllAnimations));
    r12 = DYMsg(r1, @selector(applyAnimated:), 0);
    goto label_0x2d2df4;
    r13 = DYMsg(arg0, @selector(frame));
    r14 = DYMsg(r1, @selector(setRestingFrame:), 0);
    r15 = DYMsg(r1, @selector(schedule));
    return arg0;

label_0x2d2de0: ;
label_0x2d2df4: ;
    return (DYVal)DYVal();
}

// [0x2d2e04..0x2d2e9c]
DYVal hook_or_fn_0x2d2e04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0;
    r1 = hook_or_fn_0x2d28ac(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(cancel));
    r3 = DYMsg(r1, @selector(setInteracting:), arg1);
    r4 = DYMsg(r1, @selector(setTouching:), 0);
    if (!arg1) goto label_0x2d2e80;
    r5 = DYMsg(r1, @selector(memory));
    r6 = DYMsg(r5, @selector(activity));
    r7 = DYMsg(r5, @selector(setActivity:), (r6 + 1));
    r8 = DYMsg(r1, @selector(memory));
    r9 = DYMsg(r8, @selector(setIdle:), 0);
    r10 = DYMsg(r1, @selector(applyAnimated:), 1);
    goto label_0x2d2e90;

label_0x2d2e80: ;
    r11 = DYMsg(v0, @selector(applyAnimated:), 1);
    r12 = DYMsg(r1, @selector(schedule));

label_0x2d2e90: ;
    return r1;
}

// [0x2d44e8..0x2d4680]
DYVal hook_or_fn_0x2d44e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x191bfc(@"liveTools.ttwid", arg1, arg2, arg3);
    r2 = hook_or_fn_0x2d7874(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x2d45c0;
    r3 = DYMsg(@[@"TTHttpRequestChromium.allHTTPHeaderFields", @"TTHttpRequestChromium.URL", @"TTHttpRequestChromium.HTTPBody", @"TTHttpRequestChromium.params", @"TTHttpRequest.forceIgnore_X_TT_TOKEN", @"TTHttpRequest.ttaccount_token", @"TTHttpRequest.authCredentials", @"TTHttpRequest.ttaccount_useTokenCluster", @"TTHttpRequestChromium.setUrlString:", @"TTHttpRequestChromium.urlString"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r3) goto label_0x2d45cc;

label_0x2d4574: ;
    if ((*DYVal(v8)) == g_data_0x88e7d0) goto label_0x2d4584;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"TTHttpRequestChromium.allHTTPHeaderFields", @"TTHttpRequestChromium.URL", @"TTHttpRequestChromium.HTTPBody", @"TTHttpRequestChromium.params", @"TTHttpRequest.forceIgnore_X_TT_TOKEN", @"TTHttpRequest.ttaccount_token", @"TTHttpRequest.authCredentials", @"TTHttpRequest.ttaccount_useTokenCluster", @"TTHttpRequestChromium.setUrlString:", @"TTHttpRequestChromium.urlString"]);

label_0x2d4584: ;
    if (!(1 & 1)) goto label_0x2d45a0;
    r5 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), v8[0]);
    goto label_0x2d45a4;

label_0x2d45a0: ;
    if ((0 + 1) < r3) goto label_0x2d4578;
    r6 = DYMsg(@[@"TTHttpRequestChromium.allHTTPHeaderFields", @"TTHttpRequestChromium.URL", @"TTHttpRequestChromium.HTTPBody", @"TTHttpRequestChromium.params", @"TTHttpRequest.forceIgnore_X_TT_TOKEN", @"TTHttpRequest.ttaccount_token", @"TTHttpRequest.authCredentials", @"TTHttpRequest.ttaccount_useTokenCluster", @"TTHttpRequestChromium.setUrlString:", @"TTHttpRequestChromium.urlString"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r6) goto label_0x2d4574;
    goto label_0x2d45d0;

label_0x2d45c0: ;
    goto label_0x2d4660;

label_0x2d45cc: ;
    r7 = DYMsg(@[@"IESLiveIMConfig.enableWS", @"IESLiveIMConfig.forceUseWS", @"IESLiveIMConfig.disableExtraLink", @"IESLiveIMConfig.useTwoWayBackup", @"IESLiveIMBaseActionCreator.useUnifiedClient", @"IESLiveIMConfig.configWithBizConfig:", @"IESLiveIMAppInfo.appInfoForUniversal:", @"IESLiveIMAppInfo.sessionId", @"IESLiveIMAppInfo.ttToken", @"IESLiveIMAppInfo.extraHeaders", @"HTSLiveMessageConfigImp.useUnifiedChannel", @"HTSLiveMessageConfigImp.enableExtraFrontier", /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r7) goto label_0x2d4638;

label_0x2d45f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2d4604;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"IESLiveIMConfig.enableWS", @"IESLiveIMConfig.forceUseWS", @"IESLiveIMConfig.disableExtraLink", @"IESLiveIMConfig.useTwoWayBackup", @"IESLiveIMBaseActionCreator.useUnifiedClient", @"IESLiveIMConfig.configWithBizConfig:", @"IESLiveIMAppInfo.appInfoForUniversal:", @"IESLiveIMAppInfo.sessionId", @"IESLiveIMAppInfo.ttToken", @"IESLiveIMAppInfo.extraHeaders", @"HTSLiveMessageConfigImp.useUnifiedChannel", @"HTSLiveMessageConfigImp.enableExtraFrontier", /* +4 more */]);

label_0x2d4604: ;
    if (!(1 & 1)) goto label_0x2d461c;
    r9 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), v8[0]);
    goto label_0x2d4620;

label_0x2d461c: ;
    if ((0 + 1) < r7) goto label_0x2d45f8;
    r10 = DYMsg(@[@"IESLiveIMConfig.enableWS", @"IESLiveIMConfig.forceUseWS", @"IESLiveIMConfig.disableExtraLink", @"IESLiveIMConfig.useTwoWayBackup", @"IESLiveIMBaseActionCreator.useUnifiedClient", @"IESLiveIMConfig.configWithBizConfig:", @"IESLiveIMAppInfo.appInfoForUniversal:", @"IESLiveIMAppInfo.sessionId", @"IESLiveIMAppInfo.ttToken", @"IESLiveIMAppInfo.extraHeaders", @"HTSLiveMessageConfigImp.useUnifiedChannel", @"HTSLiveMessageConfigImp.enableExtraFrontier", /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r10) goto label_0x2d45f4;
    goto label_0x2d463c;

label_0x2d4638: ;

label_0x2d463c: ;
    if (stack_chk_guard != ((g_data_0x88e7e8 == 0) ? 0 : (0x88e7d0 != 0))) goto label_0x2d467c;
    return ((g_data_0x88e7e8 != 0) ? DYVal(0 ) : DYVal(@"当前版本的游客网络接口尚未匹配，请更新适配后再开启。"));

label_0x2d467c: ;

label_0x2d4578: ;
label_0x2d45a4: ;
label_0x2d45d0: ;
label_0x2d45f8: ;
label_0x2d4620: ;
label_0x2d4660: ;
    return (DYVal)DYVal();
}

// [0x2d4680..0x2d4864] // Refs: NSString
DYVal hook_or_fn_0x2d4680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v6;
    r1 = hook_or_fn_0x2d717c(arg2, arg3, 0, arg3);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"identity");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"identity", arg3);
    if (!(r4 & 1)) goto label_0x2d4778;
    r5 = hook_or_fn_0x2d8048(v6, r2, @"identity", arg3);
    r6 = hook_or_fn_0x2d8314(arg3, arg2, @"identity", arg3);
    r7 = hook_or_fn_0x2d84f4(arg2, arg2, @"identity", arg3);

label_0x2d4778: ;
    r8 = hook_or_fn_0x2d72cc(r1);
    r9 = (g_data_0x88e7d0)(1, r7, r6);

label_0x2d47f0: ;
    r10 = hook_or_fn_0x2d7350(r8);
    if (0) goto label_0x2d4834;
    return r9;

label_0x2d4834: ;
    r11 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d484c;
    if (!0) goto label_0x2d4850;

label_0x2d484c: ;
    r12 = DYCallSDK(objc_end_catch);
    r13 = __Unwind_Resume(r11);
    r14 = DYCallSDK(objc_terminate, r13);
    r15 = DYCallSDK(objc_begin_catch, r14);
    goto label_0x2d47f0;

label_0x2d4850: ;
    return (DYVal)DYVal();
}

// [0x2d4864..0x2d494c] // Refs: NSString
DYVal hook_or_fn_0x2d4864(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v4, v5;
    r1 = DYCallSDK(NSStringFromClass, arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r3 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), r2);
    if (!(r3 & 1)) goto label_0x2d48d8;
    goto label_0x2d4938;

label_0x2d48d8: ;
    if (!arg0) goto label_0x2d4914;
    r4 = DYCallSDK(NSSelectorFromString, arg1);
    r5 = hook_or_fn_0x2d56cc(arg0, r4, v4, v5);
    if (!r5) goto label_0x2d4914;
    r6 = DYCallSDK(NSSelectorFromString, arg1, r4, v4, v5);
    r7 = hook_or_fn_0x190c48(arg0, r6, arg2, 1);
    if (!r7) goto label_0x2d4914;
    r8 = DYMsg(g_data_0x88e7e0, @selector(addObject:), r2);
    goto label_0x2d4918;

label_0x2d4914: ;

label_0x2d4918: ;
    r9 = DYMsg(@"LiveGuest.", @selector(stringByAppendingString:), r2);
    r10 = hook_or_fn_0x19213c(r9, 0, r2);
    return 0;

label_0x2d4938: ;
    return (DYVal)DYVal();
}

// [0x2d494c..0x2d4b34] // Refs: NSString
DYVal hook_or_fn_0x2d494c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v7;
    r1 = hook_or_fn_0x2d717c(arg2, arg3, 0, arg3);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"identity");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"identity", arg3);
    if (!(r4 & 1)) goto label_0x2d4a48;
    r5 = hook_or_fn_0x2d8048(v7, r2, @"identity", arg3);
    r6 = hook_or_fn_0x2d8314(arg3, arg2, @"identity", arg3);
    r7 = hook_or_fn_0x2d84f4(arg2, arg2, @"identity", arg3);

label_0x2d4a48: ;
    r8 = hook_or_fn_0x2d72cc(r1);
    r9 = (g_data_0x88e7d8)(arg0, r7, r6);

label_0x2d4ac0: ;
    r10 = hook_or_fn_0x2d7350(r8);
    if (0) goto label_0x2d4b04;
    return r9;

label_0x2d4b04: ;
    r11 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d4b1c;
    if (!0) goto label_0x2d4b20;

label_0x2d4b1c: ;
    r12 = DYCallSDK(objc_end_catch);
    r13 = __Unwind_Resume(r11);
    r14 = DYCallSDK(objc_terminate, r13);
    r15 = DYCallSDK(objc_begin_catch, r14);
    goto label_0x2d4ac0;

label_0x2d4b20: ;
    return (DYVal)DYVal();
}

// [0x2d4b34..0x2d4de0] // Refs: NSString
DYVal hook_or_fn_0x2d4b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal cond, v29, v6;
    r1 = hook_or_fn_0x2d717c(arg2, arg3, v29[0x10], arg3);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"identity");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"identity", arg3);
    if (!((cond != 0) ? DYVal(r2 ) : DYVal(0))) goto label_0x2d4ca0;
    r5 = hook_or_fn_0x2d7d44(arg2, r3, @"identity", arg3);
    r6 = hook_or_fn_0x2d8048(v6, ((r5 != 0) ? ((cond != 0) ? DYVal(r2 ) : DYVal(0)) : @""), @"identity", arg3);
    r7 = hook_or_fn_0x2d8314(arg3, arg2, @"identity", arg3);
    r8 = hook_or_fn_0x2d84f4(arg2, arg2, @"identity", arg3);
    goto label_0x2d4cac;

label_0x2d4ca0: ;

label_0x2d4cac: ;
    r9 = hook_or_fn_0x2d72cc();
    if (!v29[0x10]) goto label_0x2d4cd0;
    r10 = hook_or_fn_0x2d63c0(v29[0x10], r8);

label_0x2d4cd0: ;
    r11 = (g_data_0x88e7e8)(arg1, r8, arg3);

label_0x2d4d58: ;
    r12 = hook_or_fn_0x2d7350(r9);
    if (0) goto label_0x2d4db0;
    return r11;

label_0x2d4db0: ;
    r13 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d4dc8;
    if (!0) goto label_0x2d4dcc;

label_0x2d4dc8: ;
    r14 = DYCallSDK(objc_end_catch);
    r15 = __Unwind_Resume(r13);
    r16 = DYCallSDK(objc_terminate, r15);
    r17 = DYCallSDK(objc_begin_catch, r16);
    goto label_0x2d4d58;

label_0x2d4dcc: ;
    return (DYVal)DYVal();
}

// [0x2d4de0..0x2d52f8] // Refs: NSString, arg0
DYVal hook_or_fn_0x2d4de0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x10, local_0x100, local_0x130, local_0x170, local_0x1a0, local_0x1c0, local_0x200, local_0x280, local_0x300, local_0x380, local_0x50, local_0x90;
    DYVal local_0xd8;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(@[@"setUrlString:", @"setURL:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, (v29 - 0xf0), 16);
    if (!r1) goto label_0x2d4f24;

label_0x2d4e38: ;

label_0x2d4e3c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2d4e54;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"setUrlString:", @"setURL:"]);

label_0x2d4e54: ;
    r3 = DYCallSDK(NSSelectorFromString, v8[0]);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r5 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), r4);
    if ((r5 & 1)) goto label_0x2d4efc;
    r6 = hook_or_fn_0x2d56cc(DYCallSDK(NSClassFromString, arg0), r3, "v", "@");
    if (!r6) goto label_0x2d4efc;
    r7 = DYCallSDK(imp_implementationWithBlock, &local_0x170, r3, "v", "@");
    r8 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, arg0), v8[0], r7, 0x745de8);
    if ((r8 & 1)) goto label_0x2d4ef8;
    r9 = DYCallSDK(imp_removeBlock, r7, v8[0], r7, 0x745de8);
    r10 = __Block_object_dispose(&local_0x1a0, 8, r7, 0x745de8);
    if ((0 + 1) < r1) goto label_0x2d4e3c;
    r11 = DYMsg(@[@"setUrlString:", @"setURL:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, (v29 - 0xf0), 16);
    if (r11) goto label_0x2d4e38;
    r12 = DYMsg(@[@"valueForHTTPHeaderField:", @"ignoreCaseValueForHTTPHeaderField:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x380, 16);
    if (!r12) goto label_0x2d5060;

label_0x2d4f64: ;

label_0x2d4f68: ;
    if ((*DYVal(v8)) == g_data_0x745dd0) goto label_0x2d4f80;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"valueForHTTPHeaderField:", @"ignoreCaseValueForHTTPHeaderField:"]);

label_0x2d4f80: ;
    r14 = DYCallSDK(NSSelectorFromString, v8[0]);
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r16 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), r15);
    if ((r16 & 1)) goto label_0x2d5038;
    r17 = hook_or_fn_0x2d56cc(DYCallSDK(NSClassFromString, arg0), r14, "@", "@");
    if (!r17) goto label_0x2d5038;
    r18 = DYCallSDK(imp_implementationWithBlock, &local_0x100, r14, "@", "@");
    r19 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, arg0), v8[0], r18, 0x745e18);
    if ((r19 & 1)) goto label_0x2d5034;
    r20 = DYCallSDK(imp_removeBlock, r18, v8[0], r18, 0x745e18);
    r21 = __Block_object_dispose(&local_0x1a0, 8, r18, 0x745e18);
    if ((0 + 1) < r12) goto label_0x2d4f68;
    r22 = DYMsg(@[@"valueForHTTPHeaderField:", @"ignoreCaseValueForHTTPHeaderField:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x380, 16);
    if (r22) goto label_0x2d4f64;
    r23 = DYMsg(arg0, @selector(stringByAppendingString:), @".copyWithZone:");
    r24 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), r23);
    if ((r24 & 1)) goto label_0x2d5130;
    r25 = hook_or_fn_0x2d56cc(DYCallSDK(NSClassFromString, arg0), @selector(copyWithZone:), "@", "^");
    if (!r25) goto label_0x2d5130;
    r26 = DYCallSDK(imp_implementationWithBlock, &local_0xd8, @selector(copyWithZone:), "@", "^");
    r27 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, arg0), @"copyWithZone:", r26, (&local_0x1a0 + 0x18));
    if ((r27 & 1)) goto label_0x2d512c;
    r28 = DYCallSDK(imp_removeBlock, r26, @"copyWithZone:", r26, (&local_0x1a0 + 0x18));
    r29 = __Block_object_dispose(&local_0x1a0, 8, r26, (&local_0x1a0 + 0x18));
    r30 = DYMsg(@[@"URL", @"urlString"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x300, 16);
    if (!r30) goto label_0x2d519c;

label_0x2d5160: ;
    if ((*DYVal(v8)) == (*&local_0x1a0)) goto label_0x2d5170;
    r31 = DYCallSDK(objc_enumerationMutation, @[@"URL", @"urlString"]);

label_0x2d5170: ;
    r32 = hook_or_fn_0x2d55d0(arg0, v8[0], __global_block_0x2d711c);
    if ((0 + 1) < r30) goto label_0x2d5164;
    r33 = DYMsg(@[@"URL", @"urlString"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x300, 16);
    if (r33) goto label_0x2d5160;
    r34 = DYMsg(@[@"allHTTPHeaderFields"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x280, 16);
    if (!r34) goto label_0x2d520c;

label_0x2d51d0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2d51e0;
    r35 = DYCallSDK(objc_enumerationMutation, @[@"allHTTPHeaderFields"]);

label_0x2d51e0: ;
    r36 = hook_or_fn_0x2d55d0(arg0, v8[0], __global_block_0x2d709c);
    if ((0 + 1) < r34) goto label_0x2d51d4;
    r37 = DYMsg(@[@"allHTTPHeaderFields"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x280, 16);
    if (r37) goto label_0x2d51d0;

label_0x2d520c: ;
    r38 = hook_or_fn_0x2d55d0(arg0, @"params", __global_block_0x2d7020);
    r39 = hook_or_fn_0x2d55d0(arg0, @"HTTPBody", __global_block_0x2d6cc4);
    r40 = DYMsg(@[@"ttaccount_token", @"authCredentials", @"ttaccount_useTokenCluster"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x200, 16);
    if (!r40) goto label_0x2d52a8;

label_0x2d526c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2d527c;
    r41 = DYCallSDK(objc_enumerationMutation, @[@"ttaccount_token", @"authCredentials", @"ttaccount_useTokenCluster"]);

label_0x2d527c: ;
    r42 = hook_or_fn_0x2d55d0(arg0, v8[0], __global_block_0x2d6c80);
    if ((0 + 1) < r40) goto label_0x2d5270;
    r43 = DYMsg(@[@"ttaccount_token", @"authCredentials", @"ttaccount_useTokenCluster"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x200, 16);
    if (r43) goto label_0x2d526c;

label_0x2d52a8: ;
    r44 = hook_or_fn_0x2d54d4(arg0, @"forceIgnore_X_TT_TOKEN", 1, 1);
    if (stack_chk_guard != v8) goto label_0x2d52d8;
    return arg0;

label_0x2d52d8: ;
    goto label_0x2d52e4;
    goto label_0x2d52e4;

label_0x2d52e4: ;
    r45 = __Block_object_dispose(&local_0x1a0, 8);
    goto label_0x2d52f4;
    r46 = __Unwind_Resume(r45, 8);

label_0x2d4ef8: ;
label_0x2d4efc: ;
label_0x2d4f24: ;
label_0x2d5034: ;
label_0x2d5038: ;
label_0x2d5060: ;
label_0x2d512c: ;
label_0x2d5130: ;
label_0x2d5164: ;
label_0x2d519c: ;
label_0x2d51d4: ;
label_0x2d5270: ;
label_0x2d52f4: ;
    return (DYVal)DYVal();
}

// [0x2d52f8..0x2d53e0] // Refs: NSString, arg0
DYVal hook_or_fn_0x2d52f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10, local_0x40;
    DYVal v30;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r3 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), r2);
    if ((r3 & 1)) goto label_0x2d53c4;
    r4 = hook_or_fn_0x2d56cc(DYCallSDK(NSClassFromString, arg0), r1, "v", "@");
    if (!r4) goto label_0x2d53c4;
    r5 = DYCallSDK(imp_implementationWithBlock, &local_0x10, r1, "v", "@");
    r6 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, arg0), arg1, r5, (&local_0x40 + 0x18));
    if ((r6 & 1)) goto label_0x2d53c0;
    r7 = DYCallSDK(imp_removeBlock, r5, arg1, r5, (&local_0x40 + 0x18));
    r8 = __Block_object_dispose(&local_0x40, 8, r5, (&local_0x40 + 0x18));
    return arg0;
    r9 = __Block_object_dispose(&local_0x40, 8, r5, (&local_0x40 + 0x18));
    r10 = __Unwind_Resume(arg0, 8, r5, (&local_0x40 + 0x18));

label_0x2d53c0: ;
label_0x2d53c4: ;
    return (DYVal)DYVal();
}

// [0x2d53e0..0x2d54d4] // Refs: NSString, arg0
DYVal hook_or_fn_0x2d53e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x40;
    DYVal v30;
    r1 = DYCallSDK(object_getClass, DYCallSDK(NSClassFromString, arg0), arg1, v30, arg3);
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, v30, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r4 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), r3);
    if ((r4 & 1)) goto label_0x2d54b8;
    r5 = hook_or_fn_0x2d56cc(r1, r2, "@", "@");
    if (!r5) goto label_0x2d54b8;
    r6 = DYCallSDK(imp_implementationWithBlock, &local_0x10, r2, "@", "@");
    r7 = hook_or_fn_0x2d4864(r1, arg1, r6, (&local_0x40 + 0x18));
    if ((r7 & 1)) goto label_0x2d54b4;
    r8 = DYCallSDK(imp_removeBlock, r6, arg1, r6, (&local_0x40 + 0x18));
    r9 = __Block_object_dispose(&local_0x40, 8, r6, (&local_0x40 + 0x18));
    return arg0;
    r10 = __Block_object_dispose(&local_0x40, 8, r6, (&local_0x40 + 0x18));
    r11 = __Unwind_Resume(arg0, 8, r6, (&local_0x40 + 0x18));

label_0x2d54b4: ;
label_0x2d54b8: ;
    return (DYVal)DYVal();
}

// [0x2d54d4..0x2d55d0] // Refs: NSString, arg0
DYVal hook_or_fn_0x2d54d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x18, local_0x50;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r3 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), r2);
    if ((r3 & 1)) goto label_0x2d55b4;
    r4 = hook_or_fn_0x2d56cc(DYCallSDK(NSClassFromString, arg0), r1, "Bc", "");
    if (!r4) goto label_0x2d55b4;
    r5 = DYCallSDK(imp_implementationWithBlock, &local_0x18, r1, "Bc", "");
    r6 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, arg0), arg1, r5, (&local_0x50 + 0x18));
    if ((r6 & 1)) goto label_0x2d55b0;
    r7 = DYCallSDK(imp_removeBlock, r5, arg1, r5, (&local_0x50 + 0x18));
    r8 = __Block_object_dispose(&local_0x50, 8, r5, (&local_0x50 + 0x18));
    return arg0;
    r9 = __Block_object_dispose(&local_0x50, 8, r5, (&local_0x50 + 0x18));
    r10 = __Unwind_Resume(arg0, 8, r5, (&local_0x50 + 0x18));

label_0x2d55b0: ;
label_0x2d55b4: ;
    return (DYVal)DYVal();
}

// [0x2d55d0..0x2d56cc] // Refs: NSString, arg0
DYVal hook_or_fn_0x2d55d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x18, local_0x50;
    DYVal v30;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, v30);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r3 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), r2);
    if ((r3 & 1)) goto label_0x2d56ac;
    r4 = hook_or_fn_0x2d56cc(DYCallSDK(NSClassFromString, arg0), r1, "@", "");
    if (!r4) goto label_0x2d56ac;
    r5 = DYCallSDK(imp_implementationWithBlock, &local_0x18, r1, "@", "");
    r6 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, arg0), arg1, r5, (&local_0x50 + 0x18));
    if ((r6 & 1)) goto label_0x2d56a4;
    r7 = DYCallSDK(imp_removeBlock, r5, arg1, r5, (&local_0x50 + 0x18));
    r8 = __Block_object_dispose(&local_0x50, 8, r5, (&local_0x50 + 0x18));
    return arg0;
    r9 = __Block_object_dispose(&local_0x50, 8, r5, (&local_0x50 + 0x18));
    r10 = __Unwind_Resume(arg0, 8, r5, (&local_0x50 + 0x18));

label_0x2d56a4: ;
label_0x2d56ac: ;
    return (DYVal)DYVal();
}

// [0x2d56cc..0x2d57b8]
DYVal hook_or_fn_0x2d56cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal cond, stack_chk_guard, v8, w8, w9;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d5798;
    r2 = DYCallSDK(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(strlen, arg3, arg1, arg2, arg3);
    if (cond != 0) goto label_0x2d578c;
    r4 = DYCallSDK(method_getReturnType, r1, &local_0x8, 64, arg3);
    r5 = DYCallSDK(strchr, arg2, &local_0x8, 64, arg3);
    if (!r5) goto label_0x2d5798;
    r6 = DYCallSDK(strlen, arg3, &local_0x8, 64, arg3);
    if (0 >= r6) goto label_0x2d5794;
    r7 = DYCallSDK(method_getArgumentType, r1, (0 + 2), &local_0x8, 64);

label_0x2d5738: ;
    if (!(*&local_0x8)) goto label_0x2d5758;
    r8 = DYCallSDK(memchr, "rnNoORV", (*&local_0x8), 8);
    if (r8) goto label_0x2d5738;
    goto label_0x2d575c;

label_0x2d5758: ;

label_0x2d575c: ;
    if (arg3[0] != 0x42) goto label_0x2d577c;
    if (w8 == 0x42) goto label_0x2d5784;
    if (w8 != 0x63) goto label_0x2d578c;
    goto label_0x2d5784;

label_0x2d577c: ;
    if (w8 != w9) goto label_0x2d578c;

label_0x2d5784: ;
    goto label_0x2d571c;

label_0x2d578c: ;
    goto label_0x2d5798;

label_0x2d5794: ;
    if (stack_chk_guard != v8) goto label_0x2d57b4;
    return 1;

label_0x2d57b4: ;

label_0x2d571c: ;
label_0x2d5798: ;
    return (DYVal)DYVal();
}

// [0x2d57b8..0x2d5818]
DYVal hook_or_fn_0x2d57b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2db760(arg1, arg2, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2d57e4;
    goto label_0x2d5804;

label_0x2d57e4: ;
    r2 = DYCallSDK(NSSelectorFromString, @"useUnifiedClient:");
    r3 = (DYVal(0)[0x20][0x8][0x18])(arg1, r2, arg2);
    return r3;

label_0x2d5804: ;
    return (DYVal)DYVal();
}

// [0x2d5818..0x2d5904] // Refs: IESLiveIMBaseActionCreator
DYVal hook_or_fn_0x2d5818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x40, local_0x8;
    DYVal v30;
    r1 = DYCallSDK(NSSelectorFromString, arg0, arg1, v30, arg3);
    r2 = DYMsg(@"IESLiveIMBaseActionCreator.", @selector(stringByAppendingString:), arg0);
    r3 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), r2);
    if ((r3 & 1)) goto label_0x2d58ec;
    r4 = hook_or_fn_0x2d56cc(DYCallSDK(NSClassFromString, @"IESLiveIMBaseActionCreator"), r1, "@", "@");
    if (!r4) goto label_0x2d58ec;
    r5 = DYCallSDK(imp_implementationWithBlock, &local_0x8, r1, "@", "@");
    r6 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, @"IESLiveIMBaseActionCreator"), arg0, r5, (&local_0x40 + 0x18));
    if ((r6 & 1)) goto label_0x2d58e8;
    r7 = DYCallSDK(imp_removeBlock, r5, arg0, r5, (&local_0x40 + 0x18));
    r8 = __Block_object_dispose(&local_0x40, 8, r5, (&local_0x40 + 0x18));
    return arg0;
    r9 = __Block_object_dispose(&local_0x40, 8, r5, (&local_0x40 + 0x18));
    r10 = __Unwind_Resume(arg0, 8, r5, (&local_0x40 + 0x18));

label_0x2d58e8: ;
label_0x2d58ec: ;
    return (DYVal)DYVal();
}

// [0x2d5904..0x2d5950]
DYVal hook_or_fn_0x2d5904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2d5d2c(arg1, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2d5924;
    goto label_0x2d5940;

label_0x2d5924: ;
    r2 = DYCallSDK(NSSelectorFromString, @"isLogin");
    r3 = (DYVal(0)[0x20][0x8][0x18])(arg1, r2);
    return r3;

label_0x2d5940: ;
    return (DYVal)DYVal();
}

// [0x2d5950..0x2d59d0]
DYVal hook_or_fn_0x2d5950(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v8;
    r1 = hook_or_fn_0x2d5bac(arg1, arg1, arg2, arg3);
    return (v8[0x8][0x18])(arg1, arg1, arg2, arg3);

label_0x2d5984: ;
    r2 = hook_or_fn_0x2d5cc0(r1);
    if (0) goto label_0x2d59a0;
    return arg1;

label_0x2d59a0: ;
    r3 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d59b8;
    if (!0) goto label_0x2d59bc;

label_0x2d59b8: ;
    r4 = DYCallSDK(objc_end_catch);
    r5 = __Unwind_Resume(r3);
    r6 = DYCallSDK(objc_terminate, r5);
    r7 = DYCallSDK(objc_begin_catch, r6);
    goto label_0x2d5984;

label_0x2d59bc: ;
    return (DYVal)DYVal();
}

// [0x2d59d0..0x2d5a70]
DYVal hook_or_fn_0x2d59d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v8;
    r1 = hook_or_fn_0x2d5bac(arg1, arg1, arg2, arg3);
    r2 = (v8[0x8][0x18])(arg1, arg1, arg2, arg3);

label_0x2d5a1c: ;
    r3 = hook_or_fn_0x2d5cc0(r1);
    if (0) goto label_0x2d5a40;
    return r2;

label_0x2d5a40: ;
    r4 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d5a58;
    if (!0) goto label_0x2d5a5c;

label_0x2d5a58: ;
    r5 = DYCallSDK(objc_end_catch);
    r6 = __Unwind_Resume(r4);
    r7 = DYCallSDK(objc_terminate, r6);
    r8 = DYCallSDK(objc_begin_catch, r7);
    goto label_0x2d5a1c;

label_0x2d5a5c: ;
    return (DYVal)DYVal();
}

// [0x2d5a70..0x2d5af8]
DYVal hook_or_fn_0x2d5a70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v8;
    r1 = hook_or_fn_0x2d5bac(arg1, arg1, arg2, arg3);
    r2 = (v8[0x8][0x18])(arg1, arg1, arg2, arg3);

label_0x2d5aac: ;
    r3 = hook_or_fn_0x2d5cc0(r1);
    if (0) goto label_0x2d5ac8;
    return arg1;

label_0x2d5ac8: ;
    r4 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d5ae0;
    if (!0) goto label_0x2d5ae4;

label_0x2d5ae0: ;
    r5 = DYCallSDK(objc_end_catch);
    r6 = __Unwind_Resume(r4);
    r7 = DYCallSDK(objc_terminate, r6);
    r8 = DYCallSDK(objc_begin_catch, r7);
    goto label_0x2d5aac;

label_0x2d5ae4: ;
    return (DYVal)DYVal();
}

// [0x2d5af8..0x2d5bac]
DYVal hook_or_fn_0x2d5af8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v8;
    r1 = hook_or_fn_0x2d5bac(arg1, arg1, arg2, arg3);
    r2 = (v8[0x8][0x18])(arg1, arg1, arg2, arg3);

label_0x2d5b58: ;
    r3 = hook_or_fn_0x2d5cc0(r1);
    if (0) goto label_0x2d5b7c;
    return r2;

label_0x2d5b7c: ;
    r4 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d5b94;
    if (!0) goto label_0x2d5b98;

label_0x2d5b94: ;
    r5 = DYCallSDK(objc_end_catch);
    r6 = __Unwind_Resume(r4);
    r7 = DYCallSDK(objc_terminate, r6);
    r8 = DYCallSDK(objc_begin_catch, r7);
    goto label_0x2d5b58;

label_0x2d5b98: ;
    return (DYVal)DYVal();
}

// [0x2d5bac..0x2d5cc0] // Keys: DY778.liveGuest.audienceContext | Refs: NSNumber, NSThread
DYVal hook_or_fn_0x2d5bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v2;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r2 = DYMsg(r1, @selector(threadDictionary));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"DY778.liveGuest.audienceContext");
    r4 = hook_or_fn_0x190d78(arg0, @"room", @"DY778.liveGuest.audienceContext", arg3);
    r5 = hook_or_fn_0x190d78(r4, @"roomID", @"DY778.liveGuest.audienceContext", arg3);
    r6 = hook_or_fn_0x191d50(r5, @"roomID", @"DY778.liveGuest.audienceContext", arg3);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x2d5c7c;
    r8 = hook_or_fn_0x2db9dc(r6, @"roomID", @"DY778.liveGuest.audienceContext", arg3);
    if (!r8) goto label_0x2d5c7c;
    r9 = hook_or_fn_0x2dad14(r6, @"roomID", @"DY778.liveGuest.audienceContext", arg3);
    goto label_0x2d5c80;

label_0x2d5c7c: ;

label_0x2d5c80: ;
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    r11 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), r10, @"DY778.liveGuest.audienceContext");
    return r3;
}

#pragma mark - @implementation DY778LiveFloatingButton

@implementation DY778LiveFloatingButton

// [0x2d2e9c..0x2d3270]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    r1 = DYMsg(self, @selector(positionKey));
    r2 = DYMsg(self, @selector(symbol));
    r3 = DYMsg(r2, @selector(image));
    r4 = DYMsg(self, @selector(busy));
    if (!(r4 & 1)) goto label_0x2d2efc;
    goto label_0x2d2f24;

label_0x2d2efc: ;
    r5 = DYMsg(self, @selector(detail));
    r6 = DYMsg(r5, @selector(text));
    if (!self) goto label_0x2d3000;
    r7 = DYMsg(@{@"liveAnalysis.entryPosition": @"liveAnalysis.entryOpacity", @"liveEntries.collectionPosition": @"liveEntries.opacity", @"liveTools.identityPosition": @"liveTools.identityOpacity", @"liveTools.schedulerPosition": @"liveTools.schedulerOpacity", @"lucky.entry": @"lucky.entryOpacity", @"redEnvelope.entryPosition": @"redEnvelope.entryOpacity", @"superLucky.entryPosition": @"superLucky.entryOpacity"}, @selector(objectForKeyedSubscript:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    if (!r7) goto label_0x2d3000;
    r8 = hook_or_fn_0x2d28ac(self, ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    r9 = DYMsg(r8, @selector(identifier));
    r10 = DYMsg(r9, @selector(isEqualToString:), r1);
    if ((r10 & 1)) goto label_0x2d2ffc;
    r11 = DYMsg(r8, @selector(cancel));
    r12 = DYMsg(r8, @selector(setTouching:), 0);
    r13 = DYMsg(r8, @selector(setInteracting:), 0);
    r14 = DYMsg(g_data_0x88e7b8, @selector(objectForKeyedSubscript:), r1);
    if (r14) goto label_0x2d2fe4;
    r15 = DYMsg(objc_getClass("DY778LiveEntryDockMemory"), @selector(new));
    r16 = DYMsg(g_data_0x88e7b8, @selector(setObject:forKeyedSubscript:), r15, r1);
    r17 = DYMsg(r8, @selector(setIdentifier:), r1);
    r18 = DYMsg(r8, @selector(setMemory:), r15);
    if (!r1) goto label_0x2d31e4;
    r19 = DYMsg(@{@"liveAnalysis.entryPosition": @"直播数据", @"liveInfo.duration": @"开播时长", @"liveTools.cardIdentity": @"卡片身份", @"liveTools.identityPosition": @"直播身份", @"liveTools.schedulerPosition": @"定时弹幕", @"lucky.entry": @"福袋助手", @"redEnvelope.entryPosition": @"红包助手", @"superLucky.entryPosition": @"超级福袋"}, @selector(objectForKeyedSubscript:), r1);
    if (!r19) goto label_0x2d31e4;
    r20 = DYMsg(r1, @selector(isEqualToString:), @"liveTools.identityPosition");
    if (!r20) goto label_0x2d309c;
    r21 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity", @"liveTools.identityPosition", r1);
    r22 = DYMsg(r6, @selector(length));
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");

label_0x2d309c: ;
    r24 = DYCallSDK(objc_getAssociatedObject, self, 0x88be6f);
    if (r24) goto label_0x2d30f0;
    r25 = DYMsg(objc_getClass("DY778LiveEntryRecord"), @selector(new));
    r26 = DYMsg(r25, @selector(setControl:), self);
    r27 = DYMsg(r25, @selector(setIdentifier:), r1);
    r28 = DYMsg(r25, @selector(setTitle:), r19);
    r29 = DYCallSDK(objc_setAssociatedObject, self, 0x88be6f, r25, 1);

label_0x2d30f0: ;
    r30 = DYMsg(r25, @selector(requestedHidden));
    if (hidden == r30) goto label_0x2d3114;
    goto label_0x2d3164;

label_0x2d3114: ;
    r31 = DYMsg(r25, @selector(icon));
    if (r31 == r3) goto label_0x2d3138;
    goto label_0x2d3160;

label_0x2d3138: ;
    r32 = DYMsg(r25, @selector(detail));
    r33 = DYMsg(r32, @selector(isEqualToString:), ((r23 == 0) ? DYVal(@"" ) : DYVal(r23)));

label_0x2d3164: ;
    r34 = DYMsg(r25, @selector(setRequestedHidden:), hidden);
    r35 = DYMsg(r25, @selector(setIcon:), r3);
    r36 = DYMsg(r25, @selector(setDetail:), ((r23 == 0) ? DYVal(@"" ) : DYVal(r23)));
    r37 = DYMsg(self, @selector(superview));
    r38 = DYCallSDK(objc_getAssociatedObject, r37, 0x88be70, ((r23 == 0) ? DYVal(@"" ) : DYVal(r23)));
    if (!1) goto label_0x2d31bc;
    r39 = DYMsg(r38, @selector(queueRefresh));

label_0x2d31bc: ;
    if (!(hidden & 1)) goto label_0x2d31cc;
    goto label_0x2d31d4;
    r40 = hook_or_fn_0x190cc4(@"liveEntries.collect");

label_0x2d31d4: ;
    if ((r4 & 1)) goto label_0x2d3200;
    r41 = DYMsg(self, @selector(isHidden));
    if (r40 == r41) goto label_0x2d3268;
    r42 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveFloatingButton")), @selector(setHidden:), r40);
    r43 = DYMsg(self, @selector(symbol));
    r44 = DYCallSDK(objc_getAssociatedObject, r43, 0x88be6e, r40);
    r45 = DYMsg(r44, @selector(refreshPlayback));
    r46 = hook_or_fn_0x2d2b90(self, 0x88be6e, r40);

label_0x2d3268: ;
    return;

label_0x2d2f24: ;
label_0x2d2fe4: ;
label_0x2d2ffc: ;
label_0x2d3000: ;
label_0x2d3160: ;
label_0x2d31cc: ;
label_0x2d31e4: ;
label_0x2d3200: ;
    return;
}

// [0x2d3270..0x2d32a8]
- (void)didMoveToSuperview {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveFloatingButton")), @selector(didMoveToSuperview));
    r2 = hook_or_fn_0x2cf7d0(self, @selector(didMoveToSuperview));
    return;
}

// [0x2d32a8..0x2d3610]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x0, local_0x50, local_0x68;
    DYVal stack_chk_guard, v3, v8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveFloatingButton")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x2d35e8;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), frame, v3);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 22);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r8 = DYMsg(r1, @selector(layer));
    r9 = DYMsg(r8, @selector(setBorderWidth:), 1);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), v3);
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(r1, @selector(layer));
    r13 = DYMsg(r12, @selector(setBorderColor:), r11);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(r1, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowColor:), r15);
    r18 = DYMsg(r1, @selector(layer));
    r19 = DYMsg(r18, @selector(setShadowOpacity:), r15);
    r20 = DYMsg(r1, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowRadius:), r15);
    r22 = DYMsg(r1, @selector(layer));
    r23 = DYMsg(r22, @selector(setShadowOffset:), r15);
    ((DY778LiveFloatingButton *)(id)DYVal(r1))->_overlayRole = -1;
    r24 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DY778LiveFloatingButton *)(id)DYVal(r1))->_symbol = r24;
    r25 = DYMsg(((DY778LiveFloatingButton *)(id)DYVal(r1))->_symbol, @selector(setContentMode:), 1);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r27 = DYMsg(((DY778LiveFloatingButton *)(id)DYVal(r1))->_symbol, @selector(setTintColor:), r26);
    r28 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778LiveFloatingButton *)(id)DYVal(r1))->_detail = r28;
    r29 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r26, v3);
    r30 = DYMsg(((DY778LiveFloatingButton *)(id)DYVal(r1))->_detail, @selector(setFont:), r29);
    r31 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r32 = DYMsg(((DY778LiveFloatingButton *)(id)DYVal(r1))->_detail, @selector(setTextColor:), r31);
    r33 = DYMsg(((DY778LiveFloatingButton *)(id)DYVal(r1))->_detail, @selector(setTextAlignment:), 1);
    r34 = DYMsg(((DY778LiveFloatingButton *)(id)DYVal(r1))->_detail, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r35 = DYMsg(((DY778LiveFloatingButton *)(id)DYVal(r1))->_detail, @selector(setMinimumScaleFactor:), 1);
    r36 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 100);
    ((DY778LiveFloatingButton *)(id)DYVal(r1))->_spinner = r36;
    r37 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r38 = DYMsg(((DY778LiveFloatingButton *)(id)DYVal(r1))->_spinner, @selector(setColor:), r37);
    r39 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 3);
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (!r40) goto label_0x2d35a4;

label_0x2d3570: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2d3580;
    r41 = DYCallSDK(objc_enumerationMutation, r39);
    r42 = DYMsg((*DYVal(v8))[0], @selector(setUserInteractionEnabled:), 0);
    r43 = DYMsg(r1, @selector(addSubview:), (*DYVal(v8))[0]);
    if ((0 + 1) < r40) goto label_0x2d3574;
    r44 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (r44) goto label_0x2d3570;
    r45 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(pan:));
    r46 = DYMsg(r1, @selector(setDragGesture:), r45);
    r47 = DYMsg(r45, @selector(setMaximumNumberOfTouches:), 1);
    r48 = DYMsg(r45, @selector(setCancelsTouchesInView:), 1);
    r49 = DYMsg(r1, @selector(addGestureRecognizer:), r45);
    r50 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);
    r51 = DYMsg(r1, @selector(setAccessibilityTraits:), DYVal(UIAccessibilityTraitButton));
    if (stack_chk_guard != UIAccessibilityTraitButton) goto label_0x2d360c;
    return r1;

label_0x2d360c: ;

label_0x2d3574: ;
label_0x2d3580: ;
label_0x2d35a4: ;
label_0x2d35e8: ;
    return (id)DYVal();
}

// [0x2d3610..0x2d3714]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveFloatingButton")), @selector(didMoveToWindow));
    r2 = hook_or_fn_0x2d2b90(self, @selector(didMoveToWindow));
    r3 = DYMsg(self, @selector(superview));
    if (!r3) goto label_0x2d3700;
    r4 = DYMsg(r3, @selector(gestureRecognizers));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r5) goto label_0x2d36e0;

label_0x2d367c: ;
    if ((*DYVal(v8)) == g_data_0x85e000) goto label_0x2d368c;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r7);
    if (!(r8 & 1)) goto label_0x2d36cc;
    r9 = DYMsg((*DYVal(v8))[0], @selector(minimumNumberOfTouches));
    if (r9 != 1) goto label_0x2d36cc;
    r10 = DYMsg(self, @selector(dragGesture));
    r11 = DYMsg((*DYVal(v8))[0], @selector(requireGestureRecognizerToFail:), r10);
    if ((0 + 1) < r5) goto label_0x2d3680;
    r12 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r12) goto label_0x2d367c;
    r13 = DYMsg(r3, @selector(superview));
    if (r13) goto label_0x2d365c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2d3710;
    return;

label_0x2d3710: ;

label_0x2d365c: ;
label_0x2d3680: ;
label_0x2d368c: ;
label_0x2d36cc: ;
label_0x2d36e0: ;
label_0x2d3700: ;
    return;
}

// [0x2d3714..0x2d37c4]
- (id)orientationKey {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(positionKey));
    r2 = DYMsg(self, @selector(superview));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(self, @selector(superview));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    return r6;
}

// [0x2d37c4..0x2d3820]
- (CGRect)availableRect {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(superview));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYMsg(self, @selector(superview));
    r4 = DYMsg(r3, @selector(safeAreaInsets));
    r5 = DYCallSDK(CGRectInset, r4);
    return CGRectMake((d0 + d2), (d1 + d3), d2, (d11 - (d0 + d2)));
}

// [0x2d3820..0x2d3df8]
- (void)fitInParent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal v10, v11, v30, v8, v9;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0, d6 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x2cf7d0(self, v30);
    r2 = DYMsg(self, @selector(setNeedsLayout));
    r3 = DYMsg(self, @selector(superview));
    r4 = hook_or_fn_0x2e3630(r3, v30);
    if (!r4) goto label_0x2d3864;
    r5 = DYMsg(self, @selector(setHidden:), 1);

label_0x2d3864: ;
    r6 = DYMsg(self, @selector(superview));
    if (!r6) goto label_0x2d3888;
    r7 = DYMsg(self, @selector(dragging));
    if (!(r7 & 1)) goto label_0x2d3890;

label_0x2d3888: ;
    return;

label_0x2d3890: ;
    r8 = hook_or_fn_0x190cc4(@"liveEntries.collect");
    if (!r8) goto label_0x2d38c8;
    r9 = DYMsg(self, @selector(positionKey));
    r10 = DYMsg(r9, @selector(isEqualToString:), @"liveEntries.collectionPosition");
    if (!(r10 & 1)) goto label_0x2d39e0;

label_0x2d38c8: ;
    r11 = DYMsg(self, @selector(positionKey));
    r12 = hook_or_fn_0x2cd8c8(r11);
    r13 = DYMsg(self, @selector(availableRect));
    if (d2 <= d9) goto label_0x2d3924;
    DYMsg(self, @selector(setHidden:), 1);
    return;

label_0x2d3924: ;
    r14 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r15 = DYMsg(self, @selector(orientationKey));
    r16 = DYMsg(r14, @selector(objectForKey:), r15);
    r17 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, r15);
    if (!(r18 & 1)) goto label_0x2d39d8;
    r19 = DYMsg(r16, @selector(count));
    if (r19 != 2) goto label_0x2d39d8;
    r20 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, 0);
    if (!(r22 & 1)) goto label_0x2d3a04;
    r23 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 1);
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24, 1);
    goto label_0x2d3a08;

label_0x2d39d8: ;
    goto label_0x2d3a0c;
    DYMsg(self, @selector(setFrame:), CGRectMake(10, 10, 44, d3));
    return;

label_0x2d3a04: ;

label_0x2d3a0c: ;
    r26 = DYMsg(self, @selector(defaultPosition));
    r27 = DYMsg(self, @selector(defaultPosition));
    if (!(0 & 1)) goto label_0x2d3a5c;
    r28 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);
    r29 = DYMsg(r28, @selector(doubleValue));
    r30 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 1);
    r31 = DYMsg(r30, @selector(doubleValue));
    goto label_0x2d3a60;

label_0x2d3a5c: ;

label_0x2d3a60: ;
    if (v9 > 9218868437227405311) goto label_0x2d3a7c;
    if (!(v8 > 9218868437227405311)) goto label_0x2d3a94;

label_0x2d3a7c: ;
    r32 = DYMsg(self, @selector(defaultPosition));
    r33 = DYMsg(self, @selector(defaultPosition));

label_0x2d3a94: ;
    r34 = DYMsg(self, @selector(overlayRole));
    if (r34 != -1) goto label_0x2d3b3c;
    r35 = DYMsg(self, @selector(positionKey));
    r36 = DYMsg(r35, @selector(isEqualToString:), @"liveTools.identityPosition");
    if (!(r36 & 1)) goto label_0x2d3b10;
    goto label_0x2d3b3c;

label_0x2d3b10: ;
    r37 = DYMsg(self, @selector(positionKey));
    r38 = DYMsg(r37, @selector(isEqualToString:), @"redEnvelope.entryPosition");
    if (!r38) goto label_0x2d3cb0;

label_0x2d3b3c: ;
    r39 = DYMsg(self, @selector(superview));
    if (!r39) goto label_0x2d3c98;
    r40 = DYMsg(r39, @selector(bounds));
    r41 = DYMsg(r39, @selector(safeAreaInsets));
    r42 = hook_or_fn_0x2e3018(r41);
    if (d9 == inf) goto label_0x2d3ca4;
    if (d9 > inf) goto label_0x2d3ca4;
    if (2 > 4) goto label_0x2d3ca4;
    if (((v8 > 9218868437227405311) & 1)) goto label_0x2d3ca4;
    if (((v9 > 9218868437227405311) & 1)) goto label_0x2d3ca4;
    if (((v10 > 9218868437227405311) & 1)) goto label_0x2d3ca4;
    if (((v11 > 9218868437227405311) & 1)) goto label_0x2d3ca4;
    if (d9 > 48) goto label_0x2d3ca4;
    if (d9 > 106) goto label_0x2d3ca4;
    if (d9 > 0.0) goto label_0x2d3ca4;
    if (2 != 3) goto label_0x2d3d50;
    if (d3 <= 260) goto label_0x2d3d50;
    goto label_0x2d3d98;
    if (!(0 & 1)) goto label_0x2d3ce8;

label_0x2d3cb0: ;
    goto label_0x2d3d00;
    r43 = DYCallSDK(CGRectIsEmpty);
    if (r43) goto label_0x2d3d2c;
    r44 = hook_or_fn_0x2cf8f0(r43);
    r45 = hook_or_fn_0x2e2ca8(self);
    r46 = DYCallSDK(CGRectIsEmpty, r45);
    if (!r46) goto label_0x2d3d34;
    r47 = DYMsg(self, @selector(setHidden:), 1);
    goto label_0x2d3d44;

label_0x2d3d34: ;
    r48 = hook_or_fn_0x2d2bc0(self, 0);

label_0x2d3d44: ;
    return;

label_0x2d3d50: ;
    if (2 != 4) goto label_0x2d3d94;
    goto label_0x2d3d98;

label_0x2d3d94: ;

label_0x2d3d98: ;
    if (((((d0 + d2) + -10) - d9) - d6) > (d0 + 10)) goto label_0x2d3ca4;
    goto label_0x2d3ca4;

label_0x2d39e0: ;
label_0x2d3a08: ;
label_0x2d3c98: ;
label_0x2d3ca4: ;
label_0x2d3ce8: ;
label_0x2d3d00: ;
label_0x2d3d2c: ;
    return;
}

// [0x2d3df8..0x2d4070]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v3;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveFloatingButton")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(positionKey));
    r3 = hook_or_fn_0x2ccf0c(self, r2);
    r4 = DYMsg(self, @selector(positionKey));
    r5 = hook_or_fn_0x2cd4ac(r4, r2);
    r6 = DYMsg(self, @selector(positionKey));
    r7 = hook_or_fn_0x2cd7ac(r6, r2);
    r8 = DYMsg(self, @selector(detail));
    r9 = DYMsg(r8, @selector(text));
    r10 = DYMsg(r9, @selector(length));
    r11 = DYMsg(self, @selector(positionKey));
    r12 = hook_or_fn_0x2cd8c8(r11, r2);
    r13 = DYMsg(self, @selector(bounds));
    r14 = DYMsg(self, @selector(bounds));
    r15 = DYMsg(self, @selector(symbol));
    r16 = DYMsg(self, @selector(busy));
    r17 = hook_or_fn_0x2cd978(r15, r5, r16);
    r18 = DYMsg(self, @selector(detail));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(2, ((20 * d8) * 0.5), d2, 12));
    if (!r7) goto label_0x2d3f9c;
    goto label_0x2d3fa4;
    r20 = DYMsg(self, @selector(busy));

label_0x2d3fa4: ;
    r21 = DYMsg(self, @selector(detail));
    r22 = DYMsg(r21, @selector(setHidden:), r20);
    r23 = DYMsg(self, @selector(spinner));
    r24 = DYMsg(r23, @selector(setCenter:), r20);
    r25 = DYMsg(self, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerRadius:), d0);
    r27 = DYMsg(self, @selector(bounds));
    r28 = DYMsg(self, @selector(layer));
    r29 = DYMsg(r28, @selector(cornerRadius));
    r30 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), r20, v3);
    r31 = DYMsg(r30, @selector(CGPath));
    r32 = DYMsg(self, @selector(layer));
    r33 = DYMsg(r32, @selector(setShadowPath:), r31);
    return;

label_0x2d3f9c: ;
    return;
}

// [0x2d4070..0x2d40c0]
- (void)setBusy:(BOOL)busy {
    DYVal r1, r2, r3;
    DYVal v0;
    self->_busy = busy;
    r1 = DYMsg(self, @selector(spinner));
    if (!(busy & 1)) goto label_0x2d40ac;
    r2 = DYMsg(r1, @selector(startAnimating));
    goto label_0x2d40b0;

label_0x2d40ac: ;
    r3 = DYMsg(v0, @selector(stopAnimating));
    DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x2d40b0: ;
    return;
}

// [0x2d40c0..0x2d4368]
- (void)pan:(id)pan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x18;
    DYVal stack_chk_guard, v3;
    double d1 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(superview));
    if (!r1) goto label_0x2d434c;
    r2 = DYMsg(pan, @selector(state));
    if (r2 != 1) goto label_0x2d4124;
    r3 = DYMsg(self, @selector(setDragging:), 1);
    r4 = hook_or_fn_0x2d2d44(self, 1, 1);
    r5 = DYMsg(pan, @selector(translationInView:), r1);
    r6 = DYMsg(self, @selector(availableRect));
    r7 = DYMsg(self, @selector(frame));
    r8 = DYCallSDK(CGRectOffset, r7, 1, r1);
    r9 = DYCallSDK(CGRectGetMinX, r8, 1, r1);
    r10 = DYCallSDK(CGRectGetMaxX, r9, 1, r1);
    r11 = DYCallSDK(CGRectGetMinY, r10, 1, r1);
    r12 = DYCallSDK(CGRectGetMaxY, r11, 1, r1);
    r13 = DYMsg(self, @selector(setFrame:), CGRectMake(((pan - d13) - d1), d1, d2, d3));
    r14 = DYMsg(pan, @selector(setTranslation:inView:), r1, v3);
    r15 = DYMsg(pan, @selector(state));
    if (r15 == 3) goto label_0x2d4214;
    r16 = DYMsg(pan, @selector(state));
    if (r16 == 4) goto label_0x2d4214;
    r17 = DYMsg(pan, @selector(state));
    if (r17 != 5) goto label_0x2d434c;
    r18 = DYMsg(self, @selector(setDragging:), 0);
    r19 = hook_or_fn_0x2d2d44(self, 0, 0);
    r20 = hook_or_fn_0x2cf8f0(r19, 0, 0);
    r21 = hook_or_fn_0x2e2ca8(self, 0, 0);
    r22 = DYCallSDK(CGRectIsEmpty, r21, 0, 0);
    if (!r22) goto label_0x2d426c;
    r23 = DYMsg(self, @selector(setHidden:), 1);
    goto label_0x2d434c;
    r24 = hook_or_fn_0x2d2bc0(self, 1, 1);
    r25 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d12 - d8));
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d12 - d8));
    r28 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 2);
    r29 = DYMsg(self, @selector(orientationKey));
    r30 = DYMsg(r25, @selector(setObject:forKey:), r28, r29);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2d4364;
    return;

label_0x2d4364: ;

label_0x2d4124: ;
label_0x2d4214: ;
label_0x2d426c: ;
label_0x2d434c: ;
    return;
}

// [0x2d4368..0x2d4374]
- (id)positionKey {
    return self->_positionKey;
}

// [0x2d4374..0x2d4380]
- (void)setPositionKey:(id)positionKey {
    self->_positionKey = positionKey;
    return;
}

// [0x2d4380..0x2d438c]
- (CGPoint)defaultPosition {
    return self->_defaultPosition;
}

// [0x2d438c..0x2d4398]
- (void)setDefaultPosition:(CGPoint)defaultPosition {
    self->_defaultPosition = defaultPosition;
    return;
}

// [0x2d4398..0x2d43a4]
- (NSInteger)overlayRole {
    return self->_overlayRole;
}

// [0x2d43a4..0x2d43b0]
- (void)setOverlayRole:(NSInteger)overlayRole {
    self->_overlayRole = overlayRole;
    return;
}

// [0x2d43b0..0x2d43bc]
- (id)symbol {
    return self->_symbol;
}

// [0x2d43bc..0x2d43e8]
- (void)setSymbol:(id)symbol {
    self->_symbol = symbol;
    return;
}

// [0x2d43e8..0x2d43f4]
- (id)detail {
    return self->_detail;
}

// [0x2d43f4..0x2d4420]
- (void)setDetail:(id)detail {
    self->_detail = detail;
    return;
}

// [0x2d4420..0x2d442c]
- (BOOL)busy {
    return self->_busy;
}

// [0x2d442c..0x2d4438]
- (id)spinner {
    return self->_spinner;
}

// [0x2d4438..0x2d4464]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x2d4464..0x2d4470]
- (BOOL)dragging {
    return self->_dragging;
}

// [0x2d4470..0x2d447c]
- (void)setDragging:(BOOL)dragging {
    self->_dragging = dragging;
    return;
}

// [0x2d447c..0x2d4488]
- (id)dragGesture {
    return self->_dragGesture;
}

// [0x2d4488..0x2d44b4]
- (void)setDragGesture:(id)dragGesture {
    self->_dragGesture = dragGesture;
    return;
}


@end
