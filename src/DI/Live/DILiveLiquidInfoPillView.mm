// ============================================================================
//  DILiveLiquidInfoPillView.mm
//  Subsystem : DI / Live
//  Hierarchy : DILiveLiquidInfoPillView : UIView
//  Layout    : Binary Class @ 0x888d88 | Instance Size: 80 bytes
//  Members   : 12 ivars, 12 properties, 37 methods, 61 helper/hook funcs
//  Pref Keys : DYInsLiveInRoomDurationAttachMode, DYInsLiveInRoomDurationLocked, DYInsLiveInRoomDurationPosX, DYInsLiveInRoomDurationPosY, DYInsLivePrestreamHideLandscape
//  Class Refs: AFDSnackBar, AWEFavoriteNoticeView, AWELiveNewPreStreamViewController, AWELivePrestreamGuideView, AWEPlayInteractionSnackBar, CALayer, DAILiveLocalGift, DAIVideoExtractor (+28 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x472fb8..0x472fe8]
DYVal hook_or_fn_0x472fb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x20)) goto label_0x472fdc;
    r1 = hook_or_fn_0x472fe8(*(arg0 + 0x20), arg1, arg2, arg3);

label_0x472fdc: ;
    return *(arg0 + 0x20);
}

// [0x472fe8..0x473040]
DYVal hook_or_fn_0x472fe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;
}

// [0x473040..0x473204] // Refs: DAIVideoExtractor, DITopDropMenuVC, DITopDropNoKeyWindow, UIColor
DYVal hook_or_fn_0x473040(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, v30, arg2, arg3);
    if ((d0 - d1) <= 0.35) goto label_0x47307c;
    return r1;

label_0x47307c: ;
    g_data_0x8907f8 = d0;
    r2 = hook_or_fn_0x4412bc();
    if (!g_data_0x8907e8) goto label_0x4730b4;
    r3 = DYMsg(g_data_0x8907e8, @selector(rootViewController));
    r4 = DYMsg(r3, @selector(dismissAnimated));
    goto label_0x4731f8;

label_0x4730b4: ;
    if (!arg0[0x20]) goto label_0x4730c4;
    goto label_0x4730d8;
    r5 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));

label_0x4730d8: ;
    r6 = DYMsg(r5, @selector(windowScene));
    if (!r5) goto label_0x473104;
    r7 = DYMsg(r5, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7);
    goto label_0x47311c;

label_0x473104: ;
    r9 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r10 = DYMsg(r9, @selector(bounds));

label_0x47311c: ;
    if (!r6) goto label_0x473148;
    r11 = DYMsg(DYMsg(objc_getClass("DITopDropNoKeyWindow"), @selector(alloc)), @selector(initWithWindowScene:), r6);
    goto label_0x473164;

label_0x473148: ;
    r12 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r13 = DYMsg(r12, @selector(bounds));
    r14 = DYMsg(r11, @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));

label_0x473164: ;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(r14, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(r14, @selector(setWindowLevel:), r15);
    r18 = DYMsg(objc_getClass("DITopDropMenuVC"), @selector(new));
    r19 = DYMsg(r18, @selector(setAlignRight:), (d9 >= d8));
    r20 = DYMsg(r18, @selector(setAnchorTapY:), (d9 >= d8));
    r21 = DYMsg(r14, @selector(setRootViewController:), r18);
    g_data_0x8907e8 = r14;
    r22 = DYMsg(r14, @selector(setHidden:), 0);
    r23 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r24 = DYMsg(r23, @selector(impactOccurred));

label_0x4731f8: ;
    return r5;

label_0x4730c4: ;
    return (DYVal)DYVal();
}

// [0x473204..0x4733d4] // Refs: AFDSnackBar, AWEFavoriteNoticeView, AWEPlayInteractionSnackBar, NSString
DYVal hook_or_fn_0x473204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0;
    if (!arg0) goto label_0x4733c8;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, v30, arg2, arg3);
    if (d0 >= d1) goto label_0x473360;
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AFDSnackBar"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x473290;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(delegate), arg2, arg3);
    if (!(r3 & 1)) goto label_0x47334c;
    r4 = DYMsg(arg0, @selector(delegate));
    if (!r4) goto label_0x473350;
    r5 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"AWEFavoriteNoticeView"), arg2, arg3);
    if (!(r5 & 1)) goto label_0x473350;
    goto label_0x473398;

label_0x473290: ;
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEPlayInteractionSnackBar"));
    if (!(r6 & 1)) goto label_0x473360;
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(snakeBarConfig));
    if (!(r7 & 1)) goto label_0x47333c;
    r8 = DYMsg(arg0, @selector(snakeBarConfig));
    r9 = DYCallSDK(objc_opt_respondsToSelector, r8, @selector(identifier));
    if (!(r9 & 1)) goto label_0x473338;
    r10 = DYMsg(r8, @selector(identifier));
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x473334;
    r13 = DYMsg(r10, @selector(rangeOfString:options:), @"favorite", 1);
    if (r13 != 9223372036854775807) goto label_0x473394;
    r14 = DYMsg(r10, @selector(rangeOfString:options:), @"collect", 1);
    if (r14 != 9223372036854775807) goto label_0x473394;
    r15 = hook_or_fn_0x4733d4(arg0, 0, @"collect", 1);
    if (!(r15 & 1)) goto label_0x473360;
    goto label_0x47339c;

label_0x47334c: ;
    r16 = hook_or_fn_0x4733d4(arg0, 0);
    if ((r16 & 1)) goto label_0x47339c;
    r17 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88ad50);
    r18 = DYMsg(r17, @selector(boolValue));
    if (!r18) goto label_0x4733c8;
    goto label_0x4733b0;

label_0x4733b0: ;
    r19 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88ad50, 1);
    r20 = DYMsg(arg0, @selector(setHidden:), 1);
    r21 = DYMsg(arg0, @selector(setAlpha:), d0);
    r22 = DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);

label_0x4733c8: ;
    return arg0;

label_0x473334: ;
label_0x473338: ;
label_0x47333c: ;
label_0x473350: ;
label_0x473360: ;
label_0x473394: ;
label_0x473398: ;
label_0x47339c: ;
    return (DYVal)DYVal();
}

// [0x4733d4..0x4734bc] // Refs: UILabel
DYVal hook_or_fn_0x4733d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x4734a0;
    if (arg1 > 5) goto label_0x4734a0;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x473448;
    r3 = DYMsg(arg0, @selector(text));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x473444;
    r5 = DYMsg(r3, @selector(containsString:), @"收藏");
    if (!(r5 & 1)) goto label_0x473444;
    goto label_0x4734a0;
    r6 = DYMsg(arg0, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x473498;

label_0x473464: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x473474;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x4733d4((*DYVal(v8))[0], (arg1 + 1));
    if ((r9 & 1)) goto label_0x473438;
    if ((0 + 1) < r7) goto label_0x473468;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x473464;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4734b8;
    return 0;

label_0x4734b8: ;

label_0x473438: ;
label_0x473444: ;
label_0x473448: ;
label_0x473468: ;
label_0x473474: ;
label_0x473498: ;
label_0x4734a0: ;
    return (DYVal)DYVal();
}

// [0x474624..0x4746f4] // Refs: UIGlassEffect
DYVal hook_or_fn_0x474624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal w1;
    r1 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x4746d0;
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4746d0;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, arg0);
    if (!r3) goto label_0x4746d0;
    r4 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r1, arg0, arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, r4, arg0, arg3);
    if (!(r5 & 1)) goto label_0x474698;
    r6 = DYMsg(r3, r4, 1);

label_0x474698: ;
    r7 = DYCallSDK(NSSelectorFromString, @"setTintColor:");
    r8 = DYCallSDK(objc_opt_respondsToSelector, r3, r7);
    if (!(r8 & 1)) goto label_0x4746e4;
    r9 = DYMsg(r3, r7, 0);
    goto label_0x4746e4;
    goto label_0x4746c0;
    goto label_0x4746c0;

label_0x4746c0: ;
    if (w1 != 1) goto label_0x4746f0;
    r10 = DYCallSDK(objc_begin_catch);
    r11 = DYCallSDK(objc_end_catch, r10);
    r12 = hook_or_fn_0x45f0b4(1, 1);

label_0x4746e4: ;
    return r12;

label_0x4746f0: ;
    r13 = __Unwind_Resume();

label_0x4746d0: ;
    return (DYVal)DYVal();
}

// [0x4746f4..0x474850] // Refs: DKPromptContent, UIApplication, UIImage, UIWindowScene
DYVal hook_or_fn_0x4746f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(window));
    r2 = DYMsg(r1, @selector(windowScene));
    if (r2) goto label_0x4747c4;
    r3 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r4 = DYMsg(r3, @selector(connectedScenes));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x4747b4;

label_0x474770: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x474780;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x474780: ;
    r7 = DYMsg(v8[0], @selector(activationState));
    if (r7) goto label_0x4747a0;
    r8 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if ((r9 & 1)) goto label_0x4747bc;
    if ((0 + 1) < r5) goto label_0x474774;
    r10 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x474770;

label_0x4747b4: ;
    goto label_0x4747c0;

label_0x4747c4: ;
    r11 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r12 = DYMsg(r11, @selector(setTone:), 1);
    r13 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), ((arg0[0x28] == 0) ? DYVal(@"clock" ) : DYVal(arg0[0x28])));
    r14 = DYMsg(r11, @selector(setIcon:), r13);
    r15 = DYMsg(r11, @selector(setTitle:), ((arg0[0x30] == 0) ? DYVal(@"" ) : DYVal(arg0[0x30])));
    r16 = hook_or_fn_0x02e570(r11, 0, @"dyins.live.duration");
    if (stack_chk_guard != arg0[0x30]) goto label_0x47484c;
    return 0;

label_0x47484c: ;

label_0x474774: ;
label_0x4747a0: ;
label_0x4747bc: ;
label_0x4747c0: ;
    return (DYVal)DYVal();
}

// [0x474850..0x47487c]
DYVal hook_or_fn_0x474850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x47487c..0x474898]
DYVal hook_or_fn_0x47487c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x474e58..0x474e94] // Refs: NSThread
DYVal hook_or_fn_0x474e58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8908d8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x474e8c;
    return hook_or_fn_0x475d54(arg0, arg1, arg2, arg3);

label_0x474e8c: ;
    return v0;
}

// [0x474e94..0x474efc] // Refs: UIColor
DYVal hook_or_fn_0x474e94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x4797c0(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x474ee8;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = (g_data_0x8908e0)(arg0, arg1, r2, arg3);
    r4 = hook_or_fn_0x475d54(arg0, arg1, r2, arg3);
    goto label_0x474ef0;
    r5 = (g_data_0x8908e0)(arg0, arg1, arg2, arg3);

label_0x474ef0: ;
    return arg2;

label_0x474ee8: ;
    return (DYVal)DYVal();
}

// [0x474efc..0x474f6c] // Refs: UIColor
DYVal hook_or_fn_0x474efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30;
    r1 = hook_or_fn_0x4797c0(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x474f50;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = (g_data_0x8908e8)(arg0, arg1, r2, v30);
    goto label_0x474f60;
    r4 = (g_data_0x8908e8)(arg0, arg1, arg2, v30);

label_0x474f60: ;
    return arg2;

label_0x474f50: ;
    return (DYVal)DYVal();
}

// [0x474f6c..0x474fdc] // Refs: CALayer
DYVal hook_or_fn_0x474f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x4797c0(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x474fc8;
    r2 = hook_or_fn_0x47810c(arg0, @"degradeBreathLayer", arg2, arg3);
    r3 = DYMsg(objc_getClass("CALayer"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x474fbc;
    r5 = DYMsg(r2, @selector(setHidden:), 1);
    r6 = DYMsg(r2, @selector(setOpacity:), 1);

label_0x474fbc: ;
    return r2;

label_0x474fc8: ;
    return (g_data_0x8908f8)(r2, arg1, g_data_0x8908f8);
}

// [0x474fdc..0x475010]
DYVal hook_or_fn_0x474fdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4797c0(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x474ffc;
    return r1;

label_0x474ffc: ;
    return (g_data_0x890900)(arg0, arg1, g_data_0x890900);
}

// [0x475010..0x475044]
DYVal hook_or_fn_0x475010(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4797c0(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x475030;
    return r1;

label_0x475030: ;
    return (g_data_0x890908)(arg0, arg1, g_data_0x890908);
}

// [0x475044..0x475078]
DYVal hook_or_fn_0x475044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4797c0(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x47506c;
    return (g_data_0x890910)(arg0, arg1, arg2, arg3);

label_0x47506c: ;
    return arg2;
}

// [0x475078..0x4750b4] // Refs: NSThread
DYVal hook_or_fn_0x475078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890918)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x4750ac;
    return hook_or_fn_0x4761d4(arg0, arg1, arg2, arg3);

label_0x4750ac: ;
    return v0;
}

// [0x4750b4..0x475108] // Refs: NSThread
DYVal hook_or_fn_0x4750b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x4797b4(arg0, arg1, arg2, arg3);
    r2 = (g_data_0x890920)(arg0, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r3) goto label_0x475100;
    return hook_or_fn_0x478274(arg0, arg1, arg2, arg3);

label_0x475100: ;
    return v0;
}

// [0x475108..0x475144] // Refs: NSThread
DYVal hook_or_fn_0x475108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890928)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47513c;
    return hook_or_fn_0x478274(arg0, arg1, arg2, arg3);

label_0x47513c: ;
    return v0;
}

// [0x475144..0x4751a4] // Refs: NSThread
DYVal hook_or_fn_0x475144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x890930)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x475190;
    r3 = DYMsg(arg0, @selector(window));
    if (!r3) goto label_0x475198;
    return hook_or_fn_0x4761d4(arg0, arg1, arg2, arg3);

label_0x475190: ;
    return v0;

label_0x475198: ;
    return hook_or_fn_0x47855c();
}

// [0x4751a4..0x4751cc]
DYVal hook_or_fn_0x4751a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47855c(arg0, arg1, arg2, arg3);
    return (g_data_0x890938)(arg0, arg1, g_data_0x890938, arg3);
}

// [0x4751cc..0x475218] // Refs: NSThread
DYVal hook_or_fn_0x4751cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x475204;
    r2 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x47a554(r2, arg1, arg2, arg3);

label_0x475204: ;
    return (g_data_0x890948)(arg0, arg1, g_data_0x890948);
}

// [0x475218..0x475270] // Refs: NSThread
DYVal hook_or_fn_0x475218(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890950)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x475268;
    r3 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x47525c;
    r4 = hook_or_fn_0x47a554(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x4761d4(r3, arg1, arg2, arg3);

label_0x47525c: ;
    return r3;

label_0x475268: ;
    return v0;
}

// [0x475270..0x4752c8] // Refs: NSThread
DYVal hook_or_fn_0x475270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890958)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x4752c0;
    r3 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4752b4;
    r4 = hook_or_fn_0x47a554(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x4761d4(r3, arg1, arg2, arg3);

label_0x4752b4: ;
    return r3;

label_0x4752c0: ;
    return v0;
}

// [0x4752c8..0x475324] // Refs: NSThread
DYVal hook_or_fn_0x4752c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x890960)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47531c;
    r3 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x47530c;
    r4 = hook_or_fn_0x47a554(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x4761d4(r3, arg1, arg2, arg3);

label_0x47530c: ;
    r6 = hook_or_fn_0x3bb500();
    return r3;

label_0x47531c: ;
    return v0;
}

// [0x475324..0x47537c] // Refs: NSThread
DYVal hook_or_fn_0x475324(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890968)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x475374;
    r3 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x475364;
    r4 = hook_or_fn_0x4761d4(r3, arg1, arg2, arg3);

label_0x475364: ;
    r5 = hook_or_fn_0x3bb500();
    return r3;

label_0x475374: ;
    return v0;
}

// [0x47537c..0x4753e0] // Refs: NSThread
DYVal hook_or_fn_0x47537c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890970)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x4753d8;
    r3 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4753bc;
    r4 = hook_or_fn_0x47855c(r3, arg1, arg2, arg3);
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x47a550, arg2, arg3);
    return r3;

label_0x4753d8: ;
    return v0;

label_0x4753bc: ;
    return (DYVal)DYVal();
}

// [0x4753e0..0x47543c]
DYVal hook_or_fn_0x4753e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x890980)(arg0, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r1;
    r2 = DYCallSDK(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DYCallSDK(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return r1;
}

// [0x47543c..0x475498]
DYVal hook_or_fn_0x47543c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x890988)(arg0, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r1;
    r2 = DYCallSDK(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DYCallSDK(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return r1;
}

// [0x475498..0x4754f4]
DYVal hook_or_fn_0x475498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x890990)(arg0, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r1;
    r2 = DYCallSDK(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DYCallSDK(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return r1;
}

// [0x4754f4..0x475550]
DYVal hook_or_fn_0x4754f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x890998)(arg0, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r1;
    r2 = DYCallSDK(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DYCallSDK(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return r1;
}

// [0x475550..0x475578]
DYVal hook_or_fn_0x475550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8909a0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a2f8(arg0, arg1, arg2, arg3);
}

// [0x475578..0x4755a0]
DYVal hook_or_fn_0x475578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8909a8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a2f8(arg0, arg1, arg2, arg3);
}

// [0x4755a0..0x4755f4]
DYVal hook_or_fn_0x4755a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = (g_data_0x8909b0)(arg0, arg1, arg2, arg3);
    *(v29 - 0x18) = /* weak */ arg0;
    r2 = DYCallSDK(dispatch_time, 0, 0xbebc200, arg2, arg3);
    r3 = DYCallSDK(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return (v29 - 0x18);
}

// [0x4755f4..0x475654]
DYVal hook_or_fn_0x4755f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v29;
    r1 = (g_data_0x8909b8)(arg0, arg1, arg2, arg3);
    *(v29 - 0x18) = /* weak */ arg0;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return r1;
}

// [0x475654..0x47567c]
DYVal hook_or_fn_0x475654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8909c0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a2f8(arg0, arg1, arg2, arg3);
}

// [0x47567c..0x4756a4]
DYVal hook_or_fn_0x47567c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8909c8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a2f8(arg0, arg1, arg2, arg3);
}

// [0x4756a4..0x4756cc]
DYVal hook_or_fn_0x4756a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8909d0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a2f8(arg0, arg1, arg2, arg3);
}

// [0x4756cc..0x475730]
DYVal hook_or_fn_0x4756cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x47a228(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x475718;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x475718;
    r3 = DYMsg(r1, @selector(view));
    r4 = hook_or_fn_0x47a2dc(r3, arg1, arg2, arg3);

label_0x475718: ;
    return (g_data_0x8909d8)(arg0, arg1);
    return r1;
}

// [0x475730..0x475794]
DYVal hook_or_fn_0x475730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x47a228(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47577c;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x47577c;
    r3 = DYMsg(r1, @selector(view));
    r4 = hook_or_fn_0x47a2dc(r3, arg1, arg2, arg3);

label_0x47577c: ;
    return (g_data_0x8909e0)(arg0, arg1);
    return r1;
}

// [0x475794..0x4757f8]
DYVal hook_or_fn_0x475794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x47a228(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4757e0;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x4757e0;
    r3 = DYMsg(r1, @selector(view));
    r4 = hook_or_fn_0x47a2dc(r3, arg1, arg2, arg3);

label_0x4757e0: ;
    return (g_data_0x8909e8)(arg0, arg1);
    return r1;
}

// [0x4757f8..0x475854]
DYVal hook_or_fn_0x4757f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x8909f8)(arg0, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r1;
    r2 = DYCallSDK(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DYCallSDK(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return r1;
}

// [0x475854..0x47587c]
DYVal hook_or_fn_0x475854(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890a00)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a148(arg0, arg1, arg2, arg3);
}

// [0x47587c..0x4758a4]
DYVal hook_or_fn_0x47587c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890a08)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a148(arg0, arg1, arg2, arg3);
}

// [0x4758a4..0x4758cc]
DYVal hook_or_fn_0x4758a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890a10)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a148(arg0, arg1, arg2, arg3);
}

// [0x4758cc..0x47598c] // Refs: NSThread, UIViewController
DYVal hook_or_fn_0x4758cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = (g_data_0x890a18)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x475984;
    r3 = hook_or_fn_0x477af8(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x475984;
    r4 = hook_or_fn_0x47810c(arg0, @"audienceViewController", arg2, arg3);
    r5 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x475938;
    r7 = DYMsg(r4, @selector(isViewLoaded));

label_0x475938: ;
    r8 = DYMsg(((r7 != 0) ? DYVal(r4 ) : DYVal(arg0)), @selector(view));
    if (!r8) goto label_0x475974;
    r9 = DYCallSDK(objc_getAssociatedObject, r8, 0x88bf23);
    if (!r9) goto label_0x475974;
    r10 = hook_or_fn_0x4774c4(r9, 0x88bf23);
    return r4;

label_0x475984: ;
    return v0;

label_0x475974: ;
    return (DYVal)DYVal();
}

// [0x47598c..0x4759c8]
DYVal hook_or_fn_0x47598c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890a28)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(view));
    r3 = hook_or_fn_0x479c9c(r2, arg0, arg2, arg3);
    return r2;
}

// [0x4759c8..0x475a04]
DYVal hook_or_fn_0x4759c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890a30)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(view));
    r3 = hook_or_fn_0x479c9c(r2, arg0, arg2, arg3);
    return r2;
}

// [0x475a04..0x475a40]
DYVal hook_or_fn_0x475a04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890a38)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(view));
    r3 = hook_or_fn_0x479c9c(r2, arg0, arg2, arg3);
    return r2;
}

// [0x475a40..0x475a7c]
DYVal hook_or_fn_0x475a40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890a40)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(view));
    r3 = hook_or_fn_0x479c9c(r2, arg0, arg2, arg3);
    return r2;
}

// [0x475a7c..0x475ac4]
DYVal hook_or_fn_0x475a7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x890a48)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(arg0, @selector(view));
    r2 = hook_or_fn_0x479c9c(r1, ((arg2 == 0) ? DYVal(arg0 ) : DYVal(arg2)), arg2, arg3);
    return r1;
}

// [0x475ac4..0x475b0c]
DYVal hook_or_fn_0x475ac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x890a50)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(arg0, @selector(view));
    r2 = hook_or_fn_0x479c9c(r1, ((arg2 == 0) ? DYVal(arg0 ) : DYVal(arg2)), arg2, arg3);
    return r1;
}

// [0x475b0c..0x475b34]
DYVal hook_or_fn_0x475b0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890a58)(arg0, arg1, arg2, arg3);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x47a144, arg2, arg3);
}

// [0x475b34..0x475c04]
DYVal hook_or_fn_0x475b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v4;
    r1 = (g_data_0x890a68)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x47810c(arg0, @"room", arg2, arg3);
    if (!r2) goto label_0x475b80;
    goto label_0x475bb0;

label_0x475b80: ;
    r3 = hook_or_fn_0x47810c(r2, @"roomService");
    r4 = hook_or_fn_0x47810c(r3, @"roomModel");
    r5 = hook_or_fn_0x478984(r4, @"roomModel");
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x475bd4;
    r7 = hook_or_fn_0x479c9c(0, r4);

label_0x475bd4: ;
    if (v4 < 1) goto label_0x475bf4;
    r8 = hook_or_fn_0x478544();
    if (!r8) goto label_0x475bf4;
    r9 = hook_or_fn_0x479adc(v4, r5, @"seqlist.trueValue");
    return r4;

label_0x475bb0: ;
label_0x475bf4: ;
    return (DYVal)DYVal();
}

// [0x475c04..0x475c5c] // GlobalBlock struct @ 0x74e7f0 | Keys: DYInsLivePrestreamHideLandscape
DYVal __global_block_invoke_0x475c04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsLivePrestreamHideLandscape", @"隐藏直播预览旋转方向图标", @"隐藏推荐流直播预览页「点击进入直播间」右侧的横竖屏方向切换圆钮。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x475c5c, @"隐藏推荐流直播预览页「点击进入直播间」右侧的横竖屏方向切换圆钮。", arg3);
    return r1;
}

// [0x475c5c..0x475c60] // GlobalBlock struct @ 0x74e810
DYVal __global_block_invoke_0x475c5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x475c60(arg0, arg1, arg2, arg3);
}

// [0x475c60..0x475c78]
DYVal hook_or_fn_0x475c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x475c78, arg2, arg3);
}

// [0x475c78..0x475d54] // GlobalBlock struct @ 0x74e9b0
DYVal __global_block_invoke_0x475c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(g_data_0x890880, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (!r2) goto label_0x475ce0;

label_0x475cb4: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x475cc4;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x475d54((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x475cb8;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (r5) goto label_0x475cb4;
    r6 = DYMsg(g_data_0x890888, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r7) goto label_0x475d38;

label_0x475d0c: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x475d1c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x4761d4((*DYVal(v8))[0]);
    if ((0 + 1) < r7) goto label_0x475d10;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r10) goto label_0x475d0c;
    r11 = hook_or_fn_0x4774c4(r6, &local_0x0, &local_0x88);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x475d50;
    return r11;

label_0x475d50: ;

label_0x475cb8: ;
label_0x475cc4: ;
label_0x475ce0: ;
label_0x475d10: ;
label_0x475d1c: ;
label_0x475d38: ;
    return (DYVal)DYVal();
}

// [0x475d54..0x4761d4] // Refs: AWELivePrestreamGuideView, CALayer, NSHashTable, NSNumber
DYVal hook_or_fn_0x475d54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x4761c8;
    if (g_data_0x890880) goto label_0x475da0;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x890880 = r1;
    r2 = DYMsg(g_data_0x890880, @selector(addObject:), arg0);
    r3 = DYMsg(arg0, @selector(viewWithTag:), 0xf0492);
    r4 = hook_or_fn_0x4797c0(r3, v30, 0xf0492, arg3);
    if (!(r4 & 1)) goto label_0x475fd0;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30, 0xf0492, arg3);
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, 0xf0492, arg3);
    if (d9 > 60) goto label_0x4761c4;
    r9 = hook_or_fn_0x4797cc(r8, v30, 0xf0492, arg3);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(arg0, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(arg0, @selector(layer));
    r13 = DYMsg(r12, @selector(setBorderWidth:), 0.0);
    r14 = DYMsg(arg0, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), 0.0);
    r16 = DYMsg(arg0, @selector(setClipsToBounds:), 1);
    r17 = DYMsg(arg0, @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r19 = hook_or_fn_0x47810c(arg0, @"bgView", DYVal(kCACornerCurveContinuous), arg3);
    r20 = DYMsg(objc_getClass("UIView"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20, DYVal(kCACornerCurveContinuous), arg3);
    if (!(r21 & 1)) goto label_0x475e94;
    r22 = DYMsg(r19, @selector(setHidden:), 1);

label_0x475e94: ;
    r23 = DYMsg(arg0, @selector(superview));
    if (!r23) goto label_0x475f80;
    r24 = DYMsg(arg0, @selector(superview));
    r25 = DYMsg(r24, @selector(bounds));
    r26 = DYCallSDK(CGRectGetWidth, r25);
    if (d9 <= 2) goto label_0x475f80;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r28 = DYMsg(arg0, @selector(superview));
    r29 = DYMsg(r28, @selector(setBackgroundColor:), r27);
    r30 = DYMsg(arg0, @selector(superview));
    r31 = DYMsg(r30, @selector(layer));
    r32 = DYMsg(r31, @selector(setBorderWidth:), 0.0);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r34 = DYMsg(r33, @selector(CGColor));
    r35 = DYMsg(arg0, @selector(superview));
    r36 = DYMsg(r35, @selector(layer));
    r37 = DYMsg(r36, @selector(setBackgroundColor:), r34);
    r38 = DYMsg(arg0, @selector(superview));
    if (!r38) goto label_0x475fc8;

label_0x475f9c: ;
    if (!DYCallSDK(NSClassFromString, @"AWELivePrestreamGuideView")) goto label_0x475fac;
    r39 = DYCallSDK(objc_opt_isKindOfClass, r38, DYCallSDK(NSClassFromString, @"AWELivePrestreamGuideView"));
    if ((r39 & 1)) goto label_0x475fe0;

label_0x475fac: ;
    r40 = DYMsg(r38, @selector(superview));
    if (r40) goto label_0x475f9c;

label_0x475fc8: ;
    goto label_0x476024;

label_0x475fd0: ;
    if (!r3) goto label_0x4761c4;
    r41 = hook_or_fn_0x45f328(r3);
    r42 = DYMsg(r3, @selector(removeFromSuperview));
    goto label_0x4761c4;
    r43 = hook_or_fn_0x47810c(r40, @"degradeBreathLayer");
    r44 = DYMsg(objc_getClass("CALayer"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, r43, r44);
    if (!(r45 & 1)) goto label_0x47601c;
    r46 = DYMsg(r43, @selector(setHidden:), 1);
    r47 = DYMsg(r43, @selector(setOpacity:), 1);
    if (!r3) goto label_0x476068;
    r48 = DYMsg(arg0, @selector(subviews));
    r49 = DYMsg(r48, @selector(firstObject));
    if (r49 == r3) goto label_0x476090;
    r50 = DYMsg(arg0, @selector(sendSubviewToBack:), r3);
    goto label_0x476090;
    r51 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r52 = DYMsg(r51, @selector(setTag:), 0xf0492);
    r53 = DYMsg(r51, @selector(setUserInteractionEnabled:), 0);
    r54 = DYMsg(r51, @selector(setClipsToBounds:), 1);
    r55 = hook_or_fn_0x45f284(r51, r44, 1);
    r56 = DYMsg(arg0, @selector(insertSubview:atIndex:), r51, 0);
    r57 = DYMsg(r51, @selector(setOverrideUserInterfaceStyle:), 0);
    r58 = DYMsg(arg0, @selector(bounds));
    r59 = DYMsg(r51, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r60 = DYMsg(r51, @selector(layer));
    r61 = DYMsg(r60, @selector(setCornerRadius:), d0);
    r62 = DYMsg(r51, @selector(layer));
    r63 = DYMsg(r62, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r64 = DYCallSDK(objc_getAssociatedObject, r51, 0x88bf1c, DYVal(kCACornerCurveContinuous), 0);
    r65 = hook_or_fn_0x45a5f0(r64, 0x88bf1c, DYVal(kCACornerCurveContinuous), 0);
    if (!r65) goto label_0x476128;
    r66 = DYMsg(r51, @selector(effect));
    if (!r66) goto label_0x47615c;
    if (!r64) goto label_0x47615c;
    r67 = DYMsg(r64, @selector(boolValue));
    if (r9 != r67) goto label_0x476160;
    goto label_0x4761a4;

label_0x476128: ;
    r68 = DYMsg(arg0, @selector(traitCollection));
    r69 = DYMsg(r68, @selector(userInterfaceStyle));
    r70 = hook_or_fn_0x45f55c(r51, (r69 == 2), r9);
    goto label_0x47617c;

label_0x476160: ;
    r71 = hook_or_fn_0x474624(r9);
    r72 = DYMsg(r51, @selector(setEffect:), r71);
    r73 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r9);
    r74 = DYCallSDK(objc_setAssociatedObject, r51, 0x88bf1c, r73, 1);

label_0x4761a4: ;
    if (!r40) goto label_0x4761b8;
    r75 = hook_or_fn_0x478c14(r40);
    r76 = hook_or_fn_0x478274(r40);

label_0x4761c8: ;
    return arg0;

label_0x475da0: ;
label_0x475f80: ;
label_0x475fe0: ;
label_0x47601c: ;
label_0x476024: ;
label_0x476068: ;
label_0x476090: ;
label_0x47615c: ;
label_0x47617c: ;
label_0x4761b8: ;
label_0x4761c4: ;
    return (DYVal)DYVal();
}

// [0x4761d4..0x4774c4] // Refs: AWELiveNewPreStreamViewController, DAILiveLocalGift, DILiveLiquidInfoPillView, NSArray
DYVal hook_or_fn_0x4761d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159;
    DYVal local_0x100, local_0x128, local_0x150, local_0x180, local_0x1c0, local_0x200, local_0x240, local_0x2c0, local_0x340, local_0x3a0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x477464;
    if (g_data_0x890888) goto label_0x476228;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x890888 = r1;

label_0x476228: ;
    r2 = DYMsg(v0, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x478274(arg0, arg0);
    r4 = hook_or_fn_0x478544(r3, arg0);
    r5 = hook_or_fn_0x478550(r4, arg0);
    r6 = DYMsg(arg0, @selector(viewWithTag:), 0xf0493);
    r7 = DYMsg(arg0, @selector(viewWithTag:), (0xf0493 + 2));
    r8 = DYMsg(arg0, @selector(window));
    if (!r8) goto label_0x47636c;
    if (!(0xf0493 & 1)) goto label_0x47636c;
    if ((((r6 != 0) ? r4 : (0 + 1)) & 1)) goto label_0x4762bc;
    r9 = DYMsg(r6, @selector(removeFromSuperview));

label_0x4762bc: ;
    if ((((r7 != 0) ? r5 : (0 + 1)) & 1)) goto label_0x47630c;
    r10 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf1d);
    if (!r10) goto label_0x4762f8;
    r11 = DYMsg(r10, @selector(invalidate));
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf1d, 0, 1);

label_0x4762f8: ;
    r13 = DYMsg(r7, @selector(removeFromSuperview));

label_0x47630c: ;
    if (!r4) goto label_0x476314;
    r14 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(ensureLiveDispatcherObserverInstalled));
    if (!DYCallSDK(NSClassFromString, @"AWELiveNewPreStreamViewController")) goto label_0x476390;
    r15 = DYMsg(arg0, @selector(nextResponder));
    if (!r15) goto label_0x47639c;
    r16 = DYCallSDK(objc_opt_isKindOfClass, r15, DYCallSDK(NSClassFromString, @"AWELiveNewPreStreamViewController"));
    if ((r16 & 1)) goto label_0x476398;
    r17 = DYMsg(r15, @selector(nextResponder));
    if (!r17) goto label_0x47639c;
    goto label_0x476340;

label_0x47636c: ;
    r18 = hook_or_fn_0x47855c(arg0);
    if ((r4 & 1)) goto label_0x47637c;
    r19 = DYMsg(0, @selector(removeFromSuperview));

label_0x47637c: ;
    if ((r17 & 1)) goto label_0x477454;
    r20 = DYMsg(0, @selector(removeFromSuperview));
    goto label_0x477458;

label_0x476390: ;
    goto label_0x4763a0;

label_0x4763a0: ;
    if (!0) goto label_0x4767b0;
    r21 = hook_or_fn_0x47810c(0, @"model");
    r22 = hook_or_fn_0x47810c(0, @"viewModel");
    r23 = hook_or_fn_0x47810c(0, @"pageContext");
    r24 = hook_or_fn_0x47810c(0, @"roomService");
    r25 = hook_or_fn_0x47810c(0, @"previewRoomService");
    r26 = hook_or_fn_0x47810c(r21, @"cellRoom");
    r27 = hook_or_fn_0x47810c(r21, @"rawRoomData");
    r28 = hook_or_fn_0x4785e0(r27, @"rawRoomData");
    r29 = hook_or_fn_0x47810c(r26, @"rawData");
    r30 = hook_or_fn_0x4785e0(r29, @"rawData");
    r31 = hook_or_fn_0x47810c(r26, @"rawdata");
    r32 = hook_or_fn_0x4785e0(r31, @"rawdata");
    r33 = hook_or_fn_0x47810c(r22, @"rawRoomData");
    r34 = hook_or_fn_0x4785e0(r33, @"rawRoomData");
    r35 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 4);
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x3a0, 16);
    if (!r36) goto label_0x4767d8;

label_0x4765bc: ;

label_0x4765c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4765d4;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x4765d4: ;
    r38 = DYMsg(v8[0], @selector(length));
    if (r38 < 3) goto label_0x47678c;
    r39 = DYMsg(v8[0], @selector(dataUsingEncoding:), 4);
    if (!r39) goto label_0x47678c;
    r40 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r39, 0, 0);
    r41 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r40, r41, r39, 0);
    if (!(r42 & 1)) goto label_0x476784;
    r43 = DYMsg(0, @selector(length));
    if (r43) goto label_0x476720;
    r44 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"id_str");
    r45 = hook_or_fn_0x4785e0(r44, r41, @"id_str", 0);
    if (!r45) goto label_0x47667c;
    goto label_0x4766fc;

label_0x47667c: ;
    r46 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"id");
    r47 = hook_or_fn_0x4785e0(r46, @"id");
    if (!r47) goto label_0x4766bc;
    goto label_0x4766f4;

label_0x4766bc: ;
    r48 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"room_id_str");
    r49 = hook_or_fn_0x4785e0(r48, @"room_id_str");
    r50 = DYMsg(r49, @selector(length));
    if (r50 < 6) goto label_0x47671c;

label_0x476720: ;
    if (0 > 0) goto label_0x47674c;
    r51 = hook_or_fn_0x478644(r40, 0);

label_0x47674c: ;
    if (d8 > 0.0) goto label_0x476764;
    r52 = hook_or_fn_0x478804(r40);
    r53 = DYMsg(r49, @selector(length));
    if (!((d8 > 0.0) ? (r53 == 0) : (0 + 1))) goto label_0x4767cc;
    if ((0 + 1) < r36) goto label_0x4765c0;
    r54 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x3a0, 16);
    if (r54) goto label_0x4765bc;
    goto label_0x4767ec;

label_0x4767b0: ;
    goto label_0x476ec4;
    goto label_0x4767ec;

label_0x4767d8: ;
    r55 = hook_or_fn_0x47810c(r21, @"rawDyliteRoomModel");
    if (r55) goto label_0x476828;
    r56 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x476828: ;
    r57 = hook_or_fn_0x47810c(r21, @"liveRoomModel");
    if (r57) goto label_0x476868;
    r58 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x476868: ;
    r59 = hook_or_fn_0x47810c(r21, @"room");
    if (r59) goto label_0x4768a4;
    r60 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4768a4: ;
    r61 = hook_or_fn_0x47810c(r21, @"liveRoom");
    if (r61) goto label_0x4768e8;
    r62 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4768e8: ;
    if (r26) goto label_0x476910;
    r63 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x476910: ;
    r64 = hook_or_fn_0x47810c(r22, @"room");
    if (r64) goto label_0x47694c;
    r65 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x47694c: ;
    r66 = hook_or_fn_0x47810c(r22, @"roomModel");
    if (r66) goto label_0x476988;
    r67 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x476988: ;
    r68 = hook_or_fn_0x47810c(r23, @"room");
    if (r68) goto label_0x4769bc;
    r69 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4769bc: ;
    r70 = hook_or_fn_0x47810c(r23, @"roomModel");
    if (r70) goto label_0x4769f4;
    r71 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4769f4: ;
    r72 = hook_or_fn_0x47810c(r25, @"room");
    if (r72) goto label_0x476a28;
    r73 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x476a28: ;
    r74 = hook_or_fn_0x47810c(r25, @"roomModel");
    if (r74) goto label_0x476a64;
    r75 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x476a64: ;
    r76 = hook_or_fn_0x47810c(r24, @"roomModel");
    if (r76) goto label_0x476a9c;
    r77 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x476a9c: ;
    r78 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x340, 12);
    if (!(r76 == 0)) goto label_0x476ad0;

label_0x476ad0: ;
    if (!(r74 == 0)) goto label_0x476ae4;

label_0x476ae4: ;
    if (!(r72 == 0)) goto label_0x476af8;

label_0x476af8: ;
    if (!(r70 == 0)) goto label_0x476b0c;

label_0x476b0c: ;
    if (!(r68 == 0)) goto label_0x476b20;

label_0x476b20: ;
    if (!(r66 == 0)) goto label_0x476b34;

label_0x476b34: ;
    if (!(r64 == 0)) goto label_0x476b48;
    if (!(r26 == 0)) goto label_0x476b5c;

label_0x476b5c: ;
    if (r61) goto label_0x476b6c;

label_0x476b6c: ;
    if (!(r59 == 0)) goto label_0x476b80;

label_0x476b80: ;
    if (!(v8 == 0)) goto label_0x476b94;

label_0x476b94: ;
    if (!(v8 == 0)) goto label_0x476ba8;
    r79 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x2c0, 16);
    if (!r79) goto label_0x476d64;

label_0x476bd4: ;

label_0x476bd8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x476be8;
    r80 = DYCallSDK(objc_enumerationMutation, r78);

label_0x476be8: ;
    if (!v8[0]) goto label_0x476d48;
    r81 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((v8[0] == r81) & 1)) goto label_0x476d48;
    r82 = DYMsg(0, @selector(length));
    if (r82) goto label_0x476c48;
    r83 = hook_or_fn_0x478984(v8[0]);
    r84 = DYMsg(r83, @selector(length));
    if (r84 < 6) goto label_0x476c44;

label_0x476c48: ;
    if (0 > 0) goto label_0x476d18;
    r85 = DYMsg(@[@"realUserCount", @"onlineUserCount", @"userCountNumber", @"userCount"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x240, 16);
    if (!r85) goto label_0x476cec;

label_0x476c78: ;

label_0x476c7c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x476c94;
    r86 = DYCallSDK(objc_enumerationMutation, @[@"realUserCount", @"onlineUserCount", @"userCountNumber", @"userCount"]);

label_0x476c94: ;
    r87 = hook_or_fn_0x47810c(v8[0], v8[0]);
    r88 = hook_or_fn_0x478168(r87, v8[0]);
    if (r88 < 1) goto label_0x476cc8;
    if (r88 != 40) goto label_0x476cf4;
    if ((0 + 1) < r85) goto label_0x476c7c;
    r89 = DYMsg(@[@"realUserCount", @"onlineUserCount", @"userCountNumber", @"userCount"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x240, 16);
    if (r89) goto label_0x476c78;

label_0x476cec: ;
    goto label_0x476d18;

label_0x476cf4: ;
    r90 = DYMsg(@"objc.", @selector(stringByAppendingString:), v8[0]);

label_0x476d18: ;
    if (d8 > 0.0) goto label_0x476d30;
    r91 = hook_or_fn_0x477b4c(v8[0]);
    r92 = DYMsg(r83, @selector(length));
    if (!r92) goto label_0x476d48;
    if (0 < 1) goto label_0x476d48;
    if (d8 > 0.0) goto label_0x476d64;
    if ((0 + 1) < r79) goto label_0x476bd8;
    r93 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x2c0, 16);
    if (r93) goto label_0x476bd4;
    r94 = DYMsg(r83, @selector(length));
    if (r94) goto label_0x476db8;
    r95 = hook_or_fn_0x47810c(r21, @"liveRoomID", &local_0x1c0, &local_0x2c0);
    r96 = hook_or_fn_0x4785e0(r95, @"liveRoomID", &local_0x1c0, &local_0x2c0);
    r97 = DYMsg(r96, @selector(length));
    if (r97 < 6) goto label_0x476db4;
    r98 = DYMsg(r96, @selector(length));
    if (!r98) goto label_0x476e18;
    r99 = DYMsg(g_data_0x890890, @selector(objectForKeyedSubscript:), r96);
    r100 = DYMsg(r99, @selector(longLongValue));
    if (!(r100 > 0)) goto label_0x476e18;
    r101 = DYMsg(g_data_0x890890, @selector(objectForKeyedSubscript:), r96);
    r102 = DYMsg(r101, @selector(longLongValue));

label_0x476e18: ;
    if (d8 <= 0.0) goto label_0x476e34;
    r103 = DYMsg(r96, @selector(length));
    if (!r103) goto label_0x476e34;
    r104 = hook_or_fn_0x477f94(r96);
    goto label_0x476e88;
    r105 = DYMsg(r96, @selector(length));
    if (!r105) goto label_0x476e88;
    r106 = DYMsg(g_data_0x890898, @selector(objectForKeyedSubscript:), r96);
    r107 = DYMsg(r106, @selector(doubleValue));
    if (!(d0 > 1e+09)) goto label_0x476e88;
    r108 = DYMsg(g_data_0x890898, @selector(objectForKeyedSubscript:), r96);
    r109 = DYMsg(r108, @selector(doubleValue));

label_0x476e88: ;
    r110 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    r111 = DYMsg(arg0, @selector(superview));
    if (((r111 == 0) & 1)) goto label_0x476f1c;
    r112 = DYMsg(arg0, @selector(superview));
    r113 = DYMsg(r112, @selector(setClipsToBounds:), 0);

label_0x476f1c: ;
    if (((0 != 0) ? DYVal(0 ) : DYVal(r4)) != 1) goto label_0x476f9c;
    r114 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r115 = DYMsg(DYMsg(objc_getClass("DILiveLiquidInfoPillView"), @selector(alloc)), @selector(initWithDotColor:draggable:), r114, 0);
    r116 = DYMsg(r115, @selector(setTag:), 0xf0493);
    r117 = DYMsg(arg0, @selector(addSubview:), r115);

label_0x476f9c: ;
    if (((0 != 0) ? DYVal(0 ) : DYVal(r5)) != 1) goto label_0x477010;
    r118 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r119 = DYMsg(DYMsg(objc_getClass("DILiveLiquidInfoPillView"), @selector(alloc)), @selector(initWithDotColor:draggable:), r118, 0);
    r120 = DYMsg(r119, @selector(setTag:), (0xf0493 + 2));
    r121 = DYMsg(r120, @selector(addSubview:), (0xf0493 + 2));
    r122 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf1e, (0xf0493 + 2), 0);
    r123 = DYMsg(r96, @selector(length));
    if (!r123) goto label_0x477040;
    r124 = DYMsg(r96, @selector(isEqualToString:), r122);
    if (!(r124 & 1)) goto label_0x4770a0;

label_0x477040: ;
    if (d8 <= 0.0) goto label_0x477180;
    r125 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf21);
    r126 = DYMsg(r125, @selector(doubleValue));
    if (((d0 > 1e+09) & 1)) goto label_0x477180;
    r127 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r128 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf21, r127, 1);
    goto label_0x47717c;

label_0x4770a0: ;
    r129 = hook_or_fn_0x47855c(arg0);
    r130 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf1e, r96, 3);
    if (r102 < 1) goto label_0x4770dc;
    r131 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r102);
    goto label_0x4770e0;

label_0x4770dc: ;

label_0x4770e0: ;
    r132 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf1f, 0, 1);
    if (!(r102 > 0)) goto label_0x477118;
    r133 = hook_or_fn_0x478a54(r102, 0x88bf1f, 0, 1);
    goto label_0x47711c;

label_0x477118: ;

label_0x47711c: ;
    r134 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf20, 0, 3);
    if (!(r102 > 0)) goto label_0x47713c;

label_0x47713c: ;
    if (d8 <= 0.0) goto label_0x477160;
    r135 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    goto label_0x477164;

label_0x477160: ;

label_0x477164: ;
    r136 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf21, 0, 1);
    if (!((d8 > 0.0) & 1)) goto label_0x477180;

label_0x477180: ;
    if (!r115) goto label_0x4771f0;
    r137 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf20);
    r138 = DYMsg(r137, @selector(length));
    if (!r138) goto label_0x4771b4;
    goto label_0x4771d4;

label_0x4771b4: ;
    if (r102 <= 0) goto label_0x47747c;
    r139 = hook_or_fn_0x478a54(r102);

label_0x4771d4: ;
    r140 = hook_or_fn_0x478b14();
    r141 = DYMsg(r115, @selector(updateDisplayText:clear:), r139, r140);

label_0x4771f0: ;
    if (!v8) goto label_0x477200;
    r142 = hook_or_fn_0x478b20();

label_0x477200: ;
    r143 = hook_or_fn_0x478c14();
    if (!r5) goto label_0x47723c;
    r144 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf21);
    r145 = DYMsg(r144, @selector(doubleValue));
    goto label_0x477240;

label_0x47723c: ;
    r146 = DYMsg(r96, @selector(length));
    if (!r146) goto label_0x477388;
    if (!(r4 & 1)) goto label_0x477388;
    r147 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf22);
    if (!(r147 == 0)) goto label_0x477388;
    *&local_0x3a0 = /* weak */ arg0;
    r148 = DYMsg(r96, @selector(copy));
    r149 = (DYVal(&local_0x150[0x10]))(&local_0x150, &local_0x3a0);
    if (!r4) goto label_0x47736c;
    r150 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x128, v4);
    r151 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r152 = DYMsg(r151, @selector(addTimer:forMode:), r150, DYVal(NSRunLoopCommonModes));
    r153 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf22, r150, 1);

label_0x477388: ;
    if (!r5) goto label_0x477444;
    r154 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf1d);
    if (!(r154 == 0)) goto label_0x477444;
    *&local_0x3a0 = /* weak */ arg0;
    r155 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x100, v4);
    r156 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r157 = DYMsg(r156, @selector(addTimer:forMode:), r155, DYVal(NSRunLoopCommonModes));
    r158 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf1d, r155, 1);

label_0x477454: ;
    if (stack_chk_guard != v8) goto label_0x477484;
    return arg0;

label_0x47747c: ;
    goto label_0x4771ac;

label_0x477484: ;
    goto label_0x4774ac;
    goto label_0x477498;
    goto label_0x4774a4;

label_0x477498: ;
    goto label_0x4774c0;

label_0x4774ac: ;
    goto label_0x4774c0;
    r159 = __Unwind_Resume(&local_0x3a0);

label_0x476314: ;
label_0x476340: ;
label_0x476398: ;
label_0x47639c: ;
label_0x4766f4: ;
label_0x4766fc: ;
label_0x47671c: ;
label_0x476764: ;
label_0x476784: ;
label_0x47678c: ;
label_0x4767cc: ;
label_0x4767ec: ;
label_0x476b48: ;
label_0x476ba8: ;
label_0x476c44: ;
label_0x476cc8: ;
label_0x476d30: ;
label_0x476d48: ;
label_0x476d64: ;
label_0x476db4: ;
label_0x476db8: ;
label_0x476e34: ;
label_0x476ec4: ;
label_0x477010: ;
label_0x47717c: ;
label_0x4771ac: ;
label_0x477240: ;
label_0x47736c: ;
label_0x477444: ;
label_0x477458: ;
label_0x477464: ;
label_0x4774a4: ;
label_0x4774c0: ;
    return (DYVal)DYVal();
}

// [0x4774c4..0x477af8] // Keys: DYInsLiveInRoomDurationAttachMode, DYInsLiveInRoomDurationLocked, DYInsLiveInRoomDurationPosX, DYInsLiveInRoomDurationPosY | Refs: DAIVideoExtractor, DILiveLiquidInfoPillView, NSRunLoop, NSThread
DYVal hook_or_fn_0x4774c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal v0, v2, v3, v30, v4, v5;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x477520;
    r2 = hook_or_fn_0x477af8(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x477540;
    if (!g_data_0x88f3a8) goto label_0x477554;
    r3 = DYMsg(g_data_0x88f3a8, @selector(window));
    if (!r3) goto label_0x477554;
    r4 = DYMsg(g_data_0x88f3a8, @selector(window));
    goto label_0x477568;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x478270, v30, arg3);

label_0x477540: ;
    return hook_or_fn_0x477b04(v30);
    r5 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r5) goto label_0x47757c;
    r6 = hook_or_fn_0x3bd57c(r5);
    goto label_0x477580;

label_0x47757c: ;

label_0x477580: ;
    if (!g_data_0x88f3a8) goto label_0x4775ac;
    r7 = DYMsg(g_data_0x88f3a8, @selector(isHidden));
    if ((r7 & 1)) goto label_0x4775ac;
    r8 = DYMsg(g_data_0x88f3a8, @selector(superview));
    if (r8 == r5) goto label_0x477924;
    if (!(((r5 == 0) ? DYVal(0 ) : DYVal(0)) & 1)) goto label_0x477908;
    if (d12 > 1e+09) goto label_0x477624;
    r9 = DYMsg(g_data_0x8908b8, @selector(length));
    if (!r9) goto label_0x477624;
    r10 = DYMsg(g_data_0x890898, @selector(objectForKeyedSubscript:), g_data_0x8908b8);
    r11 = DYMsg(r10, @selector(doubleValue));
    if (d12 <= 1e+09) goto label_0x477624;
    g_data_0x8908c8 = d12;

label_0x477624: ;
    if (d12 > d8) goto label_0x477668;
    if (!(*DYVal(0x8908c0))) goto label_0x477668;
    r12 = hook_or_fn_0x477b4c((*DYVal(0x8908c0)));
    if (d12 <= d8) goto label_0x477668;
    g_data_0x8908c8 = d12;
    r13 = hook_or_fn_0x477f94(g_data_0x8908b8);

label_0x477668: ;
    r14 = hook_or_fn_0x478020();
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x477910;
    r16 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r17 = DYMsg(r16, @selector(integerForKey:), @"DYInsLiveInRoomDurationAttachMode");
    if (!g_data_0x8908a8) goto label_0x4776d0;
    r18 = DYMsg(g_data_0x8908a8, @selector(draggable));
    if ((((r17 < 3) ? DYVal(r17 ) : DYVal(0)) == 2) == r18) goto label_0x47778c;

label_0x4776d0: ;
    r19 = DYMsg(v0, @selector(removeFromSuperview));
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r21 = DYMsg(DYMsg(objc_getClass("DILiveLiquidInfoPillView"), @selector(alloc)), @selector(initWithDotColor:draggable:), r20, (((r17 < 3) ? DYVal(r17 ) : DYVal(0)) == 2));
    g_data_0x8908a8 = r21;
    r22 = DYMsg(g_data_0x8908a8, @selector(setTag:), 0xf0496);
    r23 = DYMsg(g_data_0x8908a8, @selector(layer));
    r24 = DYMsg(r23, @selector(setZPosition:), 0xf0496);
    r25 = DYMsg(g_data_0x8908a8, @selector(setPosXKey:), @"DYInsLiveInRoomDurationPosX");
    r26 = DYMsg(g_data_0x8908a8, @selector(setPosYKey:), @"DYInsLiveInRoomDurationPosY");
    r27 = DYMsg(g_data_0x8908a8, @selector(setLockedKey:), @"DYInsLiveInRoomDurationLocked");

label_0x47778c: ;
    r28 = DYMsg(g_data_0x8908a8, @selector(superview));
    if (r28 == r5) goto label_0x4777c4;
    r29 = DYMsg(g_data_0x8908a8, @selector(removeFromSuperview));
    r30 = DYMsg(r5, @selector(addSubview:), g_data_0x8908a8);

label_0x4777c4: ;
    r31 = DYMsg(g_data_0x8908a8, @selector(updateDisplayText:clear:), r14, 1);
    r32 = DYMsg(g_data_0x8908a8, @selector(sizeThatFits:), r14);
    r33 = DYMsg(r5, @selector(safeAreaInsets));
    r34 = DYMsg(r5, @selector(bounds));
    r35 = DYCallSDK(CGRectGetWidth, r34, r14, 1);
    r36 = DYMsg(r5, @selector(bounds));
    r37 = DYCallSDK(CGRectGetHeight, r36, r14, 1);
    r38 = DYMsg(g_data_0x8908a8, @selector(isDragging));
    if ((r38 & 1)) goto label_0x477a50;
    if (((r17 < 3) ? DYVal(r17 ) : DYVal(0)) == 2) goto label_0x477938;
    r39 = DYCallSDK(CGRectGetWidth, r38, r14, 1);
    if ((((260 - d12) - d11) + -8) <= 10) goto label_0x477938;
    r40 = DYCallSDK(CGRectGetMidX, r39, r14, 1);
    r41 = DYCallSDK(CGRectGetMaxY, r40, r14, 1);
    r42 = DYCallSDK(CGRectGetMinY, r41, r14, 1);
    r43 = DYCallSDK(CGRectIntegral, r42, r14, 1);
    goto label_0x477a48;

label_0x477908: ;
    r44 = hook_or_fn_0x477b04();
    goto label_0x477ad8;

label_0x477910: ;
    if (!g_data_0x8908a8) goto label_0x477ad4;
    r45 = DYMsg(g_data_0x8908a8, @selector(setHidden:), 1);
    goto label_0x477ad4;

label_0x477924: ;
    r46 = DYMsg(r23[0x3a8], @selector(frame));
    goto label_0x4775b8;
    r47 = DYMsg(r5, @selector(safeAreaInsets));
    if (d0 > 0.0) goto label_0x477984;
    r48 = DYMsg(r5, @selector(window));
    if (!r48) goto label_0x477984;
    r49 = DYMsg(r5, @selector(window));
    r50 = DYMsg(r49, @selector(safeAreaInsets));
    r51 = DYMsg(r5, @selector(bounds));
    r52 = DYCallSDK(CGRectGetWidth, r51);
    r53 = DYMsg(r5, @selector(bounds));
    r54 = DYCallSDK(CGRectGetHeight, r53);
    if (d10 > d0) goto label_0x477a14;
    r55 = hook_or_fn_0x47810c((*DYVal(0x8908c0)), @"isLandscape");
    r56 = DYCallSDK(objc_opt_respondsToSelector, r55, @selector(boolValue));
    if (!(r56 & 1)) goto label_0x4779d8;
    r57 = DYMsg(r55, @selector(boolValue));
    if (!(r57 & 1)) goto label_0x4779dc;
    goto label_0x477a14;

label_0x4779dc: ;
    r58 = hook_or_fn_0x47810c((*DYVal(0x8908c0)), @"orientation");
    r59 = hook_or_fn_0x478168(r58, @"orientation");
    if (r59 == 2) goto label_0x477a14;
    if (r59 == 0x10e) goto label_0x477a14;
    if (r59 != 0x5a) goto label_0x477af0;

label_0x477a14: ;

label_0x477a18: ;
    r60 = DYMsg(g_data_0x8908a8, @selector(frameApplyingSavedPositionToDefaultFrame:inRoot:), r5, v3);

label_0x477a48: ;
    r61 = DYMsg(g_data_0x8908a8, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x477a50: ;
    r62 = DYMsg(g_data_0x8908a8, @selector(setHidden:), 0);
    r63 = DYMsg(r5, @selector(bringSubviewToFront:), g_data_0x8908a8);
    if (!g_data_0x8908b0) goto label_0x477a78;
    r64 = DYMsg(g_data_0x8908b0, @selector(isValid));
    if ((r64 & 1)) goto label_0x477ad4;

label_0x477a78: ;
    r65 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, __global_block_0x4781e8, v4);
    g_data_0x8908b0 = r65;
    r66 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r67 = DYMsg(r66, @selector(addTimer:forMode:), g_data_0x8908b0, DYVal(NSRunLoopCommonModes));

label_0x477ad8: ;
    return r5;
    goto label_0x477a18;

label_0x477520: ;
label_0x477554: ;
label_0x477568: ;
label_0x4775ac: ;
label_0x4775b8: ;
label_0x477938: ;
label_0x477984: ;
label_0x4779d8: ;
label_0x477ad4: ;
label_0x477af0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DILiveLiquidInfoPillView

@implementation DILiveLiquidInfoPillView

// [0x4734bc..0x473874]
- (id)initWithDotColor:(id)dotColor draggable:(BOOL)draggable {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal v3, v4, v5;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveLiquidInfoPillView")), @selector(initWithFrame:), CGRectMake(dotColor, draggable, d2, d3));
    if (!r1) goto label_0x473864;
    ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_draggable = draggable;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), draggable);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_appliedClear = 0;
    ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_effectApplied = 0;
    r6 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_glassView = r6;
    r7 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_glassView, @selector(setUserInteractionEnabled:), 0);
    r8 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_glassView, @selector(setClipsToBounds:), 1);
    r9 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_glassView, @selector(layer));
    r10 = DYMsg(r9, @selector(setCornerRadius:), 14);
    r11 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_glassView, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r13 = hook_or_fn_0x45f284(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_glassView, @selector(initWithFrame:), DYVal(kCACornerCurveContinuous), draggable);
    r14 = DYMsg(r1, @selector(addSubview:), ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_glassView);
    r15 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 6.5, 6.5));
    ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_dotView = r15;
    if (dotColor) goto label_0x473614;
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_glassView, draggable, v4, v5);

label_0x473614: ;
    r17 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_dotView, @selector(setBackgroundColor:), r16);
    if (dotColor) goto label_0x473624;

label_0x473624: ;
    r18 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_dotView, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 3.25);
    r20 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_dotView, @selector(backgroundColor));
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_dotView, @selector(layer));
    r23 = DYMsg(r22, @selector(setShadowColor:), r21);
    r24 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_dotView, @selector(layer));
    r25 = DYMsg(r24, @selector(setShadowRadius:), r21);
    r26 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_dotView, @selector(layer));
    r27 = DYMsg(r26, @selector(setShadowOpacity:), r21);
    r28 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_dotView, @selector(layer));
    r29 = DYMsg(r28, @selector(setShadowOffset:), r21);
    r30 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_glassView, @selector(contentView));
    r31 = DYMsg(r30, @selector(addSubview:), ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_dotView);
    r32 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_textLabel = r32;
    r33 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_dotView, v3);
    r34 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_textLabel, @selector(setFont:), r33);
    r35 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r36 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_textLabel, @selector(setTextColor:), r35);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r35, v3);
    r38 = DYMsg(r37, @selector(CGColor));
    r39 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_textLabel, @selector(layer));
    r40 = DYMsg(r39, @selector(setShadowColor:), r38);
    r41 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_textLabel, @selector(layer));
    r42 = DYMsg(r41, @selector(setShadowRadius:), r38);
    r43 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_textLabel, @selector(layer));
    r44 = DYMsg(r43, @selector(setShadowOpacity:), r38);
    r45 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_textLabel, @selector(layer));
    r46 = DYMsg(r45, @selector(setShadowOffset:), r38);
    r47 = DYMsg(((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_glassView, @selector(contentView));
    r48 = DYMsg(r47, @selector(addSubview:), ((DILiveLiquidInfoPillView *)(id)DYVal(r1))->_textLabel);
    if (!draggable) goto label_0x473864;
    r49 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(di_handlePan:));
    r50 = DYMsg(r49, @selector(setCancelsTouchesInView:), 0);
    r51 = DYMsg(r1, @selector(addGestureRecognizer:), r49);
    r52 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(di_handleLongPress:));
    r53 = DYMsg(r52, @selector(setMinimumPressDuration:), r1);
    r54 = DYMsg(r1, @selector(addGestureRecognizer:), r52);
    r55 = DYMsg(r49, @selector(requireGestureRecognizerToFail:), r52);
    return r1;

label_0x473864: ;
    return (id)DYVal();
}

// [0x473874..0x4738e4]
- (BOOL)di_isPositionLocked {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(lockedKey));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4738d0;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(self, @selector(lockedKey));
    r5 = DYMsg(r3, @selector(boolForKey:), r4);
    goto label_0x4738d4;

label_0x4738d0: ;
    return 0;

label_0x4738d4: ;
    return (BOOL)DYVal();
}

// [0x4738e4..0x473950]
- (UIEdgeInsets)di_safeInsetsForRoot:(id)di_safeInsetsForRoot {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(di_safeInsetsForRoot, @selector(safeAreaInsets));
    if (di_safeInsetsForRoot > 0.0) goto label_0x473940;
    r2 = DYMsg(di_safeInsetsForRoot, @selector(window));
    if (!r2) goto label_0x473940;
    r3 = DYMsg(di_safeInsetsForRoot, @selector(window));
    r4 = DYMsg(r3, @selector(safeAreaInsets));
    return di_safeInsetsForRoot;

label_0x473940: ;
    return (UIEdgeInsets)DYVal();
}

// [0x473950..0x473a2c]
- (CGRect)di_clampedFrame:(CGRect)di_clampedFrame inRoot:(id)inRoot {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    double d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d4 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!di_clampedFrame) goto label_0x473a1c;
    r1 = DYMsg(self, @selector(di_safeInsetsForRoot:), di_clampedFrame);
    r2 = DYMsg(di_clampedFrame, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, v30, di_clampedFrame, inRoot);
    r4 = DYMsg(di_clampedFrame, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, v30, di_clampedFrame, inRoot);
    if (d12 > 40) goto label_0x473a1c;
    r6 = DYCallSDK(CGRectIntegral, r5, v30, di_clampedFrame, inRoot);
    return CGRectMake((((di_clampedFrame - d13) - d8) + -6), (d14 + 8), (((d12 - d15) - d9) + -8), (d4 + 6));

label_0x473a1c: ;
    return (CGRect)DYVal();
}

// [0x473a2c..0x473bc0]
- (CGRect)frameApplyingSavedPositionToDefaultFrame:(CGRect)frameApplyingSavedPositionToDefaultFrame inRoot:(id)inRoot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v3, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(draggable));
    if (!r1) goto label_0x473bb0;
    r2 = DYMsg(self, @selector(posXKey));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x473bac;
    r4 = DYMsg(self, @selector(posYKey));
    r5 = DYMsg(r4, @selector(length));
    if (!frameApplyingSavedPositionToDefaultFrame) goto label_0x473bb0;
    if (!r5) goto label_0x473bb0;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(self, @selector(posXKey));
    r8 = DYMsg(r6, @selector(objectForKey:), r7);
    r9 = DYMsg(self, @selector(posYKey));
    r10 = DYMsg(r6, @selector(objectForKey:), r9);
    if (!r8) goto label_0x473b90;
    if (!r10) goto label_0x473b90;
    r11 = DYMsg(self, @selector(di_safeInsetsForRoot:), frameApplyingSavedPositionToDefaultFrame);
    r12 = DYMsg(frameApplyingSavedPositionToDefaultFrame, @selector(bounds));
    r13 = DYCallSDK(CGRectGetWidth, r12, v30, frameApplyingSavedPositionToDefaultFrame, inRoot);
    r14 = DYMsg(frameApplyingSavedPositionToDefaultFrame, @selector(bounds));
    r15 = DYCallSDK(CGRectGetHeight, r14, v30, frameApplyingSavedPositionToDefaultFrame, inRoot);
    r16 = DYMsg(r8, @selector(doubleValue));
    r17 = DYMsg(r10, @selector(doubleValue));

label_0x473b90: ;
    r18 = DYMsg(self, @selector(di_clampedFrame:inRoot:), frameApplyingSavedPositionToDefaultFrame, v3);
    return CGRectMake(d0, d1, d2, d3);

label_0x473bac: ;
label_0x473bb0: ;
    return (CGRect)DYVal();
}

// [0x473bc0..0x473d2c]
- (void)di_savePositionInRoot:(id)di_savePositionInRoot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v30;
    double d11 = 0.0, d12 = 0.0, d13 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!di_savePositionInRoot) goto label_0x473d20;
    r1 = DYMsg(self, @selector(posXKey));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x473d1c;
    r3 = DYMsg(self, @selector(posYKey));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x473d20;
    r5 = DYMsg(self, @selector(di_safeInsetsForRoot:), di_savePositionInRoot);
    r6 = DYMsg(di_savePositionInRoot, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, v30, di_savePositionInRoot);
    r8 = DYMsg(di_savePositionInRoot, @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8, v30, di_savePositionInRoot);
    r10 = DYMsg(self, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10, v30, di_savePositionInRoot);
    r12 = DYMsg(self, @selector(bounds));
    r13 = DYCallSDK(CGRectGetHeight, r12, v30, di_savePositionInRoot);
    if ((d9 + 8) <= (((d12 - d11) - 8) + -8)) goto label_0x473c90;
    r14 = DYMsg(self, @selector(frame));

label_0x473c90: ;
    if (d8 <= d13) goto label_0x473ca8;
    r15 = DYMsg(self, @selector(frame));
    r16 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r17 = DYMsg(self, @selector(posXKey));
    r18 = DYMsg(r16, @selector(setDouble:forKey:), r17, v3);
    r19 = DYMsg(self, @selector(posYKey));
    r20 = DYMsg(r16, @selector(setDouble:forKey:), r19, v3);

label_0x473d20: ;
    return;

label_0x473ca8: ;
label_0x473d1c: ;
    return;
}

// [0x473d2c..0x473eac]
- (void)di_handlePan:(id)di_handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x28;
    DYVal v3;
    r1 = DYMsg(self, @selector(superview));
    if (!r1) goto label_0x473e88;
    r2 = DYMsg(self, @selector(di_isPositionLocked));
    if ((r2 & 1)) goto label_0x473e88;
    r3 = DYMsg(di_handlePan, @selector(state));
    if (r3 != 1) goto label_0x473dd4;
    r4 = DYMsg(self, @selector(setIsDragging:), 1);
    r5 = DYMsg(self, @selector(center));
    r6 = DYMsg(self, @selector(setPanStartCenter:), 1);
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x28, v3);
    goto label_0x473e88;
    r8 = DYMsg(di_handlePan, @selector(state));
    if (r8 != 2) goto label_0x473e44;
    r9 = DYMsg(di_handlePan, @selector(translationInView:), r1);
    r10 = DYMsg(self, @selector(bounds));
    r11 = DYMsg(self, @selector(panStartCenter));
    r12 = DYMsg(self, @selector(panStartCenter));
    r13 = DYMsg(self, @selector(di_clampedFrame:inRoot:), r1, v3);
    r14 = DYCallSDK(CGRectGetMidX, r13, r1);
    r15 = DYCallSDK(CGRectGetMidY, r14, r1);
    r16 = DYMsg(self, @selector(setCenter:), r1);
    goto label_0x473e88;
    r17 = DYMsg(self, @selector(setIsDragging:), 0);
    r18 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x0, v3);
    r19 = DYMsg(self, @selector(di_savePositionInRoot:), r1);
    return;

label_0x473dd4: ;
label_0x473e44: ;
label_0x473e88: ;
    return;
}

// [0x473eac..0x473fd8]
- (void)di_handleLongPress:(id)di_handleLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = DYMsg(di_handleLongPress, @selector(state));
    if (r1 != 1) goto label_0x473fd0;
    r2 = DYMsg(self, @selector(lockedKey));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x473fd0;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(self, @selector(lockedKey));
    r6 = DYMsg(r4, @selector(boolForKey:), r5);
    r7 = DYMsg(self, @selector(lockedKey));
    r8 = DYMsg(r4, @selector(setBool:forKey:), r5, r7);
    r9 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r10 = DYMsg(r9, @selector(impactOccurred));
    r11 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, 1, r7);

label_0x473fd0: ;
    return;
}

// [0x473fd8..0x474114]
- (void)applyGlassClear:(BOOL)applyGlassClear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d9 = 0.0;
    self->_clearStyle = applyGlassClear;
    r1 = DYMsg(self, @selector(glassView));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, applyGlassClear);
    r4 = DYMsg(self, @selector(glassView));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, applyGlassClear);
    if (d9 <= 10) goto label_0x474054;
    self->_effectApplied = 0;
    return;

label_0x474054: ;
    self->_appliedClear = applyGlassClear;
    self->_effectApplied = 1;
    r7 = DYMsg(self, @selector(glassView));
    r8 = DYMsg(r7, @selector(setOverrideUserInterfaceStyle:), 0);
    r9 = DYMsg(self, @selector(traitCollection));
    r10 = DYMsg(r9, @selector(userInterfaceStyle));
    r11 = hook_or_fn_0x45a5f0(r9, 0);
    if (!r11) goto label_0x4740dc;
    r12 = hook_or_fn_0x474624(applyGlassClear, 0);
    r13 = DYMsg(self, @selector(glassView));
    r14 = DYMsg(r13, @selector(setEffect:), r12);
    goto label_0x47410c;

label_0x4740dc: ;
    r15 = DYMsg(r13, @selector(glassView));
    r16 = hook_or_fn_0x45f55c(r15, (r10 == 2), r12);

label_0x47410c: ;
    return;
}

// [0x474114..0x474248]
- (void)updateDisplayText:(id)updateDisplayText clear:(BOOL)clear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(updateDisplayText, @selector(length));
    if (!r1) goto label_0x47421c;
    r2 = DYMsg(self, @selector(setHidden:), 0);
    r3 = DYMsg(self, @selector(textLabel));
    r4 = DYMsg(r3, @selector(setText:), updateDisplayText);
    if (self->_effectApplied != 1) goto label_0x4741c4;
    if (self->_appliedClear != clear) goto label_0x4741c4;
    r5 = hook_or_fn_0x45a5f0(r3, v30, updateDisplayText, clear);
    if (!r5) goto label_0x4741b4;
    r6 = DYMsg(self, @selector(glassView));
    r7 = DYMsg(r6, @selector(effect));
    if (!r7) goto label_0x47422c;

label_0x4741b4: ;
    r8 = hook_or_fn_0x45a5f0();
    if (r5) goto label_0x474230;
    goto label_0x474238;
    self->_clearStyle = clear;
    r9 = DYMsg(self, @selector(sizeToFit));
    r10 = DYMsg(self, @selector(setNeedsLayout));
    r11 = DYMsg(self, @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11);
    if (d0 < 10) goto label_0x474220;
    r13 = DYMsg(self, @selector(bounds));
    r14 = DYCallSDK(CGRectGetHeight, r13);
    if (d0 < 10) goto label_0x474220;
    r15 = DYMsg(self, @selector(bounds));
    r16 = DYMsg(self, @selector(glassView));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r18 = DYMsg(self, @selector(applyGlassClear:), clear);
    goto label_0x474220;
    r19 = DYMsg(self, @selector(setHidden:), 1);

label_0x474220: ;
    return;

label_0x47422c: ;
    self->_clearStyle = clear;
    r20 = DYMsg(self, @selector(sizeToFit));
    r21 = DYMsg(self, @selector(setNeedsLayout));
    if ((1 & 1)) goto label_0x4741cc;
    goto label_0x474220;

label_0x4741c4: ;
label_0x4741cc: ;
label_0x47421c: ;
label_0x474230: ;
label_0x474238: ;
    return;
}

// [0x474248..0x47429c]
- (CGSize)sizeThatFits:(CGSize)sizeThatFits {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(textLabel));
    r2 = DYMsg(r1, @selector(sizeThatFits:), sizeThatFits);
    return CGSizeMake((260 + 34), 28);
}

// [0x47429c..0x47446c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v2;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveLiquidInfoPillView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    if (d8 > 10) goto label_0x474464;
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYMsg(self, @selector(glassView));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(0.5, d1, d2, d3));
    r9 = DYMsg(self, @selector(glassView));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), 0.5);
    if (!(self->_effectApplied & 1)) goto label_0x4743d0;
    if (self->_appliedClear != self->_clearStyle) goto label_0x4743d0;
    r12 = hook_or_fn_0x45a5f0(r9, @selector(layoutSubviews));
    if (!r12) goto label_0x4743a8;
    r13 = DYMsg(self, @selector(glassView));
    r14 = DYMsg(r13, @selector(effect));
    if (!r14) goto label_0x4743d0;

label_0x4743a8: ;
    r15 = hook_or_fn_0x45a5f0();
    if ((r15 & 1)) goto label_0x4743dc;
    r16 = DYMsg(self, @selector(glassView));
    r17 = hook_or_fn_0x45f670(r16);
    goto label_0x4743dc;

label_0x4743d0: ;
    r18 = DYMsg(self, @selector(applyGlassClear:), self->_clearStyle);

label_0x4743dc: ;
    r19 = DYMsg(self, @selector(dotView));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake(12, d1, 6.5, 6.5));
    r21 = DYMsg(self, @selector(textLabel));
    r22 = DYMsg(r21, @selector(sizeThatFits:), v2);
    r23 = DYMsg(self, @selector(textLabel));
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake(23.5, d1, 6.5, 6.5));

label_0x474464: ;
    return;
}

// [0x47446c..0x474478]
- (id)glassView {
    return self->_glassView;
}

// [0x474478..0x4744a4]
- (void)setGlassView:(id)glassView {
    self->_glassView = glassView;
    return;
}

// [0x4744a4..0x4744b0]
- (id)dotView {
    return self->_dotView;
}

// [0x4744b0..0x4744dc]
- (void)setDotView:(id)dotView {
    self->_dotView = dotView;
    return;
}

// [0x4744dc..0x4744e8]
- (id)textLabel {
    return self->_textLabel;
}

// [0x4744e8..0x474514]
- (void)setTextLabel:(id)textLabel {
    self->_textLabel = textLabel;
    return;
}

// [0x474514..0x474520]
- (BOOL)clearStyle {
    return self->_clearStyle;
}

// [0x474520..0x47452c]
- (void)setClearStyle:(BOOL)clearStyle {
    self->_clearStyle = clearStyle;
    return;
}

// [0x47452c..0x474538]
- (BOOL)appliedClear {
    return self->_appliedClear;
}

// [0x474538..0x474544]
- (void)setAppliedClear:(BOOL)appliedClear {
    self->_appliedClear = appliedClear;
    return;
}

// [0x474544..0x474550]
- (BOOL)effectApplied {
    return self->_effectApplied;
}

// [0x474550..0x47455c]
- (void)setEffectApplied:(BOOL)effectApplied {
    self->_effectApplied = effectApplied;
    return;
}

// [0x47455c..0x474568]
- (BOOL)draggable {
    return self->_draggable;
}

// [0x474568..0x474574]
- (void)setDraggable:(BOOL)draggable {
    self->_draggable = draggable;
    return;
}

// [0x474574..0x474580]
- (BOOL)isDragging {
    return self->_isDragging;
}

// [0x474580..0x47458c]
- (void)setIsDragging:(BOOL)isDragging {
    self->_isDragging = isDragging;
    return;
}

// [0x47458c..0x474598]
- (CGPoint)panStartCenter {
    return self->_panStartCenter;
}

// [0x474598..0x4745a4]
- (void)setPanStartCenter:(CGPoint)panStartCenter {
    self->_panStartCenter = panStartCenter;
    return;
}

// [0x4745a4..0x4745b0]
- (id)posXKey {
    return self->_posXKey;
}

// [0x4745b0..0x4745bc]
- (void)setPosXKey:(id)posXKey {
    self->_posXKey = posXKey;
    return;
}

// [0x4745bc..0x4745c8]
- (id)posYKey {
    return self->_posYKey;
}

// [0x4745c8..0x4745d4]
- (void)setPosYKey:(id)posYKey {
    self->_posYKey = posYKey;
    return;
}

// [0x4745d4..0x4745e0]
- (id)lockedKey {
    return self->_lockedKey;
}

// [0x4745e0..0x4745ec]
- (void)setLockedKey:(id)lockedKey {
    self->_lockedKey = lockedKey;
    return;
}


@end
