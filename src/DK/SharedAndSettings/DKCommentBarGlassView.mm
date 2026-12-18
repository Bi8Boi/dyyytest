// ============================================================================
//  DKCommentBarGlassView.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKCommentBarGlassView : DKGlassFlexView
//  Layout    : Binary Class @ 0x883c20 | Instance Size: 24 bytes
//  Members   : 1 ivars, 0 properties, 1 methods, 89 helper/hook funcs
//  Pref Keys : DYInsChatTimeEnabled, DYInsChatTimeSettings, DYInsCommentGlass, DYInsCommentGlassClear, DYInsCommentGlassCustom, DYInsFansProfileLevel, DYInsFansQueryEnabled, DYInsFansQuerySettings (+29 more)
//  Class Refs: AWECommentInputViewSwiftImpl.CommentInputContainerView, AWECommentPanelListSwiftImpl.CommentFoldDisplayView, CATransaction, DILiveMysterySettingsVC, DKGlassFlexView, DY778DisplayStatsSettingsController, DY778ListClearSettingsViewController, IESLiveAudienceRankListSwiftFragment (+22 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x20c368..0x20d078] // GlobalBlock struct @ 0x7433d0 | Refs: IESLiveAudienceRankListSwiftFragment, IESLiveIMBaseActionCreator, IESLiveUserServiceImpl, NSMutableSet
DYVal __global_block_invoke_0x20c368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110;
    DYVal local_0x0, local_0x170, local_0x190, local_0x1d8, local_0x200, local_0x280, local_0x48, local_0x70;
    DYVal stack_chk_guard, v0, v29, v8;
    if (g_data_0x88e950 != -1) goto label_0x20d030;

label_0x20c394: ;
    if (g_data_0x88e7e0) goto label_0x20c3c4;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88e7e0 = r1;

label_0x20c3c4: ;
    r2 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, @"TTNetworkManagerChromium"), @"buildJSONHttpTask:params:method:needCommonParams:headerField:requestSerializer:responseSerializer:autoResume:verifyRequest:isCustomizedCookie:callback:callbackWithResponse:dispatch_queue:entrySelector:", &hook_or_fn_0x2d4680, 0x88e7d0);
    r3 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, @"TTNetworkManagerChromium"), @"buildJSONHttpTask:params:method:needCommonParams:commonParamLevel:headerField:requestSerializer:responseSerializer:autoResume:verifyRequest:isCustomizedCookie:callback:callbackWithResponse:dispatch_queue:entrySelector:", &hook_or_fn_0x2d494c, 0x88e7d8);
    r4 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, @"TTNetworkManagerChromium"), @"buildBinaryHttpTask:params:method:needCommonParams:headerField:enableHttpCache:formerRequest:requestSerializer:responseSerializer:autoResume:isCustomizedCookie:headerCallback:dataCallback:callback:callbackWithResponse:redirectCallback:progress:dispatch_queue:entrySelector:", &hook_or_fn_0x2d4b34, 0x88e7e8);
    r5 = hook_or_fn_0x2d4de0(@"TTHttpRequest", @"buildBinaryHttpTask:params:method:needCommonParams:headerField:enableHttpCache:formerRequest:requestSerializer:responseSerializer:autoResume:isCustomizedCookie:headerCallback:dataCallback:callback:callbackWithResponse:redirectCallback:progress:dispatch_queue:entrySelector:", &hook_or_fn_0x2d4b34, 0x88e7e8);
    r6 = hook_or_fn_0x2d4de0(@"TTHttpRequestChromium", @"buildBinaryHttpTask:params:method:needCommonParams:headerField:enableHttpCache:formerRequest:requestSerializer:responseSerializer:autoResume:isCustomizedCookie:headerCallback:dataCallback:callback:callbackWithResponse:redirectCallback:progress:dispatch_queue:entrySelector:", &hook_or_fn_0x2d4b34, 0x88e7e8);
    r7 = hook_or_fn_0x2d52f8(@"AWELiveNewPreStreamViewController", @"enterLiveRoom:", &hook_or_fn_0x2d4b34, 0x88e7e8);
    r8 = hook_or_fn_0x2d52f8(@"IESLiveEnterRoomHandleManager", @"enterNewRoom:", &hook_or_fn_0x2d4b34, 0x88e7e8);
    r9 = hook_or_fn_0x2d53e0(@"IESLiveIMAppInfo", @"appInfoForUniversal:", &hook_or_fn_0x2d4b34, 0x88e7e8);
    r10 = hook_or_fn_0x2d53e0(@"IESLiveIMConfig", @"configWithBizConfig:", &hook_or_fn_0x2d4b34, 0x88e7e8);
    r11 = DYMsg(@[@"enableWS", @"enableExtraFrontier", @"useUnifiedChannel", @"websocketFirst"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x280, 16);
    if (!r11) goto label_0x20c514;

label_0x20c4d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x20c4e8;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"enableWS", @"enableExtraFrontier", @"useUnifiedChannel", @"websocketFirst"]);

label_0x20c4e8: ;
    r13 = hook_or_fn_0x2d54d4(@"HTSLiveMessageConfigImp", v8[0], 0, 0);
    if ((0 + 1) < r11) goto label_0x20c4dc;
    r14 = DYMsg(@[@"enableWS", @"enableExtraFrontier", @"useUnifiedChannel", @"websocketFirst"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x280, 16);
    if (r14) goto label_0x20c4d8;

label_0x20c514: ;
    r15 = hook_or_fn_0x2d55d0(@"HTSLiveMessageConfigImp", @"customParams", __global_block_0x2d61c4);
    r16 = hook_or_fn_0x2d55d0(@"HTSLiveMessageConfigImp", @"customHeaders", __global_block_0x2d6110);
    r17 = hook_or_fn_0x2d54d4(@"IESLiveIMConfig", @"enableWS", 0, 0);
    r18 = hook_or_fn_0x2d54d4(@"IESLiveIMConfig", @"forceUseWS", 0, 0);
    r19 = hook_or_fn_0x2d54d4(@"IESLiveIMConfig", @"disableExtraLink", 1, 0);
    r20 = hook_or_fn_0x2d54d4(@"IESLiveIMConfig", @"useTwoWayBackup", 0, 0);
    r21 = hook_or_fn_0x2d54d4(@"IESLiveIMBaseActionCreator", @"useUnifiedClient", 0, 0);
    r22 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), @"IESLiveIMBaseActionCreator.useUnifiedClient:");
    if ((r22 & 1)) goto label_0x20c664;
    r23 = DYCallSDK(NSSelectorFromString, @"useUnifiedClient:", @"useUnifiedClient", @"IESLiveIMBaseActionCreator.useUnifiedClient:", 0);
    r24 = hook_or_fn_0x2d56cc(DYCallSDK(NSClassFromString, @"IESLiveIMBaseActionCreator"), r23, "Bc", "@");
    if (!r24) goto label_0x20c664;
    r25 = DYCallSDK(imp_implementationWithBlock, &local_0x48, r23, "Bc", "@");
    r26 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, @"IESLiveIMBaseActionCreator"), @"useUnifiedClient:", r25, ((v29 - 0xf0) + 0x18));
    if ((r26 & 1)) goto label_0x20c660;
    r27 = DYCallSDK(imp_removeBlock, r25, @"useUnifiedClient:", r25, ((v29 - 0xf0) + 0x18));
    r28 = __Block_object_dispose((v29 - 0xf0), 8, r25, ((v29 - 0xf0) + 0x18));

label_0x20c664: ;
    r29 = hook_or_fn_0x2d54d4(@"IESLiveIMByteLinkApiHandler", @"forceHttp", 1, 0);
    r30 = DYMsg(@[@"sessionId", @"ttToken"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x200, 16);
    if (!r30) goto label_0x20c6ec;

label_0x20c6b4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x20c6c4;
    r31 = DYCallSDK(objc_enumerationMutation, @[@"sessionId", @"ttToken"]);
    r32 = hook_or_fn_0x2d55d0(@"IESLiveIMAppInfo", (*DYVal(v8))[0], __global_block_0x2d60c4);
    if ((0 + 1) < r30) goto label_0x20c6b8;
    r33 = DYMsg(@[@"sessionId", @"ttToken"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x200, 16);
    if (r33) goto label_0x20c6b4;

label_0x20c6ec: ;
    r34 = hook_or_fn_0x2d55d0(@"IESLiveIMAppInfo", @"extraHeaders", __global_block_0x2d5fc4);
    r35 = hook_or_fn_0x2d5818(@"httpParams:", 0, __global_block_0x2d5fc4);
    r36 = hook_or_fn_0x2d5818(@"httpQuerys:", 0, __global_block_0x2d5fc4);
    r37 = hook_or_fn_0x2d5818(@"websocketParams:", 0, __global_block_0x2d5fc4);
    r38 = hook_or_fn_0x2d5818(@"websocketHeaders:", 1, __global_block_0x2d5fc4);
    r39 = hook_or_fn_0x2d55d0(@"IESLiveUserServiceImpl", @"currentLoginUser", __global_block_0x2d5d90);
    r40 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), @"IESLiveUserServiceImpl.isLogin");
    if ((r40 & 1)) goto label_0x20c800;
    r41 = DYCallSDK(NSSelectorFromString, @"isLogin", @"currentLoginUser", @"IESLiveUserServiceImpl.isLogin");
    r42 = hook_or_fn_0x2d56cc(DYCallSDK(NSClassFromString, @"IESLiveUserServiceImpl"), r41, "Bc", "");
    if (!r42) goto label_0x20c800;
    r43 = DYCallSDK(imp_implementationWithBlock, &local_0x1d8, r41, "Bc", "");
    r44 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, @"IESLiveUserServiceImpl"), @"isLogin", r43, ((v29 - 0xf0) + 0x18));
    if ((r44 & 1)) goto label_0x20c7fc;
    r45 = DYCallSDK(imp_removeBlock, r43, @"isLogin", r43, ((v29 - 0xf0) + 0x18));
    r46 = __Block_object_dispose((v29 - 0xf0), 8, r43, ((v29 - 0xf0) + 0x18));

label_0x20c800: ;
    r47 = DYMsg(@[@"showAudienceRankList", @"showAudienceRankListWithCustomParam:", @"showLynxAudienceListWith:", @"showLynxAudienceListWith:customParam:useKrossRouter:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x190, (v29 - 0xf0), 16);
    if (!r47) goto label_0x20ca3c;

label_0x20c83c: ;

label_0x20c840: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x20c858;
    r48 = DYCallSDK(objc_enumerationMutation, @[@"showAudienceRankList", @"showAudienceRankListWithCustomParam:", @"showLynxAudienceListWith:", @"showLynxAudienceListWith:customParam:useKrossRouter:"]);

label_0x20c858: ;
    r49 = DYMsg(@"IESLiveAudienceRankListSwiftFragment.", @selector(stringByAppendingString:), v8[0]);
    r50 = DYMsg(g_data_0x88e7e0, @selector(containsObject:), r49);
    if ((r50 & 1)) goto label_0x20ca14;
    r51 = DYCallSDK(NSSelectorFromString, v8[0], r49);
    r52 = DYMsg(v8[0], @selector(isEqualToString:), @"showAudienceRankList");
    if (!r52) goto label_0x20c8e8;
    goto label_0x20c9c0;

label_0x20c8e8: ;
    r53 = DYMsg(v8[0], @selector(isEqualToString:), @"showAudienceRankListWithCustomParam:");
    if (!r53) goto label_0x20c938;
    goto label_0x20c9c0;

label_0x20c938: ;
    r54 = DYMsg(v8[0], @selector(isEqualToString:), @"showLynxAudienceListWith:");
    if (!r54) goto label_0x20c98c;
    goto label_0x20c9c0;

label_0x20c98c: ;

label_0x20c9c0: ;
    r55 = hook_or_fn_0x2d56cc(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r51, "@", "q@B");
    if (!r55) goto label_0x20ca08;
    r56 = DYCallSDK(imp_implementationWithBlock, v0, r51, "@", "q@B");
    r57 = hook_or_fn_0x2d4864(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), v8[0], r56, (v8 + 0x18));
    if ((r57 & 1)) goto label_0x20ca08;
    r58 = DYCallSDK(imp_removeBlock, r56, v8[0], r56, (v8 + 0x18));
    r59 = __Block_object_dispose(&local_0x170, 8, r56, (v8 + 0x18));
    if ((0 + 1) < r47) goto label_0x20c840;
    r60 = DYMsg(@[@"showAudienceRankList", @"showAudienceRankListWithCustomParam:", @"showLynxAudienceListWith:", @"showLynxAudienceListWith:customParam:useKrossRouter:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x190, (v29 - 0xf0), 16);
    if (r60) goto label_0x20c83c;

label_0x20ca3c: ;
    r61 = hook_or_fn_0x30323c(@"LiveEnterRoomRequestModel", @"isLogin", "Bc", "");
    r62 = hook_or_fn_0x30323c(@"LiveEnterRoomRequestModel", @"buildRequestParams", "@", "");
    r63 = hook_or_fn_0x30323c(@"LiveEnterRoomRequestModel", @"buildPreloadRequestParams", "@", "");
    r64 = hook_or_fn_0x30323c(@"HTSLiveRoomAPI", @"enterRoomWithLogin:roomModel:sourcePage:finish:", "v", "B@@@");
    r65 = hook_or_fn_0x30323c(@"HTSLiveRoomAPI", @"enterRoomWithRequestModel:finish:", "v", "@@");
    r66 = hook_or_fn_0x30323c(@"HTSLiveRoomAPI", @"enterRoomPreloadWithRequestModel:finish:", "v", "@@");
    r67 = hook_or_fn_0x30323c(@"IESLiveRoomService", @"enterRoomWithRequestModel:finish:", "v", "@@");
    r68 = hook_or_fn_0x30323c(@"IESLiveRoomService", @"enterRoomPreloadWithRequestModel:finish:", "v", "@@");
    r69 = hook_or_fn_0x30323c(@"IESLiveRoomService", @"_enterRoomWithRequestModel:preload:finish:", "v", "@B@");
    r70 = hook_or_fn_0x30323c(@"HTSLiveCommentFragment", @"sendComment:commentContext:completion:", "v", "@@@");
    r71 = hook_or_fn_0x30323c(@"HTSLiveCommentFragment", @"sendBarrage:commentContext:completion:", "v", "@@@");
    r72 = hook_or_fn_0x30323c(@"HTSLiveCommentFragment", @"sendBarrage:trackParams:completion:", "v", "@@@");
    r73 = hook_or_fn_0x30323c(@"HTSLiveCommentFragment", @"sendComment:enterSource:requestSource:trackParams:completion:", "v", "@q@@@");
    r74 = hook_or_fn_0x30323c(@"HTSLiveCommentStore", @"sendCommentWithCommentContext:completion:", "v", "@@");
    r75 = hook_or_fn_0x30323c(@"HTSLiveCommentStore", @"sendBarrageWithCommentContext:completion:", "v", "@@");
    r76 = hook_or_fn_0x30323c(@"AWELiveModuleService", @"sendGiftWithParams:diamondCount:completion:", "v", "@q@");
    r77 = hook_or_fn_0x30323c(@"AWELiveModuleServiceCommonAdaperDefault", @"sendGiftWithParams:diamondCount:completion:", "v", "@q@");
    r78 = hook_or_fn_0x30323c(@"IESLiveGiveGiftFragment", @"sendGift:", "v", "@");
    r79 = hook_or_fn_0x30323c(@"IESLiveGiveGiftFragment", @"sendGift:count:", "v", "@Q");
    r80 = hook_or_fn_0x30323c(@"IESLiveGiveGiftFragment", @"sendGift:count:extraTrack:", "v", "@Q@");
    r81 = hook_or_fn_0x30323c(@"IESLiveGiveGiftFragment", @"sendGift:count:toUser:extraTrack:", "v", "@Q@@");
    r82 = hook_or_fn_0x30323c(@"IESLiveGiveGiftFragment", @"sendGift:count:toUser:params:extraTrack:successCallback:errorCallback:", "v", "@Q@@@@@");
    r83 = hook_or_fn_0x30323c(@"IESLiveGiveGiftStore", @"sendGift:count:toUser:params:extraTrack:successCallback:errorCallback:", "v", "@Q@@@@@");
    r84 = hook_or_fn_0x30323c(@"IESLiveGiveGiftStore", @"sendGift:config:count:sendType:sendScene:traceTool:extraParams:callback:", "v", "@@qqQ@@@");
    r85 = hook_or_fn_0x30323c(@"AWELiveLoginServiceImpl", @"loginWithUserInfo:", "v", "@");
    r86 = hook_or_fn_0x30323c(@"AWELiveLoginServiceImpl", @"loginWithUserInfo:completion:", "v", "@@");
    r87 = hook_or_fn_0x30323c(@"AWELiveLoginServiceImpl", @"loginWithUserInfo:isFIFARoom:completion:", "v", "@B@");
    r88 = hook_or_fn_0x30323c(@"AWELiveLoginServiceImpl", @"loginWithUserInfo:themeId:loginDesc:completion:", "v", "@@@@");
    r89 = hook_or_fn_0x30323c(@"IESLiveUserServiceImpl", @"loginWithUserInfo:", "v", "@");
    r90 = hook_or_fn_0x30323c(@"IESLiveUserServiceImpl", @"loginWithUserInfo:completion:", "v", "@@");
    r91 = hook_or_fn_0x30323c(@"IESLiveUserServiceImpl", @"loginWithUserInfo:isFIFARoom:completion:", "v", "@B@");
    r92 = hook_or_fn_0x30323c(@"IESLiveUserServiceImpl", @"loginWithUserInfo:themeId:loginDesc:completion:", "v", "@@@@");
    r93 = hook_or_fn_0x30323c(@"IESLiveAudienceRoomExitProcess", @"fullScreenPopEnd", "v", "");
    r94 = hook_or_fn_0x30323c(@"IESLiveAudienceRoomExitProcess", @"processExitRoomWithContext:", "Bc", "@");
    r95 = hook_or_fn_0x303d8c(@"viewDidAppear:", "B", 1, "@");
    r96 = hook_or_fn_0x303d8c(@"didEnterRoom:", "@", 3, "@");
    r97 = hook_or_fn_0x303d8c(@"roomDidBecomeActive:", "@", 1, "@");
    r98 = hook_or_fn_0x303d8c(@"roomWillEnterForeground:", "@", 1, "@");
    r99 = hook_or_fn_0x303d8c(@"viewDidLayoutSubviews", "", 4, "@");
    r100 = hook_or_fn_0x303d8c(@"viewWillDisappear:", "B", 5, "@");
    r101 = hook_or_fn_0x303d8c(@"viewDidDisappear:", "B", 5, "@");
    r102 = hook_or_fn_0x303d8c(@"roomWillResignActive:", "@", 5, "@");
    r103 = hook_or_fn_0x303d8c(@"roomDidEnterBackground:", "@", 5, "@");
    r104 = hook_or_fn_0x303d8c(@"onStartLeaveRoomAnimation", "", 5, "@");
    r105 = hook_or_fn_0x303d8c(@"didCloseRoom:closeType:", "@Q", 2, "@");
    r106 = hook_or_fn_0x30323c(@"IESLiveAudienceViewController", @"closeButtonAction", "v", "");
    r107 = hook_or_fn_0x30323c(@"HTSLiveCommentFragment", @"componentBindService", "v", "");
    if (stack_chk_guard != v8) goto label_0x20d048;
    return hook_or_fn_0x30323c(@"HTSLiveCommentFragment", @"setRoom:componentContext:trackContext:", "v", "@@@");

label_0x20d030: ;
    r108 = DYCallSDK(dispatch_once, 0x88e950, __global_block_0x304a74);
    goto label_0x20c394;

label_0x20d048: ;
    goto label_0x20d050;

label_0x20d050: ;
    goto label_0x20d068;
    goto label_0x20d060;

label_0x20d060: ;
    r109 = __Block_object_dispose(&local_0x170, 8);
    goto label_0x20d074;
    r110 = __Unwind_Resume(r109, 8);

label_0x20c4dc: ;
label_0x20c660: ;
label_0x20c6b8: ;
label_0x20c6c4: ;
label_0x20c7fc: ;
label_0x20ca08: ;
label_0x20ca14: ;
label_0x20d068: ;
label_0x20d074: ;
    return (DYVal)DYVal();
}

// [0x20d078..0x20d07c] // GlobalBlock struct @ 0x7433b0
DYVal __global_block_invoke_0x20d078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2f2938(arg0, arg1, arg2, arg3);
}

// [0x20d07c..0x20d094] // GlobalBlock struct @ 0x743390
DYVal __global_block_invoke_0x20d07c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x222ea0, arg2, arg3);
}

// [0x20d094..0x20d098] // GlobalBlock struct @ 0x743370
DYVal __global_block_invoke_0x20d094(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x26c01c(arg0, arg1, arg2, arg3);
}

// [0x20d098..0x20d09c] // GlobalBlock struct @ 0x743350
DYVal __global_block_invoke_0x20d098(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x21ca64(arg0, arg1, arg2, arg3);
}

// [0x20d09c..0x20d0a0] // GlobalBlock struct @ 0x743330
DYVal __global_block_invoke_0x20d09c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3170a8(arg0, arg1, arg2, arg3);
}

// [0x20d0a0..0x20d0d8] // GlobalBlock struct @ 0x743310
DYVal __global_block_invoke_0x20d0a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88bb08 != -1) goto label_0x20d0b4;
    return hook_or_fn_0x211f50(arg0, arg1, arg2, arg3);

label_0x20d0b4: ;
    r1 = DYCallSDK(dispatch_once, 0x88bb08, __global_block_0x212338);
    return hook_or_fn_0x211f50(r1, __global_block_0x212338);
}

// [0x20d0d8..0x20d0fc] // GlobalBlock struct @ 0x7432d0 | Keys: DYInsChatTimeSettings
DYVal __global_block_invoke_0x20d0d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d0fc(@"DYInsChatTimeSettings", @"时间标签样式与格式设置", @"位置 / 格式", @"chatTime");
}

// [0x20d0fc..0x20d168]
DYVal hook_or_fn_0x20d0fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x4c2740(arg0, arg1, arg2, &local_0x8);
    return r1;
}

// [0x20d168..0x20d1a4]
DYVal hook_or_fn_0x20d168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x20a8b4(arg0[0x20], arg1, arg2, arg3);
    if (!r1) goto label_0x20d194;
    r2 = hook_or_fn_0x1912a8(arg2, r1, arg2, arg3);
    return arg2;

label_0x20d194: ;
    return (DYVal)DYVal();
}

// [0x20d1a4..0x20d1fc] // GlobalBlock struct @ 0x743290 | Keys: DYInsChatTimeEnabled
DYVal __global_block_invoke_0x20d1a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsChatTimeEnabled", @"聊天时间标签", @"在每条消息旁显示精确时间，适配原版与 DySkin 全部聊天样式", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x20d1fc, @"在每条消息旁显示精确时间，适配原版与 DySkin 全部聊天样式", arg3);
    return r1;
}

// [0x20d1fc..0x20d22c] // GlobalBlock struct @ 0x7432b0 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x20d1fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DYInsSparkPreferencesChangedNotification", 0);
    r3 = hook_or_fn_0x1fbc0c(r1, arg1, @"DYInsSparkPreferencesChangedNotification", 0);
    return hook_or_fn_0x4b5278(r3, arg1, @"DYInsSparkPreferencesChangedNotification", 0);
}

// [0x20d22c..0x20d250] // GlobalBlock struct @ 0x743270 | Keys: DYInsFansQuerySettings
DYVal __global_block_invoke_0x20d22c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d0fc(@"DYInsFansQuerySettings", @"星牌查询设置与主播库", @"主播库 / 外观", @"fansQuery");
}

// [0x20d250..0x20d2a8] // GlobalBlock struct @ 0x743230 | Keys: DYInsFansProfileLevel
DYVal __global_block_invoke_0x20d250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsFansProfileLevel", @"主页显示消费等级胶囊", @"在个人主页资料区展示消费荣誉等级", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x20d2a8, @"在个人主页资料区展示消费荣誉等级", arg3);
    return r1;
}

// [0x20d2a8..0x20d2d4] // GlobalBlock struct @ 0x743250 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x20d2a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DYInsSparkPreferencesChangedNotification", 0);
    return r1;
}

// [0x20d2d4..0x20d32c] // GlobalBlock struct @ 0x7431f0 | Keys: DYInsFansQueryEnabled
DYVal __global_block_invoke_0x20d2d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsFansQueryEnabled", @"星牌查询", @"在原版、DySkin 与 Ins 主页显示星牌入口，支持查消费等级与灯牌", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x20d32c, @"在原版、DySkin 与 Ins 主页显示星牌入口，支持查消费等级与灯牌", arg3);
    return r1;
}

// [0x20d32c..0x20d358] // GlobalBlock struct @ 0x743210 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x20d32c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DYInsSparkPreferencesChangedNotification", 0);
    return hook_or_fn_0x4b5278(r1, arg1, @"DYInsSparkPreferencesChangedNotification", 0);
}

// [0x20d358..0x20d37c] // GlobalBlock struct @ 0x7431d0 | Keys: DYInsLiveAutoPointsManage
DYVal __global_block_invoke_0x20d358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d0fc(@"DYInsLiveAutoPointsManage", @"自动领积分设置", @"间隔 / 状态", @"livePoints");
}

// [0x20d37c..0x20d398] // GlobalBlock struct @ 0x7431b0 | Keys: DYInsLiveAutoPointsEnabled
DYVal __global_block_invoke_0x20d37c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveAutoPointsEnabled", @"直播自动领积分", @"前台观看直播时静默领取已完成任务的积分", arg3);
}

// [0x20d398..0x20d3d8]
DYVal hook_or_fn_0x20d398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(arg0, arg1, arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x20d3d8, arg2, arg3);
    return r1;
}

// [0x20d3d8..0x20d408] // GlobalBlock struct @ 0x7434d0 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x20d3d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DYInsSparkPreferencesChangedNotification", 0);
    return hook_or_fn_0x304da4(r1, arg1, @"DYInsSparkPreferencesChangedNotification", 0);
}

// [0x20d408..0x20d42c] // GlobalBlock struct @ 0x743190 | Keys: DYInsLiveFansCheckinManage
DYVal __global_block_invoke_0x20d408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d0fc(@"DYInsLiveFansCheckinManage", @"主播名单与签到时间", @"配置计划", @"fansCheckin");
}

// [0x20d42c..0x20d448] // GlobalBlock struct @ 0x743170 | Keys: DYInsLiveFansCheckinEnabled
DYVal __global_block_invoke_0x20d42c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveFansCheckinEnabled", @"粉丝团自动签到", @"按选定主播与时间每日免费签到，不扣钻石", arg3);
}

// [0x20d448..0x20d46c] // GlobalBlock struct @ 0x743150 | Keys: DYInsLiveSuperLuckyManage
DYVal __global_block_invoke_0x20d448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d0fc(@"DYInsLiveSuperLuckyManage", @"超级福袋设置与记录", @"提醒 / 记录", @"superLucky");
}

// [0x20d46c..0x20d488] // GlobalBlock struct @ 0x743130 | Keys: DYInsLiveSuperLuckyAutoDismiss
DYVal __global_block_invoke_0x20d46c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveSuperLuckyAutoDismiss", @"超级福袋未中奖自动关闭", @"仅关闭明确未中奖的结果弹窗", arg3);
}

// [0x20d488..0x20d4a4] // GlobalBlock struct @ 0x743110 | Keys: DYInsLiveSuperLuckyEnabled
DYVal __global_block_invoke_0x20d488(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveSuperLuckyEnabled", @"超级福袋助手", @"自动识别免费条件并报名超级福袋，支持开奖前提醒", arg3);
}

// [0x20d4a4..0x20d4c0] // GlobalBlock struct @ 0x7430f0 | Keys: DYInsProLiveLuckyAutoDismiss
DYVal __global_block_invoke_0x20d4a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsProLiveLuckyAutoDismiss", @"普通福袋未中奖自动关闭", @"自动关闭普通福袋明确未中奖的结果弹窗", arg3);
}

// [0x20d4c0..0x20d4e4] // GlobalBlock struct @ 0x7430d0 | Keys: DYInsLiveRedEnvelopeManage
DYVal __global_block_invoke_0x20d4c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d0fc(@"DYInsLiveRedEnvelopeManage", @"红包助手设置与记录", @"策略 / 记录", @"redEnvelope");
}

// [0x20d4e4..0x20d500] // GlobalBlock struct @ 0x7430b0 | Keys: DYInsLiveRedEnvelopeAutoDismiss
DYVal __global_block_invoke_0x20d4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveRedEnvelopeAutoDismiss", @"红包未中奖自动关闭", @"仅关闭明确未中奖弹窗，保留中奖与待开奖页面", arg3);
}

// [0x20d500..0x20d51c] // GlobalBlock struct @ 0x743090 | Keys: DYInsLiveRedEnvelopeEnabled
DYVal __global_block_invoke_0x20d500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveRedEnvelopeEnabled", @"红包助手（自动抢红包）", @"自动识别并参与当前直播间免费红包", arg3);
}

// [0x20d51c..0x20d540] // GlobalBlock struct @ 0x743070 | Keys: DYInsLiveLampManage
DYVal __global_block_invoke_0x20d51c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d0fc(@"DYInsLiveLampManage", @"灯牌助手说明", @"查看规则", @"lamp");
}

// [0x20d540..0x20d55c] // GlobalBlock struct @ 0x743050 | Keys: DYInsLiveLampEnabled
DYVal __global_block_invoke_0x20d540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveLampEnabled", @"灯牌助手（自动续灯）", @"已点亮灯牌进房自动花费 1 钻续灯，每天限一次", arg3);
}

// [0x20d55c..0x20d580] // GlobalBlock struct @ 0x743030 | Keys: DYInsLiveIdentityManage
DYVal __global_block_invoke_0x20d55c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d0fc(@"DYInsLiveIdentityManage", @"直播身份与 ttwid 设置", @"配置身份", @"liveIdentity");
}

// [0x20d580..0x20d59c] // GlobalBlock struct @ 0x743010 | Keys: DYInsLiveIdentityEnabled
DYVal __global_block_invoke_0x20d580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveIdentityEnabled", @"直播身份（游客 / 隐身进房）", @"使用独立游客 ttwid 隐身进入直播间，不留互动痕迹", arg3);
}

// [0x20d59c..0x20d5c0] // GlobalBlock struct @ 0x742ff0 | Keys: DYInsLiveTimedDanmakuManage
DYVal __global_block_invoke_0x20d59c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d0fc(@"DYInsLiveTimedDanmakuManage", @"定时弹幕设置", @"模式 / 间隔", @"liveTools");
}

// [0x20d5c0..0x20d5dc] // GlobalBlock struct @ 0x742fd0 | Keys: DYInsLiveTimedDanmakuEnabled
DYVal __global_block_invoke_0x20d5c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveTimedDanmakuEnabled", @"直播定时弹幕", @"按设定间隔自动发送预选弹幕，在悬浮菜单打开编辑", arg3);
}

// [0x20d5dc..0x20d5f8] // GlobalBlock struct @ 0x742fb0 | Keys: DYInsLiveSeatAudienceEnabled
DYVal __global_block_invoke_0x20d5dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveSeatAudienceEnabled", @"连线主播人数", @"PK 与多人连线时分别显示各连麦主播房间人数", arg3);
}

// [0x20d5f8..0x20d614] // GlobalBlock struct @ 0x742f90 | Keys: DYInsLivePKBarEnabled
DYVal __global_block_invoke_0x20d5f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLivePKBarEnabled", @"PK 实时进度条", @"显示双方实时精确分与分差，亦可在悬浮菜单切换", arg3);
}

// [0x20d614..0x20d638] // GlobalBlock struct @ 0x742f70 | Keys: DYInsLiveAnalysisSettings
DYVal __global_block_invoke_0x20d614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d0fc(@"DYInsLiveAnalysisSettings", @"直播数据分析设置", @"榜单 / 字段", @"liveAnalysis");
}

// [0x20d638..0x20d654] // GlobalBlock struct @ 0x742f50 | Keys: DYInsLiveAnalysisEnabled
DYVal __global_block_invoke_0x20d638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLiveAnalysisEnabled", @"直播数据分析", @"主播数据、贡献榜与本场礼物明细，可在悬浮菜单一键查看", arg3);
}

// [0x20d654..0x20d678] // GlobalBlock struct @ 0x742f10 | Keys: DYInsLiveMysteryRevealSettings
DYVal __global_block_invoke_0x20d654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsLiveMysteryRevealSettings", @"神秘人反查设置与名单", @"设置 / 名单", __global_block_0x20d678);
}

// [0x20d678..0x20d6b0] // GlobalBlock struct @ 0x742f30 | Refs: DILiveMysterySettingsVC
DYVal __global_block_invoke_0x20d678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DILiveMysterySettingsVC"), @selector(new));
    if (!r1) goto label_0x20d6a0;
    r2 = hook_or_fn_0x1912a8(arg2, r1, arg2, arg3);
    return arg2;

label_0x20d6a0: ;
    return (DYVal)DYVal();
}

// [0x20d6b0..0x20d708] // GlobalBlock struct @ 0x742ed0 | Keys: DYInsLiveMysteryRevealEnabled
DYVal __global_block_invoke_0x20d6b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsLiveMysteryRevealEnabled", @"查看神秘人真实信息", @"识别神秘人 / dou+数字 / 深度匿名并反查真实资料", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x20d708, @"识别神秘人 / dou+数字 / 深度匿名并反查真实资料", arg3);
    return r1;
}

// [0x20d708..0x20d740] // GlobalBlock struct @ 0x742ef0 | Keys: DYInsLiveMysteryRevealEnabled | Refs: NSUserDefaults
DYVal __global_block_invoke_0x20d708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsLiveMysteryRevealEnabled");
    if (!r2) goto label_0x20d738;
    r3 = hook_or_fn_0x201200(r1, arg1, @"DYInsLiveMysteryRevealEnabled", arg3);

label_0x20d738: ;
    return hook_or_fn_0x4b5278();
}

// [0x20d740..0x20d764] // GlobalBlock struct @ 0x742e90 | Keys: DYInsLocalProfileStatsManage
DYVal __global_block_invoke_0x20d740(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsLocalProfileStatsManage", @"配置本地主页数字", @"进入设置", __global_block_0x20d764);
}

// [0x20d764..0x20d79c] // GlobalBlock struct @ 0x742eb0 | Refs: DY778DisplayStatsSettingsController
DYVal __global_block_invoke_0x20d764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778DisplayStatsSettingsController"), @selector(new));
    if (!r1) goto label_0x20d78c;
    r2 = hook_or_fn_0x1912a8(arg2, r1, arg2, arg3);
    return arg2;

label_0x20d78c: ;
    return (DYVal)DYVal();
}

// [0x20d79c..0x20d7b8] // GlobalBlock struct @ 0x742e70 | Keys: DYInsLocalProfileStatsEnabled
DYVal __global_block_invoke_0x20d79c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsLocalProfileStatsEnabled", @"本地主页自定义", @"自定义本机主页与作品显示数字，仅本机生效", arg3);
}

// [0x20d7b8..0x20d7dc] // GlobalBlock struct @ 0x742e30 | Keys: DYInsListBatchClearManage
DYVal __global_block_invoke_0x20d7b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsListBatchClearManage", @"打开列表批量清理管理", @"批量清理", __global_block_0x20d7dc);
}

// [0x20d7dc..0x20d814] // GlobalBlock struct @ 0x742e50 | Refs: DY778ListClearSettingsViewController
DYVal __global_block_invoke_0x20d7dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778ListClearSettingsViewController"), @selector(new));
    if (!r1) goto label_0x20d804;
    r2 = hook_or_fn_0x1912a8(arg2, r1, arg2, arg3);
    return arg2;

label_0x20d804: ;
    return (DYVal)DYVal();
}

// [0x20d814..0x20d830] // GlobalBlock struct @ 0x742e10 | Keys: DYInsListBatchClearEnabled
DYVal __global_block_invoke_0x20d814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsListBatchClearEnabled", @"列表批量清理", @"批量清理推荐 / 收藏 / 喜欢作品与关注列表", arg3);
}

// [0x20d830..0x20d84c] // GlobalBlock struct @ 0x742df0 | Keys: DYInsRecordExtendedDuration
DYVal __global_block_invoke_0x20d830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x20d398(@"DYInsRecordExtendedDuration", @"拍摄增强（延长录制时长）", @"普通视频可拍上限延长至 99999 秒，重进拍摄页生效", arg3);
}

// [0x20d8c8..0x20dba0] // Refs: UIView
DYVal hook_or_fn_0x20d8c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x0, local_0x48;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x88e088)), 0x88be2c, arg2, arg3);
    if (!r1) goto label_0x20db70;
    r2 = hook_or_fn_0x20de44(r1, 0x88be2c, arg2, arg3);
    if (!r2) goto label_0x20db70;
    r3 = hook_or_fn_0x20de6c((*DYVal(0x88e088)), 0x88be2c, arg2, arg3);
    if (!r3) goto label_0x20d984;
    r4 = DYMsg((*DYVal(0x88e088)), @selector(window));
    if (!r4) goto label_0x20d988;
    r5 = DYMsg(r3, @selector(window));
    r6 = DYMsg((*DYVal(0x88e088)), @selector(window));
    if (r5 == r6) goto label_0x20dabc;

label_0x20d984: ;
    r7 = hook_or_fn_0x20df7c((*DYVal(0x88e088)));
    if (!r7) goto label_0x20da14;
    r8 = DYMsg((*DYVal(0x88e088)), @selector(bounds));
    r9 = DYMsg(r1, @selector(isHidden));
    if ((r9 & 1)) goto label_0x20d9c8;
    r10 = DYMsg(r1, @selector(frame));
    r11 = DYCallSDK(CGRectGetHeight, r10);
    r12 = DYCallSDK(CGRectGetHeight, r11);
    if (d12 <= (d0 + -0.5)) goto label_0x20db70;

label_0x20d9c8: ;
    r13 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x48);

label_0x20da0c: ;
    goto label_0x20db70;
    r14 = DYMsg(r1, @selector(isHidden));
    if (((d8 > 0.5) ? DYVal(0 ) : DYVal(0)) == r14) goto label_0x20da30;
    r15 = DYMsg(r1, @selector(setHidden:), ((d8 > 0.5) ? DYVal(0 ) : DYVal(0)));

label_0x20da30: ;
    if ((((d8 > 0.5) ? DYVal(0 ) : DYVal(0)) & 1)) goto label_0x20db70;
    r16 = DYMsg((*DYVal(0x88e088)), @selector(bounds));
    r17 = DYMsg(r1, @selector(frame));
    r18 = DYCallSDK(CGRectEqualToRect, r17);
    if ((r18 & 1)) goto label_0x20db70;
    r19 = DYCallSDK(CGRectGetHeight, r18);
    r20 = DYMsg(r1, @selector(frame));
    r21 = DYCallSDK(CGRectGetHeight, r20);
    if (d12 <= (d0 + 0.5)) goto label_0x20db68;
    r22 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    goto label_0x20da0c;

label_0x20dabc: ;
    r23 = DYMsg((*DYVal(0x88e088)), @selector(superview));
    if (!r23) goto label_0x20d988;
    r24 = DYMsg((*DYVal(0x88e088)), @selector(superview));
    r25 = DYMsg((*DYVal(0x88e098)), @selector(isDescendantOfView:), r24);
    if (!r25) goto label_0x20d984;
    r26 = DYMsg(objc_getClass("UIView"), @selector(bounds));
    r27 = DYMsg(objc_getClass("UIView"), @selector(convertRect:toView:), (*DYVal(0x88e088)), v3);
    r28 = DYMsg((*DYVal(0x88e088)), @selector(bounds));
    r29 = DYCallSDK(CGRectGetMinX, r28, (*DYVal(0x88e088)));
    if (d0 > 0.5) goto label_0x20d984;
    r30 = DYCallSDK(CGRectGetMaxX, r29, (*DYVal(0x88e088)));
    if (d0 > (d14 + -0.5)) goto label_0x20d984;
    r31 = DYCallSDK(CGRectGetMaxY, r30, (*DYVal(0x88e088)));
    if (d0 > (d13 + -0.5)) goto label_0x20d984;
    r32 = DYCallSDK(CGRectGetMinY, r31, (*DYVal(0x88e088)));
    goto label_0x20d988;

label_0x20db68: ;
    r33 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return (*DYVal(0x88e088));

label_0x20d988: ;
label_0x20da14: ;
label_0x20db70: ;
    return (DYVal)DYVal();
}

// [0x20dba0..0x20dbb8]
DYVal hook_or_fn_0x20dba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0) goto label_0x20dbb4;
    return hook_or_fn_0x20dbb8(arg0, arg0, 0, arg1);

label_0x20dbb4: ;
    return v0;
}

// [0x20dbb8..0x20dd6c] // Refs: UIControl, UIImageView, UILabel, UIVisualEffectView
DYVal hook_or_fn_0x20dbb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d8 = 0.0, d9 = 0.0;
    if (arg2 > arg3) goto label_0x20dd54;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x20dd50;

label_0x20dc24: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x20dc34;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r4);
    if ((r5 & 1)) goto label_0x20dd14;
    if ((*DYVal(v8))[0] == 0) goto label_0x20dcdc;
    r6 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r6 & 1)) goto label_0x20dcdc;
    r7 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 > d9) goto label_0x20dcdc;
    r8 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if ((r9 & 1)) goto label_0x20dcdc;
    r10 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r10);
    if ((r11 & 1)) goto label_0x20dcdc;
    r12 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r12);
    if ((r13 & 1)) goto label_0x20dcdc;
    r14 = DYMsg((*DYVal(v8))[0], @selector(backgroundColor));
    r15 = hook_or_fn_0x20dd6c(r14, r12);
    if (!r15) goto label_0x20dcdc;
    r16 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r17 = DYCallSDK(CGRectGetWidth, r16, r12);
    r18 = DYMsg(arg1, @selector(bounds));
    r19 = DYCallSDK(CGRectGetWidth, r18, r12);
    if (d0 <= d10) goto label_0x20dd20;

label_0x20dce4: ;
    r20 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r20);
    if ((r21 & 1)) goto label_0x20dd14;
    r22 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r22);
    if ((r23 & 1)) goto label_0x20dd14;
    r24 = hook_or_fn_0x20dbb8((*DYVal(v8))[0], arg1, (arg2 + 1), arg3);
    if ((0 + 1) < r2) goto label_0x20dc28;
    goto label_0x20dd44;
    r25 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r26 = DYCallSDK(CGRectGetHeight, r25, arg1, (arg2 + 1), arg3);
    if (d8 < d11) goto label_0x20dce4;
    r27 = hook_or_fn_0x20dd9c((*DYVal(v8))[0], arg1, (arg2 + 1), arg3);
    goto label_0x20dce4;
    r28 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r28) goto label_0x20dc24;
    if (stack_chk_guard != arg2) goto label_0x20dd68;
    return arg1;

label_0x20dd68: ;

label_0x20dc28: ;
label_0x20dc34: ;
label_0x20dcdc: ;
label_0x20dd14: ;
label_0x20dd20: ;
label_0x20dd44: ;
label_0x20dd50: ;
label_0x20dd54: ;
    return (DYVal)DYVal();
}

// [0x20dd6c..0x20dd9c]
DYVal hook_or_fn_0x20dd6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x20dd98;
    r1 = DYMsg(arg0, @selector(CGColor));
    r2 = DYCallSDK(CGColorGetAlpha, r1, arg1, arg2, arg3);

label_0x20dd98: ;
    return v0;
}

// [0x20dd9c..0x20de44] // Refs: UIColor
DYVal hook_or_fn_0x20dd9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be2b, arg2, arg3);
    r2 = DYMsg(arg0, @selector(backgroundColor));
    r3 = hook_or_fn_0x20dd6c(r2, 0x88be2b, arg2, arg3);
    if (!r1) goto label_0x20ddf0;
    if ((r3 & 1)) goto label_0x20de20;
    goto label_0x20de38;

label_0x20ddf0: ;
    if (!r3) goto label_0x20de38;
    r4 = DYMsg(arg0, @selector(backgroundColor));
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be2b, r4, 1);
    r6 = DYMsg(g_data_0x88e068, @selector(addObject:), arg0);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(arg0, @selector(setBackgroundColor:), r7);

label_0x20de38: ;
    return arg0;

label_0x20de20: ;
    return (DYVal)DYVal();
}

// [0x20de44..0x20de6c] // Keys: DYInsCommentGlass
DYVal hook_or_fn_0x20de44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x20de64;
    return DKPrefBool(@"DYInsCommentGlass", arg1, arg2, arg3);

label_0x20de64: ;
    return v0;
}

// [0x20de6c..0x20df7c]
DYVal hook_or_fn_0x20de6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x88e098)), 0x88be2c, arg2, arg3);
    if (!r1) goto label_0x20df68;
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88be2d, arg2, arg3);
    if (!r2) goto label_0x20df64;
    r3 = DYMsg(r1, @selector(window));
    if (!r3) goto label_0x20df64;
    if (!r1) goto label_0x20df1c;

label_0x20dee8: ;
    r4 = hook_or_fn_0x20e0a4(r1);
    if (!r4) goto label_0x20df58;
    r5 = hook_or_fn_0x02d268(r1);
    if (d0 > d8) goto label_0x20df58;
    r6 = DYMsg(r1, @selector(superview));
    if (r6) goto label_0x20dee8;
    r7 = DYMsg(r1, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7);
    if (d0 > 2) goto label_0x20df68;
    r9 = DYMsg(r1, @selector(bounds));
    r10 = DYCallSDK(CGRectGetHeight, r9);
    if (d0 > 2) goto label_0x20df68;
    goto label_0x20df6c;

label_0x20df68: ;
    return 0;

label_0x20df1c: ;
label_0x20df58: ;
label_0x20df64: ;
label_0x20df6c: ;
    return (DYVal)DYVal();
}

// [0x20df7c..0x20dfdc]
DYVal hook_or_fn_0x20df7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    if (g_data_0x88be29 <= 1) goto label_0x20dfac;
    g_data_0x88be29 = 0;

label_0x20dfac: ;
    if (g_data_0x88be2a <= 1) goto label_0x20dfd0;
    g_data_0x88be2a = 0;

label_0x20dfd0: ;
    return v0;
}

// [0x20dfdc..0x20e044] // Refs: CATransaction
DYVal hook_or_fn_0x20dfdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(arg0[0x20], @selector(setHidden:), 0);
    r4 = DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r5 = DYMsg(arg0[0x20], @selector(layer));
    r6 = DYMsg(r5, @selector(removeAnimationForKey:), @"bounds");
    r7 = DYMsg(arg0[0x20], @selector(layer));
    r8 = DYMsg(r7, @selector(removeAnimationForKey:), @"position");
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));
}

// [0x20e044..0x20e0a4] // Refs: CATransaction
DYVal hook_or_fn_0x20e044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r4 = DYMsg(arg0[0x20], @selector(layer));
    r5 = DYMsg(r4, @selector(removeAnimationForKey:), @"bounds");
    r6 = DYMsg(arg0[0x20], @selector(layer));
    r7 = DYMsg(r6, @selector(removeAnimationForKey:), @"position");
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));
}

// [0x20e0a4..0x20e0ec]
DYVal hook_or_fn_0x20e0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0;
    if (!arg0) goto label_0x20e0c0;
    r1 = DYMsg(arg0, @selector(isHidden));
    if (!(r1 & 1)) goto label_0x20e0c8;

label_0x20e0c0: ;
    goto label_0x20e0dc;
    r2 = DYMsg(arg0, @selector(alpha));
    return (d0 >= 0.01);

label_0x20e0c8: ;
label_0x20e0dc: ;
    return (DYVal)DYVal();
}

// [0x20e520..0x20e55c]
DYVal hook_or_fn_0x20e520(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88e0c8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2605c4(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x20e554;
    return hook_or_fn_0x20efac(arg0, 26, 0, 0);

label_0x20e554: ;
    return v0;
}

// [0x20e55c..0x20e598]
DYVal hook_or_fn_0x20e55c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88e0d0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2605c4(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x20e590;
    return hook_or_fn_0x20efac(arg0, 26, 0, 0);

label_0x20e590: ;
    return v0;
}

// [0x20e598..0x20e5d4]
DYVal hook_or_fn_0x20e598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88e0d8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2605c4(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x20e5cc;
    return hook_or_fn_0x20efac(arg0, 26, 0, 0);

label_0x20e5cc: ;
    return v0;
}

// [0x20e5d4..0x20e684] // Refs: UIColor
DYVal hook_or_fn_0x20e5d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be2b, arg2, arg3);
    if (r1) goto label_0x20e628;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be2f, arg2, arg3);
    if (!r2) goto label_0x20e66c;

label_0x20e628: ;
    r3 = hook_or_fn_0x20dd6c(arg2);
    if (!r1) goto label_0x20e664;
    if (!r3) goto label_0x20e66c;

label_0x20e640: ;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    return (g_data_0x88e0e8)(arg0, arg1, r4);
    goto label_0x20e678;
    if ((r3 & 1)) goto label_0x20e640;

label_0x20e66c: ;
    return (g_data_0x88e0e8)(arg0, arg1, arg2);

label_0x20e678: ;
    return arg2;

label_0x20e664: ;
    return (DYVal)DYVal();
}

// [0x20e684..0x20e6e4]
DYVal hook_or_fn_0x20e684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88e0f8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x20e6dc;
    if (arg0 == (*DYVal(0x88e098))) goto label_0x20e6c4;
    return (*DYVal(0x88e098));

label_0x20e6c4: ;
    r3 = hook_or_fn_0x20de44();
    if (!r3) goto label_0x20e6dc;
    return hook_or_fn_0x20f4d4(arg0);

label_0x20e6dc: ;
    return v0;
}

// [0x20e6e4..0x20e744]
DYVal hook_or_fn_0x20e6e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88e100)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x20e73c;
    if (arg0 == (*DYVal(0x88e098))) goto label_0x20e724;
    return (*DYVal(0x88e098));

label_0x20e724: ;
    r3 = hook_or_fn_0x20de44();
    if (!r3) goto label_0x20e73c;
    return hook_or_fn_0x20f4d4(arg0);

label_0x20e73c: ;
    return v0;
}

// [0x20e744..0x20e7a4]
DYVal hook_or_fn_0x20e744(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88e108)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x20e79c;
    if (arg0 == (*DYVal(0x88e098))) goto label_0x20e784;
    return (*DYVal(0x88e098));

label_0x20e784: ;
    r3 = hook_or_fn_0x20de44();
    if (!r3) goto label_0x20e79c;
    return hook_or_fn_0x20f4d4(arg0);

label_0x20e79c: ;
    return v0;
}

// [0x20e7a4..0x20e7e0]
DYVal hook_or_fn_0x20e7a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88e128)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x20e7d8;
    return hook_or_fn_0x20ee18(arg0, 26, 0, 0);

label_0x20e7d8: ;
    return v0;
}

// [0x20e7e0..0x20e81c]
DYVal hook_or_fn_0x20e7e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88e138)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x20e814;
    return hook_or_fn_0x20ee18(arg0, 26, 0, 0);

label_0x20e814: ;
    return v0;
}

// [0x20e81c..0x20e868]
DYVal hook_or_fn_0x20e81c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88e178 != -1) goto label_0x20e850;

label_0x20e838: ;
    return g_data_0x88e170;

label_0x20e850: ;
    r1 = DYCallSDK(dispatch_once, 0x88e178, __global_block_0x20edf4);
    goto label_0x20e838;
    return (DYVal)DYVal();
}

// [0x20e868..0x20ea18] // Refs: NSNumber
DYVal hook_or_fn_0x20e868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v0, v30;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d12 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = (g_data_0x88e148)(arg0, arg1, v30, arg3);
    if (!arg0) goto label_0x20e9e0;
    r2 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x20e9e0;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be35, v30, arg3);
    if (!r3) goto label_0x20e8d8;
    r4 = DYMsg(r3, @selector(doubleValue));
    goto label_0x20e8dc;

label_0x20e8d8: ;

label_0x20e8dc: ;
    r5 = hook_or_fn_0x20de44();
    if (!(r5 & 1)) goto label_0x20e9bc;
    if (!(*DYVal(0x88e088))) goto label_0x20e9b4;
    r6 = DYMsg(arg0, @selector(isDescendantOfView:), (*DYVal(0x88e088)));
    if (!r6) goto label_0x20e9b4;
    r7 = DYMsg(arg0, @selector(superview));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8, (*DYVal(0x88e088)));
    r10 = DYMsg(arg0, @selector(frame));
    r11 = DYCallSDK(CGRectGetMaxY, r10, (*DYVal(0x88e088)));
    if (d10 < 200) goto label_0x20e9b0;
    if ((d10 - d0) > 130) goto label_0x20e9b0;
    r12 = DYMsg(arg0, @selector(setFrame:), CGRectMake(130, d1, d2, (d10 - d12)));
    if (130 <= 1) goto label_0x20e9b0;
    r13 = DYMsg(arg0, @selector(contentInset));
    r14 = DYMsg(arg0, @selector(setContentInset:), (*DYVal(0x88e088)));
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 130);
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be35, r15, 1);
    goto label_0x20e9dc;
    if (d8 <= 0.5) goto label_0x20e9dc;
    r17 = DYMsg(arg0, @selector(contentInset));
    r18 = DYMsg(arg0, @selector(setContentInset:), r15);
    r19 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be35, 0, 1);
    r20 = hook_or_fn_0x20de44(arg0, 0x88be35, 0, 1);
    if (!r20) goto label_0x20ea10;
    r21 = hook_or_fn_0x20e81c(r20, 0x88be35, 0, 1);
    if (!r21) goto label_0x20ea10;
    return hook_or_fn_0x20eae0(arg0, r21, 0, v30);

label_0x20ea10: ;
    return v0;

label_0x20e9b0: ;
label_0x20e9b4: ;
label_0x20e9bc: ;
label_0x20e9dc: ;
label_0x20e9e0: ;
    return (DYVal)DYVal();
}

// [0x20ea18..0x20ea88] // Refs: UIColor
DYVal hook_or_fn_0x20ea18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x20de44(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x20ea60;
    r2 = hook_or_fn_0x20de6c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x20ea60;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x20ea7c;

label_0x20ea60: ;
    r4 = (g_data_0x88e158)(arg0, r3);

label_0x20ea7c: ;
    return r4;
}

// [0x20ea88..0x20eae0]
DYVal hook_or_fn_0x20ea88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x20de44(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x20eabc;
    g_data_0x88e0b0 = (g_data_0x88e0b0 + 1);
    goto label_0x20ead0;

label_0x20eabc: ;
    r2 = (g_data_0x88e168)(arg0, 0, arg2);
    return r2;

label_0x20ead0: ;
    return (DYVal)DYVal();
}

// [0x20eae0..0x20ed94] // Refs: NSNumber, UIImageView, UILabel
DYVal hook_or_fn_0x20eae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    if (arg2 > 3) goto label_0x20ed7c;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r2) goto label_0x20ed78;

label_0x20eb40: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x20eb54;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x20eb54: ;
    r4 = DYCallSDK(objc_opt_isKindOfClass, v8[0], arg1);
    if (!(r4 & 1)) goto label_0x20ebb8;
    r5 = DYMsg(v8[0], @selector(superview));
    if (!r5) goto label_0x20ed4c;
    r6 = hook_or_fn_0x20e0a4(v8[0], arg1);
    if (!(r6 & 1)) goto label_0x20ebe4;
    r7 = DYMsg(v8[0], @selector(backgroundColor));
    r8 = hook_or_fn_0x20dd6c(r7, arg1);
    if (!(r8 & 1)) goto label_0x20ec40;
    goto label_0x20ec64;
    r9 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if ((r10 & 1)) goto label_0x20ed54;
    r11 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r11);
    if ((r12 & 1)) goto label_0x20ed54;
    r13 = hook_or_fn_0x20eae0(v8[0], arg1, (arg2 + 1));
    goto label_0x20ed54;
    r14 = DYMsg(r5, @selector(subviews));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (!r15) goto label_0x20ed48;

label_0x20ec0c: ;
    if ((*DYVal(v8)) == (*DYVal(arg2))) goto label_0x20ec1c;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = hook_or_fn_0x20ed94((*DYVal(v8))[0]);
    if ((0 + 1) < r15) goto label_0x20ec10;
    r18 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (r18) goto label_0x20ec0c;
    goto label_0x20ed44;

label_0x20ec40: ;
    r19 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be2b);
    if (!r19) goto label_0x20ebe8;

label_0x20ec64: ;
    r20 = hook_or_fn_0x20dd9c(v8[0]);
    r21 = DYMsg(v8[0], @selector(frame));
    r22 = DYMsg(r5, @selector(subviews));
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (!r23) goto label_0x20ed60;

label_0x20ec9c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x20ecac;
    r24 = DYCallSDK(objc_enumerationMutation, r22);

label_0x20ecac: ;
    if (v8[0] == v8[0]) goto label_0x20ed28;
    r25 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be33);
    if (r25) goto label_0x20ed28;
    r26 = DYMsg(v8[0], @selector(isHidden));
    if ((r26 & 1)) goto label_0x20ed28;
    r27 = DYMsg(v8[0], @selector(frame));
    r28 = DYCallSDK(CGRectContainsRect, r27, 0x88be33);
    if (!r28) goto label_0x20ed28;
    r29 = DYMsg(v8[0], @selector(isHidden));
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r29);
    r31 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88be33, r30, 1);
    r32 = DYMsg(g_data_0x88e070, @selector(addObject:), v8[0]);
    r33 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r23) goto label_0x20eca0;
    r34 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (r34) goto label_0x20ec9c;

label_0x20ed44: ;
    if ((0 + 1) < (0 + 1)) goto label_0x20eb48;
    goto label_0x20ed68;

label_0x20ed60: ;
    goto label_0x20ed48;
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r35) goto label_0x20eb40;
    if (stack_chk_guard != v8) goto label_0x20ed90;
    return r34;

label_0x20ed90: ;

label_0x20eb48: ;
label_0x20ebb8: ;
label_0x20ebe4: ;
label_0x20ebe8: ;
label_0x20ec10: ;
label_0x20ec1c: ;
label_0x20eca0: ;
label_0x20ed28: ;
label_0x20ed48: ;
label_0x20ed4c: ;
label_0x20ed54: ;
label_0x20ed68: ;
label_0x20ed78: ;
label_0x20ed7c: ;
    return (DYVal)DYVal();
}

// [0x20ed94..0x20edf4]
DYVal hook_or_fn_0x20ed94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be33, arg2, arg3);
    if (!r1) goto label_0x20ede4;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be33, 0, 1);
    r3 = DYMsg(g_data_0x88e070, @selector(removeObject:), arg0);
    r4 = DYMsg(r1, @selector(boolValue));
    r5 = DYMsg(arg0, @selector(setHidden:), r4);
    return arg0;

label_0x20ede4: ;
    return (DYVal)DYVal();
}

// [0x20edf4..0x20ee18] // GlobalBlock struct @ 0x7436e0 | Refs: AWECommentPanelListSwiftImpl.CommentFoldDisplayView
DYVal __global_block_invoke_0x20edf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88e170 = DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentFoldDisplayView");
    return DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentFoldDisplayView");
}

// [0x20ee18..0x20ee98]
DYVal hook_or_fn_0x20ee18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x20de44(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x20ee8c;
    r2 = DYMsg(g_data_0x88e0a0, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x20ee98(r2, arg1, arg0, arg3);
    r4 = hook_or_fn_0x20de6c(r3, arg1, arg0, arg3);
    if (!r4) goto label_0x20ee70;
    if (!(*DYVal(0x88e098))) goto label_0x20ee8c;
    r5 = hook_or_fn_0x20f4d4((*DYVal(0x88e098)), arg1, arg0, arg3);
    goto label_0x20ee88;
    if (!(*DYVal(0x88e0a8))) goto label_0x20ee54;
    r6 = hook_or_fn_0x20efac((*DYVal(0x88e0a8)), arg1, arg0, arg3);

label_0x20ee8c: ;
    return arg0;

label_0x20ee54: ;
label_0x20ee70: ;
label_0x20ee88: ;
    return (DYVal)DYVal();
}

// [0x20ee98..0x20efac]
DYVal hook_or_fn_0x20ee98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v3, v30, v8;
    r1 = hook_or_fn_0x20de44(v30, arg1, arg2, arg3);
    if (!r1) goto label_0x20ef78;
    r2 = hook_or_fn_0x20de6c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x20ef74;
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(r2, @selector(convertRect:toView:), 0, arg3);
    r5 = DYMsg(g_data_0x88e0a0, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x20ef70;

label_0x20ef00: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x20ef10;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(window));
    if (!r8) goto label_0x20ef5c;
    r9 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r10 = DYMsg((*DYVal(v8))[0], @selector(convertRect:toView:), 0, v3);
    r11 = DYCallSDK(CGRectInset, r10, 0);
    r12 = DYCallSDK(CGRectContainsRect, r11, 0);
    if (!r12) goto label_0x20ef5c;
    r13 = hook_or_fn_0x20dd9c((*DYVal(v8))[0], 0);
    if ((0 + 1) < r6) goto label_0x20ef04;
    r14 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x20ef00;

label_0x20ef78: ;
    if (stack_chk_guard != v8) goto label_0x20efa8;
    return v30;

label_0x20efa8: ;

label_0x20ef04: ;
label_0x20ef10: ;
label_0x20ef5c: ;
label_0x20ef70: ;
label_0x20ef74: ;
    return (DYVal)DYVal();
}

// [0x20efac..0x20f4d4] // Refs: AWECommentInputViewSwiftImpl.CommentInputContainerView, CATransaction, NSArray, UITraitUserInterfaceStyle
DYVal hook_or_fn_0x20efac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v22, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x45cbb0(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x20efd8;
    r2 = hook_or_fn_0x3a3a50(arg0, v30, arg2, arg3);
    goto label_0x20efdc;

label_0x20efd8: ;

label_0x20efdc: ;
    r3 = hook_or_fn_0x20de44();
    if ((v22 & 1)) goto label_0x20eff4;
    if (!g_data_0x88be30) goto label_0x20f4bc;

label_0x20eff4: ;
    r4 = hook_or_fn_0x02c784(arg0, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController");
    r5 = DYMsg(r4, @selector(isViewLoaded));
    if (!r5) goto label_0x20f02c;
    r6 = DYMsg(r4, @selector(view));
    goto label_0x20f030;

label_0x20f02c: ;
    if (!0) goto label_0x20f4b8;
    if (!DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView")) goto label_0x20f0c0;
    r7 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r7) goto label_0x20f0c0;
    r8 = DYMsg(arg0, @selector(view));
    r9 = DYMsg(r8, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r10) goto label_0x20f0b8;

label_0x20f080: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x20f090;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x20f090: ;
    r12 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView"));
    if ((r12 & 1)) goto label_0x20f0c8;
    if ((0 + 1) < r10) goto label_0x20f084;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r13) goto label_0x20f080;

label_0x20f0b8: ;
    goto label_0x20f0cc;

label_0x20f0c0: ;
    goto label_0x20f0d0;
    r14 = hook_or_fn_0x21052c(arg0, 0, 0, v22);
    if (!(v22 & 1)) goto label_0x20f2ec;
    r15 = DYMsg(0, @selector(window));
    r16 = DYMsg(r15, @selector(windowScene));
    if (!r16) goto label_0x20f178;
    if (r16 == (*DYVal(0x88e080))) goto label_0x20f178;
    (*DYVal(0x88e080)) = /* weak */ r16;
    r17 = DYMsg(objc_getClass("UITraitUserInterfaceStyle"), @selector(class));
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 1);
    r19 = DYMsg(r16, @selector(registerForTraitChanges:withHandler:), r18, __global_block_0x210d70);
    r20 = hook_or_fn_0x20fd64(0, r16, r18, __global_block_0x210d70);
    r21 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r22 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r23 = hook_or_fn_0x20fa60(0, 0, 0, __global_block_0x210d70);
    if (!r23) goto label_0x20f4a8;
    (*DYVal(0x88e088)) = /* weak */ 0;
    (*DYVal(0x88e0a8)) = /* weak */ arg0;
    r24 = hook_or_fn_0x20fd08(0, r23, 0, __global_block_0x210d70);
    r25 = hook_or_fn_0x20dba0(0, 14, 0, __global_block_0x210d70);
    r26 = hook_or_fn_0x20e0a4(0, 14, 0, __global_block_0x210d70);
    if (!r26) goto label_0x20f294;
    (*DYVal(0x88e098)) = /* weak */ 0;
    r27 = hook_or_fn_0x21046c(0, 0, 0, __global_block_0x210d70);
    r28 = hook_or_fn_0x20dba0(0, 8, 0, __global_block_0x210d70);
    r29 = hook_or_fn_0x210754(0, 0, 0, __global_block_0x210d70);
    r30 = hook_or_fn_0x20f4d4(0, 0, 0, __global_block_0x210d70);
    r31 = hook_or_fn_0x210648(0, 0, 0, __global_block_0x210d70);
    if (!r31) goto label_0x20f290;
    r32 = hook_or_fn_0x20fa60(r31, 1, 1, __global_block_0x210d70);
    if (!r32) goto label_0x20f28c;
    (*DYVal(0x88e090)) = /* weak */ r31;
    r33 = DYMsg(r32, @selector(frame));
    r34 = DYMsg(r31, @selector(bounds));
    r35 = DYCallSDK(CGRectEqualToRect, r34, r31, 1, __global_block_0x210d70);
    if ((r35 & 1)) goto label_0x20f284;
    r36 = DYMsg(r31, @selector(bounds));
    r37 = DYMsg(r32, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r38 = hook_or_fn_0x20fd08(r31, r32, 1, __global_block_0x210d70);
    r39 = hook_or_fn_0x20d8c8(0, r32, 1, __global_block_0x210d70);
    r40 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r41 = hook_or_fn_0x2109bc(r20, r32, 1, __global_block_0x210d70);
    r42 = hook_or_fn_0x20fe80(r23, arg0, 1, __global_block_0x210d70);
    r43 = hook_or_fn_0x20e0a4(0, arg0, 1, __global_block_0x210d70);
    if (!r43) goto label_0x20f2e4;
    r44 = hook_or_fn_0x210cb4(0, arg0, 1, __global_block_0x210d70);
    r45 = hook_or_fn_0x210648(0, arg0, 1, __global_block_0x210d70);
    r46 = hook_or_fn_0x210cb4(r45, arg0, 1, __global_block_0x210d70);

label_0x20f2e4: ;
    r47 = hook_or_fn_0x20ee98();
    goto label_0x20f4b0;

label_0x20f2ec: ;
    r48 = hook_or_fn_0x2105cc();
    r49 = hook_or_fn_0x2105cc(0);
    r50 = hook_or_fn_0x210648(0);
    r51 = hook_or_fn_0x2105cc(r50);
    r52 = DYMsg(g_data_0x88e068, @selector(allObjects));
    r53 = DYMsg(g_data_0x88e068, @selector(removeAllObjects));
    r54 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r54) goto label_0x20f3a4;

label_0x20f34c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x20f35c;
    r55 = DYCallSDK(objc_enumerationMutation, r52);
    r56 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88be2b);
    if (!r56) goto label_0x20f388;
    r57 = DYCallSDK(objc_setAssociatedObject, (*DYVal(v8))[0], 0x88be2b, 0, 1);
    r58 = DYMsg((*DYVal(v8))[0], @selector(setBackgroundColor:), r56);
    if ((0 + 1) < r54) goto label_0x20f350;
    r59 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r59) goto label_0x20f34c;
    r60 = DYMsg(g_data_0x88e070, @selector(allObjects));
    r61 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r61) goto label_0x20f400;

label_0x20f3d4: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x20f3e4;
    r62 = DYCallSDK(objc_enumerationMutation, r60);
    r63 = hook_or_fn_0x20ed94((*DYVal(v8))[0]);
    if ((0 + 1) < r61) goto label_0x20f3d8;
    r64 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r64) goto label_0x20f3d4;

label_0x20f400: ;
    r65 = DYMsg(g_data_0x88e070, @selector(removeAllObjects));
    r66 = DYMsg(g_data_0x88e078, @selector(allObjects));
    r67 = DYMsg(g_data_0x88e078, @selector(removeAllObjects));
    r68 = DYMsg(r66, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r68) goto label_0x20f4a0;

label_0x20f448: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x20f458;
    r69 = DYCallSDK(objc_enumerationMutation, r66);
    r70 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88be34);
    r71 = DYCallSDK(objc_setAssociatedObject, (*DYVal(v8))[0], 0x88be34, 0, 1);
    if (!r70) goto label_0x20f488;
    r72 = DYMsg(r70, @selector(boolValue));
    r73 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), r72);
    if ((0 + 1) < r68) goto label_0x20f44c;
    r74 = DYMsg(r66, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r74) goto label_0x20f448;
    goto label_0x20f4b0;

label_0x20f4a8: ;
    r75 = DYMsg(r70[0xca8], @selector(commit));
    if (stack_chk_guard != v8) goto label_0x20f4d0;
    return arg0;

label_0x20f4d0: ;

label_0x20f030: ;
label_0x20f084: ;
label_0x20f0c8: ;
label_0x20f0cc: ;
label_0x20f0d0: ;
label_0x20f178: ;
label_0x20f284: ;
label_0x20f28c: ;
label_0x20f290: ;
label_0x20f294: ;
label_0x20f350: ;
label_0x20f35c: ;
label_0x20f388: ;
label_0x20f3a4: ;
label_0x20f3d8: ;
label_0x20f3e4: ;
label_0x20f44c: ;
label_0x20f458: ;
label_0x20f488: ;
label_0x20f4a0: ;
label_0x20f4b0: ;
label_0x20f4b8: ;
label_0x20f4bc: ;
    return (DYVal)DYVal();
}

// [0x20f4d4..0x20f83c] // Refs: UIView
DYVal hook_or_fn_0x20f4d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x40, local_0x8, local_0x88;
    DYVal stack_chk_guard, v3, v30, v8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x20f824;
    if ((g_data_0x88be2e & 1)) goto label_0x20f824;
    r1 = hook_or_fn_0x20de44(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x20f824;
    r2 = hook_or_fn_0x20e0a4(arg0, v30, arg2, arg3);
    if (!r2) goto label_0x20f5f8;
    r3 = DYMsg(arg0, @selector(window));
    if (!r3) goto label_0x20f5f8;
    g_data_0x88be2e = 1;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be2c, arg2, arg3);
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, 0x88be2c, arg2, arg3);
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, 0x88be2c, arg2, arg3);
    r9 = DYMsg(arg0, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x88, 16);
    if (!r10) goto label_0x20f600;

label_0x20f598: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x20f5a8;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    if ((*DYVal(v8))[0] == r4) goto label_0x20f5d8;
    r12 = hook_or_fn_0x20f83c((*DYVal(v8))[0], 0);
    if (!r12) goto label_0x20f5d8;
    r13 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r14 = DYCallSDK(CGRectGetMinY, r13, 0);
    if ((0 + 1) < r10) goto label_0x20f59c;
    r15 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x88, 16);
    if (r15) goto label_0x20f598;
    goto label_0x20f604;

label_0x20f5f8: ;
    r16 = hook_or_fn_0x20d8c8();
    goto label_0x20f824;

label_0x20f600: ;
    if (!(*DYVal(0x88e088))) goto label_0x20f658;
    r17 = DYMsg((*DYVal(0x88e088)), @selector(window));
    r18 = DYMsg(arg0, @selector(window));
    if (r17 == r18) goto label_0x20f660;
    goto label_0x20f678;

label_0x20f658: ;
    goto label_0x20f680;
    r19 = DYMsg(arg0, @selector(convertPoint:toView:), (*DYVal(0x88e088)), v3);

label_0x20f680: ;
    if (d9 == 130) goto label_0x20f714;
    r20 = hook_or_fn_0x20fa60(arg0, (((d1 > -0.5) == 0) ? 2 : (2 + 1)), 0);
    if (!r20) goto label_0x20f70c;
    r21 = DYMsg(r20, @selector(setAutoresizingMask:), 0);
    r22 = DYMsg(r20, @selector(setFlexSourceView:), arg0);
    r23 = DYMsg(r20, @selector(frame));
    r24 = DYCallSDK(CGRectEqualToRect, r23, (((d1 > -0.5) == 0) ? 2 : (2 + 1)), arg0);
    if ((r24 & 1)) goto label_0x20f6e8;
    r25 = DYMsg(r20, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r26 = hook_or_fn_0x20fd08(arg0, r20, arg0);
    r27 = DYCallSDK(objc_getAssociatedObject, r20, 0x88be2d, arg0);
    if (!r27) goto label_0x20f72c;

label_0x20f70c: ;
    goto label_0x20f7e4;

label_0x20f714: ;
    if (!r4) goto label_0x20f724;
    r28 = DYMsg(r4, @selector(removeFromSuperview));
    r29 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be2c, 0, 1);

label_0x20f724: ;
    goto label_0x20f7e8;

label_0x20f72c: ;
    if (!(*DYVal(0x88e088))) goto label_0x20f7c8;
    r30 = DYCallSDK(objc_getAssociatedObject, (*DYVal(0x88e088)), 0x88be2c);
    if (!r30) goto label_0x20f7cc;
    r31 = DYCallSDK(objc_getAssociatedObject, r30, 0x88be2d);
    if (!r31) goto label_0x20f7cc;
    if (g_data_0x88e0b8) goto label_0x20f780;
    r32 = hook_or_fn_0x20fd64(r20, 0x88be2d);

label_0x20f780: ;
    r33 = hook_or_fn_0x20fe20();
    r34 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    goto label_0x20f7e0;

label_0x20f7c8: ;
    if (!(*DYVal(0x88e0a8))) goto label_0x20f7e0;

label_0x20f7e8: ;
    r35 = hook_or_fn_0x20d8c8();
    r36 = hook_or_fn_0x20ee98(r35);
    g_data_0x88be2e = 0;
    if (!r20) goto label_0x20f818;
    if (!(*DYVal(0x88e0a8))) goto label_0x20f818;
    r37 = hook_or_fn_0x20fe80(r20, (*DYVal(0x88e0a8)));
    if (stack_chk_guard != v8) goto label_0x20f838;
    return arg0;

label_0x20f838: ;

label_0x20f59c: ;
label_0x20f5a8: ;
label_0x20f5d8: ;
label_0x20f604: ;
label_0x20f660: ;
label_0x20f678: ;
label_0x20f6e8: ;
label_0x20f7cc: ;
label_0x20f7e0: ;
label_0x20f7e4: ;
label_0x20f818: ;
label_0x20f824: ;
    return (DYVal)DYVal();
}

// [0x20f83c..0x20fa60] // Refs: TKKSChatBackingState, UICollectionView, UIControl, UIImageView
DYVal hook_or_fn_0x20f83c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x20f8ac;
    if (arg1 > 4) goto label_0x20f8ac;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x20f8a8;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x20f8a8;
    r3 = DYMsg(arg0, @selector(frame));
    r4 = DYCallSDK(CGRectGetWidth, r3, arg1, v30, arg3);
    if (d0 > 2) goto label_0x20f8a8;
    r5 = DYMsg(arg0, @selector(frame));
    r6 = DYCallSDK(CGRectGetHeight, r5, arg1, v30, arg3);
    if (d0 <= 2) goto label_0x20f8c4;

label_0x20f8a8: ;
    if (stack_chk_guard != v8) goto label_0x20fa5c;
    return 0;
    r7 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7);
    if ((r8 & 1)) goto label_0x20fa48;
    r9 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9);
    if ((r10 & 1)) goto label_0x20fa48;
    r11 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg0, r11);
    if ((r12 & 1)) goto label_0x20fa48;
    r13 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, arg0, r13);
    if ((r14 & 1)) goto label_0x20fa48;
    r15 = DYMsg(objc_getClass("UITextField"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, arg0, r15);
    if ((r16 & 1)) goto label_0x20fa48;
    r17 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, arg0, r17);
    if ((r18 & 1)) goto label_0x20fa48;
    r19 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, arg0, r19);
    if ((r20 & 1)) goto label_0x20fa48;
    r21 = DYMsg(arg0, @selector(subviews));
    r22 = DYMsg(r21, @selector(count));
    if (!r22) goto label_0x20f9c0;
    r23 = DYMsg(arg0, @selector(subviews));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r24) goto label_0x20f9b8;

label_0x20f974: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x20f984;
    r25 = DYCallSDK(objc_enumerationMutation, r23);
    r26 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r26);
    if ((r27 & 1)) goto label_0x20f9a4;
    r28 = hook_or_fn_0x20f83c((*DYVal(v8))[0], (arg1 + 1));
    if ((r28 & 1)) goto label_0x20fa40;
    if ((0 + 1) < r24) goto label_0x20f978;
    r29 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r29) goto label_0x20f974;
    goto label_0x20f8a8;

label_0x20f9c0: ;
    r30 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be2f);
    if (r30) goto label_0x20fa44;
    r31 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be2b);
    if (r31) goto label_0x20fa48;
    r32 = DYMsg(arg0, @selector(backgroundColor));
    if (!r32) goto label_0x20fa50;
    r33 = DYMsg(arg0, @selector(backgroundColor));
    r34 = DYMsg(r33, @selector(CGColor));
    r35 = DYCallSDK(CGColorGetAlpha, r34, 0x88be2b);
    goto label_0x20fa54;

label_0x20fa40: ;

label_0x20fa44: ;

label_0x20fa48: ;
    goto label_0x20f8ac;

label_0x20fa50: ;
    goto label_0x20f8ac;

label_0x20fa5c: ;

label_0x20f8ac: ;
label_0x20f8c4: ;
label_0x20f978: ;
label_0x20f984: ;
label_0x20f9a4: ;
label_0x20f9b8: ;
label_0x20fa54: ;
    return (DYVal)DYVal();
}

// [0x20fa60..0x20fd08] // Refs: DKCommentBarGlassView, DKGlassFlexView, UICornerConfiguration, UICornerRadius
DYVal hook_or_fn_0x20fa60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v0, v2, v30;
    double d8 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be2c, arg2, v30);
    if (r1) goto label_0x20fae4;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(firstObject));
    r4 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg2, v30);
    if (!(r5 & 1)) goto label_0x20fae4;
    goto label_0x20faf4;

label_0x20fae4: ;
    r6 = hook_or_fn_0x21046c(arg0);
    if ((r6 & 1)) goto label_0x20fafc;
    if (!arg2) goto label_0x20fafc;

label_0x20faf4: ;
    goto label_0x20fce0;

label_0x20fafc: ;
    if (0) goto label_0x20fb54;
    r7 = DYMsg((*((0 > 1) ? objc_getClass("DKCommentBarGlassView") : objc_getClass("DKGlassFlexView"))), @selector(class));
    r8 = DYMsg(DYMsg(r7, @selector(alloc)), @selector(initWithEffect:), 0);
    r9 = DYMsg(r8, @selector(setUserInteractionEnabled:), 0);
    r10 = DYMsg(r8, @selector(setAlpha:), 1);
    r11 = DYMsg(r8, @selector(setAutoresizingMask:), 18);
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be2c, r8, 1);
    r13 = DYMsg(g_data_0x88e060, @selector(addObject:), r8);
    g_data_0x88be30 = 1;
    r14 = DYMsg(r8, @selector(setFlexSourceView:), arg0);
    if (0 == 1) goto label_0x20fbb0;
    if (0 != 2) goto label_0x20fc08;
    r15 = DYMsg(objc_getClass("UICornerRadius"), @selector(fixedRadius:), arg0);
    r16 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformRadius:), r15);
    r17 = DYMsg(r8, @selector(setCornerConfiguration:), r16);
    goto label_0x20fcc8;

label_0x20fbb0: ;
    r18 = DYMsg(arg0, @selector(layer));
    r19 = DYMsg(r18, @selector(cornerRadius));
    if (d8 <= 0.0) goto label_0x20fca4;
    r20 = DYMsg(objc_getClass("UICornerRadius"), @selector(fixedRadius:), v2);
    r21 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformRadius:), r20);
    goto label_0x20fcb8;

label_0x20fc08: ;
    r22 = DYMsg(objc_getClass("UICornerRadius"), @selector(fixedRadius:), v2);
    if (r21) goto label_0x20fc34;
    r23 = hook_or_fn_0x45cc34(r22);
    if (0.0 > 0.0) goto label_0x20fcf4;

label_0x20fc34: ;
    r24 = DYMsg(arg0, @selector(layer));
    r25 = DYMsg(r24, @selector(cornerRadius));
    r26 = DYMsg(objc_getClass("UICornerRadius"), @selector(containerConcentricRadiusWithMinimum:), v2);

label_0x20fc74: ;
    r27 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformTopRadius:bottomLeftRadius:bottomRightRadius:), v0, r22, r22);
    r28 = DYMsg(r8, @selector(setCornerConfiguration:), r27);
    goto label_0x20fcc8;

label_0x20fca4: ;
    r29 = DYMsg(v0, @selector(capsuleConfiguration));
    r30 = DYMsg(r8, @selector(setCornerConfiguration:), r29);
    if (d8 <= 0.0) goto label_0x20fccc;
    return r8;

label_0x20fcf4: ;
    r31 = DYMsg(objc_getClass("UICornerRadius"), @selector(fixedRadius:), v2);
    goto label_0x20fc74;

label_0x20fb54: ;
label_0x20fcb8: ;
label_0x20fcc8: ;
label_0x20fccc: ;
label_0x20fce0: ;
    return (DYVal)DYVal();
}

// [0x20fd08..0x20fd64]
DYVal hook_or_fn_0x20fd08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(firstObject));
    if (r2 == arg1) goto label_0x20fd54;
    r3 = DYMsg(arg0, @selector(insertSubview:atIndex:), arg1, 0);
    return arg0;

label_0x20fd54: ;
    return (DYVal)DYVal();
}

// [0x20fd64..0x20fe20]
DYVal hook_or_fn_0x20fd64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x210380(arg0, arg1, arg2, arg3);
    if ((r1 - 1) < 2) goto label_0x20fe10;
    if (!arg0) goto label_0x20fda0;
    r2 = hook_or_fn_0x457224(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x20fda0;
    goto label_0x20fe10;

label_0x20fda0: ;
    r3 = DYMsg(arg0, @selector(window));
    r4 = DYMsg(r3, @selector(windowScene));
    r5 = DYMsg(r4, @selector(traitCollection));
    r6 = DYMsg(r5, @selector(userInterfaceStyle));
    if (((r6 == 0) ? DYVal(g_data_0x88e0b8 ) : DYVal(r6))) goto label_0x20fe08;
    r7 = DYMsg(arg0, @selector(traitCollection));
    r8 = DYMsg(r7, @selector(userInterfaceStyle));

label_0x20fe08: ;
    return ((r8 > 1) ? r8 : (0 + 1));

label_0x20fe10: ;
    return (DYVal)DYVal();
}

// [0x20fe20..0x20fe70] // Keys: DYInsCommentGlassClear, DYInsCommentGlassCustom
DYVal hook_or_fn_0x20fe20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x20de44(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x20fe48;
    r2 = DKPrefBool(@"DYInsCommentGlassCustom", arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x20fe50;
    goto label_0x20fe68;

label_0x20fe48: ;
    goto label_0x20fe68;

label_0x20fe50: ;
    r3 = DKPrefBool(@"DYInsCommentGlassClear");

label_0x20fe68: ;
    return v0;
}

// [0x20fe70..0x20fe80]
DYVal hook_or_fn_0x20fe70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x210088(v8, arg1, arg0[0x30], arg3);
}

// [0x20fe80..0x20ff1c]
DYVal hook_or_fn_0x20fe80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be2d, arg2, arg3);
    if (r1) goto label_0x20ff08;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be32, arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    if ((r3 & 1)) goto label_0x20ff0c;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be32, kCFBooleanTrue, 1);
    r5 = hook_or_fn_0x20ffc4(arg1, &local_0x8, kCFBooleanTrue, 1);

label_0x20ff08: ;
    return arg0;

label_0x20ff0c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKCommentBarGlassView

@implementation DKCommentBarGlassView

// [0x20d84c..0x20d8c8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d2 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKCommentBarGlassView")), @selector(layoutSubviews));
    r2 = hook_or_fn_0x20d8c8(r1, @selector(layoutSubviews));
    r3 = DYMsg(self, @selector(bounds));
    if (d2 == d0) goto label_0x20d8c0;
    r4 = DYMsg(self, @selector(superview));
    r5 = hook_or_fn_0x20dba0(r4, 8);

label_0x20d8c0: ;
    return;
}

@end
