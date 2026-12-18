// ============================================================================
//  DY778RedEnvelopeHistoryController.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778RedEnvelopeHistoryController : UITableViewController
//  Layout    : Binary Class @ 0x886948 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 14 methods, 62 helper/hook funcs
//  Class Refs: AnnieLiveBizRouter, BDXPopupViewController, DAITheme, DY778RECoordinator, HTSLiveLuckyBoxMessage, IESLiveAioLinkRouterImpl, IESLiveInternalRouterImpl, IESLiveLuckyBoxServiceManager (+25 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x33391c..0x333940]
DYVal hook_or_fn_0x33391c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(new));
    g_data_0x88ebb0 = r1;
    return g_data_0x88ebb0;
}

// [0x334994..0x334af4] // Refs: DY778RECoordinator, NSUserDefaults
DYVal hook_or_fn_0x334994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = hook_or_fn_0x191df0(arg0, v30, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(isEqual:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    if (!(r2 & 1)) goto label_0x334ad0;
    r3 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(records));
    r5 = DYMsg(r4, @selector(indexesOfObjectsPassingTest:), &local_0x28);
    r6 = DYMsg(r5, @selector(enumerateIndexesUsingBlock:), &local_0x0);
    r7 = DYMsg(r3, @selector(records));
    r8 = DYMsg(r7, @selector(removeObjectsAtIndexes:), r5);
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r3, @selector(records));
    r11 = DYMsg(r9, @selector(setObject:forKey:), r10, @"redEnvelope.records");
    r12 = DYMsg(*(arg0 + 0x28), @selector(reload));
    goto label_0x334ad8;
    r13 = DYMsg(*(*(arg0 + 0x28) + 0x28), @selector(reload));

label_0x334ad8: ;
    return *(*(arg0 + 0x28) + 0x28);

label_0x334ad0: ;
    return (DYVal)DYVal();
}

// [0x334af4..0x334b30]
DYVal hook_or_fn_0x334af4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"account");
    r2 = DYMsg(r1, @selector(isEqual:), arg0[0x20]);
    return r2;
}

// [0x334b30..0x334c1c] // Refs: NSString
DYVal hook_or_fn_0x334b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0[0x20], @selector(records));
    r2 = DYMsg(r1, @selector(objectAtIndexedSubscript:), arg1);
    r3 = DYMsg(arg0[0x20], @selector(recordObservations));
    r4 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"account");
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"room");
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"box");
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%@/%@");
    r8 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r2, r7);
    return r2;
}

// [0x334c1c..0x334c7c] // GlobalBlock struct @ 0x7479f8
DYVal __global_block_invoke_0x334c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"updated");
    r2 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"updated");
    r3 = DYMsg(r1, @selector(compare:), r2);
    return r3;
}

// [0x334c7c..0x3353dc] // GlobalBlock struct @ 0x747a18 | Refs: AnnieLiveBizRouter, BDXPopupViewController, DY778RECoordinator, IESLiveAioLinkRouterImpl
DYVal __global_block_invoke_0x334c7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal v10, w8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x334e70;
    r2 = DYCallSDK(object_getClass, DYCallSDK(NSClassFromString, @"BDXPopupViewController"), arg1, arg2, arg3);
    r3 = hook_or_fn_0x33c3c0(r2, @"openWithConfiguration:context:completion:", "@", "@@@");
    r4 = hook_or_fn_0x33c3c0(r2, @"createWithConfiguration:context:url:completion:", "@", "@@@@");
    r5 = hook_or_fn_0x33c3c0(r2, @"showContainerWithContext:config:vc:completion:", "v", "@@@@");
    r6 = hook_or_fn_0x33c3c0(DYCallSDK(NSClassFromString, @"BDXPopupViewController"), @"showContainerVc", "v", "");
    r7 = hook_or_fn_0x33c3c0(DYCallSDK(NSClassFromString, @"BDXPopupViewController"), @"dismissWithAnimated:completion:", "v", "B@");
    r8 = hook_or_fn_0x33c3c0(DYCallSDK(NSClassFromString, @"AnnieLiveBizRouter"), @"makeTransitionForSchema:controller:fromVC:context:completion:error:", "v", "@@@@@^");
    r9 = hook_or_fn_0x33c3c0(DYCallSDK(NSClassFromString, @"IESLiveAioLinkRouterImpl"), @"openHybridDialog:", "@", "@");
    r10 = hook_or_fn_0x33c3c0(DYCallSDK(NSClassFromString, @"IESLiveSchemeRedirectManager"), @"resolveRedirectSchemeWith:completion:", "v", "@@");
    r11 = hook_or_fn_0x33c3c0(DYCallSDK(NSClassFromString, @"IESLiveLuckyBoxServiceManager"), @"openGrabLuckyBoxView", "v", "");
    if (!g_data_0x88ed00) goto label_0x334e48;
    if (!g_data_0x88ed08) goto label_0x334e48;
    if (!g_data_0x88ed10) goto label_0x334e48;
    if (!g_data_0x88ed18) goto label_0x334e48;
    if (!g_data_0x88ecf8) goto label_0x334e48;

label_0x334e48: ;
    g_data_0x88be99 = w8;
    g_data_0x88be9c = (v10 != 0);

label_0x334e70: ;
    if (g_data_0x88ebd0) goto label_0x334ed0;
    r12 = DYCallSDK(NSSelectorFromString, @"dispatchTouchEvent:");
    r13 = hook_or_fn_0x32e4fc(DYCallSDK(NSClassFromString, @"LynxEventEmitter"), r12, "Bc", "@");
    if (!r13) goto label_0x334ec0;
    r14 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"LynxEventEmitter"), r12, &hook_or_fn_0x3353dc, 0x88ebd0);
    goto label_0x334ec4;

label_0x334ec0: ;

label_0x334ec4: ;
    r15 = hook_or_fn_0x19213c(@"红包 / 手动点击观察");

label_0x334ed0: ;
    if (g_data_0x88ebd8 != -1) goto label_0x3353c4;

label_0x334ee0: ;
    r16 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeLynxBaseView", @"onTapped", "", &hook_or_fn_0x33546c);
    r17 = hook_or_fn_0x33557c(@"IESLiveLuckyBoxServiceManager", @"createLuckyBoxShortTouchItem:aniViewData:isShowEntranceAnimation:", "@@B", &hook_or_fn_0x335614);
    r18 = hook_or_fn_0x33557c(@"IESLiveLuckyBoxServiceManager", @"shortTouchIsReady", "", &hook_or_fn_0x335678);
    r19 = hook_or_fn_0x33557c(@"IESLiveLuckyBoxServiceManager", @"messageReceived:", "@", &hook_or_fn_0x3356c8);
    r20 = hook_or_fn_0x33557c(@"IESLiveLuckyBoxServiceManager", @"openGrabLuckyBoxView", "", &hook_or_fn_0x335734);
    r21 = hook_or_fn_0x33557c(@"IESLiveLuckyBoxServiceManager", @"removeLuckyBoxShortTouchItem", "", &hook_or_fn_0x3357c4);
    r22 = hook_or_fn_0x33557c(@"IESLiveLuckyBoxServiceManager", @"bindService", "", &hook_or_fn_0x335844);
    r23 = hook_or_fn_0x33557c(@"IESLiveLuckyBoxServiceManager", @"setRoomModel:", "@", &hook_or_fn_0x335898);
    r24 = hook_or_fn_0x33557c(@"IESLiveLuckyBoxServiceManager", @"subscribeBackend", "", &hook_or_fn_0x3358e4);
    r25 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeBackendServiceImpl", @"requestRedEnvelopeBackEndData:", "@", &hook_or_fn_0x33596c);
    r26 = hook_or_fn_0x33557c(@"IESLiveAudienceViewController", @"viewDidLayoutSubviews", "", &hook_or_fn_0x335b00);
    r27 = hook_or_fn_0x33557c(@"HTSRedEnvelopeStore", @"componentMount", "", &hook_or_fn_0x335b94);
    r28 = hook_or_fn_0x33557c(@"HTSRedEnvelopeStore", @"didUpdateRoom:", "@", &hook_or_fn_0x335c14);
    r29 = hook_or_fn_0x33557c(@"HTSRedEnvelopeStore", @"setRedEnvelopeQueue:", "@", &hook_or_fn_0x335c60);
    r30 = hook_or_fn_0x33557c(@"HTSRedEnvelopeStore", @"fetchAllRedEnvelopesInRoom", "", &hook_or_fn_0x335cac);
    r31 = hook_or_fn_0x33557c(@"HTSRedEnvelopeStore", @"setResultArray:", "@", &hook_or_fn_0x335d40);
    if (g_data_0x88ec60) goto label_0x335118;
    r32 = DYCallSDK(NSSelectorFromString, @"getLynxRedenvelopViwParms:isShowResult:", @"setResultArray:", "@", &hook_or_fn_0x335d40);
    r33 = hook_or_fn_0x32e4fc(DYCallSDK(NSClassFromString, @"IESLiveRedEnvelopeFragment"), r32, "@", "@B");
    if (!r33) goto label_0x335108;
    r34 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveRedEnvelopeFragment"), r32, &hook_or_fn_0x335d8c, 0x88ec60);
    goto label_0x33510c;

label_0x335108: ;

label_0x33510c: ;
    r35 = hook_or_fn_0x19213c(@"红包 / Lynx分页列表");

label_0x335118: ;
    if (g_data_0x88ec68) goto label_0x335174;
    r36 = DYCallSDK(NSSelectorFromString, @"fetchAllRedEnvelopesWithRoomId:");
    r37 = hook_or_fn_0x32e4fc(DYCallSDK(NSClassFromString, @"IESLiveRevenuePlayRedEnvelopeAPIImpl"), r36, "@", "@");
    if (!r37) goto label_0x335164;
    r38 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveRevenuePlayRedEnvelopeAPIImpl"), r36, &hook_or_fn_0x335e9c, 0x88ec68);
    goto label_0x335168;

label_0x335164: ;

label_0x335168: ;
    r39 = hook_or_fn_0x19213c(@"红包 / 全量列表信号");

label_0x335174: ;
    r40 = hook_or_fn_0x33557c(@"IESLiveAudienceViewController", @"viewDidAppear:", "B", &hook_or_fn_0x336098);
    r41 = hook_or_fn_0x33557c(@"IESLiveAudienceViewController", @"didEnterRoom:", "@", &hook_or_fn_0x3360f8);
    r42 = hook_or_fn_0x33557c(@"IESLiveAudienceViewController", @"didCloseRoom:closeType:", "@q", &hook_or_fn_0x336154);
    r43 = hook_or_fn_0x33557c(@"IESLiveAudienceViewController", @"onStartLeaveRoomAnimation", "", &hook_or_fn_0x3361b8);
    r44 = hook_or_fn_0x33557c(@"IESLiveAudienceViewController", @"roomWillResignActive:", "@", &hook_or_fn_0x336204);
    r45 = hook_or_fn_0x33557c(@"IESLiveAudienceViewController", @"roomDidBecomeActive:", "@", &hook_or_fn_0x336268);
    r46 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeFragment", @"setRoom:componentContext:trackContext:", "@@@", &hook_or_fn_0x3362c4);
    r47 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeFragment", @"remoteRoomDataReady:", "@", &hook_or_fn_0x336324);
    r48 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeFragment", @"componentMount", "", &hook_or_fn_0x336370);
    r49 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeFragment", @"componentBindService", "", &hook_or_fn_0x336408);
    r50 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeFragment", @"componentUnmount", "", &hook_or_fn_0x336458);
    r51 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeFragment", @"setStore:", "@", &hook_or_fn_0x3364ac);
    r52 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeFragment", @"showRedEnvelopeViewWith:", "@", &hook_or_fn_0x3364f8);
    r53 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeFragment", @"showRedEnvelopeView", "", &hook_or_fn_0x3365b0);
    r54 = hook_or_fn_0x33557c(@"IESLiveRedEnvelopeFragment", @"showLynxRedEnvelopeView:", "@", &hook_or_fn_0x336640);
    if (g_data_0x88ecd8) goto label_0x335384;
    r55 = DYCallSDK(NSSelectorFromString, @"openHybridWithScheme:eventParams:customGlobalProps:playCompleteWithStats:", @"showLynxRedEnvelopeView:", "@", &hook_or_fn_0x336640);
    r56 = hook_or_fn_0x32e4fc(DYCallSDK(NSClassFromString, @"IESLiveInternalRouterImpl"), r55, "@", "@@@@");
    if (!r56) goto label_0x335374;
    r57 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveInternalRouterImpl"), r55, &hook_or_fn_0x336734, 0x88ecd8);
    goto label_0x335378;

label_0x335374: ;

label_0x335378: ;
    r58 = hook_or_fn_0x19213c(@"红包 / 官方面板容器");
    r59 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r60 = DYMsg(r59, @selector(host));
    if (r60) goto label_0x3353b4;
    r61 = DYMsg(r59, @selector(discoverHost));
    r62 = DYMsg(r59, @selector(refresh));
    return r59;

label_0x3353c4: ;
    r63 = DYCallSDK(dispatch_once, 0x88ebd8, __global_block_0x336a90);
    goto label_0x334ee0;

label_0x335384: ;
label_0x3353b4: ;
    return (DYVal)DYVal();
}

// [0x3353dc..0x33546c] // Refs: DY778RECoordinator, NSThread
DYVal hook_or_fn_0x3353dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x335428;
    r2 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    if (!r2) goto label_0x33542c;
    r3 = hook_or_fn_0x190cc4(@"redEnvelope.enabled", arg1, arg2, arg3);
    if (!r3) goto label_0x33542c;
    r4 = DYMsg(r2, @selector(officialTouch:), arg2);
    goto label_0x33542c;

label_0x335428: ;

label_0x33542c: ;
    r5 = (g_data_0x88ebd0)(arg0, arg1, arg2);
    return r5;
    if (arg1 != 1) goto label_0x335468;
    r6 = DYCallSDK(objc_begin_catch, r5, arg1, arg2);
    r7 = DYCallSDK(objc_end_catch, r6, arg1, arg2);
    goto label_0x33542c;

label_0x335468: ;
    r8 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x33546c..0x33557c] // Refs: DY778RECoordinator, NSThread
DYVal hook_or_fn_0x33546c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(modernSource));
    if (!(r2 & 1)) goto label_0x3354b4;
    r3 = DYMsg(r1, @selector(manager));
    goto label_0x3354c4;

label_0x3354b4: ;
    r4 = DYMsg(r1, @selector(fragment));

label_0x3354c4: ;
    r5 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r5) goto label_0x335524;
    r6 = DYMsg(r1, @selector(callingOpen));
    if ((r6 & 1)) goto label_0x335524;
    r7 = hook_or_fn_0x336af8(v0, @"smallRedEnvelopeView");
    if (r7 == arg0) goto label_0x335500;
    goto label_0x335524;

label_0x335500: ;
    r8 = DYMsg(r1, @selector(nativeEntranceAttached));
    if (!(r8 & 1)) goto label_0x335524;
    r9 = DYMsg(r1, @selector(modernSource));
    if (!r9) goto label_0x335548;
    r10 = DYMsg(r1, @selector(modernOpenedManually:), v0);
    goto label_0x335550;

label_0x335524: ;
    r11 = (g_data_0x88ebe0)(arg0, arg1);
    return arg0;
    r12 = DYMsg(r1, @selector(manualOpen:), v0);
    r13 = hook_or_fn_0x33c168(&local_0x0, arg1, v0);
    goto label_0x335534;

label_0x335534: ;
label_0x335548: ;
label_0x335550: ;
    return (DYVal)DYVal();
}

// [0x33557c..0x335614] // Refs: NSString, arg0
DYVal hook_or_fn_0x33557c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v4;
    if ((*DYVal(v4))) goto label_0x335604;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x32e4fc(DYCallSDK(NSClassFromString, arg0), r1, "v", arg2);
    if (!r2) goto label_0x3355dc;
    r3 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, arg0), r1, arg3, v4);
    goto label_0x3355e0;

label_0x3355dc: ;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"红包 / %@.%@");
    r5 = hook_or_fn_0x19213c(r4, 0, @"红包 / %@.%@");
    return arg0;

label_0x3355e0: ;
label_0x335604: ;
    return (DYVal)DYVal();
}

// [0x335614..0x335678] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x335614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ebe8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(nativeBoxChanged:), arg0);
    return r2;
}

// [0x335678..0x3356c8] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x335678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ebf0)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(nativeBoxChanged:), arg0);
    return r2;
}

// [0x3356c8..0x335734] // Refs: DY778RECoordinator, HTSLiveLuckyBoxMessage
DYVal hook_or_fn_0x3356c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88ebf8)(arg0, arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"HTSLiveLuckyBoxMessage")) goto label_0x335724;
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, DYCallSDK(NSClassFromString, @"HTSLiveLuckyBoxMessage"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x335724;
    r3 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(nativeBoxChanged:), arg0);
    return arg0;

label_0x335724: ;
    return (DYVal)DYVal();
}

// [0x335734..0x3357c4] // Refs: DY778RECoordinator, NSThread
DYVal hook_or_fn_0x335734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(callingOpen));
    if ((r2 & 1)) goto label_0x3357a4;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r3 & 1)) goto label_0x3357a4;
    r4 = DYMsg(r1, @selector(modernOpenedManually:), arg0);
    r5 = hook_or_fn_0x33c168(&local_0x0, arg1, arg0, arg3);
    goto label_0x3357b4;

label_0x3357a4: ;
    r6 = (g_data_0x88ec00)(arg0, arg1);
    return arg0;

label_0x3357b4: ;
    return (DYVal)DYVal();
}

// [0x3357c4..0x335844] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x3357c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x336af8(arg0, @"smallRedEnvelopeView", arg2, arg3);
    return (g_data_0x88ec08)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x335838;
    r2 = hook_or_fn_0x336af8(arg0, @"smallRedEnvelopeView", arg2, arg3);
    if (r2) goto label_0x335838;
    r3 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(entranceRemoved:), arg0);

label_0x335838: ;
    return arg0;
}

// [0x335844..0x335898] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x335844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ec10)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(registerManager:reset:), arg0, 1);
    return r2;
}

// [0x335898..0x3358e4] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x335898(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88ec18)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerManager:reset:), arg0, 0);
    return r1;
}

// [0x3358e4..0x33596c] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x3358e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerManager:reset:), arg0, 0);
    return (g_data_0x88b720)(0x88b720, arg1, arg0, 0);
    g_data_0x88b720 = arg0;
    r3 = (g_data_0x88ec20)(arg0, arg1, arg0, 0);
    g_data_0x88b720 = g_data_0x88b720;
    return arg0;
    r4 = DYCallSDK(objc_begin_catch, arg0, arg1, arg0, 0);
    g_data_0x88b720 = g_data_0x88b720;
    r5 = DYCallSDK(objc_exception_rethrow, r4, arg1, arg0, 0);
    r6 = DYCallSDK(objc_end_catch, r5, arg1, arg0, 0);
    r7 = __Unwind_Resume(r5, arg1, arg0, 0);
    r8 = DYCallSDK(objc_terminate, r7, arg1, arg0, 0);
    return (DYVal)DYVal();
}

// [0x33596c..0x335b00]
DYVal hook_or_fn_0x33596c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x58, local_0x8;
    DYVal v0, v30;
    r1 = DYMsg(arg2, @selector(copy));
    return (g_data_0x88b720)(0x88b720, arg1, arg2, v30);
    if (!g_data_0x88b720) goto label_0x335ab0;
    *&local_0x58 = /* weak */ g_data_0x88b720;
    r2 = hook_or_fn_0x336af8(g_data_0x88b720, @"roomModel", arg2, v30);
    r3 = hook_or_fn_0x2f7764(r2, @"roomModel", arg2, v30);
    r4 = DYMsg(r3, @selector(copy));
    r5 = DYCallSDK(objc_getAssociatedObject, g_data_0x88b720, 0x88be90, arg2, v30);
    r6 = DYMsg(r5, @selector(copy));
    r7 = DYCallSDK(objc_getAssociatedObject, g_data_0x88b720, 0x88be94, arg2, v30);
    r8 = hook_or_fn_0x2dad14(r4, 0x88be94, arg2, v30);
    r9 = DYMsg(&local_0x8, @selector(copy));
    return (g_data_0x88ec28)(arg0, arg1, r9, v30);
    goto label_0x335ac0;

label_0x335ab0: ;
    r10 = (g_data_0x88ec28)(arg0, arg1, r1);
    return arg0;
    goto label_0x335adc;

label_0x335adc: ;
    goto label_0x335af8;
    goto label_0x335af4;
    goto label_0x335af4;
    goto label_0x335af4;

label_0x335af4: ;
    r11 = __Unwind_Resume(v0);

label_0x335ac0: ;
label_0x335af8: ;
    return (DYVal)DYVal();
}

// [0x335b00..0x335b94]
DYVal hook_or_fn_0x335b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    return (g_data_0x88ec30)(arg0, arg1, arg2, arg3);
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be97, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!(r2 & 1)) goto label_0x335b4c;
    goto label_0x335b84;

label_0x335b4c: ;
    r3 = hook_or_fn_0x32b7d8(arg0);
    if (!r3) goto label_0x335b88;
    r4 = hook_or_fn_0x32fd74(&local_0x8);

label_0x335b84: ;
    return arg0;

label_0x335b88: ;
    return (DYVal)DYVal();
}

// [0x335b94..0x335c14] // Refs: DY778RECoordinator, NSObject
DYVal hook_or_fn_0x335b94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSObject"), @selector(new));
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be8e, r1, 769);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be91, 0, 1);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be92, 0, 1);
    return (g_data_0x88ec38)(arg0, arg1, 0, 1);
    r5 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r6 = DYMsg(r5, @selector(registerStore:), arg0);
    return r5;
}

// [0x335c14..0x335c60] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x335c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88ec40)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerStore:), arg0);
    return r1;
}

// [0x335c60..0x335cac] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x335c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88ec48)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerStore:), arg0);
    return r1;
}

// [0x335cac..0x335d40] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x335cac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerStore:), arg0);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be92, kCFBooleanTrue, 1);
    return (g_data_0x88b738)(0x88b738, 0x88be92, kCFBooleanTrue, 1);
    g_data_0x88b738 = arg0;
    r4 = (g_data_0x88ec50)(arg0, arg1, kCFBooleanTrue, 1);
    g_data_0x88b738 = g_data_0x88b738;
    return arg0;
    r5 = DYCallSDK(objc_begin_catch, arg0, arg1, kCFBooleanTrue, 1);
    g_data_0x88b738 = g_data_0x88b738;
    r6 = DYCallSDK(objc_exception_rethrow, r5, arg1, kCFBooleanTrue, 1);
    r7 = DYCallSDK(objc_end_catch, r6, arg1, kCFBooleanTrue, 1);
    r8 = __Unwind_Resume(r6, arg1, kCFBooleanTrue, 1);
    r9 = DYCallSDK(objc_terminate, r8, arg1, kCFBooleanTrue, 1);
    return (DYVal)DYVal();
}

// [0x335d40..0x335d8c] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x335d40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88ec58)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerStore:), arg0);
    return r1;
}

// [0x335d8c..0x335e9c] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x335d8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = (g_data_0x88ec60)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(registerFragment:), arg0);
    r4 = hook_or_fn_0x336af8(arg0, @"store", arg0, arg3);
    r5 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r6 = hook_or_fn_0x32fe00(arg0, @"store", arg0, arg3);
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be90, arg0, arg3);
    r8 = DYCallSDK(objc_getAssociatedObject, r4, 0x88be8e, arg0, arg3);
    r9 = DYMsg(r5, @selector(receiveList:store:room:account:session:), arg2, r4, r6, r7, r8);
    return r1;
}

// [0x335e9c..0x336098] // Refs: RACSignal
DYVal hook_or_fn_0x335e9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x48, local_0x8;
    DYVal v30;
    r1 = (g_data_0x88ec68)(arg0, arg1, arg2, v30);
    return (g_data_0x88b738)(0x88b738, arg1, arg2, v30);
    if (!g_data_0x88b738) goto label_0x336024;
    if (!DYCallSDK(NSClassFromString, @"RACSignal")) goto label_0x336024;
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"RACSignal"), arg2, v30);
    if (!(r2 & 1)) goto label_0x336024;
    r3 = hook_or_fn_0x32c4e4(r1, @"doNext:", "@", "@");
    if (!(r3 & 1)) goto label_0x336024;
    r4 = hook_or_fn_0x2f7764(arg2, @"doNext:", "@", "@");
    r5 = hook_or_fn_0x191df0(r4, @"doNext:", "@", "@");
    r6 = DYMsg(r5, @selector(copy));
    r7 = DYMsg(r4, @selector(length));
    if (!r7) goto label_0x336048;
    r8 = DYMsg(r6, @selector(length));
    if (!r8) goto label_0x336048;
    *&local_0x48 = /* weak */ g_data_0x88b738;
    r9 = DYCallSDK(objc_getAssociatedObject, g_data_0x88b738, 0x88be8e, "@", "@");
    r10 = DYCallSDK(NSSelectorFromString, @"doNext:", 0x88be8e, "@", "@");
    r11 = DYMsg(r1, r10, &local_0x8);
    goto label_0x336050;
    return r1;
    goto label_0x33602c;
    goto label_0x336070;

label_0x336070: ;
    if (r10 != 1) goto label_0x336090;
    r12 = DYCallSDK(objc_begin_catch, (&local_0x8 + 0x38));
    r13 = DYCallSDK(objc_end_catch, r1);
    goto label_0x336018;
    r14 = __Unwind_Resume(r13);

label_0x336018: ;
label_0x336024: ;
label_0x33602c: ;
label_0x336048: ;
label_0x336050: ;
label_0x336090: ;
    return (DYVal)DYVal();
}

// [0x336098..0x3360f8]
DYVal hook_or_fn_0x336098(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = (g_data_0x88ec70)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x32fd74(&local_0x8, arg1, arg2, arg3);
    return arg0;
}

// [0x3360f8..0x336154]
DYVal hook_or_fn_0x3360f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    return (g_data_0x88ec78)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x32fd74(&local_0x8, arg1, arg2, arg3);
    return arg0;
}

// [0x336154..0x3361b8] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x336154(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(leave:), arg0);
    return (g_data_0x88ec80)(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x3361b8..0x336204]
DYVal hook_or_fn_0x3361b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x32fd74(&local_0x8, arg1, arg2, arg3);
    return (g_data_0x88ec88)(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x336204..0x336268]
DYVal hook_or_fn_0x336204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x32fd74(&local_0x8, arg1, arg2, arg3);
    return (g_data_0x88ec90)(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x336268..0x3362c4]
DYVal hook_or_fn_0x336268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    return (g_data_0x88ec98)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x32fd74(&local_0x8, arg1, arg2, arg3);
    return arg0;
}

// [0x3362c4..0x336324] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x3362c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88eca0)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerFragment:), arg0);
    return r1;
}

// [0x336324..0x336370] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x336324(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88eca8)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerFragment:), arg0);
    return r1;
}

// [0x336370..0x336408] // Refs: DY778RECoordinator, NSNumber
DYVal hook_or_fn_0x336370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = hook_or_fn_0x191df0(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be90, ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), 3);
    r3 = DYCallSDK(CACurrentMediaTime, r1, 0x88be90, ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), 3);
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be96, r4, 1);
    return (g_data_0x88ecb0)(arg0, arg1, r4, 1);
    r6 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r7 = DYMsg(r6, @selector(registerFragment:), arg0);
    return r6;
}

// [0x336408..0x336458] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x336408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ecb8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(registerFragment:), arg0);
    return r2;
}

// [0x336458..0x3364ac] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x336458(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(unregisterFragment:), arg0);
    return (g_data_0x88ecc0)(arg0, arg1, arg0, arg3);
    return arg0;
}

// [0x3364ac..0x3364f8] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x3364ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88ecc8)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerFragment:), arg0);
    return r1;
}

// [0x3364f8..0x3365b0] // Refs: DY778RECoordinator, NSThread
DYVal hook_or_fn_0x3364f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerFragment:), arg0);
    r3 = DYMsg(r1, @selector(callingOpen));
    if ((r3 & 1)) goto label_0x33658c;
    r4 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r4 & 1)) goto label_0x33658c;
    r5 = DYMsg(r1, @selector(manualOpen:), arg0);
    r6 = hook_or_fn_0x33c168(&local_0x8, arg1, arg0, arg3);
    goto label_0x33659c;

label_0x33658c: ;
    r7 = (g_data_0x88ebc0)(arg0, arg1, arg2);
    return arg0;

label_0x33659c: ;
    return (DYVal)DYVal();
}

// [0x3365b0..0x336640] // Refs: DY778RECoordinator, NSThread
DYVal hook_or_fn_0x3365b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(callingOpen));
    if ((r2 & 1)) goto label_0x336620;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r3 & 1)) goto label_0x336620;
    r4 = DYMsg(r1, @selector(manualOpen:), arg0);
    r5 = hook_or_fn_0x33c168(&local_0x0, arg1, arg0, arg3);
    goto label_0x336630;

label_0x336620: ;
    r6 = (g_data_0x88ecd0)(arg0, arg1);
    return arg0;

label_0x336630: ;
    return (DYVal)DYVal();
}

// [0x336640..0x336734] // Refs: DY778RECoordinator, NSThread
DYVal hook_or_fn_0x336640(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerFragment:), arg0);
    r3 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(allowLynx:), arg0);
    if (!r4) goto label_0x3366f4;
    r5 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r5) goto label_0x3366c0;
    (*DYVal(0x88ece0)) = /* weak */ arg0;

label_0x3366c0: ;
    r6 = (g_data_0x88ebc8)(arg0, arg1, arg2);

label_0x3366d4: ;
    r7 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r7) goto label_0x3366ec;
    (*DYVal(0x88ece0)) = /* weak */ (*DYVal(0x88ece0));

label_0x3366ec: ;
    if (0) goto label_0x336704;
    return arg0;

label_0x336704: ;
    r8 = DYCallSDK(objc_exception_rethrow);
    goto label_0x33671c;
    if (!(0 & 1)) goto label_0x336720;

label_0x33671c: ;
    r9 = DYCallSDK(objc_end_catch);
    r10 = __Unwind_Resume(r8);
    r11 = DYCallSDK(objc_terminate, r10);
    r12 = DYCallSDK(objc_begin_catch, r11);
    goto label_0x3366d4;

label_0x3366f4: ;
label_0x336720: ;
    return (DYVal)DYVal();
}

// [0x336734..0x336818] // Refs: DY778RECoordinator, NSThread
DYVal hook_or_fn_0x336734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = (g_data_0x88ecd8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x33680c;
    if (!(*DYVal(0x88ece0))) goto label_0x33680c;
    if (!r1) goto label_0x33680c;
    r3 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x88ece0)), 0x88be98, arg2, arg3);
    r4 = DYMsg(r3, @selector(delivered));
    if (!r4) goto label_0x336808;
    r5 = DYMsg(r3, @selector(cancelled));
    if ((r5 & 1)) goto label_0x336808;
    r6 = DYMsg(r3, @selector(fragment));
    if (r6 == (*DYVal(0x88ece0))) goto label_0x3367d8;
    goto label_0x336808;
    r7 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r8 = DYMsg(r7, @selector(matches:), r3);
    if (!r8) goto label_0x336808;
    r9 = DYMsg(r3, @selector(setContainer:), r1);

label_0x33680c: ;
    return r1;

label_0x3367d8: ;
label_0x336808: ;
    return (DYVal)DYVal();
}

// [0x336818..0x336828]
DYVal hook_or_fn_0x336818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88ecd0)(0x88e000, arg1, g_data_0x88ecd0, arg3);
}

// [0x336828..0x33683c]
DYVal hook_or_fn_0x336828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88ebc0)(arg0[0x20], arg1, arg2, g_data_0x88ebc0);
}

// [0x33683c..0x336870] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x33683c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(enter:), arg0[0x20]);
    return r1;
}

// [0x336870..0x3368a4] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x336870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(suspend:), arg0[0x20]);
    return r1;
}

// [0x3368a4..0x3368d8] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x3368a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(leave:), arg0[0x20]);
    return r1;
}

// [0x3368d8..0x33690c] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x3368d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(enter:), arg0[0x20]);
    return r1;
}

// [0x33690c..0x336940] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x33690c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(enter:), arg0[0x20]);
    return r1;
}

// [0x336940..0x3369a0] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x336940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4, v5;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(receiveList:store:room:account:session:), arg1, *(arg0 + 0x38), v4, v5, arg0[0x30]);
    return r1;
}

// [0x3369a0..0x3369d4] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x3369a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(enter:), arg0[0x20]);
    return r1;
}

// [0x3369d4..0x336a70] // Refs: DY778RECoordinator
DYVal hook_or_fn_0x3369d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v4, v5;
    if (!arg0[0x38]) goto label_0x336a18;
    r1 = (arg0[0x38][0x10])(arg0[0x38], arg1, arg2, arg3);

label_0x336a18: ;
    if (!arg1) goto label_0x336a60;
    if ((arg0[0x48] & 1)) goto label_0x336a60;
    r2 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(receiveBackend:manager:room:account:session:now:), arg2, *(arg0 + 0x40), v4, v5, arg0[0x30], v4);
    return arg2;

label_0x336a60: ;
    return (DYVal)DYVal();
}

// [0x336a70..0x336a80]
DYVal hook_or_fn_0x336a70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88ec00)(0x88e000, arg1, g_data_0x88ec00, arg3);
}

// [0x336a80..0x336a90]
DYVal hook_or_fn_0x336a80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88ebe0)(0x88e000, arg1, g_data_0x88ebe0, arg3);
}

// [0x336a90..0x336ac8] // GlobalBlock struct @ 0x747a38 | Refs: NSUserDefaults
DYVal __global_block_invoke_0x336a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(registerDefaults:), @{@"redEnvelope.autoClaim": @(0x0001ef), @"redEnvelope.cardX": @(1.0), @"redEnvelope.cardY": @(0.45), @"redEnvelope.enabled": @(0x0001ef), @"redEnvelope.showEntry": @(0x0001f0)});
    return r1;
}

// [0x336ac8..0x336af8] // Refs: DY778RedEnvelopeHistoryController
DYVal hook_or_fn_0x336ac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778RedEnvelopeHistoryController"), @selector(new));
    r2 = hook_or_fn_0x1912a8(arg0[0x20], r1, arg2, arg3);
    return r1;
}

// [0x336af8..0x336ba8] // Refs: NSNull
DYVal hook_or_fn_0x336af8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal w1;
    if (!arg0) goto label_0x336b78;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x336b74;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x336b78;
    r3 = DYMsg(arg0, @selector(valueForKey:), arg1);
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x336b7c;

label_0x336b78: ;
    return 0;
    if (w1 != 1) goto label_0x336ba4;
    r5 = DYCallSDK(objc_begin_catch, 0);
    r6 = DYCallSDK(objc_end_catch, r5);
    goto label_0x336b78;

label_0x336ba4: ;
    r7 = __Unwind_Resume();

label_0x336b74: ;
label_0x336b7c: ;
    return (DYVal)DYVal();
}

// [0x336ba8..0x336be0] // Refs: NSNumber
DYVal hook_or_fn_0x336ba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond;
    r1 = hook_or_fn_0x336af8(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    return ((cond != 0) ? DYVal(r1 ) : DYVal(0));
}

// [0x336be0..0x336c88]
DYVal hook_or_fn_0x336be0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x336af8(arg0, @"boxIdStr", arg2, arg3);
    r2 = hook_or_fn_0x336c88(r1, @"boxIdStr", arg2, arg3);
    r3 = hook_or_fn_0x336af8(arg0, @"boxId", arg2, arg3);
    r4 = hook_or_fn_0x336c88(r3, @"boxId", arg2, arg3);
    if (!r2) goto label_0x336c60;
    if (!r4) goto label_0x336c60;
    r5 = DYMsg(r2, @selector(isEqualToString:), r4);
    if (!r5) goto label_0x336c70;

label_0x336c60: ;
    goto label_0x336c74;

label_0x336c70: ;
    return 0;

label_0x336c74: ;
    return (DYVal)DYVal();
}

// [0x336c88..0x336d00] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x336c88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x336cd4;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x336cd0;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x336cd8;

label_0x336cd0: ;
    r6 = DYMsg(0, @selector(UTF8String));
    r7 = hook_or_fn_0x336d00(r6);
    return ((r7 != 0) ? DYVal(0 ) : DYVal(0));

label_0x336cd4: ;
label_0x336cd8: ;
    return (DYVal)DYVal();
}

// [0x336d00..0x336d54]
DYVal hook_or_fn_0x336d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v10;
    if (!arg0) goto label_0x336d3c;
    if (!(*DYVal(arg0))) goto label_0x336d3c;

label_0x336d10: ;
    if (v10 == 0x60) goto label_0x336d3c;
    if (!v0[v10]) goto label_0x336d44;
    if (v0[v10] < 33) goto label_0x336d40;
    if (v0[v10] == 0x7f) goto label_0x336d40;
    goto label_0x336d10;

label_0x336d3c: ;
    return 0;

label_0x336d44: ;
    goto label_0x336d40;

label_0x336d40: ;
    return (DYVal)DYVal();
}

// [0x336d54..0x336ec4] // Refs: NSArray, NSMutableArray
DYVal hook_or_fn_0x336d54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8, w1;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x336d90;
    goto label_0x336dac;

label_0x336d90: ;
    r3 = hook_or_fn_0x336af8(arg0, @"dataArray");

label_0x336dac: ;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x336dcc;
    r6 = DYMsg(r3, @selector(count));
    if (r6 <= 0x100) goto label_0x336dd4;

label_0x336dcc: ;
    goto label_0x336e78;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x336e40;

label_0x336dfc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x336e0c;
    r9 = DYCallSDK(objc_enumerationMutation, r3);
    r10 = hook_or_fn_0x336be0((*DYVal(v8))[0]);
    if (!r10) goto label_0x336e2c;
    r11 = DYMsg(r7, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r8) goto label_0x336e00;
    r12 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x336dfc;
    r13 = DYMsg(r3, @selector(count));
    if (!r13) goto label_0x336e54;
    r14 = DYMsg(r7, @selector(count));
    if (!r14) goto label_0x336e70;

label_0x336e54: ;
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithArray:), r7);
    goto label_0x336e74;

label_0x336e70: ;
    if (stack_chk_guard != v8) goto label_0x336e94;
    return 0;

label_0x336e94: ;
    goto label_0x336eac;
    goto label_0x336eac;
    goto label_0x336eac;
    goto label_0x336eac;

label_0x336ea8: ;
    r16 = __Unwind_Resume();

label_0x336eac: ;
    if (w1 != 1) goto label_0x336ea8;
    r17 = DYCallSDK(objc_begin_catch);
    r18 = DYCallSDK(objc_end_catch, r17);
    goto label_0x336e7c;

label_0x336dd4: ;
label_0x336e00: ;
label_0x336e0c: ;
label_0x336e2c: ;
label_0x336e40: ;
label_0x336e74: ;
label_0x336e78: ;
label_0x336e7c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778RedEnvelopeHistoryController

@implementation DY778RedEnvelopeHistoryController

// [0x333940..0x333964]
- (id)init {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RedEnvelopeHistoryController")), @selector(initWithStyle:), 2);
    return r1;
}

// [0x333964..0x333ab4]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RedEnvelopeHistoryController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(setTitle:), @"最近参与记录");
    if (!self) goto label_0x3339a8;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(r4, @selector(setRowHeight:), self);
    r6 = DYMsg(self, @selector(tableView));
    r7 = DYMsg(r6, @selector(setEstimatedRowHeight:), self);
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r9 = DYMsg(self, @selector(tableView));
    r10 = DYMsg(r9, @selector(setBackgroundColor:), r8);
    r11 = DYMsg(self, @selector(tableView));
    r12 = DYMsg(r11, @selector(setShowsVerticalScrollIndicator:), 0);
    r13 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithTitle:style:target:action:), @"清空", 0, self, @selector(clear));
    r14 = DYMsg(self, @selector(navigationItem));
    r15 = DYMsg(r14, @selector(setRightBarButtonItem:), r13);
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r17 = DYMsg(self, @selector(navigationItem));
    r18 = DYMsg(r17, @selector(rightBarButtonItem));
    r19 = DYMsg(r18, @selector(setTintColor:), r16);
    r20 = DYMsg(self, @selector(reload));
    return;

label_0x3339a8: ;
    return;
}

// [0x333ab4..0x333aec]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RedEnvelopeHistoryController")), @selector(viewWillAppear:), viewWillAppear);
    if (!self) goto label_0x333ae0;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);
    r3 = DYMsg(self, @selector(reload));
    return;

label_0x333ae0: ;
    return;
}

// [0x333aec..0x333d20]
- (void)reload {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x191df0(self, v30);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r3 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(records));
    r5 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r6 = DYMsg(r5, @selector(timeIntervalSince1970));
    r7 = hook_or_fn_0x338f04(r4, v30);
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r8) goto label_0x333be0;

label_0x333b94: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x333ba4;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"account");
    r11 = DYMsg(r10, @selector(isEqual:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    if (!r11) goto label_0x333bcc;
    r12 = DYMsg(r2, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r8) goto label_0x333b98;
    r13 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x333b94;
    r14 = DYMsg(r2, @selector(sortUsingComparator:), __global_block_0x334c1c);
    r15 = DYMsg(self, @selector(setItems:), r2);
    r16 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r17 = DYMsg(r16, @selector(setNumberOfLines:), 0);
    r18 = DYMsg(r16, @selector(setTextAlignment:), 1);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r20 = DYMsg(r16, @selector(setTextColor:), r19);
    r21 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r22 = DYMsg(r16, @selector(setFont:), r21);
    r23 = DYMsg(r16, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r24 = DYMsg(r16, @selector(setText:), @"还没有红包记录\n\n开启红包助手并进入直播间后，\n自动参与和官方结果会保存在这里。");
    r25 = DYMsg(self, @selector(items));
    r26 = DYMsg(r25, @selector(count));
    r27 = DYMsg(self, @selector(tableView));
    r28 = DYMsg(r27, @selector(setBackgroundView:), ((r26 == 0) ? DYVal(r16 ) : DYVal(0)));
    r29 = DYMsg(self, @selector(items));
    r30 = DYMsg(r29, @selector(count));
    r31 = DYMsg(self, @selector(navigationItem));
    r32 = DYMsg(r31, @selector(rightBarButtonItem));
    r33 = DYMsg(r32, @selector(setEnabled:), (r30 != 0));
    r34 = DYMsg(self, @selector(tableView));
    r35 = DYMsg(r34, @selector(reloadData));
    if (stack_chk_guard != UIFontTextStyleBody) goto label_0x333d1c;
    return;

label_0x333d1c: ;

label_0x333b98: ;
label_0x333ba4: ;
label_0x333bcc: ;
label_0x333be0: ;
    return;
}

// [0x333d20..0x333d9c]
- (id)dateText:(id)dateText {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r2 = DYMsg(r1, @selector(setDateFormat:), @"MM-dd HH:mm:ss");
    r3 = DYMsg(dateText, @selector(doubleValue));
    r4 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), @"MM-dd HH:mm:ss");
    r5 = DYMsg(r1, @selector(stringFromDate:), r4);
    return r5;
}

// [0x333d9c..0x333eec]
- (id)statusText:(id)statusText {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(statusText, @selector(objectForKeyedSubscript:), @"statusText");
    r2 = DYMsg(statusText, @selector(objectForKeyedSubscript:), @"status");
    r3 = DYMsg(r2, @selector(isEqual:), @"submitted");
    if (!r3) goto label_0x333e74;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r1, r4, @"submitted");
    if (!(r5 & 1)) goto label_0x333e20;
    r6 = DYMsg(r1, @selector(length));
    if (!r6) goto label_0x333e20;
    r7 = DYMsg(r1, @selector(containsString:), @"未确认");
    if (!(r7 & 1)) goto label_0x333e2c;

label_0x333e20: ;
    goto label_0x333ed8;

label_0x333e2c: ;
    r8 = DYMsg(r1, @selector(containsString:), @"已发送参与");
    if ((r8 & 1)) goto label_0x333e4c;
    r9 = DYMsg(r1, @selector(containsString:), @"已触发红包");
    if (!(r9 & 1)) goto label_0x333e58;

label_0x333e4c: ;
    goto label_0x333ed8;

label_0x333e58: ;
    r10 = DYMsg(r1, @selector(containsString:), @"提交");
    if (!(r10 & 1)) goto label_0x333e74;
    goto label_0x333ed8;
    r11 = DYMsg(g_data_0x7b1050, @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r1, r11, @"提交");
    if (!(r12 & 1)) goto label_0x333e94;
    r13 = DYMsg(r1, @selector(length));
    if (!r13) goto label_0x333e94;
    goto label_0x333ed8;
    r14 = DYMsg(statusText, @selector(objectForKeyedSubscript:), @"status");
    r15 = DYMsg(@{@"condition": @"存在参与条件，未自动操作", @"ended": @"红包已结束", @"missed": @"本次未中奖", @"pageWaiting": @"页面显示等待开奖", @"result": @"已收到官方结果", @"skipped": @"本次未自动操作", @"submitted": @"已抢 · 等待开奖", @"waiting": @"等待倒计时或官方领取时间", @"won": @"已中奖"}, @selector(objectForKeyedSubscript:), r14);
    return ((r15 == 0) ? DYVal(@"状态待确认" ) : DYVal(r15));

label_0x333e74: ;
label_0x333e94: ;
label_0x333ed8: ;
    return (id)DYVal();
}

// [0x333eec..0x333f18]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x333f18..0x333f24]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    return @"只显示当前账号最近 30 天的记录，最多 200 条。同一账号每场直播至多自动尝试一次 1 钻参与，费用与结果以官方记录为准。";
}

// [0x333f24..0x3342b0]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal v30;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r2);
    r4 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r6 = DYMsg(r4, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"title");
    r8 = DYMsg(r4, @selector(textLabel));
    r9 = DYMsg(r8, @selector(setText:), ((r7 == 0) ? DYVal(@"红包" ) : DYVal(r7)));
    r10 = DYMsg(r4, @selector(textLabel));
    r11 = DYMsg(r10, @selector(setNumberOfLines:), 0);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleHeadline));
    r13 = DYMsg(r4, @selector(textLabel));
    r14 = DYMsg(r13, @selector(setFont:), r12);
    r15 = DYMsg(r4, @selector(textLabel));
    r16 = DYMsg(r15, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r17 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"roomTitle");
    r18 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"updated");
    r19 = DYMsg(self, @selector(dateText:), r18);
    r20 = DYMsg(self, @selector(statusText:), r3);
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@\n%@");
    r22 = DYMsg(r4, @selector(detailTextLabel));
    r23 = DYMsg(r22, @selector(setText:), r21);
    r24 = DYMsg(r4, @selector(detailTextLabel));
    r25 = DYMsg(r24, @selector(setNumberOfLines:), 0);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r27 = DYMsg(r4, @selector(detailTextLabel));
    r28 = DYMsg(r27, @selector(setTextColor:), r26);
    r29 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleFootnote));
    r30 = DYMsg(r4, @selector(detailTextLabel));
    r31 = DYMsg(r30, @selector(setFont:), r29);
    r32 = DYMsg(r4, @selector(detailTextLabel));
    r33 = DYMsg(r32, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r34 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"succeed");
    r35 = DYMsg(r34, @selector(boolValue));
    if (!r35) goto label_0x3341f0;
    r36 = hook_or_fn_0x19226c(@"checkmark.seal.fill", v30, @"succeed", 0);
    r37 = DYMsg(r4, @selector(imageView));
    r38 = DYMsg(r37, @selector(setImage:), r36);
    goto label_0x33425c;
    r39 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"status");
    r40 = DYMsg(r39, @selector(isEqual:), @"won");
    r41 = hook_or_fn_0x19226c(((r17 != 0) ? DYVal(@"checkmark.seal.fill" ) : DYVal(@"dy778.redEnvelope")), v30, @"won", 0);
    r42 = DYMsg(r4, @selector(imageView));
    r43 = DYMsg(r42, @selector(setImage:), r41);
    if (!(r40 & 1)) goto label_0x334270;

label_0x33425c: ;
    r44 = DYMsg(objc_getClass("UIColor"), @selector(systemGreenColor));
    goto label_0x334280;

label_0x334270: ;
    r45 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r46 = DYMsg(r4, @selector(imageView));
    r47 = DYMsg(r46, @selector(setTintColor:), r45);
    r48 = DYMsg(r4, @selector(setAccessoryType:), 1);
    return r4;

label_0x3341f0: ;
label_0x334280: ;
    return (id)DYVal();
}

// [0x3342b0..0x3348d8]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal stack_chk_guard, v2, v29;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(items));
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(objc_getClass("UIViewController"), @selector(new));
    r6 = DYMsg(r5, @selector(setTitle:), @"红包记录");
    if (!r5) goto label_0x334334;
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), r5);

label_0x334334: ;
    r8 = DYMsg(objc_getClass("UITextView"), @selector(new));
    r9 = DYMsg(r8, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r10 = DYMsg(r8, @selector(setEditable:), 0);
    r11 = DYMsg(r8, @selector(setSelectable:), 1);
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r13 = DYMsg(r8, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r15 = DYMsg(r8, @selector(setTextColor:), r14);
    r16 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r17 = DYMsg(r8, @selector(setFont:), r16);
    r18 = DYMsg(r8, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r19 = DYMsg(r8, @selector(setTextContainerInset:), 1);
    r20 = DYMsg(r5, @selector(view));
    r21 = DYMsg(r20, @selector(addSubview:), r8);
    r22 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"title");
    r23 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"roomTitle");
    r24 = DYMsg(self, @selector(statusText:), r4);
    r25 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"condition");
    r26 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"updated");
    r27 = DYMsg(self, @selector(dateText:), r26);
    r28 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"room");
    r29 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"box");
    r30 = DYMsg(r29, @selector(stringWithFormat:), @"%@\n%@\n\n状态\n%@\n\n参与条件\n%@\n\n时间\n%@\n\n房间：%@\n红包 ID：%@");
    r31 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"text");
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x3345a4;
    r33 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"text");
    r34 = DYMsg(r30, @selector(appendFormat:), @"\n\n官方说明：%@");
    r35 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"succeed");
    r36 = DYMsg(r35, @selector(boolValue));
    if (!r36) goto label_0x33467c;
    r37 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"giftName");
    r38 = DYMsg(r37, @selector(length));
    if (!r38) goto label_0x334610;
    r39 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"giftName");
    r40 = DYMsg(r30, @selector(appendFormat:), @"\n本次获得：%@");
    goto label_0x33467c;

label_0x334610: ;
    r41 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"giftId");
    r42 = DYMsg(r41, @selector(longLongValue));
    if (r42 < 1) goto label_0x334644;
    goto label_0x334674;

label_0x334644: ;
    r43 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"cashCount");
    r44 = DYMsg(r43, @selector(longLongValue));
    if (r44 < 1) goto label_0x33488c;

label_0x334674: ;
    r45 = DYMsg(r30, @selector(appendString:), v2);

label_0x33467c: ;
    r46 = DYMsg(r30, @selector(topAnchor));
    r47 = DYMsg(@"", @selector(view));
    r48 = DYMsg(r47, @selector(safeAreaLayoutGuide));
    r49 = DYMsg(r48, @selector(topAnchor));
    r50 = DYMsg(r46, @selector(constraintEqualToAnchor:), r49);
    r51 = DYMsg(r30, @selector(bottomAnchor));
    r52 = DYMsg(@"", @selector(view));
    r53 = DYMsg(r52, @selector(bottomAnchor));
    r54 = DYMsg(r51, @selector(constraintEqualToAnchor:), r53);
    r55 = DYMsg(r30, @selector(leadingAnchor));
    r56 = DYMsg(@"", @selector(view));
    r57 = DYMsg(r56, @selector(leadingAnchor));
    r58 = DYMsg(r55, @selector(constraintEqualToAnchor:), r57);
    r59 = DYMsg(r30, @selector(trailingAnchor));
    r60 = DYMsg(@"", @selector(view));
    r61 = DYMsg(r60, @selector(trailingAnchor));
    r62 = DYMsg(r59, @selector(constraintEqualToAnchor:), r61);
    r63 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 4);
    r64 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r63);
    r65 = DYMsg(r30, @selector(setText:), r30);
    r66 = DYMsg(r65, @selector(navigationController));
    r67 = DYMsg(r66, @selector(pushViewController:animated:), @"", 1);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3348d4;
    return;
    r68 = DYMsg(r61, @selector(objectForKeyedSubscript:), @"diamondCount");
    r69 = DYMsg(r68, @selector(longLongValue));
    if (r69 < 1) goto label_0x33467c;
    r70 = DYMsg(r61, @selector(objectForKeyedSubscript:), @"diamondCount");
    goto label_0x334604;

label_0x3348d4: ;

label_0x3345a4: ;
label_0x334604: ;
label_0x33488c: ;
    return;
}

// [0x3348d8..0x334970]
- (void)clear {
    DYVal r1, r2;
    DYVal v29;
    r1 = hook_or_fn_0x191df0(self);
    *(v29 - 0x28) = /* weak */ self;
    r2 = hook_or_fn_0x192fe4(self, @"清空最近参与记录", @"清空当前账号的红包记录。不会影响正在进行的直播间处理。", @"清空记录");
    return;
}

// [0x334970..0x33497c]
- (id)items {
    return self->_items;
}

// [0x33497c..0x334988]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}


@end
